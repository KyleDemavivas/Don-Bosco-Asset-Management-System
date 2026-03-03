<div class="col-sm-6 col-lg-3">
  <div class="card card-sm" id="prsItemTotalCard">
    <div class="card-body">
      <div class="row align-items-center">
        <div class="col-auto">
          <span class="bg-primary text-white avatar">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
              viewBox="0 0 24 24" fill="none" stroke="currentColor"
              stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
              class="icon icon-tabler icons-tabler-outline icon-tabler-notes">
              <path stroke="none" d="M0 0h24v24H0z" fill="none"/>
              <path d="M5 3m0 2a2 2 0 0 1 2 -2h10a2 2 0 0 1 2 2v14a2 2 0 0 1 -2 2h-10a2 2 0 0 1 -2 -2z" />
              <path d="M9 7l6 0" />
              <path d="M9 11l6 0" />
              <path d="M9 15l4 0" />
            </svg>
          </span>
        </div>
        <div class="col">
          <div class="h1 mb-0 me-2">
            <span id="prsItemTotal"><?php echo $stats['total_prs'] ?? 0; ?></span>
          </div>
          <div class="text-secondary">
            Total Items Per PRS
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<div class="col-sm-6 col-lg-3">
  <div class="card card-sm" id="prsItemCompletedCard">
    <div class="card-body">
      <div class="row align-items-center">
        <div class="col-auto">
          <span class="bg-success text-white avatar">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
              viewBox="0 0 24 24" fill="none" stroke="currentColor"
              stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
              class="icon icon-tabler icons-tabler-outline icon-tabler-file-dots">
              <path stroke="none" d="M0 0h24v24H0z" fill="none"/>
              <path d="M14 3v4a1 1 0 0 0 1 1h4" />
              <path d="M17 21h-10a2 2 0 0 1 -2 -2v-14a2 2 0 0 1 2 -2h7l5 5v11a2 2 0 0 1 -2 2z" />
              <path d="M9 14v.01" />
              <path d="M12 14v.01" />
              <path d="M15 14v.01" />
            </svg>
          </span>
        </div>
        <div class="col">
          <div class="h1 mb-0 me-2">
            <span id="prsItemCompleted"><?php echo $stats['completed_items'] ?? 0; ?></span>
          </div>
          <div class="text-secondary">
            Completed Purchase Item
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<div class="col-sm-6 col-lg-3">
  <div class="card card-sm" id="prsItemIncomingCard">
    <div class="card-body">
      <div class="row align-items-center">
        <div class="col-auto">
          <span class="bg-warning text-white avatar">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
              viewBox="0 0 24 24" fill="none" stroke="currentColor"
              stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
              class="icon icon-tabler icons-tabler-outline icon-tabler-file-check">
              <path stroke="none" d="M0 0h24v24H0z" fill="none"/>
              <path d="M14 3v4a1 1 0 0 0 1 1h4" />
              <path d="M17 21h-10a2 2 0 0 1 -2 -2v-14a2 2 0 0 1 2 -2h7l5 5v11a2 2 0 0 1 -2 2z" />
              <path d="M9 15l2 2l4 -4" />
            </svg>
          </span>
        </div>
        <div class="col">
          <div class="h1 mb-0 me-2">
            <span id="prsItemIncoming">
            <?php echo (int)($stats['incoming_items'] ?? 0) + (int)($stats['pending_prs'] ?? 0); ?>
            </span>
          </div>
          <div class="text-secondary">
            Incoming Items
          </div>
        </div>
      </div>
    </div>
  </div>
</div>


<div class="col-sm-6 col-lg-3">
  <div class="card card-sm" id="prsItemCanceledCard">
    <div class="card-body">
      <div class="row align-items-center">
        <div class="col-auto">
          <span class="bg-danger text-white avatar">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
              viewBox="0 0 24 24" fill="none" stroke="currentColor"
              stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
              class="icon icon-tabler icon-tabler-ban">
              <path stroke="none" d="M0 0h24v24H0z" fill="none"/>
              <path d="M5.636 5.636l12.728 12.728" />
              <path d="M5.636 18.364l12.728 -12.728" />
            </svg>
          </span>
        </div>
        <div class="col">
          <div class="h1 mb-0 me-2">
            <span id="prsItemCanceled"><?php echo $stats['canceled_items'] ?? 0; ?></span>
          </div>
          <div class="text-secondary">
            Canceled Items
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<script>
async function loadPRSPerItemCounters() {
  try {
    const response = await fetch('rqst-fetch/fetch_prs_item.php');
    const data = await response.json();

    const total     = parseInt(data.total_prs ?? 0, 10);
    const completed = parseInt(data.completed_items ?? 0, 10);
    const incoming  = parseInt(data.incoming_items ?? 0, 10);
    const pending   = parseInt(data.pending_prs ?? 0, 10);
    const canceled  = parseInt(data.canceled_items ?? 0, 10);

    document.getElementById('prsItemTotal').textContent     = total;
    document.getElementById('prsItemCompleted').textContent = completed;
    document.getElementById('prsItemIncoming').textContent  = incoming + pending;
    document.getElementById('prsItemCanceled').textContent  = canceled;
  } catch (err) {
    console.error('Error loading counters:', err);
  }
}


document.addEventListener('DOMContentLoaded', loadPRSPerItemCounters);
setInterval(loadPRSPerItemCounters, 60000);
</script>
