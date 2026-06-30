namespace db.relationshipnamespace;

// This is a simple example of a one-to-many relationship between two entities: Header and Items.
entity Header {
    key ID          : UUID;
        Name        : String;
        Description : String;
        Items       : Association to many Items
                          on Items.HeaderID = $self.ID; // foreign key relationship
}

entity Items {
    key ID       : UUID;
        HeaderID : UUID;
        Product  : String;
        Quality  : String;
}


entity SalesOrderHeader {
    key ID                : UUID;
        Name              : String;
        Description       : String;
        ItemsDetsils_comp : Composition of many SalesOrderItems
                                on ItemsDetsils_comp.HeaderID = $self;
}

entity SalesOrderItems {
    key ID       : UUID;
        HeaderID : Association to SalesOrderHeader;
        Product  : String;
        Quality  : String;
}

// db-relationshipnamespace.SalesOrderItems.csv
