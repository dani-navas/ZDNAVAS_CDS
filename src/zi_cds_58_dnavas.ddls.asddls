@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Enum'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CDS_58_DNAVAS
  as select from zinvoices_dnavas
{
  key plant        as Plant,
  key invoice_id   as InvoiceId,
      created_by   as CreatedBy,
      customer     as Customer,
      @Semantics.amount.currencyCode: 'CurrencyKey'
      amount       as Amount,
      currency_key as CurrencyKey,
      status       as Status
}  
 where status = cast( zen_01_dnavas.#contabilizada as abap.char(1) ) ;
