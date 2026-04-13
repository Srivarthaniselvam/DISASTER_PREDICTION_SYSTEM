@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Disaster Type'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS

define view entity ZCIT_I_TYPE_VH_303
  as select from I_Language
{
      @UI.textArrangement: #TEXT_ONLY
  key cast( 'EARTHQUAKE' as abap.char(20) ) as DisasterType,
      cast( 'Natural' as abap.char(10) )    as Category
}
where Language = $session.system_language

union all select from I_Language {
  key cast( 'FLOOD' as abap.char(20) )      as DisasterType,
      cast( 'Natural' as abap.char(10) )    as Category
} where Language = $session.system_language

union all select from I_Language {
  key cast( 'HURRICANE' as abap.char(20) )  as DisasterType,
      cast( 'Natural' as abap.char(10) )    as Category
} where Language = $session.system_language

union all select from I_Language {
  key cast( 'TORNADO' as abap.char(20) )    as DisasterType,
      cast( 'Natural' as abap.char(10) )    as Category
} where Language = $session.system_language

union all select from I_Language {
  key cast( 'WILD FIRE' as abap.char(20) )  as DisasterType,
      cast( 'Natural' as abap.char(10) )    as Category
} where Language = $session.system_language

union all select from I_Language {
  key cast( 'TSUNAMI' as abap.char(20) )    as DisasterType,
      cast( 'Natural' as abap.char(10) )    as Category
} where Language = $session.system_language

union all select from I_Language {
  key cast( 'CYBER ATTACK' as abap.char(20) ) as DisasterType,
      cast( 'Man-Made' as abap.char(10) )      as Category
} where Language = $session.system_language

union all select from I_Language {
  key cast( 'CHEMICAL SPILL' as abap.char(20) ) as DisasterType,
      cast( 'Man-Made' as abap.char(10) )       as Category
} where Language = $session.system_language

union all select from I_Language {
  key cast( 'NUCLEAR ACCIDENT' as abap.char(20) ) as DisasterType,
      cast( 'Man-Made' as abap.char(10) )         as Category
} where Language = $session.system_language

union all select from I_Language {
  key cast( 'TERRORISM' as abap.char(20) )    as DisasterType,
      cast( 'Man-Made' as abap.char(10) )      as Category
} where Language = $session.system_language
