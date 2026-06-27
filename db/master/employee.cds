namespace employee.db.master;

using { managed } from '@sap/cds/common';

using {
    employee.db.common.EmployeeNo,
} from '../common/types';

using {
    employee.db.common.Gender,
    employee.db.common.EmployeeStatus
} from '../common/enums';

using {
    employee.db.common.Contact
} from '../common/aspects';

using { employee.db.master.Bank } from './bank';
using { employee.db.master.Department }  from './department'; 
using { employee.db.master.Designation } from './designation';

using { employee.db.profile.Address } from '../profile/address';
using { employee.db.profile.EmergencyContact } from '../profile/emergency-contact';
using { employee.db.profile.Document } from '../profile/document';

entity Employee : managed, Contact {

    key ID : UUID;
    employeeNo : EmployeeNo;
    firstName : String(50);
    lastName : String(50);
    gender : Gender;
    status : EmployeeStatus default 'Active';
    department : Association to Department;
    designation : Association to Designation;
    bank : Association to Bank;

    // ================================
    // ---------- Profile -------------
    // ================================

    addresses : Composition of many Address
    on addresses.employee = $self;

    emergencyContacts : Composition of many EmergencyContact
    on emergencyContacts.employee = $self;

    documents : Composition of many Document
    on documents.employee = $self;

}
