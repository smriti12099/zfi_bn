@EndUserText.label: 'Tax Code Table'
@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
define view entity ZI_TaxCodeTable
  as select from ZTAXCODE
  association to parent ZI_TaxCodeTable_S as _TaxCodeTableAll on $projection.SingletonID = _TaxCodeTableAll.SingletonID
{
  key TAXCODE as Taxcode,
  DESCRIPTION as Description,
  RATE as Rate,
  TRANSACTIONTYPEDETERMINATION as Transactiontypedetermination,
  @Semantics.user.createdBy: true
  CREATED_BY as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  CREATED_AT as CreatedAt,
  @Semantics.user.localInstanceLastChangedBy: true
  @Consumption.hidden: true
  LAST_CHANGED_BY as LastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  @Consumption.hidden: true
  LAST_CHANGED_AT as LastChangedAt,
  @Semantics.systemDateTime.lastChangedAt: true
  LOCAL_LAST_CHANGED_AT as LocalLastChangedAt,
  @Consumption.hidden: true
  1 as SingletonID,
  _TaxCodeTableAll
  
}
