// Toggle inline edit for first/last name + photo choose logic

document.addEventListener("DOMContentLoaded", () => {
  // Edit buttons
  const editButtons = document.querySelectorAll(".edit-btn");
  const cancelButtons = document.querySelectorAll(".cancel-btn");

  editButtons.forEach(btn => {
    const key = btn.dataset.edit; // firstName / lastName
    btn.addEventListener("click", () => toggleEdit(key, true));
  });

  cancelButtons.forEach(btn => {
    const key = btn.dataset.cancel;
    btn.addEventListener("click", () => toggleEdit(key, false));
  });

  function toggleEdit(key, isEdit) {
    const viewRow = document.querySelector(`.view-row[data-field="${key}"]`);
    const editRow = document.getElementById(`edit-${key}`);
    if (!viewRow || !editRow) return;

    if (isEdit) {
      viewRow.classList.add("hidden");
      editRow.classList.remove("hidden");
      const input = editRow.querySelector('input[type="text"]');
      if (input) { input.focus(); input.select(); }
    } else {
      editRow.classList.add("hidden");
      viewRow.classList.remove("hidden");
    }
  }

  // Photo choose + enable update button
  const chooseBtn = document.getElementById("choosePhotoBtn");
  const saveBtn   = document.getElementById("savePhotoBtn");
  const input     = document.getElementById("photoInput");
  const fileName  = document.getElementById("photoFileName");

  if (chooseBtn && input) {
    chooseBtn.addEventListener("click", () => input.click());
  }

  if (input && saveBtn && fileName) {
    input.addEventListener("change", () => {
      if (input.files && input.files[0]) {
        saveBtn.disabled = false;
        fileName.textContent = input.files[0].name;
      } else {
        saveBtn.disabled = true;
        fileName.textContent = "";
      }
    });
  }

  // Placeholders for future OTP flows
  const manageEmailBtn = document.getElementById("manageEmailBtn");
  const managePhoneBtn = document.getElementById("managePhoneBtn");

  if (manageEmailBtn) {
    manageEmailBtn.addEventListener("click", () => {
      document.getElementById("emailActions").style.display = "block";   
	 });
  }
  if (managePhoneBtn) {
    managePhoneBtn.addEventListener("click", () => {
	  document.getElementById("phoneActions").style.display = "block";
    });
  }
  
  const cancelEmailBtn = document.querySelector("#emailActions .btn.ghost");
    const cancelPhoneBtn = document.querySelector("#phoneActions .btn.ghost");

    if (cancelEmailBtn) {
      cancelEmailBtn.addEventListener("click", () => {
        document.getElementById("emailActions").style.display = "none";
      });
    }

    if (cancelPhoneBtn) {
      cancelPhoneBtn.addEventListener("click", () => {
        document.getElementById("phoneActions").style.display = "none";
      });
    }

    // Change buttons
    const changeEmailBtn = document.querySelector("#emailActions .btn.primary");
    const changePhoneBtn = document.querySelector("#phoneActions .btn.primary");

    if (changeEmailBtn) {
      changeEmailBtn.addEventListener("click", () => {
        window.open("../jsp/VarifyEmail.jsp", "_blank");
      });
    }

    if (changePhoneBtn) {
      changePhoneBtn.addEventListener("click", () => {
        window.open("../jsp/VarifyPhoneNo.jsp", "_blank");
      });
    }
});


