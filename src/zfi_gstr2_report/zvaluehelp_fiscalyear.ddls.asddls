//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'cds view for fiscal year'
//@Metadata.ignorePropagatedAnnotations: true
//define root view entity ZValueHelp_FiscalYear as select from data_source_name
//composition of target_data_source_name as _association_name
//{
//    
//    _association_name // Make association public
//}


@AbapCatalog.sqlViewName: 'ZV_FISCALYEAR'
@EndUserText.label: 'Fiscal Year Value Help'
define view ZValueHelp_FiscalYear as select distinct from zdt_pur_reg_new {
  key fiscalyearvalue as FiscalYear
  
 
}
