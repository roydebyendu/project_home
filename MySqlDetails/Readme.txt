 

https://www.toptal.com/spring/spring-boot-oauth2-jwt-rest-protection

 

https://www.baeldung.com/spring-security-oauth-auth-server


https://dzone.com/articles/build-an-oauth-20-authorization-server-with-spring

https://www.toptal.com/spring/spring-boot-oauth2-jwt-rest-protection#:~:text=OAuth2%20is%20an%20authorization%20framework%20to%20enable%20a%20third%2Dparty,and%20obsoletes%20OAuth%201.0%20protocol.

 


https://www.toptal.com/spring/spring-security-tutorial

 

https://stackoverflow.com/questions/74666596/how-to-fix-error-of-websecurityconfigureradapter-when-upgrade-to-spring-boot-3-0                     

https://spring.io/blog/2022/02/21/spring-security-without-the-websecurityconfigureradapter

 

https://www.baeldung.com/spring-security-oauth-auth-server

 

 

https://www.baeldung.com/spring-boot-security-autoconfiguration    -> starting

 

https://medium.com/@tericcabrel/implement-jwt-authentication-in-a-spring-boot-3-application-5839e4fd8fac

https://medium.com/@Seif_Ibrahim/implementing-simple-jwt-authentication-with-jpa-in-spring-boot-3-2-5-ae5f0684add1


https://www.learncodewithdurgesh.com/blogs/jwt-authentication-with-spring-boot-31 


https://www.geeksforgeeks.org/spring-boot-3-0-jwt-authentication-with-spring-security-using-mysql-database/



https://www.baeldung.com/spring-deprecated-websecurityconfigureradapter

 

https://stackoverflow.com/questions/72381114/spring-security-upgrading-the-deprecated-websecurityconfigureradapter-in-spring

 

https://www.baeldung.com/spring-rest-http-headers

 

 

Usually, the implementation of AuthenticationManager is a ProviderManager, which will loop through all the configured AuthenticationProviders and try to authenticate using the credentials provided.

 

One of the AuthenticationProviders, is DaoAuthenticationProvider, which supports a UsernamePasswordAuthenticationToken and uses the UserDetailsService (you have a customUserDetailsService) to retrieve the user and compare the password using the configured PasswordEncoder.

 

 

https://fusionauth.io/docs/quickstarts/quickstart-java-springboot-api


MICROSERVIC:


The concept of microservices is simple. It should break a large service with many small independent services. Let’s discuss some important points of microservices based on below architecture:

 

Each micro service has its own database.

Client API do not have direct access to the services. It can only interact through API gateway.

We will register each service with the discovery server. The discovery has information of all the microservices available in the system.

Configuration server contains all the configurations for the microservices and we will use this server to get configuration information like hostname, url etc. for our microservices.

 

https://www.javadevjournal.com/spring-boot/microservices-with-spring-boot/

https://spring.io/blog/2015/07/14/microservices-with-spring

https://dzone.com/articles/spring-boot-microservices-building-microservices-a

https://www.javainuse.com/spring/spring_cloud_config_server

https://dzone.com/articles/configuring-micro-services-spring-cloud-config-ser

https://dzone.com/articles/microservices-and-spring-cloud-config-server

 

https://developer.okta.com/blog/2019/05/22/java-microservices-spring-boot-spring-cloud

https://www.dineshonjava.com/microservices-with-spring-boot/

 

https://dzone.com/articles/microservices-communication-service-to-service

 

@PropertySource("classpath:config.properties")

 

 

https://jaxenter.com/spring-boot-tutorial-rest-services-and-microservices-135148.html

 

 

oauth-authorization-code

 

https://www.javainuse.com/spring/spring-boot-oauth-access-token

 

https://www.javainuse.com/spring/spring-boot-oauth-authorization-code

 

https://www.javainuse.com/spring/spring-boot-oauth-introduction

 

https://www.javainuse.com/spring/boot_form_security

 

 

 

https://www.devglan.com/spring-security/spring-boot-security-oauth2-example    X

 

https://dzone.com/articles/build-an-oauth-20-authorization-server-with-spring  X

 

https://dzone.com/articles/authorization-code-grant-flow-with-spring-security   X

 

 

https://howtodoinjava.com/spring-boot2/oauth2-auth-server/  

 

https://www.javainuse.com/spring/springboot-oauth2-client-grant

 

http://localhost:8080/oauth/authorize

response_type code

client_id client

redirect_uri  http://localhost:8080/index

scope read

 

http://localhost:8080/index

http://localhost:8080/getAuthCode

http://localhost:8080/oauth/authorize?response_type=code&client_id=client

 

 

server.port=9090

security.oauth2.resource.token-info-uri=http://localhost:8080/oauth/check_token

security.oauth2.client.client-id=resourceserver

security.oauth2.client.client-secret=resourceserversecret

 

https://livebook.manning.com/book/spring-security-in-action/chapter-14/v-6/112

 

 

https://dzone.com/articles/secure-spring-rest-api-using-oauth2-1

 

https://buddhiprabhath.medium.com/spring-boot-oauth-2-0-separating-authorization-service-and-resource-service-1641ebced1f0

 

https://stackoverflow.com/questions/29003993/spring-boot-oauth2-splitting-authorization-server-and-resource-server

 

https://dzone.com/articles/spring-boot-security-json-web-tokenjwt-hello-world

 

 

https://www.tutorialspoint.com/spring_boot/spring_boot_oauth2_with_jwt.htm

 

https://www.devglan.com/spring-security/spring-boot-oauth2-jwt-example

 

 

 

https://dzone.com/articles/spring-boot-security-json-web-tokenjwt-hello-world

https://dzone.com/articles/spring-oauth2-with-jwt-sample

 

 

https://fullstackdeveloper.guru/2021/03/12/how-to-redirect-to-an-external-url-from-spring-boot-rest-controller/

 

 

@RequestMapping("/employee")

              public ResponseEntity<Employee> employeeDetails(ModelMap model) {

                             System.out.println(model);

                             return ResponseEntity.ok((Employee)model.getAttribute("employee"));

             

              }

             

             

Client Application and the Resource Server. The flow we will be implementing is as follows -

 

1. The Resource Owner will ask the Client Application to get some data from the Resource Server.

2. The Resource Server asks the Resource Owner to authenticate itself and as for authorization to share data.

3. After successful authentication the Resource Server shares an authorization code with the client application

             

             

How to use the authorization code to get the access token and then get the json data using the access token.

 

1. The Client Application using the Authorization code and Secret key ask for the Access Token from the Resource Server.

2. The Resource Server shares the Access Token with the Client Application.

3. Using the shared Access Token the Client Application can now get the required JSON data from the Resource Server

 

 

 

List<String> result3 = map.keySet().stream()

              .collect(Collectors.toList());

 

// Java 8, Convert all Map values  to a List

List<String> result4 = map.values().stream()

              .collect(Collectors.toList());

 

// Creating a list of Integers

        List<Integer> list = Arrays.asList(3, 6, 9, 12, 15);

 

        // Using Stream map(Function mapper) and

        // displaying the corresponding new stream

        list.stream().map(number -> number * 3).forEach(System.out::println);

    }

 

List<String> names =  personList.stream().map(Person::getName)

              .collect(Collectors.toList());
			  
			  
			  
OAuth2Security

https://dzone.com/articles/authorization-code-grant-flow-with-spring-security
https://dzone.com/articles/secure-spring-rest-with-spring-security-and-oauth2
 
https://howtodoinjava.com/spring-boot2/oauth2-auth-server/
 
 
http://localhost:9090/oauth/authorize?response_type=code&client_id=client&grant_type=authorization_code
http://localhost:9090/oauth/token?code=a6RDtK&client_id=client&client_secret=secret&grant_type=authorization_code
 
https://supunbhagya.medium.com/spring-oauth2-authorization-server-jwt-jpa-data-model-1e458dcdac04
https://supunbhagya.medium.com/spring-oauth2-resourceserver-oauth2-security-authorization-code-grant-flow-9eb72fd5d27d
 
http://localhost:8080/oauth/authorize
 
 
https://buddhiprabhath.medium.com/spring-boot-oauth-2-0-separating-authorization-service-and-resource-service-1641ebced1f0
 
x-www-form-urlencoded

https://docs.spring.io/spring-security-oauth2-boot/docs/2.2.0.M2/reference/html/boot-features-security-oauth2-resource-server.html


af8b2dec-2574-42c8-a5a2-401c1623a7f5


mysqld --initialize-insecure --console

password : s?lB9uVUj.pZ

mysql -u root -p s?lB9uVUj.pZ


Running MySQL Server from a ZIP archive on Windows, also known as a "no-install" setup, involves several steps:

Download and Extract:

Download the MySQL Community Server ZIP archive for Windows from the official MySQL website.

Extract the contents of the ZIP file to a desired installation directory, for example, C:\mysql.

Create an Option File (my.ini):

Create a file named my.ini in the base directory of your MySQL installation (e.g., C:\mysql).

This file configures the server. A basic my.ini might include:

Code

 

        [mysqld]

        basedir=C:/mysql

        datadir=C:/mysql/data

        port=3306

Ensure the basedir and datadir paths are correct for your extraction location. The datadir will be created during initialization.

Initialize MySQL:

Open a Command Prompt as an administrator.

Navigate to the bin directory within your MySQL installation (e.g., cd C:\mysql\bin).

Run the initialization command:

Code

 

        mysqld --initialize --console

This command creates the data directory and initializes the necessary database files. It will also display a temporary root password in the console, which you should note down.

Start the MySQL Server:

From the same bin directory in the Command Prompt, start the MySQL server:

Code

 

        mysqld

This will run the server in the current console window. For background operation, you can install it as a Windows service.

Secure Default User Accounts (Optional but Recommended):

Open a new Command Prompt and navigate to the bin directory.

Connect to the MySQL server using the temporary root password obtained during initialization:

Code

 

        mysql -u root -p

Enter the temporary password when prompted.

Once connected, change the root password and perform other security configurations using SQL commands. For example:

Code

 

        ALTER USER 'root'@'localhost' IDENTIFIED BY 'YourNewPassword';

        FLUSH PRIVILEGES;

Install as a Windows Service (Optional):

To run MySQL automatically on system startup, you can install it as a Windows service.

From an administrator Command Prompt in the bin directory:

Code

 

        mysqld --install MySQLService --defaults-file=C:\mysql\my.ini

You can then manage the service through the Windows Services manager (type services.msc in Run).

To start the service: net start MySQLService

To stop the service: net stop MySQLService

To uninstall the service: mysqld --remove MySQLService

 

 

 

ALTER USER 'root'@'localhost' IDENTIFIED BY 'root';

        FLUSH PRIVILEGES;

 

 

start cmd /k cd %MYSQL_SERVER_HOME%\bin

 

 

 

#############################################################################################################

 

To run MySQL Server from a ZIP archive on Windows, follow these steps:

Extract the Archive:

Extract the downloaded MySQL ZIP archive to a chosen directory, for example, C:\mysql.

Create an Option File (my.ini):

In the extracted MySQL directory (e.g., C:\mysql), create a new file named my.ini.

Add the following basic configuration to my.ini, adjusting the basedir and datadir paths to your extracted location:

Code

 

        [mysqld]

        basedir=C:/mysql

        datadir=C:/mysql/data

Initialize MySQL:

Open a Command Prompt or PowerShell as an administrator.

Navigate to the bin directory within your extracted MySQL folder (e.g., cd C:\mysql\bin).

Run the initialization command:

Code

 

        mysqld --initialize-insecure

(Using --initialize-insecure creates an unsecure root user without a password, which you should set immediately after starting the server.)

Start the MySQL Server:

From the same bin directory in your Command Prompt/PowerShell, start the server:

Code

 

        mysqld --console

This will run the server in the console, displaying output directly. You can close this window to stop the server.

Connect and Secure Accounts:

Open a new Command Prompt/PowerShell window.

Navigate to the bin directory again.

Connect to the MySQL server (since you used --initialize-insecure, there's no password initially for root):

Code

 

        mysql -u root

Set a password for the root user:

Code

 

        ALTER USER 'root'@'localhost' IDENTIFIED BY 'your_new_password';

        FLUSH PRIVILEGES;

Replace your_new_password with a strong password.

(Optional) Install as a Windows Service: To run MySQL as a background service that starts automatically with Windows, you can install it using the following command from the bin directory (as administrator):

Code

 

    mysqld --install MySQL

You can then start the service using net start MySQL or through the Windows Services manager.

Execute MySQL commands:

SHOW DATABASES;
USE your_database_name;
SHOW TABLES;
SELECT * FROM your_table_name;
CREATE DATABASE sample;
DROP DATABASE sample;



