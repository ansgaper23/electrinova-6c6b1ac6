CREATE TABLE IF NOT EXISTS public.app_images (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  url text NOT NULL,
  bucket text,
  created_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.app_images ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Public read app_images" ON public.app_images;
CREATE POLICY "Public read app_images" ON public.app_images
  FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS "Admin insert app_images" ON public.app_images;
CREATE POLICY "Admin insert app_images" ON public.app_images
  FOR INSERT TO authenticated WITH CHECK (true);

DROP POLICY IF EXISTS "Admin update app_images" ON public.app_images;
CREATE POLICY "Admin update app_images" ON public.app_images
  FOR UPDATE TO authenticated USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "Admin delete app_images" ON public.app_images;
CREATE POLICY "Admin delete app_images" ON public.app_images
  FOR DELETE TO authenticated USING (true);
