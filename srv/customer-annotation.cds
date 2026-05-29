using TravelService from './travel-service';

annotate TravelService.Customers with @(

    UI.HeaderInfo     : {
        TypeName      : 'Customer',
        TypeNamePlural: 'Customers',

        Title         : {Value: customer_id},

        Description   : {Value: first_name}
    },

    Search.Searchable : true,

    UI.SelectionFields: [
        customer_id,
        first_name,
        last_name,
        city
    ],

    UI.LineItem       : [

        {
            $Type: 'UI.DataField',
            Value: customer_id,
            Label: 'Customer ID'
        },

        {
            $Type: 'UI.DataField',
            Value: first_name,
            Label: 'First Name'
        },

        {
            $Type: 'UI.DataField',
            Value: last_name,
            Label: 'Last Name'
        },

        {
            $Type: 'UI.DataField',
            Value: city,
            Label: 'City'
        },

        {
            $Type: 'UI.DataField',
            Value: email_address,
            Label: 'Email'
        }
    ]
);
