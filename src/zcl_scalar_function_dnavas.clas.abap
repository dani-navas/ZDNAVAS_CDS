CLASS zcl_scalar_function_dnavas DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .
  PUBLIC SECTION.
    INTERFACES if_amdp_marker_hdb.

    CLASS-METHODS get_vat_airplane  FOR SCALAR FUNCTION zsf_01_vat_dnavas.
    CLASS-METHODS get_booking_price FOR SCALAR FUNCTION zsf_02_book_price_dnavas.
    CLASS-METHODS get_types         FOR SCALAR FUNCTION zsf_03_amount_qty_dnavas.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_scalar_function_dnavas IMPLEMENTATION.
  METHOD get_vat_airplane BY DATABASE FUNCTION FOR HDB LANGUAGE SQLSCRIPT
                          OPTIONS READ-ONLY.

    IF  pAirlineID = 'AA' THEN
      result = 21.00;
    else
      result = 24.00;
    end if;

  endmethod.

  METHOD get_booking_price BY DATABASE FUNCTION FOR HDB LANGUAGE SQLSCRIPT
                          OPTIONS READ-ONLY.

    if pCountryCode = 'US' THEN
        RESULT = pBookingPrice * 0.9;
    ELSE
        result = pBookingPrice;
    END if;

  ENDMETHOD.

  METHOD get_types  BY DATABASE FUNCTION FOR HDB LANGUAGE SQLSCRIPT
                          OPTIONS READ-ONLY.

    result = p1 + p2;
  ENDMETHOD.

ENDCLASS.
