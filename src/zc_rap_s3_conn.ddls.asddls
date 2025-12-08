@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZRAP_S3_CONN'
}
@AccessControl.authorizationCheck: #CHECK
define root view entity ZC_RAP_S3_CONN
  provider contract transactional_query
  as projection on ZR_RAP_S3_CONN
  association [1..1] to ZR_RAP_S3_CONN as _BaseEntity on $projection.UUID = _BaseEntity.UUID
{
  key UUID,
  AttachmentID,
  Filename,
  S3Arn,
  S3Url,
  S3Region,
  Mimetype,
  @Semantics: {
    user.createdBy: true
  }
  CreatedBy,
  @Semantics: {
    systemDateTime.createdAt: true
  }
  CreatedAt,
  @Semantics: {
    user.lastChangedBy: true
  }
  LastChangedBy,
  @Semantics: {
    systemDateTime.lastChangedAt: true
  }
  LastChangedAt,
  @Semantics: {
    systemDateTime.localInstanceLastChangedAt: true
  }
  LocalLastChangedAt,
  _BaseEntity
}
