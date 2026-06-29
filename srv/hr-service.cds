using {
    employee.db.hr.Attendance,
    employee.db.hr.Holiday,
    employee.db.hr.Leave
} from '../db/schema';

service HRService {
    entity Attendances as projection on Attendance;
    entity Holidays as projection on Holiday;
    entity Leaves as projection on Leave;
    
    action ApproveLeave(ID : UUID);
    action RejectLeave(ID : UUID);
}

