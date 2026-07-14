@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Searchable Country Text'
@Metadata.ignorePropagatedAnnotations: true

@Search.searchable: true

@ObjectModel.dataCategory: #TEXT
@ObjectModel.representativeKey: 'Land1'
@ObjectModel.supportedCapabilities: [ #SQL_DATA_SOURCE,
                                      #CDS_MODELING_ASSOCIATION_TARGET,
                                      #CDS_MODELING_DATA_SOURCE,
                                      #LANGUAGE_DEPENDENT_TEXT 
                                     ]
define view entity ZI_CDS_47_DNAVAS
  as select from zcountry_t_dn as CountryText
  association [0..*] to zcountry_dnavas as _Country on _Country.land1 = $projection.Land1
{
  @Semantics.language: true  
  @ObjectModel.foreignKey.association: '_Country'
  key spras   as Spras,
  
  @Search.fuzzinessThreshold: 0.8
  key land1   as Land1,
      landx   as Landx,
      natio   as Natio,
      
      @Semantics.text: true
      @Search.ranking: #HIGH
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      landx50 as Landx50,
      
      natio50 as Natio50,
      _Country
}
