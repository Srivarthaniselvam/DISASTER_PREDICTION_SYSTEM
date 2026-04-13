@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Status Value Help'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS

define view entity ZCIT_I_STAT_VH_303
  as select from I_Language
{
      @UI.textArrangement: #TEXT_ONLY
  key cast( 'N' as abap.char(1) )      as Status,
      @EndUserText.label: 'Description'
      cast( 'New' as abap.char(10) )   as StatusText
}
where Language = $session.system_language

union all select from I_Language
{
  key cast( 'A' as abap.char(1) )      as Status,
      cast( 'Alerting' as abap.char(10) ) as StatusText -- Added the missing alias here
}
where Language = $session.system_language

union all select from I_Language
{
  key cast( 'C' as abap.char(1) )      as Status,
      cast( 'Closed' as abap.char(10) )   as StatusText -- Added the missing alias here
}
where Language = $session.system_language
