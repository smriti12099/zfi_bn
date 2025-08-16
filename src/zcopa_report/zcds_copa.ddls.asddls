@EndUserText.label: 'CDS for COPA Report'
@Search.searchable: false
@ObjectModel.query.implementedBy: 'ABAP:ZCL_COPA_REPORT'
@UI.headerInfo: {typeName: 'COPA Report', typeNamePlural: 'COPA Report'}
define custom entity ZCDS_COPA
{    
      @EndUserText.label  : 'GL Account'
      @UI.selectionField  : [{ position:10 }]
      @UI.lineItem        : [{ position:10, label:'GL Account' }]
  key glaccount             : abap.char(10);
  
      @EndUserText.label  : 'Company Code'
      @UI.lineItem        : [{ position:20, label:'Company Code' }]
  key company_code          : abap.char(6);
  
      @EndUserText.label  : 'Fiscal Year'
      @UI.selectionField  : [{ position:30 }]
      @UI.lineItem        : [{ position:30, label:'Fiscal Year' }]
  key fiscal_year           : abap.char(4);
  
      @EndUserText.label  : 'Profit Center'
      @UI.selectionField  : [{ position:40 }]
      @UI.lineItem        : [{ position:40, label:'Profit Center' }]
     profit_center         : abap.char(6);
  
      @EndUserText.label  : 'Actual'
      @UI.selectionField  : [{ position:50 }]
//      @UI.checkBox         : { label:'Actual' }
      @UI.lineItem         : [{ position:50, label:'Actual' }]
  actual                    : abap.char(1);
  
      @EndUserText.label  : 'Allocated Type'
      @UI.selectionField  : [{ position:60 }]
//      @UI.checkBox         : { label:'Allocated Type' }
      @UI.lineItem         : [{ position:60, label:'Allocated Type' }]
  allocated_type            : abap_boolean;
  
      @EndUserText.label  : 'COGS Type'
      @UI.selectionField  : [{ position:70 }]
//      @UI.checkBox         : { label:'COGS Type' }
      @UI.lineItem         : [{ position:70, label:'COGS Type' }]
  cogs_type                 : abap_boolean;
  
      @EndUserText.label  : 'COGM Type'
      @UI.selectionField  : [{ position:80 }]
      @UI.lineItem         : [{ position:80, label:'COGM Type' }]
  cogm_type                 : abap_boolean;
  
}
