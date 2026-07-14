@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Ayuda de Búsqueda'
@Metadata.ignorePropagatedAnnotations: true


@ObjectModel.dataCategory: #VALUE_HELP
@Search.searchable: true
define view entity ZI_CDS_49_DNAVAS
  as select from ZI_CDS_48_DNAVAS
{

      @Semantics.text: true
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      @Search.ranking: #HIGH
  key Land1,

      @UI.hidden: true
      _CountryText[1: spras = $session.system_language  ].landx50 as CountryText,
      //     Intca3,

      @Search.defaultSearchElement: true
      @Search.ranking: #LOW
      @Search.fuzzinessThreshold: 0.8
      @Semantics.text: true
      Intcn3                                                      as ISO,
      ''                                                          as CityElement,
      //      Intca,
      //      Xegld,
      /* Associations */
      _CountryText
}
