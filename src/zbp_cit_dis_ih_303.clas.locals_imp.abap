CLASS lcl_buffer DEFINITION.
  PUBLIC SECTION.
    TYPES: tt_header TYPE TABLE OF zcit_dis_hd_303 WITH EMPTY KEY,
           tt_items  TYPE TABLE OF zcit_dis_im_303 WITH EMPTY KEY.

    CLASS-DATA: mt_header_buffer TYPE tt_header,
                mt_items_buffer  TYPE tt_items,
                mt_delete_header TYPE tt_header, " Buffer for deletions
                mt_delete_items  TYPE tt_items.  " Buffer for deletions
ENDCLASS.

CLASS lhc_Disaster DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR Disaster RESULT result.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Disaster RESULT result.
    METHODS create FOR MODIFY IMPORTING entities FOR CREATE Disaster.
    METHODS update FOR MODIFY IMPORTING entities FOR UPDATE Disaster.
    METHODS delete FOR MODIFY IMPORTING keys FOR DELETE Disaster.
    METHODS read FOR READ IMPORTING keys FOR READ Disaster RESULT result.
    METHODS lock FOR LOCK IMPORTING keys FOR LOCK Disaster.
    METHODS rba_Sensors FOR READ IMPORTING keys_rba FOR READ Disaster\_Sensors FULL result_requested RESULT result LINK association_links.
    METHODS cba_Sensors FOR MODIFY IMPORTING entities_cba FOR CREATE Disaster\_Sensors.
ENDCLASS.

CLASS lhc_Disaster IMPLEMENTATION.
  METHOD get_instance_authorizations.
    LOOP AT keys INTO DATA(key).
      APPEND VALUE #( %tky = key-%tky
                      %update = if_abap_behv=>auth-allowed
                      %delete = if_abap_behv=>auth-allowed ) TO result.
    ENDLOOP.
  ENDMETHOD.

  METHOD get_global_authorizations.
    IF requested_authorizations-%create = if_abap_behv=>mk-on.
      result-%create = if_abap_behv=>auth-allowed.
    ENDIF.
  ENDMETHOD.

  METHOD create.
    LOOP AT entities INTO DATA(ls_entity).
      DATA(ls_header) = CORRESPONDING zcit_dis_hd_303( ls_entity MAPPING FROM ENTITY ).
      IF ls_header-alert_uuid IS INITIAL.
        ls_header-alert_uuid = cl_system_uuid=>create_uuid_x16_static( ).
      ENDIF.
      INSERT ls_header INTO TABLE lcl_buffer=>mt_header_buffer.
    ENDLOOP.
  ENDMETHOD.

 METHOD update.
    " Logic for Header (Disaster Alert)
    DATA: ls_header_db TYPE zcit_dis_hd_303.

    LOOP AT entities INTO DATA(ls_entity).
      " 1. Select the current record from the Database
      SELECT SINGLE * FROM zcit_dis_hd_303
        WHERE alert_uuid = @ls_entity-AlertUuid
        INTO @ls_header_db.

      IF sy-subrc = 0.
        " 2. Overlay UI changes onto the DB record using BASE
        ls_header_db = CORRESPONDING #( BASE ( ls_header_db ) ls_entity MAPPING FROM ENTITY ).

        " 3. Update Administrative Fields
        GET TIME STAMP FIELD ls_header_db-locallastchangedat.
        ls_header_db-locallastchangedby = sy-uname.

        " 4. Update the Buffer (Instead of a Utility class, we use your lcl_buffer)
        MODIFY TABLE lcl_buffer=>mt_header_buffer FROM ls_header_db.
        IF sy-subrc <> 0.
          INSERT ls_header_db INTO TABLE lcl_buffer=>mt_header_buffer.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD delete.
    " CRITICAL FIX: Do NOT use DELETE FROM here. Use a buffer.
    LOOP AT keys INTO DATA(ls_key).
      APPEND VALUE #( alert_uuid = ls_key-AlertUuid ) TO lcl_buffer=>mt_delete_header.
    ENDLOOP.
  ENDMETHOD.

  METHOD read.
    IF keys IS NOT INITIAL.
      SELECT * FROM zcit_dis_hd_303 FOR ALL ENTRIES IN @keys
        WHERE alert_uuid = @keys-AlertUuid
        INTO CORRESPONDING FIELDS OF TABLE @result.
    ELSE.
      SELECT * FROM zcit_dis_hd_303 INTO CORRESPONDING FIELDS OF TABLE @result.
    ENDIF.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD rba_Sensors.
    LOOP AT keys_rba INTO DATA(ls_key).
      SELECT * FROM zcit_dis_im_303 WHERE parent_uuid = @ls_key-AlertUuid
        INTO TABLE @DATA(lt_items).
      LOOP AT lt_items INTO DATA(ls_item).
        APPEND VALUE #( source-%tky = ls_key-%tky
                        target-%tky = VALUE #( SensorUuid = ls_item-sensor_uuid ) ) TO association_links.
        IF result_requested = abap_true.
          APPEND CORRESPONDING #( ls_item MAPPING TO ENTITY ) TO result.
        ENDIF.
      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.

  METHOD cba_Sensors.
    LOOP AT entities_cba INTO DATA(ls_cba).
      LOOP AT ls_cba-%target INTO DATA(ls_item).
        DATA(ls_sensor) = CORRESPONDING zcit_dis_im_303( ls_item MAPPING FROM ENTITY ).
        ls_sensor-parent_uuid = ls_cba-AlertUuid.
        IF ls_sensor-sensor_uuid IS INITIAL.
           ls_sensor-sensor_uuid = cl_system_uuid=>create_uuid_x16_static( ).
        ENDIF.
        INSERT ls_sensor INTO TABLE lcl_buffer=>mt_items_buffer.
      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.

CLASS lhc_Sensors DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS update FOR MODIFY IMPORTING entities FOR UPDATE Sensors.
    METHODS delete FOR MODIFY IMPORTING keys FOR DELETE Sensors.
    METHODS read FOR READ IMPORTING keys FOR READ Sensors RESULT result.
    METHODS rba_Disaster FOR READ IMPORTING keys_rba FOR READ Sensors\_Disaster FULL result_requested RESULT result LINK association_links.
ENDCLASS.

CLASS lhc_Sensors IMPLEMENTATION.
 METHOD update.
    LOOP AT entities INTO DATA(ls_entity).
      READ TABLE lcl_buffer=>mt_items_buffer WITH KEY sensor_uuid = ls_entity-SensorUuid
           ASSIGNING FIELD-SYMBOL(<ls_sensor>).

      IF sy-subrc <> 0.
        SELECT SINGLE * FROM zcit_dis_im_303
          WHERE sensor_uuid = @ls_entity-SensorUuid
          INTO @DATA(ls_db_sensor).
        INSERT ls_db_sensor INTO TABLE lcl_buffer=>mt_items_buffer ASSIGNING <ls_sensor>.
      ENDIF.

      <ls_sensor> = CORRESPONDING #( ls_entity MAPPING FROM ENTITY USING CONTROL ).
    ENDLOOP.
  ENDMETHOD.

  METHOD delete.
    LOOP AT keys INTO DATA(ls_key).
      APPEND VALUE #( sensor_uuid = ls_key-SensorUuid ) TO lcl_buffer=>mt_delete_items.
    ENDLOOP.
  ENDMETHOD.

  METHOD read.
    SELECT * FROM zcit_dis_im_303 FOR ALL ENTRIES IN @keys
      WHERE sensor_uuid = @keys-SensorUuid
      INTO CORRESPONDING FIELDS OF TABLE @result.
  ENDMETHOD.

  METHOD rba_Disaster.
  ENDMETHOD.
ENDCLASS.

CLASS lsc_ZCIT_DIS_IH_303 DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.
    METHODS finalize REDEFINITION.
    METHODS check_before_save REDEFINITION.
    METHODS save REDEFINITION.
    METHODS cleanup REDEFINITION.
ENDCLASS.

CLASS lsc_ZCIT_DIS_IH_303 IMPLEMENTATION.
  METHOD finalize.          ENDMETHOD.
  METHOD check_before_save. ENDMETHOD.

  METHOD save.
    " ALL DATABASE ACCESS HAPPENS HERE

    " 1. Handle Deletions first
    IF lcl_buffer=>mt_delete_header IS NOT INITIAL.
      DELETE zcit_dis_hd_303 FROM TABLE @lcl_buffer=>mt_delete_header.
    ENDIF.
    IF lcl_buffer=>mt_delete_items IS NOT INITIAL.
      DELETE zcit_dis_im_303 FROM TABLE @lcl_buffer=>mt_delete_items.
    ENDIF.

    " 2. Handle Upserts (Create/Update)
    IF lcl_buffer=>mt_header_buffer IS NOT INITIAL.
      MODIFY zcit_dis_hd_303 FROM TABLE @lcl_buffer=>mt_header_buffer.
    ENDIF.
    IF lcl_buffer=>mt_items_buffer IS NOT INITIAL.
      MODIFY zcit_dis_im_303 FROM TABLE @lcl_buffer=>mt_items_buffer.
    ENDIF.
  ENDMETHOD.

  METHOD cleanup.
    CLEAR: lcl_buffer=>mt_header_buffer, lcl_buffer=>mt_items_buffer,
           lcl_buffer=>mt_delete_header, lcl_buffer=>mt_delete_items.
  ENDMETHOD.
ENDCLASS.
