const cds = require('@sap/cds');

const { SELECT, UPDATE } = cds;

module.exports = (srv) => {

    const { Leaves } = srv.entities;

    // ============================================
    // Before CREATE Leave
    // ============================================

    srv.before('CREATE', Leaves, async (req) => {

        console.log("Leave Validation");

        const {
            employee,
            fromDate,
            toDate,
            leaveType
        } = req.data;

        // ============================
        // Mandatory Fields
        // ============================

        if (!employee)
            return req.error(400, "Employee is required.");

        if (!leaveType)
            return req.error(400, "Leave Type is required.");

        if (!fromDate)
            return req.error(400, "From Date is required.");

        if (!toDate)
            return req.error(400, "To Date is required.");

        // ============================
        // Date Validation
        // ============================

        const from = new Date(fromDate);
        const to = new Date(toDate);

        if (to < from) {
            return req.error(
                400,
                "To Date cannot be before From Date."
            );
        }

        // ============================
        // Calculate Leave Days
        // ============================

        const days =
            Math.floor(
                (to - from) /
                (1000 * 60 * 60 * 24)
            ) + 1;

        req.data.days = days;

        // ============================
        // Default Values
        // ============================

        req.data.status = 'Pending';
        req.data.appliedOn = new Date();

        // ============================
        // Duplicate Leave Check
        // ============================

        const duplicate = await SELECT.one
            .from(Leaves)
            .where({
                employee,
                fromDate,
                toDate
            });

        if (duplicate) {
            return req.error(
                400,
                "Leave already applied for these dates."
            );
        }

        console.log("Leave Days :", days);

    });

    // ============================================
    // Approve Leave
    // ============================================

    srv.on('ApproveLeave', async (req) => {

        const { ID } = req.data;

        await UPDATE(Leaves)
            .set({
                status: 'Approved'
            })
            .where({ ID });

        return "Leave Approved Successfully";

    });

    // ============================================
    // Reject Leave
    // ============================================

    srv.on('RejectLeave', async (req) => {

        const { ID } = req.data;

        await UPDATE(Leaves)
            .set({
                status: 'Rejected'
            })
            .where({ ID });

        return "Leave Rejected Successfully";

    });

};