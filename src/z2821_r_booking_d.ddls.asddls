@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking View Entity for Draft'

define view entity Z2821_R_Booking_D
  as select from /dmo/a_booking_d
  association        to parent Z2821_R_Travel_D     as _Travel        on  $projection.TravelUUID = _Travel.TravelUuid
  composition [0..*] of Z2821_R_BookingSupplement_D as _BookingSupplement

  association [1..1] to /DMO/I_Customer             as _Customer      on  $projection.CustomerId = _Customer.CustomerID
  association [1..1] to /DMO/I_Carrier              as _Carrier       on  $projection.AirlineID = _Carrier.AirlineID
  association [1..1] to /DMO/I_Connection           as _Connection    on  $projection.AirlineID    = _Connection.AirlineID
                                                                      and $projection.ConnectionId = _Connection.ConnectionID
  association [1..1] to /DMO/I_Booking_Status_VH    as _BookingStatus on  $projection.BookingStatus = _BookingStatus.BookingStatus

{
  key booking_uuid          as BookingUUID,
      parent_uuid           as TravelUUID,
      booking_id            as BookingId,
      booking_date          as BookingDate,
      customer_id           as CustomerId,
      carrier_id            as AirlineID,
      connection_id         as ConnectionId,
      flight_date           as FlightDate,
      flight_price          as FlightPrice,
      currency_code         as CurrencyCode,
      booking_status        as BookingStatus,

      //local ETag field --> OData ETag
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,

      //Associations
      _Travel,
      _BookingSupplement,

      _Customer,
      _Carrier,
      _Connection,
      _BookingStatus
}
