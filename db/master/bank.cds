namespace employee.db.master;

using {managed} from '@sap/cds/common';

entity Bank : managed {
    key ID : UUID;
    name : String(50);
    branch : String(40);
    ifsc : String(20);
}
