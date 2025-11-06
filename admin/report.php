<?php

include '../config.php';
include 'common/header.php'; // your DB connection and config

// Redirect to login if not logged in
if (!isset($_SESSION['user_id']) || !isset($_SESSION['role_id'])) {
    header("Location: login.php");
    exit();
}

$user_id = $_SESSION['user_id'];
$role_id = $_SESSION['role_id'];

// If super_admin, optionally filter by admin_id passed via GET
$filter_admin_id = null;
if ($role_id == 1 && isset($_GET['admin_id']) && is_numeric($_GET['admin_id'])) {
    $filter_admin_id = intval($_GET['admin_id']);
}

// Prepare SQL
if ($role_id == 1) {
    // Super admin sees all or filtered by admin
    if ($filter_admin_id) {
        $sql = "SELECT filename, uploaded_at FROM attendance_files WHERE assigned_to = ?";
        $stmt = $conn->prepare($sql);
        $stmt->bind_param("i", $filter_admin_id);
    } else {
        $sql = "SELECT filename, uploaded_at FROM attendance_files";
        $stmt = $conn->prepare($sql);
    }
} else {
    // Admin sees only their files
    $sql = "SELECT filename, uploaded_at FROM attendance_files WHERE assigned_to = ?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("i", $user_id);
}

$stmt->execute();
$result = $stmt->get_result();

// For super admin: get list of admins for dropdown
$admins = [];
if ($role_id == 1) {
    $resAdmins = $conn->query("SELECT user_id, username FROM users WHERE role_id != 1 ORDER BY username");
    while ($row = $resAdmins->fetch_assoc()) {
        $admins[] = $row;
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Attendance Reports</title>
    <style>
        body {
            font-family: Arial, sans-serif;
        }
        table {
            width: 90%;
            margin: 20px auto;
            border-collapse: collapse;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 12px 15px;
            text-align: center;
        }
        th {
            background-color: #2c3e50;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f8f8f8;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
        .file-missing {
            color: red;
            font-weight: bold;
        }
        .file-download {
            color: #007BFF;
            text-decoration: none;
            font-weight: bold;
        }
        .file-download:hover {
            text-decoration: underline;
        }
        .filter-form {
            width: 90%;
            margin: 10px auto;
            text-align: right;
        }
    </style>
</head>
<body>

<h2 style="text-align:center;">Attendance Reports</h2>

<?php if ($role_id == 1): ?>
    <div class="filter-form">
        <form method="get" action="">
            <label for="admin_id">Filter by Admin: </label>
            <select name="admin_id" id="admin_id" onchange="this.form.submit()">
                <option value="">-- All Admins --</option>
                <?php foreach ($admins as $admin): ?>
                    <option value="<?= $admin['user_id'] ?>" <?= ($filter_admin_id == $admin['user_id']) ? 'selected' : '' ?>>
                        <?= htmlspecialchars($admin['username']) ?>
                    </option>
                <?php endforeach; ?>
            </select>
        </form>
    </div>
<?php endif; ?>

<?php if ($result && $result->num_rows > 0): ?>
    <table>
        <thead>
            <tr>
                <th>S.No</th>
                <th>Filename</th>
                <th>Uploaded At</th>
                <th>File</th>
            </tr>
        </thead>
        <tbody>
        <?php 
        $sno = 1; 
        while ($row = $result->fetch_assoc()):
            $originalFilename = $row['filename'];
            $parts = explode('_', $originalFilename, 2);
            $cleanFilename = isset($parts[1]) ? $parts[1] : $originalFilename;
            $formattedDate = date("d-m-Y", strtotime($row['uploaded_at']));
            $filePath = "uploads/" . $originalFilename;
            $fileExists = file_exists($filePath);
        ?>
            <tr>
                <td><?= $sno++ ?></td>
                <td><?= htmlspecialchars($cleanFilename) ?></td>
                <td><?= $formattedDate ?></td>
                <td>
                    <?php if ($fileExists): ?>
                        <a href="<?= $filePath ?>" target="_blank" class="file-download">Download File</a>
                    <?php else: ?>
                        <span class="file-missing">File Missing</span>
                    <?php endif; ?>
                </td>
            </tr>
        <?php endwhile; ?>
        </tbody>
    </table>
<?php else: ?>
    <p style="text-align:center;">No reports available.</p>
<?php endif; ?>

</body>
</html>
