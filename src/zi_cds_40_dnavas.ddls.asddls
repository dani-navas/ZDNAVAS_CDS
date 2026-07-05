@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_ALLOWED
@AccessControl.auditing.type: #CUSTOM
@AccessControl.auditing.specification: 'DNAVAS'
@EndUserText.label: 'CDS Auditing Access Control'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CDS_40_DNAVAS
  as select from zusers_dnavas
{
  key plant      as Plant,
  key user_id    as UserId,
  key invoice_id as InvoiceId,
      first_name as FirstName,
      last_name  as LastName
}
