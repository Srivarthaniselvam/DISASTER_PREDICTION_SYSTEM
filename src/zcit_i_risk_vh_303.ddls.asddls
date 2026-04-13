@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Risk Level Value Help'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS

define view entity ZCIT_I_RISK_VH_303
  as select from I_Language
{
  @UI.textArrangement: #TEXT_ONLY
  key cast( 'LOW' as abap.char(10) ) as RiskLevel
}
where Language = 'E'

union all select from I_Language
{
  -- Every branch of the UNION must have the exact same alias name
  key cast( 'MEDIUM' as abap.char(10) ) as RiskLevel
}
where Language = 'E'

union all select from I_Language
{
  key cast( 'HIGH' as abap.char(10) ) as RiskLevel
}
where Language = 'E'
