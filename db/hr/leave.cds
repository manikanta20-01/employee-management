namespace employee.db.hr;

using {managed} from '@sap/cds/common';
using {employee.db.master.Employee} from '../master/employee';
using {employee.db.common.LeaveType, employee.db.common.LeaveStatus} from '../common/enums';
    entity Leave : managed {
        key ID : UUID;
        employee : Association to Employee;
        leaveType : LeaveType default 'Casual';
        fromdate : Date;
        todate : Date;
        days : Integer;
        reason : String(255);
        status : LeaveStatus default 'Pending';
        appliedon : Timestamp;
        // approvedBy : Association to Employee;
}
