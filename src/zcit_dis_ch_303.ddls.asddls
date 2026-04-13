@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption - Disaster Header'
@Metadata.allowExtensions: true
@Search.searchable: true

define root view entity ZCIT_DIS_CH_303
  provider contract transactional_query
  as projection on ZCIT_DIS_IH_303
{
    key AlertUuid,
    
    @Search.defaultSearchElement: true
    @Consumption.valueHelpDefinition: [{ entity: { name: 'ZCIT_I_TYPE_VH_303', element: 'DisasterType' } }]
    @EndUserText.label: 'Disaster Type'
    DisasterType,
    
    @Search.defaultSearchElement: true
    @EndUserText.label: 'Detailed Description'
    Description,
    
    @Search.defaultSearchElement: true
    @EndUserText.label: 'Location Name'
    LocationName,
    
    @EndUserText.label: 'Latitude'
    Latitude,
    
    @EndUserText.label: 'Longitude'
    Longitude,
    
    @EndUserText.label: 'Risk Score'
    RiskScore,
    
    @Consumption.valueHelpDefinition: [{ entity: { name: 'ZCIT_I_RISK_VH_303', element: 'RiskLevel' } }]
    @EndUserText.label: 'Risk Level'
    RiskLevel,
    
    @EndUserText.label: 'Critical Threshold'
    CriticalValue,
    
    @Consumption.valueHelpDefinition: [{ entity: { name: 'ZCIT_I_STAT_VH_303', element: 'Status' } }]
    @EndUserText.label: 'Current Status'
    Status,
    
    @EndUserText.label: 'Severity Color'
    SeverityColor,
    
    /* Administrative data - Hidden from UI */
    @UI.hidden: true
    Localcreatedby,
    @UI.hidden: true
    Localcreatedat,
    @UI.hidden: true
    Locallastchangedby,
    @UI.hidden: true
    Locallastchangedat,
    @UI.hidden: true
    Lastchangedat,
    
    /* Associations */
    _Sensors : redirected to composition child ZCIT_DIS_CI_303
}
