@EndUserText.label: 'Tax Code Table Singleton'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@ObjectModel.semanticKey: [ 'SingletonID' ]
@UI: {
  headerInfo: {
    typeName: 'TaxCodeTableAll'
  }
}
define root view entity ZI_TaxCodeTable_S
  as select from I_Language
    left outer join ZTAXCODE on 0 = 0
  composition [0..*] of ZI_TaxCodeTable as _TaxCodeTable
{
  @UI.facet: [ {
    id: 'ZI_TaxCodeTable', 
    purpose: #STANDARD, 
    type: #LINEITEM_REFERENCE, 
    label: 'Tax Code Table', 
    position: 1 , 
    targetElement: '_TaxCodeTable'
  } ]
  @UI.lineItem: [ {
    position: 1 
  } ]
  key 1 as SingletonID,
  _TaxCodeTable,
  @UI.hidden: true
  max( ZTAXCODE.LOCAL_LAST_CHANGED_AT ) as LastChangedAtMax
  
}
where I_Language.Language = $session.system_language
