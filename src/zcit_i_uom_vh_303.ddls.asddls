@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'SI Unit Value Help'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS

define view entity ZCIT_I_UOM_VH_303
  as select from I_Language
{
      @UI.textArrangement: #TEXT_ONLY
  key cast( 'M' as abap.unit )            as Unit,
      cast( 'Metre' as abap.char(20) )    as Description
}
where Language = $session.system_language

union all select from I_Language
{
  key cast( 'KG' as abap.unit )           as Unit, 
      cast( 'Kilogram' as abap.char(20) ) as Description
}
where Language = $session.system_language

union all select from I_Language
{
  key cast( 'S' as abap.unit )            as Unit, 
      cast( 'Second' as abap.char(20) )   as Description
}
where Language = $session.system_language

union all select from I_Language
{
  key cast( 'K' as abap.unit )            as Unit, 
      cast( 'Kelvin' as abap.char(20) )   as Description
}
where Language = $session.system_language

union all select from I_Language
{
  key cast( 'PA' as abap.unit )           as Unit, 
      cast( 'Pascal' as abap.char(20) )   as Description
}
where Language = $session.system_language
