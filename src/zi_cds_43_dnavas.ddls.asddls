@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'CDS  Expresiones de Host'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CDS_43_DNAVAS
with parameters
  pplant : abap.char(4) 
 as select from zinvoices_dnavas
 
{
  key plant        as Plant,
  key invoice_id   as InvoiceId,
      created_by   as CreatedBy,
      customer     as Customer,
      @Semantics.amount.currencyCode: 'CurrencyKey'
      amount       as Amount,
      currency_key as CurrencyKey
}
