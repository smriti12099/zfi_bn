@EndUserText.label: 'Custom Entity for GSTR1 Report'
@Search.searchable: false
@ObjectModel.query.implementedBy: 'ABAP:ZCL_GSTR1_REPORT'
@UI.headerInfo: {typeName: 'GSTR1 Report', typeNamePlural: 'GSTR1 Report'}
define custom entity ZFI_GSTR1_CE
{

      @EndUserText.label  : 'Billing Document'
      @UI.selectionField  : [{ position:20 }]
      @UI.lineItem        : [{ position:20, label:'Billing Document' }]
  key invoice             : abap.char(10);
      @EndUserText.label  : 'Line Item No'
      @UI.lineItem        : [{ position:30, label:'Line Item No' }]
  key lineitemno          : abap.char(6);

}
