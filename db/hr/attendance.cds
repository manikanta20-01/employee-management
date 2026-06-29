namespace employee.db.hr;

using {managed} from '@sap/cds/common'; 
using {employee.db.master.Employee} from '../master/employee';
using {employee.db.common.AttendanceStatus} from '../common/enums';

entity Attendance :  managed{
    key ID : UUID;
    employee : Association to Employee;
    attendanceDate : Date;
    checkIn : Time;
    checkOut : Time;
    workingHours : Decimal(5, 2);
    status : AttendanceStatus default 'Present';
    // remarks : String(255);
}
