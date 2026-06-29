namespace employee.db.common;

type Gender : String enum {
    Male;
    Female;
    Others;
};

type EmployeeStatus : String enum {
    Active;
    Inactive;
    Resigned;
};

type DocumentType : String enum {
    Aadhar;
    PAN;
    Passport;
}

type AttendanceStatus : String enum {
    Present;
    Absent;
    HalfDay;
    WFH;
}

type LeaveStatus : String enum {
    Pending;
    Approved;
    Rejected;
}

type LeaveType : String enum {
    Casual;
    Sick;
    Earned;
    Maternity;
    Paternity;
}
