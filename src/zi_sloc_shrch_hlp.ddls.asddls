@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'storage location search help'
@Metadata.ignorePropagatedAnnotations: true
define view entity zi_sloc_shrch_hlp as select from I_StorageLocation
{
    key Plant,
    key StorageLocation,
    StorageLocationName,
    SalesOrganization,
    DistributionChannel,
    Division,
    IsStorLocAuthznCheckActive,
    HandlingUnitIsRequired,
    ConfigDeprecationCode
//    /* Associations */
//    _ConfignDeprecationCode,
//    _ConfignDeprecationCodeText,
//    _Plant,
//    _SalesOrganizationText
}
