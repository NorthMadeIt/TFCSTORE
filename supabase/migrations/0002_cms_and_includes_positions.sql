CREATE TABLE IF NOT EXISTS public.product_includes (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  product_id UUID NOT NULL REFERENCES public.products(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  description TEXT,
  position INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_product_includes_product ON public.product_includes(product_id);

ALTER TABLE public.product_includes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Product includes are viewable by everyone"
  ON public.product_includes FOR SELECT USING (true);
