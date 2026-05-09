@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BookingSuppl Proj View for Draft'

@Metadata.allowExtensions: true
@Search.searchable: true

define view entity Z2821_C_BookingSupplement_A_D as projection on Z2821_R_BookingSupplement_D
{
   key BookSupplUUID,

      TravelUUID,

      BookingUUID,

      @Search.defaultSearchElement: true
      BookingSupplementId,

      @ObjectModel.text.element: ['SupplementDescription']
      @Consumption.valueHelpDefinition: [ {entity: {name: '/DMO/I_Supplement', element: 'SupplementID' } ,
                     additionalBinding: [ { localElement: 'BookSupplPrice',  element: 'Price', usage: #RESULT },
                                          { localElement: 'CurrencyCode', element: 'CurrencyCode', usage: #RESULT }] }]
      SupplementId,
      _SupplementText.Description as SupplementDescription : localized,

      BookSupplPrice,

      @Consumption.valueHelpDefinition: [{entity: {name: 'I_Currency', element: 'Currency' }}]
      CurrencyCode,
    
    
    
    
    LocalLastChangedAt,
    /* Associations */
    _Booking : redirected to parent Z2821_C_Booking_A_D,
    _Product,
    _SupplementText,
    _Travel : redirected to Z2821_C_Travel_A_D
}
