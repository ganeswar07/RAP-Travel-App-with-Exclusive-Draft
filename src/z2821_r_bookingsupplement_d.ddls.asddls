@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BookSuppl View Entity fro Draft'

define view entity Z2821_R_BookingSupplement_D
  as select from /dmo/a_bksuppl_d
  association        to parent Z2821_R_Booking_D as _Booking        on $projection.BookingUUID = _Booking.BookingUUID
  association [1..1] to Z2821_R_Travel_D         as _Travel         on $projection.TravelUUID = _Travel.TravelUuid

  association [1..1] to /DMO/I_Supplement        as _Product        on $projection.SupplementId = _Product.SupplementID
  association [1..*] to /DMO/I_SupplementText    as _SupplementText on $projection.SupplementId = _SupplementText.SupplementID

{
  key booksuppl_uuid        as BookSupplUUID,
      root_uuid             as TravelUUID,
      parent_uuid           as BookingUUID,
      booking_supplement_id as BookingSupplementId,
      supplement_id         as SupplementId,
      price                 as BookSupplPrice,
      currency_code         as CurrencyCode,

      //local ETag field --> OData ETag
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,

      //Associations
      _Travel,
      _Booking,

      _Product,
      _SupplementText
}
