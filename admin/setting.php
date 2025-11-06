
<?php
include("../config.php");
include 'common/header.php';
$role_id = $_SESSION['role_id'];
$session_username = $_SESSION['username'] ?? '';
$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $current_password = trim($_POST['current_password']);
    $new_password = trim($_POST['new_password']);

    if (empty($current_password)) {
        $message = "⚠ Please enter your current password.";
    } else {
        $stmt = $conn->prepare("SELECT password FROM user WHERE username = ?");
        $stmt->bind_param("s", $session_username);
        $stmt->execute();
        $result = $stmt->get_result();

        if ($result && $row = $result->fetch_assoc()) {
            $stored_password = $row['password'];

            if ($stored_password !== $current_password) {
                $message = "❌ Incorrect current password.";
            } else {
                if (!empty($new_password)) {
                    $update_stmt = $conn->prepare("UPDATE user SET password = ? WHERE username = ?");
                    $update_stmt->bind_param("ss", $new_password, $session_username);
                    if ($update_stmt->execute()) {
                        $message = "✅ Password updated successfully.";
                    } else {
                        $message = "⚠ Failed to update password.";
                    }
                    $update_stmt->close();
                } else {
                    $message = "⚠ New password cannot be empty.";
                }
            }
        } else {
            $message = "❌ No admin found with username: $session_username";
        }
        $stmt->close();
    }
}
?>
<style>
/* your existing styles unchanged */
body {
    font-family: Arial, sans-serif;
    background-color: #f5f5f5;
    margin: 0;
    padding: 0;
}

header {
    background-color: #f8f9fa;
    padding: 16px 32px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

header h2 {
    color: blue;
    margin: 0;
}

header a {
    text-decoration: none;
    color: black;
    font-weight: bold;
}

.card {
    max-width: 800px;
    margin: 40px auto;
    background-color: white;
    padding: 40px;
    border-radius: 12px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

.card img {
    width: 200px;
    height: 200px;
    border-radius: 80%;
    object-fit: cover;
    margin-bottom: 20px;
}

.emp-info {
    text-align: center;
}

.emp-details {
    background-color: #fffbe6;
    border: 2px solid #ffcccc;
    padding: 30px;
    border-radius: 8px;
    margin-top: 30px;
}

.emp-details h2 {
    color: #d9534f;
    margin-bottom: 20px;
}

.emp-details p {
    font-size: 16px;
    margin: 8px 0;
}

/* Logout Popup Styling */
#leaving {
    display: none;
    position: fixed;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    background: white;
    border: 2px solid #ccc;
    padding: 20px 30px;
    z-index: 9999;
    box-shadow: 0 0 15px rgba(0,0,0,0.3);
    border-radius: 10px;
    text-align: center;
}

#leaving .leave-header {
    font-size: 20px;
    font-weight: bold;
    margin-bottom: 15px;
}

#leaving .leave-button button {
    margin: 0 10px;
    padding: 8px 16px;
    border-radius: 5px;
    border: none;
    background-color: #007bff;
    color: white;
    cursor: pointer;
}

#leaving .leave-button button:hover {
    background-color: #0056b3;
}

#leaving .leave-button button[type="button"] {
    background-color: #6c757d;
}

#leaving .leave-button button[type="button"]:hover {
    background-color: #5a6268;
}
</style>
<div class="w-full max-w-lg mx-auto bg-white p-8 rounded-lg shadow-md">
    <h1 class="text-2xl font-bold mb-6">Admin Settings</h1>

    <?php if (!empty($message)) : ?>
        <div class="p-3 mb-6 text-sm rounded-lg bg-blue-100 text-blue-800">
            <?= htmlspecialchars($message) ?>
        </div>
    <?php endif; ?>

    <form method="POST" action="">
        <div class="space-y-6">
            <div class="border-t pt-6">
                <p class="text-gray-600 mb-4">Enter current password to change it. New password is required.</p>
                <div>
                    <label for="current_password" class="block mb-2 text-sm font-medium text-gray-700">Current Password</label>
                    <input type="password" name="current_password" id="current_password" class="input-field" required>
                </div>
                <div class="mt-4">
                    <label for="new_password" class="block mb-2 text-sm font-medium text-gray-700">New Password</label>
                    <input type="password" name="new_password" id="new_password" class="input-field" required>
                </div>
            </div>
        </div>
        <div class="mt-8">
            <button type="submit" class="w-full bg-blue-600 text-white font-bold py-3 px-4 rounded-lg hover:bg-blue-700 transition">Save Settings</button>
        </div>
    </form>
</div>

<style>
.input-field {
    width: 100%;
    padding: 10px;
    border-radius: 8px;
    border: 1px solid #d1d5db;
}
</style>

<?php include 'common/bottom.php'; ?>
