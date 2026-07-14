CLASS zcl_execute_dnavas DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_execute_dnavas IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

*    MODIFY zempleado_dnavas FROM TABLE @( VALUE #( ( empleado = '1'  manager =  ''   nombre_empleado = 'Empleado 1' )
*                                                   ( empleado = '2'  manager =  '1'  nombre_empleado = 'Empleado 2' )
*                                                   ( empleado = '3'  manager =  '1'  nombre_empleado = 'Empleado 3' )
*                                                   ( empleado = '4'  manager =  ''   nombre_empleado = 'Empleado 4' )
*                                                   ( empleado = '5'  manager =  '2'  nombre_empleado = 'Empleado 5' )
*                                                   ( empleado = '6'  manager =  '4'  nombre_empleado = 'Empleado 6' )
*                                                   ( empleado = '7'  manager =  ''   nombre_empleado = 'Empleado 7' )
*                                                   ( empleado = '8'  manager =  '9'  nombre_empleado = 'Empleado 8' )
*                                                   ( empleado = '9'  manager =  '8'  nombre_empleado = 'Empleado 9' )
*                                                   ( empleado = '10' manager =  '1'  nombre_empleado = 'Empleado 10' ) ) ) .


    DELETE FROM zcountry_dnavas.
    MODIFY zcountry_dnavas  FROM ( SELECT Country                        AS land1,
                                          CountryThreeLetterISOCode      AS intca3,
                                          CountryThreeDigitISOCode       AS intcn3,
                                          CountryISOCode                 AS intca,
                                          IsEuropeanUnionMember          AS xegld
                                          FROM i_country ) .
    out->write( |Registros insertados:  { sy-dbcnt } | ).


    DELETE FROM zcountry_t_dn.
    MODIFY zcountry_t_dn  FROM ( SELECT   language               AS spras,
                                          Country                AS land1,
                                          CountryShortName       AS landx,
                                          NationalityName        AS natio,
                                         NationalityLongName     AS natio50,
                                         CountryName             AS landx50
                                          FROM I_CountryText ) .

    out->write( |Registros insertados:  { sy-dbcnt } | ).


    modify ztypes_dnavas from table @( VALUE #( ( id = '1'  price_1 = 10   price_2 = 10 cuky = 'USD'
                                                    QUAN_1 = 15 QUAN_2 = 20  UNIT = 'KG' )   ) ) .

  ENDMETHOD.
ENDCLASS.
