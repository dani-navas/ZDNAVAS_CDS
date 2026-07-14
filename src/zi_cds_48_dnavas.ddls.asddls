@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS  Country Code'
@Metadata.ignorePropagatedAnnotations: true

@Search.searchable: true
@ObjectModel.dataCategory: #TEXT
@ObjectModel.representativeKey: 'Land1'
@ObjectModel.supportedCapabilities: [ #SQL_DATA_SOURCE,
                                      #CDS_MODELING_ASSOCIATION_TARGET,
                                      #CDS_MODELING_DATA_SOURCE,
                                      #LANGUAGE_DEPENDENT_TEXT
                                     ]

define view entity ZI_CDS_48_DNAVAS
  as select from zcountry_dnavas as Country
  association [0..*]  to zcountry_t_dn as _CountryText on _CountryText.land1 = $projection.Land1
{
      @ObjectModel.foreignKey.association: '_CountryText'
      @Search.defaultSearchElement: true
  key land1  as Land1,
      intca3 as Intca3,
      intcn3 as Intcn3,
      intca  as Intca,
      xegld  as Xegld,
      _CountryText
}
