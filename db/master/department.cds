namespace employee.db.master;

using { managed } from '@sap/cds/common';

entity Department : managed {
    key ID : UUID;
    name : String(50);
    code : String(8);
    location : String(100);
}
