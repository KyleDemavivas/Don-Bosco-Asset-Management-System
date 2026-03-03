function LoadPRSdetails() {
    fetch('../custodian/custodian-fetch/fetch_prs_details.php', {
        method: 'GET',
        headers: {
            'X-Requested-With': 'XMLHttpRequest'
        }
    })
    .then(response => response.json())
    .then(data => {
        if ($.fn.DataTable.isDataTable('#prsDetailsTable')) {
            $('#prsDetailsTable').DataTable().destroy();
        }

        const prsDetailsTableBody = document.getElementById('prsDetailsTableBody');
        prsDetailsTableBody.innerHTML = '';

        data.forEach(item => {
            let status = item.status;
            let statusClass = '';
            let statusText = '';
            let textColorClass = '';

            const prsQty = parseFloat(item.quantity || 0);
            const rrQty = parseFloat(item.rr_quantity || 0);

            if (item.rr_status === 'received') {
                if (rrQty === prsQty) {
                    status = '2'; // Completed
                } else {
                    status = '3'; // Incomplete
                }
            }

            if (status === '1') {
                statusClass = 'bg-warning';
                textColorClass = 'text-white';
                statusText = 'Processing';
            } else if (status === '2') {
                statusClass = 'bg-success';
                textColorClass = 'text-white';
                statusText = 'Completed';
            } else if (status === '3') {
                statusClass = 'bg-warning';
                textColorClass = 'text-white';
                const pendingQty = prsQty - rrQty;
                statusText = `Pending: ${pendingQty}`;
            } else if (status === '0') {
                statusClass = 'bg-danger';
                textColorClass = 'text-white';
                statusText = 'Canceled';
            } else {
                statusClass = 'bg-secondary';
                textColorClass = 'text-white';
                statusText = 'Unknown';
            }

            prsDetailsTableBody.innerHTML += `
                <tr>
                    <td>${item.prs_code}</td>
                    <td>${item.item_code}</td>
                    <td>${item.item_description}</td>
                    <td>${item.quantity}</td>
                   <td>${item.supplier && item.supplier.trim() !== "" ? item.supplier : "No Supplier"}</td>
                    <td>${item.unit_price}</td>
                    <td>${item.total_price}</td>
                    <td><span class="badge ${statusClass} ${textColorClass}">${statusText}</span></td>
                    <td>
                        <button class="btn btn-sm btn-primary" onclick="viewPRSDetails('${item.prs_code}')">View</button>
                        <!--<button class="btn btn-sm btn-secondary" onclick="openCancelModal(${item.prsdetails_id})">Cancel</button>-->
                    </td>
                </tr>`;
        });

        $('#prsDetailsTable').DataTable({
            responsive: true,
            paging: true,
            searching: true,
            ordering: true,
            order: [[0, 'desc']],
            columnDefs: [
                { targets: [8], orderable: false }
            ],
            dom: `
                <'row mb-3'<'col-sm-3'l><'col-sm-6 text-center'B><'col-sm-3 d-flex justify-content-end'f>>
                <'row'<'col-sm-12'tr>>
                <'row mt-2'<'col-sm-5 d-flex align-items-center'i><'col-sm-7 d-flex justify-content-end'p>>
            `,
            buttons: [
                {
                    extend: 'pdfHtml5',
                    className: 'btn btn-outline-secondary btn-sm',
                    text: 'PDF',
                    title: 'Purchase Requisition Details',
                    exportOptions: {
                        columns: ':not(:last-child)'
                    }
                },
                {
                    extend: 'excel',
                    className: 'btn btn-outline-secondary btn-sm',
                    text: 'Excel',
                    title: 'Purchase Requisition Details',
                    exportOptions: {
                        columns: ':not(:last-child)'
                    }
                }
            ],
            lengthMenu: [10, 25, 50, 100],
            language: {
                search: "_INPUT_",
                searchPlaceholder: "Search Items or Status..."
            }
        });
    })
    .catch(error => {
        console.error('Error fetching PRS details:', error);
    });
}

function viewPRSDetails(prsCode) {
    	// Load the details form in the modal
    	const iframe = document.getElementById('prsDetailsFrame');
    	iframe.src = `rqst-modals/prs_invoice.php?prs_code=${prsCode}`;

    	// Show the modal
    	const modalElement = document.getElementById('viewDetailsModal');
    	const modal = new bootstrap.Modal(modalElement);
    	modal.show();
}


function printContent()
{
	const iframe = document.getElementById('prsDetailsFrame');
	if (iframe)
	{
		iframe.contentWindow.print();
	}
	else
	{
		console.error("Iframe not found");
	}
}

function setupCardFilters() {
	const titleElement = document.getElementById("prModalLabel");

	// Card elements
	const cards = {
		pending: document.getElementById("prsItemIncomingCard"),
		approved: document.getElementById("prsItemCompletedCard"),
		rejected: document.getElementById("prsItemCanceledCard"),
		total: document.getElementById("prsItemTotalCard")
	};

	// Utility to reset all card borders
	function resetCardBorders() {
		Object.values(cards).forEach(card => {
			if (card) card.style.border = "none";
		});
	}

	// Attach listeners only if element exists
	if (cards.pending) {
		cards.pending.addEventListener("click", function () {
			filterTableByStatus("Processing|Pending");
			titleElement.textContent = "For Administrator Approval";
			resetCardBorders();
			this.style.border = "2px solid #007bff";
		});
	}

	if (cards.rejected) {
		cards.rejected.addEventListener("click", function () {
			filterTableByStatus("Canceled");
			titleElement.textContent = "All Rejected Requisitions";
			resetCardBorders();
			this.style.border = "2px solid #007bff";
		});
	}

	if (cards.approved) {
		cards.approved.addEventListener("click", function () {
			filterTableByStatus("Completed");
			titleElement.textContent = "Approved Purchase Requisitions";
			resetCardBorders();
			this.style.border = "2px solid #007bff";
		});
	}

	if (cards.total) {
		cards.total.addEventListener("click", function () {
			filterTableByStatus("");
			titleElement.textContent = "All Items per PRS";
			resetCardBorders();
			this.style.border = "2px solid #007bff";
		});
	}
}

function filterTableByStatus(status) {
	const table = $("#prsDetailsTable").DataTable();
	table.column(7).search(status, true, false).draw(); // regex search
}

$(document).ready(function () {
	LoadPRSdetails();
	setupCardFilters(); // safe init
});
