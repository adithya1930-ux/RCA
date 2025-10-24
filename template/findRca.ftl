<style>
/* Card Container */
.rca-form-card-wide {
    width: 95%;
    max-width: 1200px;
    margin: 30px auto;
    background: rgba(255,255,255,0.97);
    padding: 30px 40px;
    border-radius: 20px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.08);
    backdrop-filter: blur(8px);
    animation: fadeInUp 0.7s ease;
}

/* Form Title */
.rca-form-card-wide h2 {
    text-align: center;
    font-size: 1.8rem;
    font-weight: 700;
    color: #173387;
    margin-bottom: 25px;
    letter-spacing: -0.5px;
}

/* Grid layout for wide form */
.form-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 20px;
    margin-bottom: 20px;
}

/* Form Group */
.form-group {
    display: flex;
    flex-direction: column;
}
.form-group label {
    font-weight: 600;
    margin-bottom: 6px;
    color: #333;
}
.form-group input,
.form-group select {
    padding: 12px 14px;
    border-radius: 10px;
    border: 1px solid #ddd;
    background: #fafafa;
    font-size: 0.95rem;
    transition: all 0.3s ease;
}
.form-group input:focus,
.form-group select:focus {
    outline: none;
    border-color: #173387;
    box-shadow: 0 0 10px rgba(0,102,204,0.3);
    background: #fff;
}

/* Submit Button */
.form-action {
    text-align: center;
    margin-top: 15px;
}
.btn-submit {
    background: linear-gradient(135deg, #0066cc, #173387);
    color: #fff;
    border: none;
    padding: 14px 40px;
    font-size: 1rem;
    font-weight: 600;
    border-radius: 30px;
    cursor: pointer;
    box-shadow: 0 6px 18px rgba(0,102,204,0.3);
    transition: all 0.3s ease;
}
.btn-submit:hover {
    background: linear-gradient(135deg, #173387, #002855);
    box-shadow: 0 8px 22px rgba(0,0,0,0.25);
    transform: translateY(-2px);
}
.btn-submit:active {
    transform: translateY(1px);
}

/* Animations */
@keyframes fadeInUp {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}

/* Responsive */
@media (max-width: 768px) {
    .rca-form-card-wide {
        padding: 20px;
    }
    .form-grid {
        grid-template-columns: 1fr;
    }
}
</style>
<!-- Full-width Professional Find RCA Records Form -->
<div class="rca-form-card-wide">
    <h2>Find RCA Records</h2>
    <form name="FindRcaRecords" method="post" action="findrca">
        <input type="hidden" name="noConditionFind" value="Y"/>

        <div class="form-grid">
            <div class="form-group">
                <label>Status</label>
                <select name="status">
                    <option value="">-- Any --</option>
                    <option value="Created" <#if parameters.status?? && parameters.status=="Created">selected</#if>>Created</option>
                    <option value="In Progress" <#if parameters.status?? && parameters.status=="In Progress">selected</#if>>In Progress</option>
                    <option value="Completed" <#if parameters.status?? && parameters.status=="Completed">selected</#if>>Completed</option>
                    <option value="Closed" <#if parameters.status?? && parameters.status=="Closed">selected</#if>>Closed</option>
                </select>
            </div>

            <div class="form-group">
                <label>Supplier Name</label>
                <input type="text" name="supplierName" value="${parameters.supplierName!}"/>
            </div>

            <div class="form-group">
                <label>Customer Name</label>
                <input type="text" name="customerName" value="${parameters.customerName!}"/>
            </div>

            <div class="form-group">
                <label>RCA No</label>
                <input type="text" name="rcaNo" value="${parameters.rcaNo!}"/>
            </div>

            <div class="form-group">
                <label>Complaint No</label>
                <input type="text" name="complaintNo" value="${parameters.complaintNo!}"/>
            </div>

            <div class="form-group">
                <label>Date From</label>
                <input type="date" name="dateFrom" value="${parameters.dateFrom!}"/>
            </div>

            <div class="form-group">
                <label>Date To</label>
                <input type="date" name="dateTo" value="${parameters.dateTo!}"/>
            </div>
        </div>

       <div class="form-action">
            <button type="button" class="btn-submit" id="filterBtn">
                Find RCA
            </button>
        </div>
    </form>
    <a href="<@ofbizUrl>rca8dForm</@ofbizUrl>" 
   style="
       display: inline-block;
       padding: 10px 22px;
       background-color: #173387; /* success green */
       color: white;
       font-weight: bold;
       text-decoration: none;
       border-radius: 5px;
       transition: background 0.3s;
   "
   onmouseover="this.style.backgroundColor='#649be3ff';"
   onmouseout="this.style.backgroundColor='#173387';"
>
    Create New RCA
</a>

</div>
<script>
document.addEventListener('DOMContentLoaded', function() {
    const form = document.forms['FindRcaRecords'];
    const table = document.querySelector('.rca-table tbody');

    form.addEventListener('input', filterTable);
    document.getElementById('filterBtn').addEventListener('click', filterTable);

    function filterTable() {
        const status = form.status.value.toLowerCase();
        const rcaNo = form.rcaNo.value.toLowerCase();
        const supplierName = form.supplierName.value.toLowerCase();
        const customerName = form.customerName.value.toLowerCase();
        const complaintNo = form.complaintNo.value.toLowerCase();

        Array.from(table.querySelectorAll('tr')).forEach(row => {
            const cells = row.querySelectorAll('td');
            const rowStatus = cells[3].innerText.toLowerCase();
            const rowRcaNo = cells[2].innerText.toLowerCase();
            const rowSupplier = cells[6].innerText.toLowerCase();
            const rowCustomer = cells[7].innerText.toLowerCase();
            const rowComplaint = cells[30].innerText.toLowerCase();

            let show = true;
            if(status && rowStatus.indexOf(status) === -1) show = false;
            if(rcaNo && rowRcaNo.indexOf(rcaNo) === -1) show = false;
            if(supplierName && rowSupplier.indexOf(supplierName) === -1) show = false;
            if(customerName && rowCustomer.indexOf(customerName) === -1) show = false;
            if(complaintNo && rowComplaint.indexOf(complaintNo) === -1) show = false;

            row.style.display = show ? '' : 'none';
        });
    }
});
</script>