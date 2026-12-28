USE lab_loan;

CREATE TABLE maintenance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    equipment_id INT NOT NULL,
    maintenance_date DATE NOT NULL,
    notes TEXT NOT NULL,
    cost DECIMAL(8,2) NOT NULL,

    FOREIGN KEY (equipment_id)
        REFERENCES equipment(id)
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Insert two maintenance records
INSERT INTO maintenance
(equipment_id, maintenance_date, notes, cost)
VALUES
(1, '2026-12-15',
 'Pemeriksaan kabel dan penyambung', 50.00),

(4, '2026-12-18',
 'Pemeriksaan Arduino Uno', 35.50);
