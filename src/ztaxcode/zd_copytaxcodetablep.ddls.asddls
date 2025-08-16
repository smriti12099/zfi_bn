@EndUserText.label: 'Copy Tax Code Table'
define abstract entity ZD_CopyTaxCodeTableP
{
  @EndUserText.label: 'New Tax Code'
  @UI.defaultValue: #( 'ELEMENT_OF_REFERENCED_ENTITY: Taxcode' )
  Taxcode : ZDE_TAXCODE;
  
}
