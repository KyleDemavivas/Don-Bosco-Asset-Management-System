<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Receiving Report</title>
<style>
/* CSS to replicate the design from the first image */
body { margin: 0; padding: 0; display: flex; justify-content: center; background: #f4f4f4; font-family: 'Times New Roman', Times, serif; }
.rr-slip { width: 210mm; padding: 20px; background: white; box-shadow: 0 0 10px rgba(0,0,0,0.1); box-sizing: border-box; }
.header-section { display: flex; align-items: center; justify-content: space-between; padding-bottom: 10px; margin-bottom: 15px; }
.header-section .logos { display: flex; align-items: center; }
.header-section img { max-height: 120px; margin: 0 10px; }
.header-section .right-logo { margin-left: 0; margin-right: 20px; }
.company-info { flex-grow: 1; text-align: left; }
.company-info h2 { margin: 0; font-size: 2.1em; font-weight: bold; }
.company-info p { margin: 1px 0; font-size: .8em; line-height: 1.2; font-family: Arial, Helvetica, sans-serif; font-weight: bold ; }
.rr-slip h1 { text-align: center; font-size: 1.5em; margin: 10px 0; font-weight: bold; }
.rr-slip h1 span { color: red; margin-left: 10px; font-family: Arial, Helvetica, sans-serif; }
.rr-header { display: flex; justify-content: space-between; margin-bottom: 5px; font-size: 0.9em; font-family: Arial, Helvetica, sans-serif; }
.rr-header span { font-weight: normal; border-bottom: 1px solid black; padding: 0 5px; display: inline-block; min-width: 150px; }
.rr-table { width: 100%; border-collapse: collapse; margin-top: 15px; font-size: 0.9em; }
.rr-table th, .rr-table td { border: 1px solid black; padding: 6px; text-align: center; vertical-align: top; }
.rr-table th { background-color: #f0f0f0; }
.status-canceled { color: gray; font-style: italic; }
.rr-footer { display: flex; justify-content: space-between; margin-top: 20px; font-size: 0.9em; }
.rr-footer div { flex-basis: 48%; }
.rr-footer span { border-bottom: 1px solid black; padding: 0 5px; display: block; min-height: 15px; }
.rr-footer .received-by { min-width: 200px; }
.rr-footer .department { text-align: right; }
.rr-signatures { display: flex; justify-content: space-between; margin-top: 30px; }
.rr-signatures div { text-align: center; }
.rr-signatures p { margin: 5px 0 0; font-size: 0.8em; }
.control-number { text-align: right; margin-top: 10px; font-size: 0.6em; }
.rr-no-display { font-size: 1.2em; color: red; margin-left: 15px; }
@media print { @page { size: portrait; margin: 10mm; } body { background: white; } .rr-slip { box-shadow: none; width: 100%; max-width: none; } }
</style>
</head>
<body>
<?php
require_once '../../../core/dbsys.ini';
if (isset($_GET['rr_no'])) {
    $rrNo = $_GET['rr_no'];
    $stmt = $db->prepare("SELECT * FROM dbpis_get_rr WHERE rr_no = :rr_no");
    $stmt->bindParam(':rr_no', $rrNo);
    $stmt->execute();
    $rrData = $stmt->fetch(PDO::FETCH_ASSOC);
    $itemStmt = $db->prepare("SELECT * FROM dbpis_get_rr WHERE rr_no = :rr_no");
    $itemStmt->bindParam(':rr_no', $rrNo);
    $itemStmt->execute();
    $rrItems = $itemStmt->fetchAll(PDO::FETCH_ASSOC);
} else {
    echo "No RR number provided.";
    exit;
}
?>
<div class="rr-slip">
    <div class="header-section">
        <img src="../../../static/dbclogo.png" alt="Logo">
        <div class="company-info">
            <h2>DON BOSCO COLLEGE, INC.</h2>
            <p>Canlubang, Calamba City, Laguna</p>
            <p>Tel. Nos.: (049) 549-1778; (049) 549-2307; (049) 549-2782</p>
            <p>Website:  <u>www@donboscocanlubang.edu.ph</u></p>
            <p>Non-Vat Reg. TIN: 000-422-649-000</p>
        </div>
        <img src="../../../static/dbclogo2.png" alt="Right Logo" class="right-logo">
    </div>
    <div style="text-align: center; position: relative;">
<h1>
    RECEIVING REPORT 
    <span>
        0<?php echo $rrData['rr_no']; ?>
    </span>
</h1>
    </div>
<div class="rr-header" style="margin-top: 20px; display: flex; justify-content: space-between; text-transform: uppercase; font-weight: bold;">
    <div style="flex: 1; display: flex; flex-direction: column;">
        <div style="display: flex; align-items: baseline;">
            <div>Received From:</div>
            <span style="display: inline-block; flex-grow: 1; border-bottom: 1px solid black; margin-left: 5px; font-weight: normal; text-transform: none; font-size: 1.1em;">
                <?php echo $rrData['received_from']; ?>
            </span>
        </div>
        <div style="text-align: left; font-size: 0.9em; font-weight: bold; text-transform: none; margin-top: 2px; margin-left: 20px;">
            (SUPPLIER)
        </div>
    </div>
    <div style="flex: 1; display: flex; justify-content: flex-end; align-items: baseline;">
        <div>Date Received:</div>
        <span style="display: inline-block; flex-grow: 1; border-bottom: 1px solid black; margin-left: 5px; font-weight: normal; text-transform: none; font-size: 1.1em;">
            <?php echo $rrData['date_received']; ?>
        </span>
    </div>
</div>

<div class="rr-header" style="display: flex; justify-content: space-between; text-transform: uppercase; font-weight: bold;">
    <div style="flex: 1; display: flex; align-items: baseline;">
        <div>Invoice No.:</div>
        <span style="display: inline-block; flex-grow: 1; border-bottom: 1px solid black; margin-left: 5px; font-weight: normal; text-transform: none; font-size: 1.1em;">
            <?php echo $rrData['invoice_no']; ?>
        </span>
    </div>
    <div style="flex: 1; display: flex; justify-content: flex-end; align-items: baseline;">
        <div>Invoice Date:</div>
        <span style="display: inline-block; flex-grow: 1; border-bottom: 1px solid black; margin-left: 5px; font-weight: normal; text-transform: none; font-size: 1.1em;">
            <?php echo $rrData['invoice_date']; ?>
        </span>
    </div>
</div>




    <table class="rr-table">
        <thead>
            <tr>
                <th>QUANTITY</th>
                <th>UNIT</th>
                <th>PARTICULARS</th>
                <th>UNIT PRICE</th>
                <th>AMOUNT</th>
            </tr>
        </thead>
        <tbody>
        <?php
        $numItems = count($rrItems);
        $maxRows = 20; // Adjusted for a fuller form similar to the image
        $grandTotal = 0;
        foreach ($rrItems as $index => $item):
            $isCanceled = $item['status'] == 'Canceled';
            if (!$isCanceled) { $grandTotal += $item['total_price']; }
            $rowClass = $isCanceled ? 'status-canceled' : '';
            $desc = $isCanceled ? '<del>' . $item['item_brand'] . ' - ' . $item['item_particular'] . '</del> (Canceled)' : $item['item_brand'] . ' - ' . $item['item_particular'];
        ?>
            <tr class="<?php echo $rowClass; ?>">
                <td><?php echo $item['quantity']; ?></td>
                <td><?php echo $item['unit']; ?></td>
                <td style="text-align: left;"><?php echo $desc; ?></td>
                <td>₱<?php echo number_format($item['unit_price'], 2); ?></td>
                <td>₱<?php echo number_format($item['total_price'], 2); ?></td>
            </tr>
        <?php endforeach; ?>
        <?php for ($i = $numItems; $i < $maxRows; $i++): ?>
            <tr><td>&nbsp;</td><td></td><td></td><td></td><td></td></tr>
        <?php endfor; ?>
        <tr>
            <td colspan="4" style="text-align: right; font-weight: bold; border-right: none;">TOTAL AMOUNT</td>
            <td style="font-weight: bold; border-left: none;">₱<?php echo number_format($grandTotal, 2); ?></td>
        </tr>
        </tbody>
    </table>
<div class="rr-footer" style="margin-top: 30px; display: flex; justify-content: flex-start; gap: 20px;">
    <!-- Purchase Order No. -->
    <div style="display: flex; align-items: baseline; white-space: nowrap; text-transform: uppercase; font-weight: bold;">
        PURCHASE ORDER NO.:
        <span style="flex-grow: 1; border-bottom: 1px solid black; font-weight: normal; margin-left: 5px; max-width: 400px;">
            <?php echo $rrData['po_no'] ?? ''; ?>
        </span>
    </div>
</div>

<div class="rr-footer" style="margin-top: 10px; display: flex; justify-content: flex-start; gap: 20px;">
    <!-- Purchase Requisition Slip No. -->
    <div style="display: flex; align-items: baseline; white-space: nowrap; text-transform: uppercase; font-weight: bold;">
        PURCHASE REQUISITION SLIP NO.:
        <span style="flex-grow: 1; border-bottom: 1px solid black; font-weight: normal; margin-left: 5px; max-width: 400px; margin-bottom: 20px;font-size: 1.3em; ">
            <?php echo $rrData['prs_no'] ?? ''; ?>
        </span>
    </div>
</div>


<div class="rr-footer" style="margin-top: 10px; display: flex; justify-content: space-between; gap: 40px;">
    <!-- Left: Received By -->
    <div style="flex: 1; text-transform: uppercase; font-weight: bold; display: flex; align-items: baseline; white-space: nowrap;">
        RECEIVED BY:
        <span style="flex-grow: 1; border-bottom: 1px solid black; font-weight: normal; margin-left: 5px; max-width: 400px; text-transform: none; font-size: 1.3em;">
            <?php echo $rrData['received_by']; ?>
        </span>
    </div>

    <!-- Right: Department -->
    <div style="flex: 0; text-transform: uppercase; font-weight: bold; display: flex; align-items: baseline; justify-content: flex-end; white-space: nowrap;">
        DEPARTMENT:
        <span style="display: inline-block; border-bottom: 1px solid black; min-width: 150px; font-weight: normal; margin-left: 5px; text-transform: none; font-size: 1.3em;">
            <?php echo $rrData['department']; ?>
        </span>
    </div>
</div>


<br>

<div class="control-number" style="text-align: right; margin-top: 5px; font-size: 0.5em;">
    DBC_2025-PCU-FRM-01 03/04/25
</div>

</div>
</body>
</html>