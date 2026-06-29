using {
    employee.db.master.Employee,
    employee.db.master.Department,
    employee.db.master.Designation,
    employee.db.master.Bank
} from '../db/schema';

using {
    employee.db.profile.Address,
    employee.db.profile.Document,
    employee.db.profile.EmergencyContact,
} from '../db/schema';

service EmployeeService {
    entity Employees    as projection on Employee;
    entity Departments  as projection on Department;
    entity Designations as projection on Designation;
    entity Banks        as projection on Bank;
    // ------------ profile --------------
    entity Addresses as projection on Address;
    entity EmergencyContacts as projection on EmergencyContact;
    entity Documents as projection on Document;

}