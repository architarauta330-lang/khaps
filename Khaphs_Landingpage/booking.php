<?php
// Database configuration
$db_host = 'localhost';
$db_name = 'khaphs_spa';
$db_user = 'root';
$db_pass = '';

// Create database connection
$conn = new mysqli($db_host, $db_user, $db_pass, $db_name);

// Check connection
if ($conn->connect_error) {
    die(json_encode(['success' => false, 'message' => 'Database connection failed']));
}

// Set charset
$conn->set_charset("utf8");

// Handle POST request
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Get and sanitize input data
    $name = sanitize_input($_POST['name'] ?? '');
    $phone = sanitize_input($_POST['phone'] ?? '');
    $service = sanitize_input($_POST['service'] ?? '');
    $appointment_date = sanitize_input($_POST['appointment_date'] ?? '');

    // Validate required fields
    if (empty($name) || empty($phone) || empty($service) || empty($appointment_date)) {
        echo json_encode(['success' => false, 'message' => 'All fields are required']);
        exit;
    }

    // Validate phone number format
    if (!preg_match('/^[+]?[\d\s\-\(\)]+$/', $phone)) {
        echo json_encode(['success' => false, 'message' => 'Invalid phone number format']);
        exit;
    }

    // Validate date format
    if (!DateTime::createFromFormat('Y-m-d H:i:s', $appointment_date)) {
        echo json_encode(['success' => false, 'message' => 'Invalid date format']);
        exit;
    }

    // Check if appointment date is in the future
    $appointment_time = strtotime($appointment_date);
    $current_time = time();
    
    if ($appointment_time <= $current_time) {
        echo json_encode(['success' => false, 'message' => 'Appointment date must be in the future']);
        exit;
    }

    // Check for existing appointments at the same time
    $check_sql = "SELECT COUNT(*) as count FROM appointments WHERE appointment_date = ? AND status != 'cancelled'";
    $check_stmt = $conn->prepare($check_sql);
    $check_stmt->bind_param("s", $appointment_date);
    $check_stmt->execute();
    $result = $check_stmt->get_result();
    $row = $result->fetch_assoc();
    
    if ($row['count'] >= 3) { // Maximum 3 appointments per time slot
        echo json_encode(['success' => false, 'message' => 'This time slot is fully booked. Please choose another time.']);
        exit;
    }

    // Insert appointment into database
    $sql = "INSERT INTO appointments (name, phone, service, appointment_date, status, created_at) 
            VALUES (?, ?, ?, ?, 'pending', NOW())";
    
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("ssss", $name, $phone, $service, $appointment_date);
    
    if ($stmt->execute()) {
        $appointment_id = $conn->insert_id;
        
        // Send confirmation email (optional - requires email configuration)
        // send_confirmation_email($name, $phone, $service, $appointment_date);
        
        echo json_encode([
            'success' => true, 
            'message' => 'Appointment booked successfully!',
            'appointment_id' => $appointment_id
        ]);
    } else {
        echo json_encode(['success' => false, 'message' => 'Failed to book appointment. Please try again.']);
    }
    
    $stmt->close();
} else {
    echo json_encode(['success' => false, 'message' => 'Invalid request method']);
}

$conn->close();

// Function to sanitize input data
function sanitize_input($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data, ENT_QUOTES, 'UTF-8');
    return $data;
}

// Optional function to send confirmation email
function send_confirmation_email($name, $phone, $service, $appointment_date) {
    // This would require PHPMailer or similar email library
    // For now, this is just a placeholder
    $to = "admin@khaphs.com"; // Admin email
    $subject = "New Appointment Booking - KHAPHS Spa";
    
    $message = "
    <html>
    <head>
        <title>New Appointment Booking</title>
    </head>
    <body>
        <h2>New Appointment Details</h2>
        <p><strong>Name:</strong> $name</p>
        <p><strong>Phone:</strong> $phone</p>
        <p><strong>Service:</strong> $service</p>
        <p><strong>Appointment Date:</strong> $appointment_date</p>
        <p>Please contact the client to confirm the appointment.</p>
    </body>
    </html>
    ";
    
    // Headers for HTML email
    $headers = "MIME-Version: 1.0" . "\r\n";
    $headers .= "Content-type:text/html;charset=UTF-8" . "\r\n";
    $headers .= "From: noreply@khaphs.com" . "\r\n";
    
    // mail($to, $subject, $message, $headers);
}
?>
