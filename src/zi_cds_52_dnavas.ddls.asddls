@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Ay. Búsqueda RAP PROJECCIÓN'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define root view entity ZI_CDS_52_DNAVAS
  provider contract transactional_query
  as projection on ZI_CDS_50_DNAVAS
{
  key CustomerId,
      FirstName,
      LastName,
      Title,
      Street,
      PostalCode,
      City,


      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      @Consumption.valueHelpDefinition: [{entity: { name: 'ZI_CDS_49_DNAVAS' ,
                                                    element: 'CountryText' }  }]
      CountryCode as CountryCode1,

      //      @Semantics.text: true
      //      @ObjectModel.text.element: [ 'CountryText1' ]
      //      _Country._CountryText. as CountryText1,


      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      @Consumption.valueHelpDefinition: [{entity: { name: 'ZI_CDS_49_DNAVAS' ,
                                                    element:  'CountryText' },
                                            useForValidation: true,
                                            additionalBinding: [{  localElement: 'City',
                                                                   element: 'CityElement' }] }]
      CountryCode as CountryCode2,
      //      @ObjectModel.text.element: [ 'CountryText' ]
      //      _Country._CountryText.landx50 as CountryText2 : localized,
      /* Associations */
      _Country
}
