namespace travelapp;

using {
    cuid,
    managed
} from '@sap/cds/common';

entity Agency : managed {
    key agency_id     : String(6);
        name          : String(80);
        street        : String(60);
        postal_code   : String(10);
        city          : String(40);
        country_code  : String(3);
        phone_number  : String(30);
        email_address : String(256);
        web_address   : String(256);

        @Core.MediaType                  : mime_type
        @Core.ContentDisposition.Filename: filename
        attachment    : LargeBinary;
        mime_type     : String(128);
        filename      : String(256);


}

entity Customer : managed {
    key customer_id   : String(6);
        first_name    : String(40);
        last_name     : String(40);
        title         : String(10);
        street        : String(60);
        postal_code   : String(10);
        city          : String(40);
        country_code  : String(3);
        phone_number  : String(30);
        email_address : String(256);

}

entity Carrier : managed {
    key carrier_id    : String(3);
        name          : String(60);
        currency_code : String(5);
}

entity Connection {
    key carrier_id      : String(3);
    key connection_id   : String(4);

        airport_from_id : String(3);
        airport_to_id   : String(3);

        departure_time  : Time;
        arrival_time    : Time;

        @Semantics.quantity.unitOfMeasure: 'distance_unit'
        distance        : Decimal(10, 4);

        distance_unit   : String(3);

        carrier         : Association to Carrier
                              on carrier.carrier_id = carrier_id;
}

entity Flight {
    key carrier_id     : String(3);
    key connection_id  : String(4);
    key flight_date    : Date;

        @Semantics.amount.currencyCode: 'currency_code'
        price          : Decimal(16, 3);

        currency_code  : String(3);

        plane_type_id  : String(10);
        seats_max      : Integer;
        seats_occupied : Integer;

        connection     : Association to Connection
                             on  connection.carrier_id    = carrier_id
                             and connection.connection_id = connection_id;
}

entity CurrencyCode {
    key waers    : String(5);
        isocd    : String(3);
        altwr    : String(3);
        gdatu    : Date;
        xprimary : Boolean;
}

entity Travel : cuid, managed {

    travel_id      : Integer;

    agency_id      : String(6);
    customer_id    : String(6);

    begin_date     : Date;
    end_date       : Date;

    @Semantics.amount.currencyCode: 'currency_code'
    booking_fee    : Decimal(16, 3);

    @Semantics.amount.currencyCode: 'currency_code'
    total_price    : Decimal(16, 3);

    currency_code  : String(3);

    description    : String(1024);

    overall_status : String(1);


    agency         : Association to Agency
                         on agency.agency_id = agency_id;

    customer       : Association to Customer
                         on customer.customer_id = customer_id;

    bookings       : Composition of many Booking
                         on bookings.travel = $self;
}

entity Booking : cuid, managed {

    travel        : Association to Travel;

    booking_id    : Integer;
    booking_date  : Date;

    customer_id   : String(6);

    carrier_id    : String(3);
    connection_id : String(4);
    flight_date   : Date;

    @Semantics.amount.currencyCode: 'currency_code'
    flight_price  : Decimal(16, 3);

    currency_code : String(3);


    customer      : Association to Customer
                        on customer.customer_id = customer_id;

    carrier       : Association to Carrier
                        on carrier.carrier_id = carrier_id;
}
