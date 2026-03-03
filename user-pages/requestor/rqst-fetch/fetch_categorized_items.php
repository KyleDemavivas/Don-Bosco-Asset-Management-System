<?php
require '../../../core/dbsys.ini';
require '../../../query/requestor.qry';
$requestor = new REQUESTOR();

// Get filters from query parameters
$unit_id = isset($_GET['unit_id']) ? (int) $_GET['unit_id'] : null;
$type_id = isset($_GET['type_id']) ? (int) $_GET['type_id'] : null;

// Call the function dynamically
echo json_encode($requestor->getCategorizedItems($db, $unit_id, $type_id));
?>
