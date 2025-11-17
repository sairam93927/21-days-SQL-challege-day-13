-- Question: Create a comprehensive report showing patient_id, patient name, age, service, and the 
-- total number of staff members available in their service.
-- Only include patients from services that have more than 5 staff members. Order by number of
-- staff descending, then by patient name.
SELECT p.patient_id,p.name AS patient_name,p.age,p.service,sc.staff_count
FROM patients p
INNER JOIN (
    SELECT service,COUNT(*) AS staff_count FROM staff GROUP BY service ) sc
    ON p.service = sc.service
WHERE sc.staff_count > 5
ORDER BY sc.staff_count DESC, patient_name ASC;
