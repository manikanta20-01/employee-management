const cds = require('@sap/cds');

const { SELECT } = cds;

module.exports = (srv) => {
    const {Attendances, Holidays} = srv.entities;
    srv.before('CREATE', Attendances, async(req) => {
        console.log("Attendance Validation");
        const {employee, attendanceDate, checkIn, checkOut} = req.data;

        if (!employee)
            return req.error(400, "Employee is required.");

        if (!attendanceDate)
            return req.error(400, "Attendance Date is required.");

        if (!checkIn)
            return req.error(400, "Check In is required.");

        if (!checkOut)
            return req.error(400, "Check Out is required.");

        // Duplicate attendance
        const duplicate = await SELECT.one
            .from(Attendances)
            .where({
                employee
            });
            if(duplicate) {
                return req.error(400, "Attendance Already exists");
            }

            // Holiday check
        const holiday = await SELECT.one
            .from(Holidays)
            .where({
                holidayDate : attendanceDate
            });
            if(holiday){
                return req.error(400, "Cannot mark attendance on Holiday.");
            }

            // check in validation

        const inTime = new Date(`1970-01-01T${checkIn}`);
        const outTime = new Date(`1970-01-01T${checkOut}`);

        if (outTime <= inTime) {
            return req.error(
                400,
                "Check Out should be greater than Check In."
            );
        }

        // -------------------------
        // Calculate Working Hours
        // -------------------------

        const workingHours =
            (outTime - inTime) / (1000 * 60 * 60);

        req.data.workingHours =
            Number(workingHours.toFixed(2));

        console.log(
            `Working Hours : ${req.data.workingHours}`
        );

    });
};
