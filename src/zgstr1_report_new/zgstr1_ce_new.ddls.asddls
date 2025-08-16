@EndUserText.label: 'Custom Entity for GSTR1 Report'
@Search.searchable: false
@ObjectModel.query.implementedBy: 'ABAP:ZCL_GSTR1_REPORT_NEW'
@UI.headerInfo: {typeName: 'GSTR1 Report', typeNamePlural: 'GSTR1 Report'}
define custom entity ZGSTR1_CE_NEW
{
      //      @EndUserText.label  : 'Company Code'
      //      @Search.defaultSearchElement: true
      //      @UI.selectionField  : [{ position:10 }]
      //      @UI.lineItem        : [{ position:10, label:'Company Code' }]
      //      @Consumption.filter : { mandatory: true }
      //      @Consumption.valueHelpDefinition: [{ entity: { element: 'CompanyCode', name: 'ZI_CompanyCodeVH'} }]
      //  key companycode         : abap.char(4);
      @EndUserText.label  : 'Billing Document'
      @UI.selectionField  : [{ position:50 }]
      @UI.lineItem        : [{ position:20, label:'Billing Document' }]
      @Consumption.valueHelpDefinition: [{ entity : { name  : 'i_billingdocument', element : 'BillingDocument'} }]
  key invoice             : abap.char(10);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Line Item No'
      @UI.lineItem        : [{ position:30, label:'Line Item No' }]
  key lineitemno          : abap.char(6);
      //      @EndUserText.label  : 'Fiscal Year'
      //      @UI.selectionField  : [{ position:30 }]
      //      @UI.lineItem    : [{ position:40, label:'Fiscal Year' }]
      //  key fiscalyearvalue : abap.numc(4);
      //      @EndUserText.label  : 'Seller GSTIN'
      //      @UI.lineItem        : [{ position:50, label:'Seller GSTIN' }]
      //      sellergstin         : abap.char(16);
      //      @EndUserText.label  : 'State'
      //      @UI.lineItem        : [{ position:60, label:'State' }]
      //      state               : abap.char(2);
      //      @EndUserText.label  : 'Location'
      //      @UI.lineItem        : [{ position:70, label:'Location' }]
      //      location            : abap.char(40);
      @Consumption.valueHelpDefinition: [{ entity : { name : 'i_billingdocument', element : 'BillingDocumentType'} }]
      @UI.selectionField  : [{ position:30 }]
      @EndUserText.label  : 'Transaction Type'
      @UI.lineItem        : [{ position:80, label:'Transaction Type' }]
      trans_type          : abap.char(4);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Transaction Type Desc'
      @UI.lineItem        : [{ position:90, label:'Transaction Type Desc' }]
      trans_type_desc     : abap.char(60);
      @UI.selectionField  : [{ position:40 }]
      @EndUserText.label  : 'Invoice Date'
      @UI.lineItem        : [{ position:100, label:'Invoice Date' }]
      invoice_date        : datn;
      @UI.selectionField  : [{ position:15 }]
      @EndUserText.label  : 'Customer Code'
      @UI.lineItem        : [{ position:110, label:'Customer Name' }]
      @Consumption.valueHelpDefinition: [{ entity: { element: 'Customer', name: 'I_Customer_VH'} }]
      bp_code             : abap.char(10);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Customer Name'
      @UI.lineItem        : [{ position:120, label:'BP Billing Name' }]
      bp_billing_name     : abap.char(40);
      @EndUserText.label  : 'Bill to GSTIN'
      @UI.lineItem        : [{ position:130, label:'Bill to GSTIN' }]
      bp_billto_gstin     : abap.char(15);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Ship to GSTIN'
      @UI.lineItem        : [{ position:140, label:'Ship to GSTIN' }]
      bp_shipto_gstin     : abap.char(15);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Material Group Code'
      @UI.lineItem        : [{ position:150, label:'Material Group Code' }]
      item_group_code     : abap.char(9);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Material Group Desc'
      @UI.lineItem        : [{ position:160, label:'Material Group Desc' }]
      item_group          : abap.char(20);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Material Code'
      @UI.lineItem        : [{ position:170, label:'Material Code' }]
      materialno          : abap.char(40);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Material Desc'
      @UI.lineItem        : [{ position:180, label:'Material Desc' }]
      materialdescription : abap.char(40);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'HSN Code'
      @UI.lineItem        : [{ position:190, label:'HSN Code' }]
      hsn_code            : abap.char(8);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Item Quantity'
      @UI.lineItem        : [{ position:200, label:'Item Quantity' }]
      item_qty            : abap.dec(15,3);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Item UOM'
      @UI.lineItem        : [{ position:210, label:'Item UOM' }]
      uom                 : abap.unit(3);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Item Rate'
      @UI.lineItem        : [{ position:220, label:'Item Rate' }]
      rate                : abap.dec(15,2);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Item Weight'
      @UI.lineItem        : [{ position:230, label:'Item Weight' }]
      weight              : abap.dec(15,3);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Taxable Value'
      @UI.lineItem        : [{ position:240, label:'Taxable Value' }]
      taxable_value       : abap.dec(15,2);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'GST Code'
      @UI.lineItem        : [{ position:250, label:'GST Code' }]
      gst_code            : abap.char(16);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'GST Type'
      @UI.lineItem        : [{ position:260, label:'GST Type' }]
      gst_type            : abap.char(40);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'IGST Rate'
      @UI.lineItem        : [{ position:270, label:'IGST Rate' }]
      igst_rate           : abap.dec(5,2);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'IGST Amount'
      @UI.lineItem        : [{ position:280, label:'IGST Amount' }]
      IGST_amt            : abap.dec(15,2);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'CGST Rate'
      @UI.lineItem        : [{ position:290, label:'CGST Rate' }]
      cgst_rate           : abap.dec(5,2);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'CGST Amount'
      @UI.lineItem        : [{ position:300, label:'CGST Amount' }]
      CGSt_amt            : abap.dec(15,2);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'SGST Rate'
      @UI.lineItem        : [{ position:310, label:'SGST Rate' }]
      sgst_rate           : abap.dec(5,2);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'SGST Amount'
      @UI.lineItem        : [{ position:320, label:'SGST Amount' }]
      SGST_amt            : abap.dec(15,2);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'TCS Rate'
      @UI.lineItem        : [{ position:330, label:'TCS Rate' }]
      tcs_rate            : abap.dec(5,2);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'TCS Amount'
      @UI.lineItem        : [{ position:340, label:'TCS Amount' }]
      TCS_amt             : abap.dec(15,2);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Total Invoice Value'
      @UI.lineItem        : [{ position:350, label:'Total Invoice Value' }]
      Total_Inv_Value     : abap.dec(15,2);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'GL Code'
      @UI.lineItem        : [{ position:380, label:'GL Code' }]
      GL_Code             : abap.char(10);
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'GL Desc'
      @UI.lineItem        : [{ position:390, label:'GL Desc' }]
      GL_Description      : abap.char(50);
      
//      @EndUserText.label  : 'Sales Invoice Document Type Des.'
//      @UI.lineItem        : [{ position:400, label:'Sales Invoice Document Type Des.' }]
//      invoicedocumenttypedes   : abap.char(60);
      
      @UI.selectionField  : [{ position:10 }]
      @EndUserText.label  : 'Sales Organization'
      @UI.lineItem        : [{ position:410, label:'Sales Organization' }]
      @Consumption.valueHelpDefinition: [{ entity : { name : 'i_salesorganizationtext', element : 'SalesOrganization'} }]
      salesorganization             : abap.char(4);
      
      
      @UI.selectionField  : [{ position:22 }]
//      @Consumption.valueHelpDefinition: [{ entity : { name  : 'zsales_reg_tb', element : 'BusinessPlace'} }]
      @EndUserText.label  : 'Business Place'
      @UI.lineItem        : [{ position:150, label:'Business Place' }]
      place_of_supply     : abap.char(4);
      
      
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Place of supply'
      @UI.lineItem        : [{ position:420, label:'Place of supply' }]
      businessplace                 : abap.char(20);
      
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Sold To Customer Gstin No'
      @UI.lineItem        : [{ position:430, label:'Sold To Customer Gstin No' }]
      soldtocustomergstinno         : abap.char(15);
      
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Reference Invoice No'
      @UI.lineItem        : [{ position:440, label:'Reference Invoice No' }]
      referenceinvoiceno            : abap.char(16);
      
      @Consumption.filter.hidden: true
      @EndUserText.label  : 'Reference Invoice Date'
      @UI.lineItem        : [{ position:450, label:'Reference Invoice Date' }]
      refinvoicedate                : abap.dats;
      
      

}
