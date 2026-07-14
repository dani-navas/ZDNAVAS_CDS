CLASS zcl_inv_generated_dnavas DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_inv_generated_dnavas IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

    DELETE FROM zusers_dnavas.
    MODIFY zusers_dnavas FROM TABLE @( VALUE #( (  user_id = cl_abap_context_info=>get_user_technical_name( )
                                                   plant = '100'
                                                   invoice_id = '1'
                                                   first_name = 'FirstName1'
                                                   last_name = 'LastName1' )

                                                 ( user_id = cl_abap_context_info=>get_user_technical_name( )
                                                   invoice_id = '2'
                                                   first_name = 'FirstName1'
                                                   last_name = 'LastName1' )

                                                 ( user_id = 'CB9980000003'
                                                   plant = '300'
                                                   invoice_id = '3'
                                                   first_name = 'FirstName3'
                                                   last_name = 'LastName3' )

                                                 ( user_id = 'CB9980000004'
                                                   plant = '400'
                                                   invoice_id = '4'
                                                   first_name = 'FirstName4'
                                                   last_name = 'LastName4' )

                                                 ( user_id = 'CB9980000005'
                                                   plant = '500'
                                                   invoice_id = '5'
                                                   first_name = 'FirstName5'
                                                   last_name = 'LastName5' ) ) ).


    DELETE FROM zinvoices_dnavas.
    MODIFY zinvoices_dnavas FROM TABLE @( VALUE #( (  invoice_id = '1'
                                                     plant = '100'
                                                   created_by  = cl_abap_context_info=>get_user_technical_name( )
                                                   customer = 'Coca-Cola'
                                                   amount  = '1000.00'
                                                   currency_key   = 'USD'
                                                   status = zen_01_dnavas-contabilizada )

                                                 (  invoice_id = '2'
                                                      plant = '200'
                                                   created_by  = cl_abap_context_info=>get_user_technical_name( )
                                                   customer = 'Pepsi'
                                                   amount  = '3000.00'
                                                   currency_key   = 'EUR'
                                                    status = zen_01_dnavas-contabilizada )

                                                (  invoice_id = '3'
                                                 plant = '300'
                                                   created_by  = 'CB9980000003'
                                                   customer = 'Puleva'
                                                   amount  = '5000.00'
                                                   currency_key   = 'EUR'
                                                     status = zen_01_dnavas-facturada  )


                                                 (  invoice_id = '4'
                                                  plant = '400'
                                                   created_by  = 'CB9980000004'
                                                   customer = 'Pringles'
                                                   amount  = '2500.00'
                                                   currency_key   = 'USD'
                                                    status = zen_01_dnavas-inicial   )

                                                 (  invoice_id = '5'
                                                     plant = '500'
                                                   created_by  = 'CB9980000005'
                                                   customer = 'Lays'
                                                   amount  = '5000.00'
                                                   currency_key   = 'USD'
                                                    status = zen_01_dnavas-cancelada   ) ) ) .
  ENDMETHOD.

ENDCLASS.
