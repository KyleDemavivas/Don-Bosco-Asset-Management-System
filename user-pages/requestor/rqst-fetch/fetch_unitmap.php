<?php
require '../../../core/dbsys.ini';

// Fetch mapping from dbpis_unit
try {
    $stmt = $db->prepare("SELECT unit_id, itcat_type_id FROM dbpis_unit");
    $stmt->execute();
    $units = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // Convert to key-value: { unit_id: itcat_type_id }
    $unitTypeMap = [];
    foreach ($units as $u) {
        if ($u['itcat_type_id'] !== null) {
            $unitTypeMap[$u['unit_id']] = (int) $u['itcat_type_id'];
        }
    }

    echo json_encode($unitTypeMap);
} catch (PDOException $e) {
    echo json_encode([]);
    error_log("Database Error: " . $e->getMessage());
}
?>
