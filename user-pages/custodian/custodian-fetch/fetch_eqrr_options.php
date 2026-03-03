<?php
session_start();
require_once '../../../core/dbsys.ini'; // DB connection

$modid = $_SESSION['modid'] ?? null;

try {
    $sql = "
        SELECT DISTINCT rr.rr_no
        FROM dbpis_rr rr
        JOIN dbpis_rr_details rrd ON rr.rr_no = rrd.rr_no
        JOIN dbpis_items i ON rrd.particulars = i.barcode
        LEFT JOIN dbpis_item_category c ON i.category = c.itcat_id
        LEFT JOIN dbpis_itemcategory_group g ON c.itemcatgrp_id = g.itemcatgrp_id
        LEFT JOIN (
            SELECT df.rr_no, dfd.it_no, SUM(dfd.df_qty) AS deployed_qty
            FROM dbpis_df df
            JOIN dbpis_df_details dfd ON df.df_no = dfd.df_no
            GROUP BY df.rr_no, dfd.it_no
        ) deployed ON rr.rr_no = deployed.rr_no AND rrd.particulars = deployed.it_no
        WHERE rr.rr_no NOT IN (
            SELECT DISTINCT rr_no FROM dbpis_eq_tagging
        )
        AND (rrd.quantity > COALESCE(deployed.deployed_qty, 0))
    ";

    // OPEX / CAPEX classification using rrd.unit_price
    if ($modid == 6) {
        // OPEX only
        $sql .= " AND (
            g.itemcatgrp_id = 4
            OR (g.itemcatgrp_id IN (1, 2, 3) AND rrd.unit_price < 9999)
        )";
    } elseif ($modid == 1) {
        // CAPEX only
        $sql .= " AND NOT (
            g.itemcatgrp_id = 4
            OR (g.itemcatgrp_id IN (1, 2, 3) AND rrd.unit_price < 9999)
        )";
    }

    $stmt = $db->prepare($sql);
    $stmt->execute();
    $results = $stmt->fetchAll(PDO::FETCH_ASSOC);

    echo json_encode($results);

} catch (PDOException $e) {
    echo json_encode(['error' => $e->getMessage()]);
}
?>
