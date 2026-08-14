-- Sample seed data for TFC Store
INSERT INTO public.categories (id, name, slug, description, position, active) VALUES
  ('11111111-1111-1111-1111-111111111111', 'Apparel', 'apparel', 'Clothing and wearables', 1, true),
  ('22222222-2222-2222-2222-222222222222', 'Accessories', 'accessories', 'Bags, hats, and more', 2, true),
  ('33333333-3333-3333-3333-333333333333', 'Home', 'home', 'Home goods', 3, true)
ON CONFLICT (slug) DO NOTHING;
