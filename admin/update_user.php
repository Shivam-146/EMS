<?php
session_start();
include '../config.php';

if (isset($_POST['update'])) {
    $employee_id = $_POST['employee_id'];
    $fname = $_POST['fname'];
    $lname = $_POST['lname'];
    $email = $_POST['email'];
    $number = $_POST['number'];
    $dob = $_POST['dob'];
    $password = $_POST['password'];

    $password_sql = "";
    if (!empty($password)) {
        $password_sql = ", password = '$password'"; // You can hash this if needed
    }

    $query = "UPDATE register SET 
                fname = '$fname',
                lname = '$lname',
                email = '$email',
                number = '$number',
                dob = '$dob'
                $password_sql
              WHERE employee_id = '$employee_id'";

    if (mysqli_query($conn, $query)) {
        $_SESSION['success_msg'] = "Employee updated successfully";
        header("Location: register.php"); // ✅ go back to register
        exit();
    } else {
        echo "Error updating record: " . mysqli_error($conn);
    }
}
?>
