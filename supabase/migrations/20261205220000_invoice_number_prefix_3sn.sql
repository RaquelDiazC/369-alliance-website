-- Invoice numbers carry the company's new name: 3SN-00001 (was 369-00001). No invoice had been issued when
-- this was changed (05.12.2026), so the series starts clean. The sequence itself is not touched.
create or replace function public.next_invoice_number() returns text
language sql
as $function$
  select '3SN-' || lpad(nextval('invoice_number_seq')::text, 5, '0');
$function$;
