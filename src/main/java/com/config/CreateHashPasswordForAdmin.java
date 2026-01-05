package com.config;
import org.mindrot.jbcrypt.BCrypt;

public class CreateHashPasswordForAdmin {

	public static void main(String[] args) {
		String password = "Kdansari@01";
        String hashed = BCrypt.hashpw(password, BCrypt.gensalt(10));
        System.out.println("BCrypt Hash: " + hashed);

//			output:  
//        insert into users values(1,"KD","Ansari", "kd@gmail.com", "kd123", SHA2("Kdansari@01", 256), "Male", "DSC_0646.JPG", "admin");
//        update users set password= '$2a$10$BF.ol/l8DtOz0ZGwgIz7Ge1JK0viVuFiPmBLbYlDYcSnSvlZX6gCq' where userId=1;

	}

}
