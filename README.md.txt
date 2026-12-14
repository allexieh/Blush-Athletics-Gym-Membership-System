Blush Athletics - Gym Membership System

Project Description

Blush Athletics is a desktop-based Gym Membership Management System developed using Java Swing and MySQL/MariaDB. It helps gym administrators and staff manage members, membership plans, subscriptions, payments, attendance, and system reports.

The system provides separate access for administrators and staff, allowing users to perform tasks according to their assigned roles.

Technologies Used

- Java (JDK 25)
- Java Swing
- NetBeans IDE
- Maven
- MariaDB (through XAMPP)
- XAMPP
- JDBC
- JFreeChart

System Requirements

Before running the project, make sure you have installed:

- JDK 25 or a compatible JDK
- NetBeans IDE
- XAMPP
- MySQL/MariaDB
- Maven (NetBeans Maven support)

Installation and Setup

1. Download or Extract the Project

Place the project folder in your preferred directory.

2. Start XAMPP

1. Open the XAMPP Control Panel.
2. Start Apache.
3. Start MySQL.

3. Create the Database

1. Open your browser.
2. Go to `http://localhost/phpmyadmin`.
3. Click the "Import" tab.
4. Select the provided `gym\\\_membership.sql` file.
5. Click "Import" or "Go".
6. Wait for the database import to finish.

The database name used by the application is:

`gym\\\_membership`

4. Configure the Database Connection

The default local database configuration is:

| Setting  | Value          |
| Host     | localhost      |
| Port     | 3306           |
| Database | gym_membership |
| Username | root           |
| Password | (blank)        |

If your local MySQL configuration is different, update the database connection settings in `DatabaseConnection.java`.

5. Open the Project in NetBeans

1. Open NetBeans IDE.
2. Select File → Open Project.
3. Locate the GymMembershipSystem folder.
4. Open the project.
5. Allow Maven to download the required dependencies.
6. Right-click the project and select Clean and Build.

6. Run the Application

Run the project through NetBeans. The Login screen should appear.

System Modules

1. Login and User Management
- User authentication
- Administrator and Staff roles
- User account management
- Active and inactive account status

2. Dashboard
- Total members
- Active members
- Active subscriptions
- Total payments
- Membership registration chart
- Recent system activities

3. Member Management
- Add new members
- View member records
- Update member information
- Deactivate members
- Search member records

4. Plan Management
- Add membership plans
- View available plans
- Update plan details
- Deactivate plans

5. Subscription Management
- Create subscriptions
- View subscription records
- Monitor subscription status
- Cancel subscriptions

6. Payment Management
- Record and view payments
- Update payment status
- Search payment records
- Monitor payment information

7. Attendance Management
- Record member check-ins
- View attendance history
- Search and filter attendance records
- View attendance statistics

8. Reports
- Member report
- Subscription report
- Payment report
- Attendance report
- Export reports as CSV files

9. Activity History
- View recorded system activities
- Search activities
- Filter activities by type
- Refresh activity records

User Accounts

Use the accounts created in the database to log in.

| Role          | Username      | Password 	|
| Administrator | allex 	| Aallex@17	|
| Staff         | allexieh 	| allex123 	|

Replace the placeholders with your actual test account credentials before submitting the project.

Notes

- Make sure MySQL is running before launching the application.
- The database must be imported before using the system.
- The application uses JDBC to communicate with the database.
- Exported reports are saved in CSV format.
- User access depends on the assigned role.

Testing Instructions

The following steps can be used to test the main features of the system.

1. Login Testing
- Log in using an active Administrator account.
- Log in using an active Staff account.
- Verify that each role has the correct access permissions.
- Try logging in with invalid credentials and verify that access is denied.

2. Member Management Testing
- Add a new member.
- View the member list.
- Search for a member.
- Update member information.
- Deactivate a member.
- Verify that the changes are reflected in the system.

3. Membership Plan Testing
- Add a membership plan.
- View available plans.
- Update plan information.
- Deactivate a plan.

4. Subscription and Payment Testing
- Register a member for a paid membership plan.
- Verify that the subscription is created.
- Check the subscription start and expiration dates.
- Verify the related payment record.
- Check that the subscription status is updated correctly.

5. Attendance Testing
- Record a member check-in.
- Verify that the attendance record appears in the attendance list.
- Try recording attendance for a member without an active subscription.
- Verify that the system applies its attendance restrictions.

6. Reports Testing
- Open the Reports module.
- Export the Member, Subscription, Payment, and Attendance reports.
- Verify that the exported CSV files contain the expected records.

7. Data Persistence Testing
- Close the application.
- Launch it again.
- Log in and verify that previously saved records are still available.

Expected Result

The system should successfully perform its implemented operations, validate user inputs, enforce role permissions and business rules, and retain saved records in the database.



Developer Information

Project: Blush Athletics - Gym Membership System
Course: Bachelor of Science in Information Technology
Name: Frances Allexieh H. Reyes
Section: BSIT2-A1
