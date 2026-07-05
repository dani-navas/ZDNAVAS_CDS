CLASS zcl_access_privileged_dnavas DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_access_privileged_dnavas IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

    SELECT * FROM zi_cds_39_dnavas WITH PRIVILEGED ACCESS
    INTO TABLE @DATA(lt_result)
    UP TO 20 ROWS.
    IF sy-subrc = 0.
      out->write( lt_result ).
    ELSE.
      out->write( 'Sin resultados ').
    ENDIF.
  ENDMETHOD.

ENDCLASS.
