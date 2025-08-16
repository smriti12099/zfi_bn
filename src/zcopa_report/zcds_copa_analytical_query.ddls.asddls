@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Analytical Query for COPA'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZCDS_COPA_ANALYTICAL_QUERY as select from zsales_reg_tb as a
    left outer join I_OperationalAcctgDocItem as b on a.billingdocument = b.BillingDocument
{
    a.distributionchannel,
    a.billingdocument,
    a.invoiceamount,
    a.taxamount,
    b.GLAccount,
    b.BaseUnit,
    @Semantics.quantity.unitOfMeasure: 'BaseUnit'
    a.salesinvoicequantity,
    b.FinancialAccountType,
    b.CompanyCodeCurrency,
    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
    b.AmountInCompanyCodeCurrency, 
    @Semantics.quantity.unitOfMeasure: 'BaseUnit'
    b.Quantity
}
//where b.FinancialAccountType = 'S'
