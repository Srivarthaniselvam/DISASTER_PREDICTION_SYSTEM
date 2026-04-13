@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Disaster Header - Interface'

define root view entity ZCIT_DIS_IH_303
  as select from zcit_dis_hd_303
  composition [0..*] of ZCIT_DIS_II_303 as _Sensors
{
  key alert_uuid         as AlertUuid,
  
  @Consumption.valueHelpDefinition: [{ entity: { name: 'ZCIT_I_TYPE_VH_303', element: 'DisasterType' } }]
  disaster_type      as DisasterType,
  
  description        as Description,
  location_name      as LocationName,
  latitude           as Latitude,
  longitude          as Longitude,
  risk_score         as RiskScore,
  
  @Consumption.valueHelpDefinition: [{ entity: { name: 'ZCIT_I_RISK_VH_303', element: 'RiskLevel' } }]
  risk_level         as RiskLevel,
  
  critical_value     as CriticalValue,
  
  @Consumption.valueHelpDefinition: [{ entity: { name: 'ZCIT_I_STAT_VH_303', element: 'Status' } }]
  status             as Status,
  
  severity_color     as SeverityColor,
  
  localcreatedby as Localcreatedby,
    localcreatedat as Localcreatedat,
    locallastchangedby as Locallastchangedby,
    locallastchangedat as Locallastchangedat,
    lastchangedat as Lastchangedat,
  
  _Sensors -- Expose the association to the items
}
