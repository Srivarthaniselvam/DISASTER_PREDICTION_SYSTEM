@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption - Sensor Items'
@Metadata.allowExtensions: true

define view entity ZCIT_DIS_CI_303
  as projection on ZCIT_DIS_II_303
{
    key SensorUuid,
    ParentUuid,
    
    @Search.defaultSearchElement: true
    SensorName,
    
    ReadingValue,
    
    @Consumption.valueHelpDefinition: [{ entity: { name: 'ZCIT_I_UOM_VH_303', element: 'Unit' } }]
    Uom,
    
    Temperature,
    Humidity,
    BatteryLevel,
    ReadingTimestamp,
    IsOutlier,
    
    /* Associations */
    _Disaster : redirected to parent ZCIT_DIS_CH_303
}
