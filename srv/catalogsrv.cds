using {db.relationshipnamespace as relationship} from '../db/relationship';

service relationshipSRV {
    entity HeaderSet           as projection on relationship.Header;
    entity ItemsSet            as projection on relationship.Items;
    entity SalesOrderHeaderSet as projection on relationship.SalesOrderHeader;
    entity SalesOrderItemsSet  as projection on relationship.SalesOrderItems;
}


annotate relationship.SalesOrderHeader with @(UI: {
    SelectionFields        : [
        Name,
        Description
    ],
    LineItem               : [
        {
            $Type: 'UI.DataField',
            Value: ID
        },
        {
            $Type: 'UI.DataField',
            Value: Name
        },
        {
            $Type: 'UI.DataField',
            Value: Description
        }
    ],
    HeaderInfo             : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : 'Sales Order',
        TypeNamePlural: 'Sales Order',
        Title         : {
            $Type: 'UI.DataField',
            Value: Name
        },
        Description   : {
            $Type: 'UI.DataField',
            Value: Description
        }
    },
    Facets                 : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'General Information',
            Target: '@UI.FieldGroup#GeneralInfo'
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'ItemsFacet',
            Label : 'Order Items',
            Target: 'ItemsDetsils_comp/@UI.LineItem'

        }
    ],
    FieldGroup #GeneralInfo: {Data: [
        {
            $Type: 'UI.DataField',
            Value: Name,
            Label: 'Order Name'
        },
        {
            $Type: 'UI.DataField',
            Value: Description,
            Label: 'Description'
        }
    ]}

});

annotate relationship.SalesOrderItems with @(UI: {
    SelectionFields              : [Product],
    LineItem                     : [
        {
            $Type: 'UI.DataField',
            Value: ID
        },
        {
            $Type: 'UI.DataField',
            Value: Product
        },
        {
            $Type: 'UI.DataField',
            Value: Quality
        }
    ],
    Facets                       : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'General Information',
            Target: '@UI.FieldGroup#GeneralInfo_Items'
        }
    ],
    FieldGroup #GeneralInfo_Items: {Data: [
        {
            $Type: 'UI.DataField',
            Value: ID,
            Label: 'ID'
        },
        {
            $Type: 'UI.DataField',
            Value: HeaderID_ID,
            Label: 'Description'
        },
        {
            $Type: 'UI.DataField',
            Value: Product,
            Label: 'Product'
        },
        {
            $Type: 'UI.DataField',
            Value: Quality,
            Label: 'Quality'
        }
    ]}
});
