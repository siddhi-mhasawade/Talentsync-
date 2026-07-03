// MODAL HANDLING 
const hrModal = document.getElementById("hrModal");
const hrLoginBtn = document.querySelectorAll(".hr-login-btn, .view-details");
const hrClose = document.querySelector(".close");
const hrForm = document.getElementById("hrLoginForm");
const errorMsg = document.querySelector(".error-msg");

let hrLoggedIn = false; // Track HR login status
let pendingEmpId = null; // Store emp_id when login is required

// Open modal
hrLoginBtn.forEach(btn => {
    btn.addEventListener("click", function(){
        const empBtn = this.dataset.emp;
        if(empBtn && !hrLoggedIn){
            pendingEmpId = empBtn; // Save employee ID
        }
        hrModal.style.display = "block";
    });
});

// Close modal
hrClose.onclick = () => hrModal.style.display = "none";
window.onclick = (event) => { if(event.target == hrModal) hrModal.style.display = "none"; };

//  HR LOGIN AJAX (UNIFIED) 
hrForm.addEventListener("submit", function(e){
    e.preventDefault();
    errorMsg.innerText = ""; // Clear previous errors
    const formData = new FormData(this);

    fetch("/hr_auth", { method: "POST", body: formData })
    .then(resp => resp.json())
    .then(data => {
        if(data.status === "success"){
            hrLoggedIn = true;
            hrModal.style.display = "none";
            alert("HR authenticated! Employee details are now visible.");

            // If page is showing results, reload so email/phone columns appear
            if(window.location.pathname === "/search" || window.location.pathname === "/results"){
                window.location.reload();
            }

            // If HR clicked a single employee before login, fetch its details
            if(pendingEmpId){
                fetchEmployeeDetails(pendingEmpId);
                pendingEmpId = null;
            }

        } else {
            errorMsg.innerText = data.message;
        }
    })
    .catch(err => {
        console.error(err);
        errorMsg.innerText = "Something went wrong. Try again.";
    });
});

// VIEW EMPLOYEE DETAILS 
document.querySelectorAll(".view-details").forEach(btn => {
    btn.addEventListener("click", function(){
        const empId = this.dataset.emp;
        if(hrLoggedIn){
            fetchEmployeeDetails(empId, this);
        } else {
            // Show login modal and save empId for after login
            pendingEmpId = empId;
            hrModal.style.display = "block";
        }
    });
});

function fetchEmployeeDetails(empId, buttonElement){
    fetch(`/employee_details/${empId}`)
    .then(resp => resp.json())
    .then(data => {
        if(data.status === "success"){
            const emp = data.data;

            // Create a new row below the clicked employee row
            const row = document.createElement("tr");
            row.classList.add("employee-details-row");
            row.innerHTML = `
                <td colspan="3">Email: ${emp.email}</td>
                <td colspan="2">Phone: ${emp.phone}</td>
            `;
            // Insert after the clicked button's row
            buttonElement.closest("tr").after(row);

        } else {
            console.error(data.message);
        }
    })
    .catch(err => {
        console.error(err);
    });
}


const hrLogoutBtn = document.getElementById("hrLogoutBtn");

if(hrLogoutBtn){
    hrLogoutBtn.addEventListener("click", () => {
        fetch("/hr_logout", { method: "POST" })
        .then(resp => resp.json())
        .then(data => {
            if(data.status === "success"){
                alert("HR logged out successfully.");
                window.location.reload(); // Refresh page to hide HR-only info
            }
        })
        .catch(err => console.error("Logout failed:", err));
    });
}
