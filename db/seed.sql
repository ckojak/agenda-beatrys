-- ============================================================================
-- Beatriz Macedo — dados iniciais (SEED)
-- Rode depois do schema e das migrations: psql "$DATABASE_URL" -f db/seed.sql
-- PREÇOS da tabela dela (prints da Agenda Ágil enviados pelo Carlos em 08/12/2026).
-- Durações são as dos prints — confirmar dias/horários reais com ela depois.
-- ============================================================================

-- Profissional inicial: a Beatriz. O id é fixo e é o mesmo usado na
-- migração db/migrations/2026-12-07-professionals.sql — os serviços abaixo
-- pertencem a ela. Novas profissionais são cadastradas no painel admin.
-- WhatsApp dela: +55 21 96666-2887 (informado pelo Carlos em 08/12/2026).
insert into public.professionals (id, name, title, active, sort_order, whatsapp)
values ('22222222-2222-2222-2222-222222222222', 'Beatriz Macedo', 'Lash designer', true, 1, '21966662887')
on conflict (id) do update set whatsapp = excluded.whatsapp;

-- Serviços (preços reais da tabela dela)
insert into public.services (name, description, price_cents, duration_minutes, is_active, sort_order, professional_id)
values
  ('Volume Brasileiro', 'Extensão de cílios com efeito volumoso e natural.', 14500, 120, true, 1, '22222222-2222-2222-2222-222222222222'),
  ('Volume 5D', 'Volume 5D com efeito marcante e cílios mais densos.', 13500, 120, true, 2, '22222222-2222-2222-2222-222222222222'),
  ('Volume Express', 'Volume express para um olhar marcante em menos tempo.', 10500, 60, true, 3, '22222222-2222-2222-2222-222222222222'),
  ('Volume Egípcio', 'Volume intenso e marcante para um olhar poderoso.', 17500, 120, true, 4, '22222222-2222-2222-2222-222222222222'),
  ('Volume Brasileiro Brown', 'Volume brasileiro em tom marrom, efeito natural.', 13500, 120, true, 5, '22222222-2222-2222-2222-222222222222'),
  ('Mega Brasileiro', 'Mega volume brasileiro para máximo impacto.', 18000, 120, true, 6, '22222222-2222-2222-2222-222222222222'),
  ('Designer c/ Henna', 'Design de sobrancelha com henna para realçar o olhar.', 3500, 45, true, 7, '22222222-2222-2222-2222-222222222222'),
  ('Tudo de Seda', 'Extensão de cílios com fios de seda.', 6500, 45, true, 8, '22222222-2222-2222-2222-222222222222'),
  ('Fox Eyes', 'Efeito fox eyes para um olhar alongado e marcante.', 14000, 120, true, 9, '22222222-2222-2222-2222-222222222222'),
  ('Capping Luxo', 'Capping luxo para um olhar sofisticado.', 20000, 120, true, 10, '22222222-2222-2222-2222-222222222222')
on conflict do nothing;

-- Horários de atendimento (placeholders — editar no painel admin)
-- weekday: 0 = Domingo ... 6 = Sábado
insert into public.business_hours (weekday, is_open, start_time, end_time)
values
  (0, false, '09:00', '18:00'), -- Domingo: fechado
  (1, true,  '09:00', '18:00'), -- Segunda
  (2, true,  '09:00', '18:00'), -- Terça
  (3, true,  '09:00', '18:00'), -- Quarta
  (4, true,  '09:00', '18:00'), -- Quinta
  (5, true,  '09:00', '18:00'), -- Sexta
  (6, true,  '09:00', '18:00')  -- Sábado
on conflict (weekday) do nothing;
