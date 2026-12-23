SELECT COALESCE(s.account_id,t.account_id) account_id,
 CASE WHEN t.account_id IS NULL THEN 'Missing in target' WHEN s.account_id IS NULL THEN 'Missing in source'
      WHEN ABS(s.balance-t.balance)>0.01 THEN 'Value break' ELSE 'Matched' END break_type,
 s.balance source_balance, t.balance target_balance, ROUND(COALESCE(s.balance,0)-COALESCE(t.balance,0),2) diff
FROM source_balances s LEFT JOIN target_balances t ON s.account_id=t.account_id
UNION ALL SELECT t.account_id,'Missing in source',NULL,t.balance,-t.balance FROM target_balances t
LEFT JOIN source_balances s ON s.account_id=t.account_id WHERE s.account_id IS NULL;
