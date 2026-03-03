<?php
session_start();
require_once '../../../core/dbsys.ini';

$groupByDFNo = isset($_GET['groupByDFNo']) && $_GET['groupByDFNo'] === 'true';
$modid = $_SESSION['modid'] ?? null;

// Base SELECT
if ($groupByDFNo) {
    $query = "
        SELECT 
            v.df_no, 
            MAX(v.staff_id) AS staff_id,
            MAX(v.df_date) AS df_date,
            MAX(v.dept_name) AS dept_name,
            MAX(v.unit_name) AS unit_name,
            MAX(v.df_reqstby) AS df_reqstby,
            MAX(v.rr_no) AS rr_no,
            MAX(v.updated_at) AS updated_at,
            COUNT(v.it_no) AS item_count,
            MAX(v.equipment_location) AS equipment_location,
            MAX(v.tagged_date) AS tagged_date,
            MAX(g.itemcatgrp_id) AS itemcatgrp_id
        FROM view_df_full v
        JOIN dbpis_items i 
            ON v.it_no = i.barcode
        JOIN dbpis_item_category c 
            ON i.category = c.itcat_id
        JOIN dbpis_itemcategory_group g 
            ON c.itemcatgrp_id = g.itemcatgrp_id
    ";
} else {
    $query = "
        SELECT 
            v.*,
            g.itemcatgrp_id
        FROM view_df_full v
        JOIN dbpis_items i 
            ON v.it_no = i.barcode
        JOIN dbpis_item_category c 
            ON i.category = c.itcat_id
        JOIN dbpis_itemcategory_group g 
            ON c.itemcatgrp_id = g.itemcatgrp_id
    ";
}

// OPEX/CAPEX rule (now using v.df_amount instead of i.unit_cost)
$opexCondition = "(g.itemcatgrp_id = 4 OR (g.itemcatgrp_id IN (1, 2, 3) AND v.df_amount < 10000))";
$capexCondition = "NOT ($opexCondition)";

// Apply filter depending on modid
if ($modid == 1) {
    // CAPEX only
    $query .= " WHERE $capexCondition";
} elseif ($modid == 6) {
    // OPEX only
    $query .= " WHERE $opexCondition";
}

// Add GROUP BY if grouped
if ($groupByDFNo) {
    $query .= " GROUP BY v.df_no ORDER BY v.df_date ASC";
} else {
    $query .= " ORDER BY v.df_date DESC";
}

try {
    $stmt = $db->prepare($query);
    $stmt->execute();
    $results = $stmt->fetchAll(PDO::FETCH_ASSOC);
    echo json_encode($results);
} catch (PDOException $e) {
    echo json_encode(['error' => $e->getMessage()]);
}
?>
