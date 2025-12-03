@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZRAP_S3_CONN'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_RAP_S3_CONN
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_RAP_S3_CONN
  association [1..1] to ZR_RAP_S3_CONN as _BaseEntity on $projection.UUID = _BaseEntity.UUID
{
  key UUID,
  AttachmentID,
  Filename,
  S3Arn,
  S3Url,
  Mimetype,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  CreatedAt,
  @Semantics: {
    User.Lastchangedby: true
  }
  LastChangedBy,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  _BaseEntity
}
