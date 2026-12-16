CREATE OR REPLACE FUNCTION trocville_fix_text(value text)
RETURNS text
LANGUAGE sql
IMMUTABLE
AS $$
  SELECT CASE
    WHEN value IS NULL THEN NULL
    WHEN value IN (chr(65533), chr(157)) THEN '—'
    ELSE replace(replace(value, chr(65533), 'é'), chr(157), 'é')
  END
$$;

UPDATE users SET
  first_name = trocville_fix_text(first_name),
  last_name = trocville_fix_text(last_name),
  main_city = trocville_fix_text(main_city);

UPDATE items SET
  title = trocville_fix_text(title),
  description = trocville_fix_text(description),
  city = trocville_fix_text(city);

UPDATE messages SET content = trocville_fix_text(content);

UPDATE categories SET name = trocville_fix_text(name);

DROP FUNCTION trocville_fix_text(text);
