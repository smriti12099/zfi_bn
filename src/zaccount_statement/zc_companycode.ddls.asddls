@Metadata.allowExtensions: true
@EndUserText.label: 'Company Code'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define root view entity ZC_COMPANYCODE
  provider contract transactional_query
  as projection on ZR_COMPANYCODE
{
  key CompanyCode,
  CompanyName,
  Address,
  Cin,
  Pan,
  Fssai,
  RegNo,
  GstNo,
  Remark1,
  Remark2,
  Remark3,
  CreatedBy,
  CreatedAt,
  LastChangedBy,
  LastChangedAt,
  LocalLastChangedAt
  
}
