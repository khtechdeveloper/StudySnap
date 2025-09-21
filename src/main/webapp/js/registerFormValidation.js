// Generic function to safely get element and value

function getValue(id) {
    let el = document.getElementById(id);
    return el ? el.value.trim() : null;
}

// Generic function to show error
function showError(id, message) {
    let el = document.getElementById(id);
    if (el) {
        el.textContent = message;
        el.style.color = message ? "red" : "";
    }
}

// Password validation
function isValidPassword() {
    let password = getValue("password");
    let confirmPassword = getValue("confirmPassword");

    if (password === null || confirmPassword === null) return true; // skip if fields not exist

    if (password.length < 8) {
        showError("passwordError", "❌ Password should be at least 8 characters");
        return false;
    } else if (password !== confirmPassword) {
        showError("passwordError", "❌ Passwords do not match");
        return false;
    } else {
        showError("passwordError", "");
        return true;
    }
}

// First name validation
function isValidFName() {
    let name = getValue("firstName");
    if (name === null) return true;

    let check = /^[a-zA-Z ]+$/;
    if (!check.test(name)) {
        showError("firstNameError", "❌ Invalid first name");
        return false;
    } else {
        showError("firstNameError", "");
        return true;
    }
}

// Last name validation
function isValidLName() {
    let name = getValue("lastName");
    if (name === null) return true;

    let check = /^[a-zA-Z ]+$/;
    if (!check.test(name)) {
        showError("lastNameError", "❌ Invalid last name");
        return false;
    } else {
        showError("lastNameError", "");
        return true;
    }
}

// Email validation
function isValidEmail() {
    let email = getValue("email");
    if (email === null) return true;

    let check = /^[a-zA-Z0-9-_+%]+@[a-zA-Z.-]+\.[a-zA-Z]{2,4}$/;
    if (!check.test(email)) {
        showError("emailError", "❌ Invalid email");
        return false;
    } else {
        showError("emailError", "");
        return true;
    }
}

// Phone number validation
function isPhoneNoValid() {
    let phone = getValue("phone");
    if (phone === null) return true;

    let check = /^(\+91)?[6-9][0-9]{9}$/;
    if (!check.test(phone)) {
        showError("phoneError", "❌ Invalid phone number");
        return false;
    } else {
        showError("phoneError", "");
        return true;
    }
}

// Main form validation
function formValidation() {
    let valid = true;
    if (!isValidEmail()) valid = false;
    if (!isValidPassword()) valid = false;
    if (!isValidFName()) valid = false;
    if (!isValidLName()) valid = false;
    if (!isPhoneNoValid()) valid = false;

    return valid;
}
