<?php
require_once '../../../core/dbsys.ini';
session_start();

// Get current user's modid and name
$modid = $_SESSION['modid'] ?? null;
$requested_by = $_SESSION['name'] ?? null;

// Build dynamic SQL conditions
$requestedByFilter = '';
$params = [];

if ($modid == 2 && $requested_by) {
    // Restrict for modid 2
    $requestedByFilter = "AND pr.requested_by = :requested_by";
    $params[':requested_by'] = $requested_by;
}

// Count items by status
$stmt = $db->prepare("
    SELECT 
        COUNT(*) AS total_prs,
        SUM(CASE WHEN pd.status = 1 THEN 1 ELSE 0 END) AS pending_prs,
        SUM(CASE WHEN pd.status = 3 THEN 1 ELSE 0 END) AS incoming_items,
        SUM(CASE WHEN pd.status = 2 THEN 1 ELSE 0 END) AS completed_items,
        SUM(CASE WHEN pd.status = 0 THEN 1 ELSE 0 END) AS canceled_items
    FROM dbpis_prsdetails pd
    JOIN dbpis_prs pr ON pd.prs_code = pr.prs_code
    JOIN dbpis_items i ON pd.item_code = i.barcode
    WHERE pr.approval_status = 'approved'
      AND pd.unit_price IS NOT NULL
      AND pd.total_price IS NOT NULL
      $requestedByFilter
");
$stmt->execute($params);

// Always return integers (no leading zeros/strings)
$counters = array_map('intval', $stmt->fetch(PDO::FETCH_ASSOC));

echo json_encode($counters);
?>
