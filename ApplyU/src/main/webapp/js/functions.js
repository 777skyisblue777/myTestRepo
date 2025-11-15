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
		style.href = style.href.replace("style.css", "dark.css");
	}
	else if (style.href.endsWith("dark.css")) {
		style.href = style.href.replace("dark.css", "style.css");
	}
}

function validate2() {
	const emailRegex = /^[a-zA-Z0-9!-/=?#$%&'*+^_`{|}~]+(\.[a-zA-Z0-9!-/=?#$%&'*+^_`{|}~]+)*@[a-zA-Z0-9-]+\.[a-zA-Z]{2,3}$/;

	let email = document.getElementById("email");
	let password = document.getElementById("password");
	let firstName = document.getElementById("firstName");
	let lastName = document.getElementById("lastName");
	let gpa = document.getElementById("gpa");
	let domestic = document.getElementById("domestic");
	let international = document.getElementById("international");
	let address = document.getElementById("address");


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

	if (firstName.value == "") {
		alert("firstName should be filled out");
		firstName.focus();
		return false;
	}
	
	if (lastName.value == "") {
		alert("lastName should be filled out");
		lastName.focus();
		return false;
	}
	
	if (gpa.value == "") {
		alert("gpa should be filled out");
		gpa.focus();
		return false;
	}
	
	if (!domestic.checked && !international.checked) {
	    alert("Domestic / International should be selected");
	    return false;
	}
	
	if (address.value == "") {
		alert("address should be filled out");
		address.focus();
		return false;
	}


	return true;
}