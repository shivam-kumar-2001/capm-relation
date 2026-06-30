using {db.relationshipnamespace as relationship} from '../db/relationship';

service relationshipSRV {
    entity HeaderSet as projection on relationship.Header;
    entity ItemsSet  as projection on relationship.Items;
    entity SalesOrderHeaderSet  as projection on relationship.SalesOrderHeader;
    entity SalesOrderItemsSet  as projection on relationship.SalesOrderItems;
}


annotate relationship.SalesOrderHeader with @(
    UI : {
        SelectionFields: [ Name, Description ],
        LineItem  : [
            {$Type: 'UI.DataField', Value: ID},
            {$Type: 'UI.DataField', Value: Name},
            {$Type: 'UI.DataField', Value: Description}
        ],
    }
);

annotate relationship.SalesOrderItems with @(
    UI : {
        SelectionFields: [ Product ],
        LineItem  : [
            {$Type: 'UI.DataField', Value: ID},
            {$Type: 'UI.DataField', Value: Product},
            {$Type: 'UI.DataField', Value: Quality}
        ],
    }
);
