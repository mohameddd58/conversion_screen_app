@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'plant search help'
@Metadata.ignorePropagatedAnnotations: true
define view entity zi_plant_shrch_hlp as select distinct from I_StorageLocation

{

    key Plant 
//    key StorageLocation,
//    StorageLocationName,
//    SalesOrganization,
//    DistributionChannel,
//    Division,
//    IsStorLocAuthznCheckActive,
//    HandlingUnitIsRequired,
//    ConfigDeprecationCode
    
 

}
