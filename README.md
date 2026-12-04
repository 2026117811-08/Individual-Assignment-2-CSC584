# Individual-Assignment-2-CSC584

## Student Information
* **Student Name:** AUNI NABIHAH BINTI AZMAN
* **Student ID:** 2026117811
* **Course:** CSC584

## Brief Project Description
The Personal Profile Management System is a Java web application built using the Model-View-Controller (MVC) architectural pattern. It allows users to create, store, retrieve, search, update and delete student profile records in a MySQL relational database through JDBC.

The project separates application concerns cleanly across:
* **Model (`model.ProfileBean`):** Encapsulates student profile attributes (`studentID`, `name`, `programme`, `email`, `hobbies`, `intro`).
* **View (`index.html`, `profile.jsp`, `viewProfiles.jsp`, `searchProfile.jsp`, `editProfile.jsp`, `deleteProfile.jsp`):** Presents a consistent card-based user interface styled with custom CSS (`style.css`) and a full-screen background video.
* **Controller (`controller.ProfileServlet`):** Handles HTTP `GET` and `POST` requests, executes parameterized SQL queries using `util.DBConnection` and routes data between views.

## List of Implemented Features
**Create Profile (`index.html` & `profile.jsp`):**
   * Submits new student profile details through an HTML registration form (`POST`), inserts the record into the MySQL `Profile` table and displays a confirmation card.
**View All Profiles (`viewProfiles.jsp`):**
   * Retrieves and displays all stored student profiles from the database in a list with quick-action buttons.
 **Search Profile (`searchProfile.jsp`):**
   * Allows users to search for specific student profiles dynamically by **Student ID** or **Full Name** using SQL `LIKE` pattern matching.
**Edit / Update Profile (`editProfile.jsp`):**
   * Pre-fills an existing student's details into an edit form (with `studentID` locked as the primary key) and updates the database record upon submission.
**Delete Profile (`deleteProfile.jsp`):**
   * Displays a confirmation screen showing the selected student's details before permanently deleting the record from the database.

## Screenshots of the System

### Profile Registration Form 
<img width="1907" height="903" alt="Index" src="https://github.com/user-attachments/assets/171de33e-8806-4a91-8146-653653da1ebd" />

### Profile Submission Confirmation
<img width="1915" height="918" alt="Profile" src="https://github.com/user-attachments/assets/d7d9ea08-324b-4ae9-980e-08dfbe015da0" />

### View All Student Profiles 
<img width="1893" height="917" alt="All profile" src="https://github.com/user-attachments/assets/5587361f-9c47-4c89-b0bd-9a49dbae5d3b" />

### Search Student Profile
<img width="1911" height="923" alt="Search" src="https://github.com/user-attachments/assets/655f9810-44ce-4d73-b74d-fa81363c2713" />

### Edit Student Profile
<img width="1911" height="916" alt="Edit" src="https://github.com/user-attachments/assets/8e4048b0-0bb4-4af3-883f-cb8e581b1cb0" />

### Delete Student Profile
<img width="1907" height="922" alt="delete" src="https://github.com/user-attachments/assets/5e7f4766-c317-4f1a-bcd2-76b5b93a224a" />

### View Updated All Student Profiles![Uploading Profile.png…]()
<img width="593" height="803" alt="after delete" src="https://github.com/user-attachments/assets/62efb1ca-74e4-4222-8859-5229fe2c5d11" />



















