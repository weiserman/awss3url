@AccessControl.authorizationCheck: #CHECK
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZRAP_S3_CONN'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_RAP_S3_CONN
  as select from zrap_s3_conn
{
  key uuid as UUID,
  attachment_id as AttachmentID,
  filename as Filename,
  s3_arn as S3Arn,
  s3_url as S3Url,
  s3_region as S3Region,
  mimetype as Mimetype,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt
}
