@EndUserText.label: 'Table Function'
@ClientHandling.type: #CLIENT_INDEPENDENT
@ClientHandling.clientSafe: true
define table function ZI_TF_01_DNAVAS
  with parameters 
//  @Environment.systemField: #CLIENT
  pCountryCode : land1
returns
{ 
    
  key travelid      : /dmo/travel_id;
  key bookingid     : /dmo/booking_id;
  key customerid    : /dmo/customer_id;
      first_name    : /dmo/first_name;
      last_name     : /dmo/last_name;
      booking_date  : /dmo/booking_date; 
      carrier_id    : /dmo/carrier_id;
      connection_id : /dmo/connection_id;
      flight_date   : /dmo/flight_date;
      @Semantics.amount.currencyCode : 'currency_code'
      flight_price  : /dmo/flight_price;
      currency_code : /dmo/currency_code;
 
} 
implemented by method zcl_amdp_tf_dnavas=>get_cust_bookings;