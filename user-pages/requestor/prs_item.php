<?php
session_start();

if (!isset($_SESSION['uaid']) || $_SESSION['status'] !== '1' || !in_array($_SESSION['modid'], [2,3,4,5])) {
    header("Location: ../../utilities/logout.php");
    exit();
}

include ('../../utilities/header.php');
include ('../../utilities/navbar.php');
?>

<div class="page-wrapper">
  <!-- Page header -->
  <div class="page-header d-print-none">
    <div class="container-xl">
      <div class="row g-2 align-items-center">
        <div class="col">
          <div class="page-pretitle">
            Requestor
          </div>
          <h2 class="page-title">
            PRS Per Item
          </h2>
                <p class="page-description" style="color: #6c757d; font-size: 0.9rem; margin-top: 5px;">
                    View and Review the Items Order through the PRS.
                </p>
        </div>
      </div>
    </div>
  </div>

  <!-- Page body -->
  <div class="page-body">
    <div class="container-xl">
      <div class="row row-deck row-cards">
                          <?php 
              include ('rqst-total/prs-total.php');
              include ('rqst-table/prs_item_table.php'); 
              include ('rqst-modals/modal.php');
              ?>
      </div>
    </div>
  </div>
</div>

<script src="../../dist/js/jquery-3.7.1.min.js"></script>
<link href="../../DataTables/datatables.min.css" rel="stylesheet">
<script src="../../DataTables/datatables.min.js"></script>
<script>
<?php include ('../../js/prs-item.js');  ?>
</script>
<?php
include ('../../utilities/footer.php');
include ('../../utilities/js.php');
?>
