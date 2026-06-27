namespace employee.db.master;

using { managed } from '@sap/cds/common';

entity Designation : managed {
    key ID : UUID;
    name : String(100);
    level : Integer;
}
