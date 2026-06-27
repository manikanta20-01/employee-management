namespace employee.db.profile;

using {managed} from '@sap/cds/common';
using {employee.db.master.Employee} from '../master/employee';

entity EmergencyContact : managed {
    key ID : UUID;
    employee : Association to Employee;
    name : String(50);
    relationship : String(50);
    phone : String(15);
}
