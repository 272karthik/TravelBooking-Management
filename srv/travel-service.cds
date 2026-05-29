using travelapp from '../db/schema';

service TravelService {

  @odata.draft.enabled
  entity Agencies      as projection on travelapp.Agency;
  
  @odata.draft.enabled
  entity Customers     as projection on travelapp.Customer;
  
  @odata.draft.enabled
  entity Carriers      as projection on travelapp.Carrier;

  @odata.draft.enabled
  entity Connections   as projection on travelapp.Connection;
  
  @odata.draft.enabled
  entity Flights       as projection on travelapp.Flight;
  
  @odata.draft.enabled
  entity CurrencyCodes as projection on travelapp.CurrencyCode;

  @odata.draft.enabled
  entity Travels as projection on travelapp.Travel {
      ID,
      *,

      agency.name         as AgencyName,
      customer.first_name as CustomerFirstName,
      customer.last_name  as CustomerLastName
  };

  entity Bookings as projection on travelapp.Booking;
}