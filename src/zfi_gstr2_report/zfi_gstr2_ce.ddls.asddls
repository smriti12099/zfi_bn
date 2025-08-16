@EndUserText.label: 'Custom Entity for GSTR2 Report'
@Search.searchable: false
@ObjectModel.query.implementedBy: 'ABAP:ZCL_GSTR2_REPORT'
@UI.headerInfo: {typeName: 'GSTR2 Report', typeNamePlural: 'GSTR2 Report'}
define custom entity ZFI_GSTR2_CE
{
      @EndUserText.label  : 'Company Code'
      @UI.selectionField  : [{ position:10 }]
      @UI.lineItem        : [{ position:10, label:'Company Code' }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CompanyCodeStdVH', element: 'CompanyCode'} }]
  key companycode         : abap.char(4);
  
      @EndUserText.label  : 'Fiscal Year'
      @UI.selectionField  : [{ position:20 }]
      @UI.lineItem        : [{ position:20, label:'Fiscal Year' }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZValueHelp_FiscalYear', element: 'FiscalYear' }}]
     key fiscalyearvalue     : abap.numc(4);
   
   
   
      @EndUserText.label  : 'Supplier Invoice'
      @UI.selectionField  : [{ position:10 }]
      @UI.lineItem        : [{ position:30, label:'Supplier Invoice' }]
  key supplierinvoice     : abap.char(10);
  
  
      @EndUserText.label  : 'Supplier Invoice Item'
      @UI.lineItem        : [{ position:40, label:'Supplier Invoice Item' }]
      @Consumption.filter.hidden: true
   key supplierinvoiceitem : abap.numc(6);

      @EndUserText.label  : 'Recipient GSTIN'
      @UI.lineItem        : [{ position:50, label:'Recipient GSTIN' }]
      @Consumption.filter.hidden: true
      recipientgstin      : abap.char(16);
      
      @EndUserText.label  : 'State Name'
      @UI.lineItem        : [{ position:60, label:'Plant State' }]
      @Consumption.filter.hidden: true
      state               : abap.char(40);
      
      @EndUserText.label  : 'Location'
      @UI.lineItem        : [{ position:70, label:'Plant City' }]
      @Consumption.filter.hidden: true
      location            : abap.char(40);
      
      
      @UI.selectionField  : [{ position:30 }]
      @EndUserText.label  : 'Transaction Type'
      @UI.lineItem        : [{ position:80, label:'Transaction Type' }]
      @UI.hidden: true
      @Consumption.filter.hidden: true
      trans_type          : abap.char(4);
      
      
      
      //      @EndUserText.label  : 'Transaction Type Desc'
      //      @UI.lineItem        : [{ position:90, label:'Transaction Type Desc' }]
      @Consumption.filter.hidden: true
      trans_type_desc     : abap.char(60);
      @UI.selectionField  : [{ position:40 }]
     
      @EndUserText.label  : 'Posting Date'
      @UI.lineItem        : [{ position:100, label:'Posting Date' }]
        @Consumption.valueHelpDefinition: [{ entity: { name: 'zcds_PostingDate', element: 'PostingDate' }}]
      invoice_date        : datn;

      //      @EndUserText.label  : 'BP Invoice Number'
      //      @UI.lineItem        : [{ position:101, label:'BP Invoice Number' }]
      @Consumption.filter.hidden: true
      bp_invoice_num      : abap.char(10);
      @EndUserText.label  : 'BP Posting Date'
      @UI.lineItem        : [{ position:102, label:'BP Posting Date' }]
      @Consumption.filter.hidden: true
       bp_invoice_date     : datn;
       
      @UI.selectionField  : [{ position:50 }]
      @EndUserText.label  : 'Vendor Code'
      @UI.lineItem        : [{ position:110, label:'Vendor Code' }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Supplier_VH', element: 'Supplier'} }]
      bp_code             : abap.char(10);
      
      @EndUserText.label  : 'Vendor Name'
      @UI.lineItem        : [{ position:120, label:'Vendor Name' }]
      @Consumption.filter.hidden: true
      bp_billing_name     : abap.char(40);
      
      @EndUserText.label  : 'Vendor GSTIN'
      @UI.lineItem        : [{ position:130, label:'Vendor GSTIN' }]
      @Consumption.filter.hidden: true
      bp_billto_gstin     : abap.char(15);
      
      
      @EndUserText.label  : 'Ship to GSTIN'
      @UI.lineItem        : [{ position:140, label:'Ship to GSTIN' }]
      @Consumption.filter.hidden: true
      bp_shipto_gstin     : abap.char(15);
      
      @EndUserText.label  : 'Vendor City'
      @UI.lineItem        : [{ position:150, label:'Vendor City' }]
       @Consumption.filter.hidden: true
      place_of_supply     : abap.char(35);
      
      @EndUserText.label  : 'Material Group Code'
      @UI.lineItem        : [{ position:150, label:'Material Group Code' }]
       @Consumption.filter.hidden: true
      item_group_code     : abap.char(9);
      //      @EndUserText.label  : 'Material Group Desc'
      //      @UI.lineItem        : [{ position:160, label:'Material Group Desc' }]
      
      @Consumption.filter.hidden: true
      item_group          : abap.char(20);
      @EndUserText.label  : 'Material Code'
       @Consumption.filter.hidden: true
      @UI.lineItem        : [{ position:170, label:'Material Code' }]
      materialcode        : abap.char(40);
      
      
      @EndUserText.label  : 'Item Type'
      @UI.lineItem        : [{ position:172, label:'Item Type' }]
       @Consumption.filter.hidden: true
      item_type           : abap.char(4);
      
      
      @EndUserText.label  : 'Material Desc'
      @UI.lineItem        : [{ position:180, label:'Material Desc' }]
       @Consumption.filter.hidden: true
      materialdescription : abap.char(40);
      
      @EndUserText.label  : 'HSN Code'
      @UI.lineItem        : [{ position:190, label:'HSN Code' }]
       @Consumption.filter.hidden: true
      hsn_code            : abap.char(8);
      
      
      @EndUserText.label  : 'Item Quantity'
      @UI.lineItem        : [{ position:200, label:'Item Quantity' }]
       @Consumption.filter.hidden: true
      item_qty            : abap.dec(15,3);
      
      
      @EndUserText.label  : 'Item UOM'
      @UI.lineItem        : [{ position:210, label:'Item UOM' }]
       @Consumption.filter.hidden: true
      uom                 : abap.unit(3);
      
      
      
      
      @EndUserText.label  : 'Item Rate'
      @UI.lineItem        : [{ position:220, label:'Item Rate' }]
       @Consumption.filter.hidden: true
      rate                : abap.dec(15,2);
      
      
      @EndUserText.label  : 'Is Reversed'
      @UI.lineItem        : [{ position:221, label:'Is Reversed' }]
       @Consumption.filter.hidden: true
      is_reversed         : abap.dec(15,2);
      //////      @EndUserText.label  : 'Item Weight'
      //////      @UI.lineItem        : [{ position:230, label:'Item Weight' }]
      //////      weight              : abap.dec(15,3);
      
      
      
      @EndUserText.label  : 'Item Taxable Value'
      @UI.lineItem        : [{ position:240, label:'Taxable Value' }]
       @Consumption.filter.hidden: true
      item_taxable_value  : abap.dec(15,2);
      
      @EndUserText.label  : 'GST Code'
      @UI.lineItem        : [{ position:250, label:'GST Code' }]
       @Consumption.filter.hidden: true
      gst_code            : abap.char(16);
      
//      
//      @EndUserText.label  : 'GST Type'
//      @UI.lineItem        : [{ position:260, label:'GST Type' }]
//       @Consumption.filter.hidden: true
//      gst_type            : abap.char(40);
//      
      
      @EndUserText.label  : 'IGST Rate'
      @UI.lineItem        : [{ position:270, label:'IGST Rate' }]
       @Consumption.filter.hidden: true
      igst_rate           : abap.dec(5,2);
      
      @EndUserText.label  : 'IGST Amount'
      @UI.lineItem        : [{ position:280, label:'IGST Amount' }]
       @Consumption.filter.hidden: true
      IGST_amt            : abap.dec(15,2);
      
      
      @EndUserText.label  : 'CGST Rate'
      @UI.lineItem        : [{ position:290, label:'CGST Rate' }]
       @Consumption.filter.hidden: true
      cgst_rate           : abap.dec(5,2);
      
      
      @EndUserText.label  : 'CGST Amount'
      @UI.lineItem        : [{ position:300, label:'CGST Amount' }]
       @Consumption.filter.hidden: true
      CGSt_amt            : abap.dec(15,2);
      
      
      @EndUserText.label  : 'SGST Rate'
      @UI.lineItem        : [{ position:310, label:'SGST Rate' }]
       @Consumption.filter.hidden: true
      sgst_rate           : abap.dec(5,2);
      
      
      @EndUserText.label  : 'SGST Amount'
      @UI.lineItem        : [{ position:320, label:'SGST Amount' }]
       @Consumption.filter.hidden: true
      SGST_amt            : abap.dec(15,2);
      
      
      @EndUserText.label  : 'Other Charges'
      @UI.lineItem        : [{ position:340, label:'Other Charges' }]
       @Consumption.filter.hidden: true
      other_charges       : abap.dec(15,2);
      
      
      
      @EndUserText.label  : 'Total Invoice Value'
      @UI.lineItem        : [{ position:350, label:'Total Invoice Value' }]
       @Consumption.filter.hidden: true
      Total_Inv_Value     : abap.dec(15,2);
      
      
      @EndUserText.label  : 'GL Code'
      @UI.lineItem        : [{ position:380, label:'GL Code' }]
      @Consumption.filter.hidden: true
      GL_Code             : abap.char(10);
      
      @EndUserText.label  : 'GL Desc'
      @UI.lineItem        : [{ position:390, label:'GL Desc' }]
      @Consumption.filter.hidden: true
      GL_Description      : abap.char(40);
      
      @EndUserText.label  : 'Reversed IGST'
       @UI.lineItem        : [{ position:321, label:'Reversed IGST' }]
       @Consumption.filter.hidden: true
      REVERSED_IGST    : abap.dec(13,2);
      
      @EndUserText.label  : 'Reversed CGST'
       @UI.lineItem        : [{ position:322, label:'Reversed CGST' }]
       @Consumption.filter.hidden: true
      REVERSED_CGST    : abap.dec(13,2);
      
      
       @EndUserText.label  : 'Reversed SGST'
       @UI.lineItem        : [{ position:323, label:'Reversed SGST' }]
       @Consumption.filter.hidden: true
      REVERSED_SGST    : abap.dec(13,2);
      
      
     }
