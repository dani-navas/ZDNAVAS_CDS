CLASS zcl_virtual_element_dnavas DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .
  PUBLIC SECTION.
    INTERFACES if_sadl_exit_calc_element_read.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_virtual_element_dnavas IMPLEMENTATION.
  METHOD if_sadl_exit_calc_element_read~get_calculation_info.

    CASE iv_entity.
      WHEN 'ZI_CDS_57_DNAVAS'.
        LOOP AT it_requested_calc_elements INTO DATA(LS_requested_calc_elements).
          IF  ls_requested_calc_elements =  'DISCOUNT' .
            APPEND   'FLIGHTPRICE' TO et_requested_orig_elements .
          ENDIF.
        ENDLOOP.
    ENDCASE.

  ENDMETHOD.
  METHOD if_sadl_exit_calc_element_read~calculate.

    DATA it_original  TYPE STANDARD TABLE OF zi_cds_57_dnavas WITH DEFAULT KEY.

    it_original = CORRESPONDING #( it_original_data ).

    LOOP AT it_original ASSIGNING FIELD-SYMBOL(<fs_original>).
      <fs_original>-Discount = <fs_original>-FlightPrice * '0.10'.
    ENDLOOP.

    ct_calculated_data = CORRESPONDING #( it_original ).

  ENDMETHOD.
ENDCLASS.
