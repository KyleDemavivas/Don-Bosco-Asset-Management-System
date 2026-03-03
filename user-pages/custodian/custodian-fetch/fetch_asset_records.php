<?php
require '../../../core/dbsys.ini';

session_start();
header('Content-Type: application/json');

try {
    $modid = $_SESSION['modid'] ?? null;

    // Define OPEX/CAPEX rules
    $opexCondition = "(icg.itemcatgrp_id = 4 OR (icg.itemcatgrp_id IN (1, 2, 3) AND rrd.unit_price < 10000))";
    $capexCondition = "NOT ($opexCondition)";

    // Base query with new capex_type logic
    $query = "
        SELECT
            CONCAT(i.particular, ' - ', i.brand) AS item_name,
            d.dept_name AS department,
            u.unit_name AS unit,
            rrd.unit_price,
            rr.rr_no,
            rr.date_received,
            prs.prs_code,
            prs.date_requested AS prs_date,
            rrd.quantity,
            (rrd.unit_price * rrd.quantity) AS total_amount,
            CASE 
                WHEN $opexCondition THEN 'OPEX'
                ELSE 'CAPEX'
            END AS capex_type
        FROM dbpis_rr_details rrd
        LEFT JOIN dbpis_rr rr 
            ON rrd.rr_no = rr.rr_no
        LEFT JOIN dbpis_items i 
            ON rrd.particulars = i.barcode
        LEFT JOIN dbpis_item_category cat 
            ON i.category = cat.itcat_id
        LEFT JOIN dbpis_itemcategory_group icg 
            ON cat.itemcatgrp_id = icg.itemcatgrp_id
        LEFT JOIN dbpis_prs prs 
            ON rrd.prs_id = prs.prs_id
        LEFT JOIN dbpis_department d 
            ON prs.department = d.dept_name
        LEFT JOIN dbpis_unit u 
            ON prs.unit_id = u.unit_id
    ";

    // Apply modid filters
    if ($modid == 1) {
        // Only CAPEX
        $query .= " WHERE $capexCondition";
    }

    // Always order by prs_date
    $query .= " ORDER BY prs_date ASC";

    $stmt = $db->prepare($query);
    $stmt->execute();
    $results = $stmt->fetchAll(PDO::FETCH_ASSOC);

    echo json_encode($results);

} catch (PDOException $e) {
    echo json_encode(['error' => $e->getMessage()]);
}
?>
