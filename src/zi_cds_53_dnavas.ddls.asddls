@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Scalar Function'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CDS_53_DNAVAS
  as select from /dmo/carrier
{
  key carrier_id                                    as CarrierId,
      name                                          as Name,
      currency_code                                 as CurrencyCode,
      ZSF_01_VAT_DNAVAS( pAirlineID => carrier_id ) as VAT
}
