@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Consuming Table Function'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CDS_46_DNAVAS
with parameters pCCode : land1
  as select from /dmo/travel as Travel
//  association [0..*] to ZI_TF_01_DNAVAS as _BookingCutomer on _BookingCutomer.travelid = $projection.TravelId
// inner join ZI_TF_01_DNAVAS(pCountryCode: $parameters.pCCode) as BookingCutomer on BookingCutomer.travelid = Travel.travel_id
{
  key Travel.travel_id     as TravelId,
      Travel.agency_id     as AgencyId,
      Travel.customer_id   as CustomerId,
      Travel.begin_date    as BeginDate,
      Travel.end_date      as EndDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      Travel.booking_fee   as BookingFee,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      Travel.total_price   as TotalPrice,
      Travel.currency_code as CurrencyCode,
      Travel.description   as Description,
      Travel.status        as Status,
      Travel.createdby     as Createdby,
      Travel.createdat     as Createdat,
      Travel.lastchangedby as Lastchangedby,
      Travel.lastchangedat as Lastchangedat 
//      _BookingCutomer( pCountryCode: $parameters.pCCode ).last_name as LastName
}
