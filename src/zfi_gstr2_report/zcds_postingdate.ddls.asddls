//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'VALUE HELP FOR POSTING DATE'
//@Metadata.ignorePropagatedAnnotations: true
//define root view entity zcds_PostingDate as select from data_source_name
//composition of target_data_source_name as _association_name
//{
//    
//    _association_name // Make association public
//}


@AbapCatalog.sqlViewName: 'ZV_FISCALYEARS'
@EndUserText.label: 'Fiscal Year Value Help'
define view zcds_PostingDate as select  from zdt_pur_reg_new {
  
   key postingdate as PostingDate
 
}
