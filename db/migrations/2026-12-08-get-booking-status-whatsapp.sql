-- ============================================================================
-- get_booking_status() passa a devolver o WhatsApp da profissional
-- (08/12/2026 — cópia do site da Rafinha; na produção da Rafinha a função
-- já devolve esse campo, mas nenhuma migration o incluía: o
-- deposit-config recriou a função sem ele. Aqui fica registrado.)
-- Corpo idêntico ao de db/migrations/2026-12-07-deposit-config.sql,
-- acrescido de 'professional_whatsapp', pr.whatsapp.
-- ============================================================================
create or replace function public.get_booking_status(p_booking_id uuid)
returns jsonb
language sql
as $$
  select jsonb_build_object(
    'booking_id', b.id,
    'status', b.status,
    'deposit_status', b.deposit_status,
    'payment_method', b.payment_method,
    'payment_kind', b.payment_kind,
    'professional_id', b.professional_id,
    'professional_name', pr.name,
    'professional_whatsapp', pr.whatsapp,
    'service_name', s.name,
    'service_price_cents', s.price_cents,
    'deposit_amount_cents', b.deposit_amount_cents,
    'booking_date', to_char(b.booking_date, 'YYYY-MM-DD'),
    'start_time', to_char(b.start_time, 'HH24:MI'),
    'end_time', to_char(b.end_time, 'HH24:MI'),
    'expires_at', b.expires_at,
    'mp_payment_id', b.mp_payment_id,
    'pix_qr_code_base64', case when b.status = 'pending' then b.pix_qr_code_base64 end,
    'pix_copy_paste', case when b.status = 'pending' then b.pix_copy_paste end
  )
  from public.bookings b
  join public.services s on s.id = b.service_id
  left join public.professionals pr on pr.id = b.professional_id
  where b.id = p_booking_id;
$$;
