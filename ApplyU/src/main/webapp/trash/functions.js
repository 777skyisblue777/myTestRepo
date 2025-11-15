function validate() {
    const emailRegex = /^[a-zA-Z0-9!-/=?#$%&'*+^_`{|}~]+(\.[a-zA-Z0-9!-/=?#$%&'*+^_`{|}~]+)*@[a-zA-Z0-9-]+\.[a-zA-Z]{2,3}$/;

    let email = document.getElementById("email");
    let password = document.getElementById("password");

    // check email box is empty
    if (email.value == "") {
        alert("Email should be filled out");
        email.focus();
        return false;
    }
    // check email format is valid
    else if (!emailRegex.test(email.value)) {
        alert("Email format invalid (e.g., abc@abc.net)");
        email.focus();
        return false;
    }

    // check password box is empty
    if (password.value == "") {
        alert("Password should be filled out");
        password.focus();
        return false;
    }

    // check password is matched with email.
    // not implemented yet...

    return true;
}

function toggleDarkMode() {
    let style = document.getElementById("style");

    if (style.href.endsWith("style.css")) {
        style.href = "dark.css";
    }
    else if (style.href.endsWith("dark.css")) {
        style.href = "style.css";
    }
}