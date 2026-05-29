using TravelService from './travel-service';

annotate TravelService.Travels with @(
    UI.HeaderInfo : {
        TypeName       : 'Travel',
        TypeNamePlural : 'Travels',
        Title : {
            Value : travel_id,
            Label : 'Travel ID'
        },
        Description : {
            Value : description,
            Label : 'Description'
        }
    },

    Search.Searchable : true,

    UI.SelectionFields : [
        travel_id,
        agency_id,
        customer_id,
        overall_status
    ],

    UI.LineItem : [

        {
            $Type : 'UI.DataField',
            Value : travel_id,
            Label : 'Travel ID'
        },

        {
            $Type : 'UI.DataField',
            Value : AgencyName,
            Label : 'Agency'
        },

        {
            $Type : 'UI.DataField',
            Value : CustomerFirstName,
            Label : 'Customer'
        },

        {
            $Type : 'UI.DataField',
            Value : begin_date,
            Label : 'Begin Date'
        },

        {
            $Type : 'UI.DataField',
            Value : end_date,
            Label : 'End Date'
        },

        {
            $Type : 'UI.DataField',
            Value : total_price,
            Label : 'Total Price'
        },

        {
            $Type : 'UI.DataField',
            Value : overall_status,
            Label : 'Status'
        }
    ],

    UI.HeaderFacets : [

        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'Travel Information',
            Target : '@UI.FieldGroup#HeaderInfo'
        },

        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'Price Details',
            Target : '@UI.FieldGroup#PriceInfo'
        }
    ],

    UI.Facets : [

        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'General Information',
            Target : '@UI.FieldGroup#General'
        },

        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'Dates',
            Target : '@UI.FieldGroup#Dates'
        },

        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'Pricing',
            Target : '@UI.FieldGroup#PriceInfo'
        },

        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'Bookings',
            Target : 'bookings/@UI.LineItem'
        }
    ],

    UI.Identification : [

        {
            Value : travel_id,
            Label : 'Travel ID'
        },

        {
            Value : description,
            Label : 'Description'
        }
    ],

    UI.FieldGroup #HeaderInfo : {
        Data : [

            {
                Value : travel_id,
                Label : 'Travel ID'
            },

            {
                Value : overall_status,
                Label : 'Status'
            }
        ]
    },

    UI.FieldGroup #General : {
        Data : [

            {
                Value : agency_id,
                Label : 'Agency'
            },

            {
                Value : customer_id,
                Label : 'Customer'
            },

            {
                Value : description,
                Label : 'Description'
            },

            {
                Value : overall_status,
                Label : 'Overall Status'
            }
        ]
    },

    UI.FieldGroup #Dates : {
        Data : [

            {
                Value : begin_date,
                Label : 'Begin Date'
            },

            {
                Value : end_date,
                Label : 'End Date'
            }
        ]
    },

    UI.FieldGroup #PriceInfo : {
        Data : [

            {
                Value : booking_fee,
                Label : 'Booking Fee'
            },

            {
                Value : total_price,
                Label : 'Total Price'
            },

            {
                Value : currency_code,
                Label : 'Currency'
            }
        ]
    }
);

annotate TravelService.Travels with {

    agency_id @(
        Common.Text : AgencyName,
        Common.ValueList : {
            Label          : 'Agency',
            CollectionPath : 'Agencies',
            Parameters : [
                {
                    $Type             : 'Common.ValueListParameterInOut',
                    LocalDataProperty : agency_id,
                    ValueListProperty : 'agency_id'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'name'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'city'
                }
            ]
        }
    );

    customer_id @(
        Common.Text : CustomerFirstName,
        Common.ValueList : {
            Label          : 'Customer',
            CollectionPath : 'Customers',
            Parameters : [
                {
                    $Type             : 'Common.ValueListParameterInOut',
                    LocalDataProperty : customer_id,
                    ValueListProperty : 'customer_id'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'first_name'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'last_name'
                }
            ]
        }
    );

    currency_code @(
        Common.ValueList : {
            Label          : 'Currency',
            CollectionPath : 'CurrencyCodes',
            Parameters : [
                {
                    $Type             : 'Common.ValueListParameterInOut',
                    LocalDataProperty : currency_code,
                    ValueListProperty : 'waers'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'isocd'
                }
            ]
        }
    );

};

annotate TravelService.Bookings with @(

    UI.HeaderInfo : {
        TypeName       : 'Booking',
        TypeNamePlural : 'Bookings',

        Title : {
            Value : booking_id,
            Label : 'Booking ID'
        },

        Description : {
            Value : carrier_id,
            Label : 'Carrier ID'
        }
    },

    Search.Searchable : true,

    UI.SelectionFields : [
        booking_id,
        customer_id,
        carrier_id,
        connection_id,
        booking_date
    ],

    UI.LineItem : [

        {
            $Type : 'UI.DataField',
            Value : booking_id,
            Label : 'Booking ID'
        },

        {
            $Type : 'UI.DataField',
            Value : booking_date,
            Label : 'Booking Date'
        },

        {
            $Type : 'UI.DataField',
            Value : customer_id,
            Label : 'Customer'
        },

        {
            $Type : 'UI.DataField',
            Value : carrier_id,
            Label : 'Carrier'
        },

        {
            $Type : 'UI.DataField',
            Value : connection_id,
            Label : 'Connection'
        },

        {
            $Type : 'UI.DataField',
            Value : flight_date,
            Label : 'Flight Date'
        },

        {
            $Type : 'UI.DataField',
            Value : flight_price,
            Label : 'Flight Price'
        },

        {
            $Type : 'UI.DataField',
            Value : currency_code,
            Label : 'Currency'
        }
    ],

    UI.Identification : [

        {
            Value : booking_id,
            Label : 'Booking ID'
        },

        {
            Value : booking_date,
            Label : 'Booking Date'
        },

        {
            Value : customer_id,
            Label : 'Customer'
        }
    ],

    UI.HeaderFacets : [

        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'Booking Information',
            Target : '@UI.FieldGroup#HeaderInfo'
        },

        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'Flight Information',
            Target : '@UI.FieldGroup#FlightInfo'
        }
    ],

    UI.Facets : [

        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'General Information',
            Target : '@UI.FieldGroup#General'
        },

        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'Flight Details',
            Target : '@UI.FieldGroup#FlightInfo'
        },

        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'Pricing Information',
            Target : '@UI.FieldGroup#PriceInfo'
        }
    ],

    UI.FieldGroup #HeaderInfo : {
        Data : [

            {
                Value : booking_id,
                Label : 'Booking ID'
            },

            {
                Value : booking_date,
                Label : 'Booking Date'
            }
        ]
    },

    UI.FieldGroup #General : {
        Data : [

            {
                Value : booking_id,
                Label : 'Booking ID'
            },

            {
                Value : booking_date,
                Label : 'Booking Date'
            },

            {
                Value : customer_id,
                Label : 'Customer'
            }
        ]
    },

    UI.FieldGroup #FlightInfo : {
        Data : [

            {
                Value : carrier_id,
                Label : 'Carrier'
            },

            {
                Value : connection_id,
                Label : 'Connection'
            },

            {
                Value : flight_date,
                Label : 'Flight Date'
            }
        ]
    },

    UI.FieldGroup #PriceInfo : {
        Data : [

            {
                Value : flight_price,
                Label : 'Flight Price'
            },

            {
                Value : currency_code,
                Label : 'Currency'
            }
        ]
    }
);

annotate TravelService.Bookings with {

    customer_id @(
        Common.ValueList : {
            Label          : 'Customer',
            CollectionPath : 'Customers',
            Parameters : [
                {
                    $Type             : 'Common.ValueListParameterInOut',
                    LocalDataProperty : customer_id,
                    ValueListProperty : 'customer_id'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'first_name'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'last_name'
                }
            ]
        }
    );

    carrier_id @(
        Common.ValueList : {
            Label          : 'Carrier',
            CollectionPath : 'Carriers',
            Parameters : [
                {
                    $Type             : 'Common.ValueListParameterInOut',
                    LocalDataProperty : carrier_id,
                    ValueListProperty : 'carrier_id'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'name'
                }
            ]
        }
    );

    connection_id @(
        Common.ValueList : {
            Label          : 'Connection',
            CollectionPath : 'Connections',
            Parameters : [
                {
                    $Type             : 'Common.ValueListParameterInOut',
                    LocalDataProperty : connection_id,
                    ValueListProperty : 'connection_id'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'airport_from_id'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'airport_to_id'
                }
            ]
        }
    );

   currency_code @(
    Common.ValueList : {
        Label          : 'Currency',
        CollectionPath : 'CurrencyCodes',
        Parameters : [
            {
                $Type             : 'Common.ValueListParameterInOut',
                LocalDataProperty : currency_code,
                ValueListProperty : 'waers'
            },
            {
                $Type             : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'isocd'
            }
        ]
    },
    
);


};
