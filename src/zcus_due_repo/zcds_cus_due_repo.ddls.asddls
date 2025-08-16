@EndUserText.label: 'Customer Due Repo'
@Search.searchable: false
@ObjectModel.query.implementedBy: 'ABAP:ZCL_CUS_DUE_REPO'
@UI.headerInfo: {typeName: 'Customer Due Repo',typeNamePlural :'Count'}


define custom entity ZCDS_CUS_DUE_REPO
{
      @EndUserText.label          : 'Company Code'
      @UI.lineItem                : [{ position: 1,label: 'Company Code' }]
      @UI.selectionField          : [{ position: 1 }]
      @Consumption.filter.mandatory:true
      @Consumption.valueHelpDefinition: [{ entity : { name : 'I_CompanyCodeStdVH',element : 'CompanyCode' } } ]
  key Companycode                 : abap.char(4); //// use this field

      @EndUserText.label          : 'Customer Code'
      @UI.selectionField          : [{ position: 2 }]
      @UI.lineItem                : [{ position: 2, label: 'Customer Code' }]
      @Consumption.valueHelpDefinition: [{ entity : { name : 'I_Customer_VH',element : 'Customer' } } ]
      @UI.lineItem                : [{semanticObjectAction: ''}]
  key customercode                : abap.char(10); //// use this field

      @UI.selectionField          : [{exclude: true}]
      @Consumption.filter.hidden  : true
      @UI.lineItem                : [{ position: 10, label: 'Date Range1' }]
      Daterangeval1               : abap.char(20);

      @EndUserText.label          : 'Open Key Date'
      @UI.selectionField          : [{ position: 3 }]
      @Consumption.filter.mandatory:true
      @Consumption.filter.selectionType: #SINGLE
      @UI.lineItem                : [{exclude: true, hidden: true}]
      openkeydate                 : abap.dats;

      @EndUserText.label          : 'Customer Name'
      @UI.lineItem                : [{ position: 4 , label: 'Customer Name' }]
      Customername                : abap.char(80);

      @EndUserText.label          : 'Reconciliation Account'
      @UI.lineItem                : [{ position: 5,label: 'Reconciliation Account' }]
      recancilationaccount        : abap.char(10);

      @UI.selectionField          : [{exclude: true}]
      @UI.lineItem                : [{ position: 6, label: 'Total Outstanding' }]
      AmountInCompanyCodeCurrency : abap.dec(13,2);

      @EndUserText.label          : 'DAYS BRACKET 1'
      @UI.lineItem                : [{exclude: true, hidden: true}]
      @Consumption.filter         : {  selectionType: #RANGE,
      multipleSelections          : false , defaultValue: '7' }

      @UI.selectionField          : [{ position: 7 }]
      Daterange1                  : abap.char(7);

      @EndUserText.label          : 'DAYS BRACKET 2'
      @UI.lineItem                : [{exclude: true, hidden: true}]
      @UI.selectionField          : [{ position: 8}]
      @Consumption.filter         : {  selectionType: #RANGE,
     multipleSelections           : false , defaultValue: '14' }

      Daterange2                  : abap.char(7);

      @EndUserText.label          : 'DAYS BRACKET 3'
      @UI.selectionField          : [{ position: 9 }]
      @Consumption.filter         : {  selectionType: #RANGE,
     multipleSelections           : false , defaultValue: '21' }
      @UI.lineItem                : [{exclude: true, hidden: true}]
      Daterange3                  : abap.char(3);

      @EndUserText.label          : 'DAYS BRACKET 4'
      @UI.lineItem                : [{exclude: true, hidden: true}]
      @UI.selectionField          : [{ position: 10 }]
      @Consumption.filter         : {  selectionType: #RANGE,
     multipleSelections           : false , defaultValue: '28' }
      Daterange4                  : abap.char(3);

      @EndUserText.label          : 'DAYS BRACKET 5'
      @UI.lineItem                : [{exclude: true, hidden: true}]
      @UI.selectionField          : [{ position: 11 }]
      @Consumption.filter         : {  selectionType: #RANGE,
     multipleSelections           : false , defaultValue: '35' }
      Daterange5                  : abap.char(3);

      @EndUserText.label          : 'DAYS BRACKET 6'
      @UI.lineItem                : [{exclude: true, hidden: true}]
      @UI.selectionField          : [{ position: 12 }]
      @Consumption.filter         : {  selectionType: #RANGE,
      multipleSelections          : false , defaultValue: '42' }

      //      @Consumption.hidden: true
      Daterange6                  : abap.char(3);

      @UI.selectionField          : [{exclude: true}]
      @UI.lineItem                : [{ position: 13, label: 'Date Range2' }]
      @Consumption.filter.hidden  : true
      Daterangeval2               : abap.char(20);

      @UI.selectionField          : [{exclude: true}]
      @UI.lineItem                : [{ position: 14, label: 'Date Range3' }]
      @Consumption.filter.hidden  : true
      Daterangeval3               : abap.char(20);

      @UI.selectionField          : [{exclude: true}]
      @UI.lineItem                : [{ position: 15, label: 'Date Range4' }]
      @Consumption.filter.hidden  : true
      Daterangeval4               : abap.char(20);

      @UI.selectionField          : [{exclude: true}]
      @UI.lineItem                : [{ position: 18, label: 'Date Range5' }]
      @Consumption.filter.hidden  : true
      Daterangeval5               : abap.char(20);

      @UI.selectionField          : [{exclude: true}]
      @UI.lineItem                : [{ position: 25, label: 'Date Range6' }]
      @Consumption.filter.hidden  : true
      Daterangeval6               : abap.char(20);

      @UI.selectionField          : [{exclude: true}]
      @UI.lineItem                : [{ position: 30, label: 'Date Range7' }]
      @Consumption.filter.hidden  : true
      Daterangeval7               : abap.char(20);

      //
      //      @UI.lineItem                : [{ position: 14, label: 'DateCHECK' }]
      //      @Consumption.filter.hidden  : true
      //      DateCHECK               : abap.string;
}
