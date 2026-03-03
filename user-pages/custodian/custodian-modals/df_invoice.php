<?php
require_once '../../../core/dbsys.ini'; 
session_start();
$modid = $_SESSION['modid'] ?? null;

if (isset($_GET['df_no'])) {
    $dfNo = $_GET['df_no'];

    try {
        /** --------------------------------------
         * 1. MAIN DF QUERY
         * -------------------------------------- */
        $sql = "
            SELECT
                df.*,
                d.dept_name,
                u.unit_name,
                CONCAT(s.firstname, ' ', s.midname, ' ', s.surname, ' ', s.extension) AS requested_by_name,

                di.df_qty,
                di.df_unit,
                di.df_amount,
                i.particular,
                i.brand,
                i.units,
                g.itemcatgrp_id
            FROM dbpis_df df
            LEFT JOIN dbpis_department d ON df.dept_id = d.dept_id
            LEFT JOIN dbpis_unit u ON df.unit_id = u.unit_id
            LEFT JOIN dbpis_staff s ON df.df_reqstby = s.staff_id
            LEFT JOIN dbpis_df_details di ON df.df_no = di.df_no
            LEFT JOIN dbpis_items i ON di.it_no = i.barcode
            LEFT JOIN dbpis_item_category c ON i.category = c.itcat_id
            LEFT JOIN dbpis_itemcategory_group g ON c.itemcatgrp_id = g.itemcatgrp_id
            WHERE df.df_no = :df_no
        ";

        $opexCondition = "(g.itemcatgrp_id = 4 OR (g.itemcatgrp_id IN (1, 2, 3) AND di.df_amount < 10000))";
        $capexCondition = "NOT ($opexCondition)";

        if ($modid == 1) {
            $sql .= " AND $capexCondition";
        } elseif ($modid == 6) {
            $sql .= " AND $opexCondition";
        }

        $stmt = $db->prepare($sql);
        $stmt->bindParam(':df_no', $dfNo, PDO::PARAM_INT);
        $stmt->execute();
        $reportData = $stmt->fetchAll(PDO::FETCH_ASSOC);

        if (count($reportData) > 0) {
            $headerData = $reportData[0]; // header info
            $itemData = $reportData;      // all items
        } else {
            echo "No data found for DF No: " . htmlspecialchars($dfNo);
            exit;
        }

        /** --------------------------------------
         * 2. SIGNATORIES QUERY (from useraccounts + staff)
         * -------------------------------------- */
        $signatoriesSql = "
            SELECT 
                ua.position,
                CONCAT(st.firstname, ' ', st.midname, ' ', st.surname, ' ', st.extension) AS full_name
            FROM dbpis_useraccounts ua
            JOIN dbpis_staff st ON ua.name = st.staff_id
            WHERE ua.position IN ('Dept. Head', 'Admin', 'Stockroom Clerk', 'Property Custodian')
        ";

        $signStmt = $db->query($signatoriesSql);
        $signatories = $signStmt->fetchAll(PDO::FETCH_ASSOC);

        // map positions → names
        $signMap = [];
        foreach ($signatories as $sig) {
            $signMap[$sig['position']] = $sig['full_name'];
        }

    } catch (PDOException $e) {
        echo "Database Error: " . $e->getMessage();
        exit;
    }
} else {
    echo "No DF number provided.";
    exit;
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Claim Form</title>
<style>
body { font-family: Arial, sans-serif; font-size: 11pt; margin: 0; padding: 0; background: #eee; }
@page { size: A4; margin: 12mm; }
.claim-form { width: 210mm; height: 297mm; margin: auto; padding: 15mm; background: white; box-shadow: 0 0 10px rgba(0,0,0,0.2); border: 1px solid #000; box-sizing: border-box; display: flex; flex-direction: column; justify-content: space-between; }
.header-section { display: flex; justify-content: center; align-items: center; margin-bottom: 10px; }
.header-section .logo { height: 80px; margin: 0 15px; }
.header-section .text-center { text-align: center; flex-grow: 0; }
.header-section .text-center h1 { margin: 0; font-size: 2em; font-weight: bold; font-family: 'Times New Roman', Times, serif; text-decoration: underline; }
.header-section .text-center h2 { margin: 5px 0 0 0; font-size: 1.2em; font-weight: bold; font-family: 'Times New Roman', Times, serif; }
.form-info { margin-bottom: 30px; font-size: 11pt; }
.field { display: flex; align-items: center; margin-bottom: 15px; }
.field.no { justify-content: flex-end; }
.field .label { margin-right: 5px; white-space: nowrap; font-weight: bold; }
.value-line { display: inline-block; border-bottom: 1px solid #000; height: 16px; vertical-align: middle; }
.value-line.date { width: 200px; }
.value-line.short { width: 90px; }
.value-line.medium { flex-grow: 1; margin-right: 10px; } /* NAME will stretch */
.value-line.long { width: 100%; }
.name-date { display: flex; justify-content: space-between; align-items: center; }
.item-table { width: 100%; border-collapse: collapse; margin-top: 15px; font-size: 11pt; }
.item-table th, .item-table td { border: 1px solid black; padding: 10px 8px; text-align: center; }
.item-table th { background-color: #f2f2f2; font-size: 11.5pt; }
.item-table td:nth-child(2) { text-align: left; }
.grand-total { font-weight: bold; text-align: right; background-color: #f9f9f9; }
.signatures-section { margin-top: 30px; font-size: 11pt; width: 100%; }
.signature-line { display: flex; align-items: center; margin-bottom: 20px; }
.signature-line .label { display: inline-block; font-weight: bold; width: 50%; text-align: left; padding-right: 10px; }
.signature-line .value-line { flex-grow: 1; border-bottom: 1px solid #000; height: 18px; }
.footer-note { text-align: right; font-size: 8pt; margin-top: auto; }
@media print { body { background: #fff; -webkit-print-color-adjust: exact; } .claim-form { box-shadow: none; border: 1px solid #000; margin: 0; } }
</style>
</head>
<body>
<div class="claim-form">
    <div>
        <div class="header-section">
            <img class="logo" src="../../../static/dbclogo.png" alt="Logo 1">
            <div class="text-center">
                <h1>DON BOSCO COLLEGE. INC.</h1>
                <h2>CLAIM FORM</h2>
            </div>
            <div class="right-logo">
                <img class="logo" src="../../../static/dbclogo2.png" alt="Logo 2">
            </div>
        </div>


<div class="form-info">
    <div class="field no">
        <span class="label"><strong>NO.</strong></span>
        <span class="value-line short" style="text-align: center; font-size: 15px; ">
            <?= htmlspecialchars($headerData['df_no'] ?? '') ?>
        </span>
    </div><br>
    <div class="name-date">
        <div class="field name" style="flex-grow:1;">
            <span class="label"><strong>NAME:</strong></span>
            <span class="value-line medium">
                <?= htmlspecialchars($headerData['df_reqstby'] ?? '') ?>
            </span>
        </div>
        <div class="field date">
            <span class="label"><strong>DATE:</strong></span>
            <span class="value-line date">
                <?= !empty($headerData['df_date']) ? date('F d, Y', strtotime($headerData['df_date'])) : '' ?>
            </span>
        </div>
    </div>
    <div class="field department">
        <span class="label"><strong>DEPARTMENT:</strong></span>
        <span class="value-line long">
            <?= htmlspecialchars($headerData['dept_name'] ?? '') ?>
        </span>
    </div>
</div>



<table class="item-table">
    <thead>
        <tr>
            <th style="width: 10%;">ITEM No.</th>
            <th style="width: 50%;">PARTICULARS</th>
            <th style="width: 15%;">QUANTITY</th>
            <th style="width: 10%;">UNIT</th>
            <th style="width: 15%;">AMOUNT</th>
        </tr>
    </thead>
    <tbody>
        <?php 
        if ($itemData): 
            foreach ($itemData as $index => $item): 
                $unitPrice = $item['df_amount'] ?? 0;
                $qty = $item['df_qty'] ?? 0;
                $totalPrice = $unitPrice * $qty;
        ?>
            <tr>
                <td><?php echo $index + 1; ?></td>
                <td>
                    <?php 
                        echo htmlspecialchars($item['particular'] ?? ''); 
                        if (!empty($item['brand'])) {
                            echo ' (' . htmlspecialchars($item['brand']) . ')';
                        }
                    ?>
                </td>
                <td><?php echo htmlspecialchars($qty); ?></td>
                <td><?php echo htmlspecialchars($item['df_unit'] ?? ''); ?></td>
                <td style="text-align: right;">
                    ₱ <?php echo number_format($unitPrice, 2); ?> 
                </td>
            </tr>
        <?php endforeach; endif; ?>
        
        <?php for ($i = count($itemData); $i < 10; $i++): ?>
            <tr><td>&nbsp;</td><td></td><td></td><td></td><td></td></tr>
        <?php endfor; ?>
    </tbody>
</table>


<div class="signatures-section">
    <div class="signature-line">
        <span class="label"><strong>REQUESTED BY:</strong></span>
        <span class="value-line">
            <?= htmlspecialchars($headerData['df_reqstby'] ?? '') ?>
        </span>
    </div>
    <div class="signature-line">
        <span class="label"><strong>DEPARTMENT HEAD:</strong></span>
        <span class="value-line">
            <?= htmlspecialchars($signMap['Dept. Head'] ?? '') ?>
        </span>
    </div>
    <div class="signature-line">
        <span class="label"><strong>ECONOMER:</strong></span>
        <span class="value-line">
            <?= htmlspecialchars($signMap['Admin'] ?? '') ?>
        </span>
    </div>
    <div class="signature-line">
        <span class="label"><strong>STOCK CLERK:</strong></span>
        <span class="value-line">
            <?= htmlspecialchars($signMap['Stockroom Clerk'] ?? '') ?>
        </span>
    </div>
    <div class="signature-line">
        <span class="label"><strong>PROPERTY CUSTODIAN:</strong></span>
        <span class="value-line">
            <?= htmlspecialchars($signMap['Property Custodian'] ?? '') ?>
        </span>
    </div>
</div>



    </div>

    <div class="footer-note">
        DBC_2025-PCU-FRM-04 Rev No. 00 03/28/2025
    </div>
</div>
</body>
</html>
