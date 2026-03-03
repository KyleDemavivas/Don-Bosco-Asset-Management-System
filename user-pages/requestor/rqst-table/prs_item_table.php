<style>
.date-range-container { display: flex; flex-wrap: wrap; gap: 10px; align-items: center; }
.label-from, .label-to { display: none; }
.label-range { display: block; font-size: 1.3rem; color: #FFF; white-space: nowrap; }
#minDatePR, #maxDatePR { margin-bottom: 0px; }
@media (max-width: 576px) { .modal-header { flex-direction: column; align-items: flex-start; }
 .modal-header h5 { margin-bottom: 10px; } 
 .modal-header .row { width: 100%; } 
 .modal-header .form-control { width: 100%; } 
 .label-from, .label-to { display: inline-block; font-size: 1rem; color: #FFF; } 
 .label-range { display: none; } }
</style>
<div class="col-12">
    <div class="card">
        <div class="modal-header bg-primary text-white" style="display: flex; justify-content: space-between; flex-wrap: wrap;">
            <h5 class="modal-title" id="prModalLabel">Purchase Requisitions</h5>
        </div>
        


        <div class="card-body">


    <div class="card-body">
      <div class="table-responsive">
        <table id="prsDetailsTable" class="table table-striped table-bordered">
          <thead>
            <tr>
              <!-- Add your column headers here -->
              <th>PRS No.</th>
              <th>Item Code</th>
              <th>Item Description</th>
              <th>Quantity</th>
              <th>Supplier</th>
              <th>Unit Price</th>
              <th>Total Price</th>
              <th>Status</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody id="prsDetailsTableBody">
            <!-- Dynamic rows will be injected here -->
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>
