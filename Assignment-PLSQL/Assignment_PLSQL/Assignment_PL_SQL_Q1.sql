SELECT 'CREATE TABLE ' || t.table_name || ' (' || CHR(10) ||
       LISTAGG(
         '  ' || c.column_name || ' ' || c.data_type ||
         CASE 
           -- Append length for character columns
           WHEN c.data_type IN ('CHAR', 'VARCHAR2', 'NCHAR', 'NVARCHAR2') THEN '(' || c.data_length || ')'
           -- For NUMBER, include precision and scale if available
           WHEN c.data_type = 'NUMBER' THEN 
                CASE 
                  WHEN c.data_precision IS NOT NULL AND c.data_scale IS NOT NULL 
                    THEN '(' || c.data_precision || ',' || c.data_scale || ')'
                  WHEN c.data_precision IS NOT NULL 
                    THEN '(' || c.data_precision || ')'
                  ELSE '' 
                END
           ELSE ''
         END ||
         -- Add NOT NULL if column is not nullable
         CASE WHEN c.nullable = 'N' THEN ' NOT NULL' ELSE '' END,
         ',' || CHR(10)
       ) WITHIN GROUP (ORDER BY c.column_id)
       || CHR(10) || ');' AS create_table_script
FROM user_tables t
JOIN user_tab_columns c ON t.table_name = c.table_name
WHERE t.table_name IN (
  'PACS_CARD_ASSC',
  'PACS_USER',
  'PACS_CARD',
  'PACS_ORDER_DETAIL',
  'PACS_ORDER',
  'PACS_PRODUCT',
  'PACS_CUSTOMER',
  'PACS_CUSTOMER_ADDRESS',
  'PACS_LOOKUP'
)
GROUP BY t.table_name;
 