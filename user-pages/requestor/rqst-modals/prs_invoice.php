<?php
// Start session to access user data
session_start();
require '../../../core/dbsys.ini';
require '../../../query/requestor.qry';

$requestor = new REQUESTOR();

// Get current page and search term from request
$page = isset($_GET['page']) ? intval($_GET['page']) : 1;
$search = isset($_GET['search']) ? trim($_GET['search']) : "";
$prs_code = isset($_GET['prs_code']) ? trim($_GET['prs_code']) : "";

// User role checks
$modid = $_SESSION['modid'] ?? null;
//$isCustodian = ($modid == 4);
$isAdminOrPurchaser = in_array($modid, [4, 5, 6, 1]);

// Fetch PR details
$result = $requestor->getPRDetailsByCode($db, $prs_code);
if (isset($result['error'])) {
    echo $result['error'];
    exit;
}
$prsData = $result['prsData'];
$prsItems = $result['prsItems'];

// Fetch PR list for requestor
$prData = $requestor->fetchPRsByRequestor($db, $page, 10, $search);
$prsList = $prData['prs'];
$totalCount = $prData['total_count'];
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Purchase Requisition Slip</title>
<style>
  body { margin: 0; font-family: Arial, sans-serif; background-color: #f0f0f0; display: flex; justify-content: center; align-items: flex-start; min-height: 100vh; color: #000; font-size: 12pt; }
.prs-slip { width: 10in; min-height: 8in; background-color: #fff; padding: 0.3in; box-sizing: border-box; box-shadow: 0 4px 8px rgba(0,0,0,0.15); margin: 20px auto; border: none; border-top: 4px solid #000; border-bottom: 2px solid #000; }
.header-section { display: flex; align-items: flex-start; justify-content: flex-start; padding-bottom: 10px; gap: 20px; font-family: 'Times New Roman', Times, serif; }
.header-section .logo-left { max-height: 130px; width: auto; }
.header-section .company-info { text-align: left; }
.header-section .company-info h2 { margin: 0; font-size: 3.5em; font-weight: bold; letter-spacing: 1.5px; }
.header-section .company-info p { margin: 0; line-height: 1.1; }
.header-section .title-right { font-size: 2em; font-weight: bold; }
.dbc-border { white-space: nowrap; overflow: hidden; text-align: justify; text-align-last: justify; font-size: 0.6em; line-height: 1; letter-spacing: 2px; margin: 0 -0.3in 10px -0.3in; padding: 0; border-bottom: 1px solid #000; border-top: 1px solid #000; font-family: Arial, sans-serif; }
h1 { text-align: center; margin: 10px 0; font-size: 1.2em; text-transform: uppercase; font-weight: bold; }
.form-row { display: flex; align-items: flex-end; margin-bottom: 5px; gap: 20px; }
.form-field { display: flex; align-items: flex-end; }
.form-field .label { font-weight: normal; margin-right: 5px; }
.form-field .value-container { border-bottom: 1px solid #000; min-width: 150px; flex-grow: 1; padding-bottom: 2px; font-weight: bold; }
.prs-number { position: absolute; top: 1.85in; right: 0.5in; font-size: 1.2em; color: #ff0000; font-weight: bold; }
.prs-table { width: 100%; border-collapse: collapse; margin-top: 15px; }
.prs-table th, .prs-table td { border: 1px solid #000; padding: 6px; font-size: 0.95em; }
.prs-table th { background-color: #fff; font-weight: bold; text-align: center; vertical-align: middle; white-space: nowrap; }
.prs-table .quotations-header { text-align: center; border-bottom: 1px solid #000; padding: 5px; font-weight: bold; }
.prs-table .particulars-col { width: 45%; }
.prs-table .item-no-col, .prs-table .quantity-col, .prs-table .unit-col { width: 10%; }
.prs-table .quotations-col { width: 35%; }
.prs-table .supplier-cell { padding: 5px; text-align: center; font-size: 0.9em; border-left: 1px solid #000; }
.prs-table td { height: 25px; }
.footer-row { display: flex; justify-content: space-between; width: 100%; margin-top: 40px; }
.footer-signature { display: flex; flex-direction: row; align-items: flex-start; gap: 10px; min-width: 180px; }
.footer-signature .label { font-weight: bold; white-space: nowrap; flex-shrink: 0; }
.footer-signature .value-container { display: flex; flex-direction: column; align-items: center; border: none; padding: 0; }
.footer-signature .value { border-bottom: 1px solid #000; min-width: 120px; padding: 2px 5px; font-weight: bold; text-align: center; }
.footer-signature .sub-label { font-size: 0.8em; margin-top: 2px; text-align: center; border: none; padding: 0; }
.prs-note { position: absolute; bottom: 0.3in; left: 0.3in; font-size: 0.7em; font-style: normal; font-weight: normal; }
.footer-label-underline { text-decoration: underline; text-decoration-thickness: 1px; text-underline-offset: 4px; text-transform: uppercase; font-weight: bold; }
.value-container .prs-code { color: red; font-size: 1.3em; font-weight: bold; display: block; text-align: center; }
.value-container { border-bottom: 1px solid #000; padding-bottom: 2px; font-weight: bold; flex-grow: 1; }
.value-container span { display: block; text-align: center; }
.form-row .form-field:first-child .value-container span { text-align: left; }
.form-row { display: flex; align-items: flex-end; margin-bottom: 5px; gap: 20px; }
.form-row .form-field:first-child { flex: 1; }
.form-row .form-field:last-child { flex: 0 0 270px; text-align: left; }
.form-row .form-field:last-child .label { display: inline-block; width: 120px; white-space: nowrap; }
.form-row .form-field:last-child .value-container { flex: 1; border-bottom: 1px solid #000; padding-bottom: 2px; font-weight: bold; }
.footer-line { display: flex; justify-content: space-between; align-items: center; font-size: 11px; color: #000000ff; margin-top: 10px; padding: 5px 0; }
.left-text { text-align: left; }
.right-text { text-align: right; }
@media print { body { display: block; background: #fff; margin: 0; -webkit-print-color-adjust: exact; color-adjust: exact; } .prs-slip { margin: 0 auto; border: 1px solid #000; box-shadow: none; page-break-after: always; } .prs-number { color: #ff0000 !important; } }
</style>
</head>
<body>
<div class="prs-slip">


    <div class="header-section">
        <img class="logo-left" src="../../../static/dbclogo.png" alt="Don Bosco Logo">
        <div class="company-info">
            <h2>DON BOSCO COLLEGE</h2>
            <p>Jose Yulo Sr. Blvd., Canlubang, Calamba City</p>
            <p>Tel. # (049) 549-1778; Telefax (049) 549-2781</p>
        </div>
    </div>

    <div class="dbc-border">
        <?php for ($i = 0; $i < 50; $i++): ?>
            <span>DBC&nbsp;</span>
        <?php endfor; ?>
    </div>

<h1 style="font-size: 22px; margin-bottom: 5px;">PURCHASE REQUISITION SLIP</h1>

<div class="form-row">
    <div class="form-field" style="flex: 1;"></div>
    <div class="form-field">
        <span class="label">PRS No:</span>
        <div class="value-container">
            <span class="prs-code"><?php echo $prsData['prs_code']; ?></span>
        </div>
    </div>
</div>

<div class="form-row">
    <div class="form-field">
        <span class="label">Requesting Department:</span>
        <div class="value-container">
            <span><?php echo $prsData['department']; ?></span>
        </div>
    </div>
    <div class="form-field">
        <span class="label">Date Prepared:</span>
        <div class="value-container">
            <span><?php echo $prsData['date_requested']; ?></span>
        </div>
    </div>
</div>

<div class="form-row">
<div class="form-field purpose-field">
    <span class="label">Purpose:</span>
    <div class="value-container">
        <span><?php echo $prsData['remarks']; ?></span>
    </div>
</div>
    <div class="form-field">
        <span class="label">Date Needed:</span>
        <div class="value-container">
            <span><?php echo $prsData['date_needed']; ?></span>
        </div>
    </div>
</div>

    
<table class="prs-table">
    <thead>
        <tr>
            <th class="item-no-col" rowspan="2">ITEM<br>NO.</th>
            <th class="particulars-col" rowspan="2">PARTICULARS</th>
            <th class="quantity-col" rowspan="2">QUANTITY</th>
            <th class="unit-col" rowspan="2">UNIT</th>
            <th colspan="3" class="quotations-col">QUOTATIONS</th>
        </tr>
        <tr>
            <th class="supplier-cell">Supplier 1</th>
            <th class="supplier-cell">Supplier 2</th>
            <th class="supplier-cell">Supplier 3</th>
        </tr>
    </thead>
<tbody>
    <?php
    $numItems = count($prsItems);
    $minRows = 10;

    foreach ($prsItems as $index => $item):
        $isCanceled = isset($item['status']) && $item['status'] == 0;

        // Collect remarks only if canceled
        $remarksText = '';
        if ($isCanceled) {
            $remarks = [];
            if ($isAdminOrPurchaser && !empty($prsData['admin_remarks']) && strtoupper(trim($prsData['admin_remarks'])) !== 'N/A') {
                $remarks[] = $prsData['admin_remarks'];
            }
            if (!empty($prsData['purchase_remarks']) && strtoupper(trim($prsData['purchase_remarks'])) !== 'N/A') {
                $remarks[] = $prsData['purchase_remarks'];
            }
            $remarksText = !empty($remarks) ? ' (' . implode(' / ', $remarks) . ')' : '';
        }
    ?>
        <tr>
            <td class="item-no-col" style="text-align:center;"><?php echo $index + 1; ?></td>
            <td class="particulars-col">
                <?php if ($isCanceled): ?>
                    <span style="text-decoration: line-through; color: gray;">
                        <?php echo $item['item_description'] . $remarksText; ?>
                    </span>
                <?php else: ?>
                    <?php echo $item['item_description']; ?>
                <?php endif; ?>
            </td>
            <td class="quantity-col" style="text-align:center;">
                <?php if ($isCanceled): ?>
                    <span style="text-decoration: line-through; color: gray;">
                        <?php echo $item['quantity']; ?>
                    </span>
                <?php else: ?>
                    <?php echo $item['quantity']; ?>
                <?php endif; ?>
            </td>
            <td class="unit-col" style="text-align:center;">
                <?php if ($isCanceled): ?>
                    <span style="text-decoration: line-through; color: gray;">
                        <?php echo $item['unit_type']; ?>
                    </span>
                <?php else: ?>
                    <?php echo $item['unit_type']; ?>
                <?php endif; ?>
            </td>
            <td class="supplier-cell">
                <?php 
                if (!empty($isAdminOrPurchaser)) {
                    if ($isCanceled) {
                        echo '<span style="text-decoration: line-through; color: gray;">₱ ' . 
                             number_format($item['unit_price'], 2) . 
                             ' / ₱ ' . number_format($item['total_price'], 2) . '</span>';
                    } else {
                        echo '₱ ' . number_format($item['unit_price'], 2) . 
                             ' / ₱ ' . number_format($item['total_price'], 2);
                    }
                }
                ?>
            </td>
            <td class="supplier-cell"></td>
            <td class="supplier-cell"></td>
        </tr>
    <?php endforeach; ?>

    <?php
    // Fill empty rows to maintain minimum 10 rows
    for ($i = $numItems; $i < $minRows; $i++):
    ?>
        <tr>
            <td class="item-no-col">&nbsp;</td>
            <td class="particulars-col"></td>
            <td class="quantity-col"></td>
            <td class="unit-col"></td>
            <td class="supplier-cell"></td>
            <td class="supplier-cell"></td>
            <td class="supplier-cell"></td>
        </tr>
    <?php endfor; ?>
</tbody>


</table>


<div class="footer-row">
    <div class="footer-signature">
        <div class="label">Prepared by:</div>
        <div class="value-container">
            <div class="value"><?php echo $prsData['requested_by']; ?></div>
            <div class="sub-label">&nbsp;</div>
        </div>
    </div>

    <div class="footer-signature">
        <div class="label">Noted by:</div>
        <div class="value-container">
            <div class="value"><?php echo !empty($prsData['dept_head']) ? $prsData['dept_head'] : 'Not yet Verified'; ?></div>
            <div class="sub-label">Department Head</div>
        </div>
    </div>

    <div class="footer-signature">
        <div class="label">Approved by:</div>
        <div class="value-container">
            <div class="value"><?php echo !empty($prsData['approved_by']) ? $prsData['approved_by'] : 'Not yet Approved'; ?></div>
            <div class="sub-label">Administrator</div>
        </div>
    </div>
</div>

<footer class="footer-line">
    <span class="left-text">PRS FORM Revised 2012</span>
    <!--<span class="right-text">DBC_2025-PCU-FRM-01 03/04/25</span>-->
</footer>

</div>
</body>
</html>