CLASS zcit_util_dis_303 DEFINITION
  PUBLIC FINAL CREATE PRIVATE.

  PUBLIC SECTION.
    TYPES: BEGIN OF ty_header_del,
             alert_uuid TYPE sysuuid_x16,
           END OF ty_header_del,
           BEGIN OF ty_item_del,
             sensor_uuid TYPE sysuuid_x16,
           END OF ty_item_del.

    TYPES: tt_header_del TYPE STANDARD TABLE OF ty_header_del WITH EMPTY KEY,
           tt_item_del   TYPE STANDARD TABLE OF ty_item_del WITH EMPTY KEY.

    CLASS-METHODS get_instance RETURNING VALUE(ro_instance) TYPE REF TO zcit_util_dis_303.

    METHODS:
      set_hdr_value IMPORTING im_header TYPE zcit_dis_hd_303,
      get_hdr_value EXPORTING ex_header TYPE zcit_dis_hd_303,
      set_itm_value IMPORTING im_item   TYPE zcit_dis_im_303,
      get_itm_value EXPORTING ex_item   TYPE zcit_dis_im_303,
      set_hdr_deletion IMPORTING im_key TYPE ty_header_del,
      get_hdr_deletion EXPORTING ex_keys TYPE tt_header_del,
      set_itm_deletion IMPORTING im_key TYPE ty_item_del,
      get_itm_deletion EXPORTING ex_keys TYPE tt_item_del,
      cleanup_buffer.

  PRIVATE SECTION.
    CLASS-DATA: mo_instance      TYPE REF TO zcit_util_dis_303,
                gs_header_buff   TYPE zcit_dis_hd_303,
                gs_item_buff     TYPE zcit_dis_im_303,
                gt_hdr_del_buff  TYPE tt_header_del,
                gt_itm_del_buff  TYPE tt_item_del.
ENDCLASS.

CLASS zcit_util_dis_303 IMPLEMENTATION.
  METHOD get_instance.
    IF mo_instance IS INITIAL. mo_instance = NEW #( ). ENDIF.
    ro_instance = mo_instance.
  ENDMETHOD.

  METHOD set_hdr_value. gs_header_buff = im_header. ENDMETHOD.
  METHOD get_hdr_value. ex_header = gs_header_buff. ENDMETHOD.
  METHOD set_itm_value. gs_item_buff = im_item. ENDMETHOD.
  METHOD get_itm_value. ex_item = gs_item_buff. ENDMETHOD.
  METHOD set_hdr_deletion. APPEND im_key TO gt_hdr_del_buff. ENDMETHOD.
  METHOD get_hdr_deletion. ex_keys = gt_hdr_del_buff. ENDMETHOD.
  METHOD set_itm_deletion. APPEND im_key TO gt_itm_del_buff. ENDMETHOD.
  METHOD get_itm_deletion. ex_keys = gt_itm_del_buff. ENDMETHOD.

  METHOD cleanup_buffer.
    CLEAR: gs_header_buff, gs_item_buff, gt_hdr_del_buff, gt_itm_del_buff.
  ENDMETHOD.
ENDCLASS.
