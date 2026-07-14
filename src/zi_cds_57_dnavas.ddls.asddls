@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Projeccion Virtual Element'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_CDS_57_DNAVAS
  provider contract transactional_query
  as projection on ZI_CDS_56_DNAVAS
{
  key     TravelId,
  key     BookingId,
          BookingDate,
          CustomerId,
          CarrierId,
          ConnectionId,
          FlightDate,
          @Semantics.amount.currencyCode: 'CurrencyCode'
          FlightPrice,
          @Semantics.amount.currencyCode: 'CurrencyCode'
          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_VIRTUAL_ELEMENT_DNAVAS'
  virtual Discount : abap.curr( 16, 2 ),
          CurrencyCode
}
