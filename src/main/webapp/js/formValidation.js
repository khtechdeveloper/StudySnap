
  		function isValidPassword(){
  			let password=document.getElementById("password").value;
  			let confirmPassword=document.getElementById("confirmPassword").value;
  			let message= document.getElementById("passwordError");
  			
  			if(password!==confirmPassword){
  				message.textContent="❌ password do not match!";
				message.style.color="red";
  				return false;
  			} else if(password.length<8){
  				message.textContent="❌ password should be greater than 8";
				message.style.color="red";
  				return false;
  			}
  			else{
  				message.textContent="";
  				return true;
  			} 				
  		}
		

		function isValidFName(){
			let name=document.getElementById("firstName").value;
			let message=document.getElementById("firstNameError");
			
			let check=/^[a-zA-Z ]+$/;
			
			if(!check.test(name)){
				message.textContent="❌ invalid first name";
				message.style.color="red";
				return false;
			}else{
				message.textContent="";
				return true;
			}
		}
		
		function isValidLName(){
					let name=document.getElementById("lastName").value;
					let message=document.getElementById("lastNameError");
					
					let check=/^[a-zA-Z ]+$/;
					
					if(!check.test(name)){
						message.textContent="❌ invalid last name";
						message.style.color="red";
						return false;
					}else{
						message.textContent="";
						return true;
					}
				}

		
		function isValidEmail(){
			let email=document.getElementById("email").value;
			let message=document.getElementById("emailError");
			
			let check=/^[a-zA-Z0-9-_+%]+@[a-zA-Z.-]+\.[a-zA-Z]{2,4}$/;
			//let check = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
			
			if(!check.test(email)){
				message.textContent="❌ invalid email";
				message.style.color="red";
				return false;
			}else{
				message.textContent="";
				return true;
			}					
		}
		
 
		function isPhoneNoValid(){
			let phone=document.getElementById("phone").value;
			let message=document.getElementById("phoneError");
			
			let check = /^(\+91)?[6-9][0-9]{9}$/;
			if(!check.test(phone)){
				message.textContent="❌ invalid phone no.";
				message.style.color="red";
				return false;
			}else{
				message.textContent="";
				return true;
			}
		}

		function formValidation() {
		    let emailValid = isValidEmail();
		    let passwordValid = isValidPassword();
		    let fnameValid = isValidFName();
			let lnameValid = isValidLName();
		    let phoneValid = isPhoneNoValid();

		    return emailValid && passwordValid && fnameValid && lnameValid && phoneValid;
		}
