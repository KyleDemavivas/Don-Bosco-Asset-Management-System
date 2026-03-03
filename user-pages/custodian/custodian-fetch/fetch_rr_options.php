<?php
session_start();
require_once '../../../core/dbsys.ini'; // your DB connection

$modid = $_SESSION['modid'] ?? null;

// Build OPEX/CAPEX category logic
$opexCondition = "(icg.itemcatgrp_id = 4 OR (icg.itemcatgrp_id IN (1, 2, 3) AND rrd.unit_price < 10000))";
$capexCondition = "NOT ($opexCondition)";

// Set category + tagging conditions based on modid
if ($modid == 6) {
    // OPEX only
    $categoryCondition = $opexCondition;
    $taggingCondition = "rr.rr_no NOT IN (SELECT rr_no FROM dbpis_eq_tagging)";
} elseif ($modid == 1) {
    // CAPEX only
    $categoryCondition = $capexCondition;
    $taggingCondition = "rr.rr_no IN (SELECT rr_no FROM dbpis_eq_tagging)";
} else {
    // If modid is not specified, include all
    $categoryCondition = "1=1";
    $taggingCondition = "1=1";
}

try {
    $stmt = $db->prepare("
        SELECT DISTINCT rr.rr_no
        FROM dbpis_rr rr
        JOIN dbpis_rr_details rrd 
            ON rr.rr_no = rrd.rr_no
        JOIN dbpis_items i 
            ON rrd.particulars = i.barcode
        JOIN dbpis_item_category cat 
            ON i.category = cat.itcat_id
        JOIN dbpis_itemcategory_group icg 
            ON cat.itemcatgrp_id = icg.itemcatgrp_id
        LEFT JOIN (
            SELECT df.rr_no, dfd.it_no, SUM(dfd.df_qty) AS deployed_qty
            FROM dbpis_df df
            JOIN dbpis_df_details dfd 
                ON df.df_no = dfd.df_no
            GROUP BY df.rr_no, dfd.it_no
        ) deployed 
            ON rr.rr_no = deployed.rr_no 
            AND rrd.particulars = deployed.it_no
        WHERE $categoryCondition
        AND $taggingCondition
        AND (rrd.quantity > COALESCE(deployed.deployed_qty, 0))
    ");
    
    $stmt->execute();
    $results = $stmt->fetchAll(PDO::FETCH_ASSOC);
    echo json_encode($results);

} catch (PDOException $e) {
    echo json_encode(['error' => $e->getMessage()]);
}
?>
