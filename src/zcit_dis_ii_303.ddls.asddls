@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sensor Items - Interface'

define view entity ZCIT_DIS_II_303
  as select from zcit_dis_im_303 -- Ensure this is your Database Table name
  association to parent ZCIT_DIS_IH_303 as _Disaster on $projection.ParentUuid = _Disaster.AlertUuid
{
    key sensor_uuid        as SensorUuid,
    parent_uuid            as ParentUuid,
    sensor_name            as SensorName,
    
    @Semantics.quantity.unitOfMeasure: 'Uom'
    reading_value          as ReadingValue,
    
    @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasure', element: 'UnitOfMeasure' } }]
    uom                    as Uom,
    
    temperature            as Temperature,
    humidity               as Humidity,
    battery_level          as BatteryLevel,
    reading_timestamp      as ReadingTimestamp,
    is_outlier             as IsOutlier,
    
  
    _Disaster -- Expose association to parent
}
