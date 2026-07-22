@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'conversion'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity zi_conversion as select from zyt_conversion

{
     key conv_uuid ,
    curr_date ,
    
    plant ,
    material ,
    s_loc ,
    temperature ,
    density ,
    vessel_factor ,
    @Semantics.user.createdBy: true
    created_by ,
    @Semantics.systemDateTime.createdAt: true
    created_on ,
    @Semantics.user.lastChangedBy: true
    last_changed_by ,
    @Semantics.systemDateTime.lastChangedAt: true
    last_changed_on 
}
