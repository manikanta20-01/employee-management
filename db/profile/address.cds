namespace employee.db.profile;

using {managed} from '@sap/cds/common';
using { employee.db.master.Employee } from '../master/employee';

entity Address : managed {
    key ID : UUID;
    employee : Association to Employee;
    addressLine1 : String(100);
    addressLine2 : String(100) default null;
    city : String(30);
    state : String(30);
    country : String(40);
    pincode : String(6);
}

