@AccessControl.authorizationCheck: #NOT_ALLOWED
@EndUserText.label: 'CDS VIEW FOR AP INVOICE'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
     
}


define view entity ZDATA_AP_INVOICE as  select  
from  I_OperationalAcctgDocItem as a
inner join  I_GLAccountTextRawData as B on  a.GLAccount = B.GLAccount
 {
     @Search.defaultSearchElement: true
      @UI.selectionField   : [{ position:1 }]
      @UI.lineItem   : [{ position:1, label:'Accounting Document' }]
  key a.AccountingDocument,
      @Search.defaultSearchElement: true
      @UI.selectionField   : [{ position:2 }]
      @UI.lineItem   : [{ position:2, label:'Company Code' }]
  key a.CompanyCode,
 
      @Search.defaultSearchElement: true
      @UI.selectionField   : [{ position:3 }]
      @UI.lineItem   : [{ position:3, label:'Fiscal Year' }]
  key a.FiscalYear,
  
      @Search.defaultSearchElement: true
      @UI.selectionField   : [{ position:4 }]
      @UI.lineItem   : [{ position:4, label:'Accounting Document Item' }]
      @UI.hidden: true
  key a.AccountingDocumentItem,
 
      @Search.defaultSearchElement: true
      @UI.selectionField   : [{ position:5}]
      @UI.lineItem   : [{ position:5, label:'Accounting DocumentType' }]
   key a.AccountingDocumentType,
 
      @UI.lineItem   : [{ position:6, label:'Document Item Text' }]
      a.DocumentItemText,
 
      @Search.defaultSearchElement: true
      @UI.selectionField   : [{ position:7}]
      @UI.lineItem   : [{ position:7, label:' Document Date' }]
      a.DocumentDate,
      @UI.lineItem   : [{ position:8, label:'Clearing Date' }]
      a.ClearingDate
      
    }
     where 
          a.FinancialAccountType = 'K' 
          
        
  
  
