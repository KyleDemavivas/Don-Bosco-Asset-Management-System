<?php
require '../../../core/dbsys.ini'; // DB connection

header('Content-Type: application/json');

if (!isset($_GET['prs_code'])) {
    echo json_encode(["error" => "Missing prs_code"]);
    exit;
}

$prs_code = $_GET['prs_code'];

try {
    // 1. Fetch PR header info
    $stmt = $db->prepare("
        SELECT 
            prs_id,
            prs_code,
            requested_by,
            department,
            date_requested,
            dept_head,
            approval_status,
            approved_by,
            date_needed,
            remarks,
            created_at,
            updated_at,
            unit_id,
            admin_remarks,
            purchase_remarks
        FROM dbpis_prs
        WHERE prs_code = :prs_code
        LIMIT 1
    ");
    $stmt->execute([":prs_code" => $prs_code]);
    $result = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$result) {
        echo json_encode(["error" => "No PR found"]);
        exit;
    }

    // 2. Count missing prices overall
    $stmt2 = $db->prepare("
        SELECT COUNT(*) AS missing_prices
        FROM dbpis_prsdetails
        WHERE prs_code = :prs_code
          AND (unit_price IS NULL OR unit_price = 0 
               OR total_price IS NULL OR total_price = 0)
    ");
    $stmt2->execute([":prs_code" => $prs_code]);
    $priceCheck = $stmt2->fetch(PDO::FETCH_ASSOC);
    $result['missing_prices'] = (int)$priceCheck['missing_prices'];

    // 3. Count missing prices on *non-cancelled* items only
    $stmt3 = $db->prepare("
        SELECT COUNT(*) AS active_missing_prices
        FROM dbpis_prsdetails
        WHERE prs_code = :prs_code
          AND status != 0
          AND (unit_price IS NULL OR unit_price = 0 
               OR total_price IS NULL OR total_price = 0)
    ");
    $stmt3->execute([":prs_code" => $prs_code]);
    $activePriceCheck = $stmt3->fetch(PDO::FETCH_ASSOC);
    $result['active_missing_prices'] = (int)$activePriceCheck['active_missing_prices'];

    // 4. Derived flags for frontend
    $result['has_missing_prices'] = $result['missing_prices'] > 0;
    $result['has_active_missing_prices'] = $result['active_missing_prices'] > 0;

    echo json_encode($result);

} catch (Exception $e) {
    echo json_encode(["error" => $e->getMessage()]);
}
