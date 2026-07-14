@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Scalar Function Case'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CDS_55_DNAVAS
  as select from ztypes_dnavas
{
  key id                                                        as Id,
      price_1                                                   as Price1,
      price_2                                                   as Price2,
      cuky                                                      as Cuky,
      quan_1                                                    as Quan1,
      quan_2                                                    as Quan2,
      unit                                                      as Unit,
      ZSF_03_AMOUNT_QTY_DNAVAS( p1 => price_1 , p2 => price_2 ) as TotalPrice
}
