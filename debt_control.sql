SELECT 
    contract_number AS Номер_договора,
    client_name AS Клиент,
    total_amount AS Сумма_договора,
    COALESCE(SUM(payment_amount), 0) AS Уже_оплачено,
    (total_amount - COALESCE(SUM(payment_amount), 0)) AS Остаток_долга
FROM contracts
LEFT JOIN payments ON contracts.contract_id = payments.contract_id
WHERE payment_due_date < CURRENT_DATE  -- срок оплаты уже прошел
GROUP BY contract_number, client_name, total_amount
HAVING (total_amount - COALESCE(SUM(payment_amount), 0)) > total_amount * 0.5
ORDER BY Остаток_долга DESC;
