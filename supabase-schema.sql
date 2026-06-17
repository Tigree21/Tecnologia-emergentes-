-- =====================================================
-- ShopVerse — Supabase Schema
-- Ejecutar en Supabase SQL Editor (SQL Editor → New Query)
-- =====================================================

-- 1. TABLA PRINCIPAL: products
CREATE TABLE products (
  id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name          TEXT NOT NULL,
  description   TEXT,
  price         DECIMAL(10,2) NOT NULL,
  category      TEXT NOT NULL DEFAULT 'General',
  image_url     TEXT,
  featured      BOOLEAN DEFAULT false,
  created_at    TIMESTAMPTZ DEFAULT now(),
  updated_at    TIMESTAMPTZ DEFAULT now()
);

-- 2. ÍNDICES para búsqueda
CREATE INDEX idx_products_category ON products (category);
CREATE INDEX idx_products_featured ON products (featured) WHERE featured = true;
CREATE INDEX idx_products_created_at ON products (created_at DESC);

-- 3. TRIGGER: actualizar updated_at automáticamente
CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_products_updated_at
  BEFORE UPDATE ON products
  FOR EACH ROW EXECUTE FUNCTION update_updated_at();

-- 4. ROW LEVEL SECURITY (RLS)
ALTER TABLE products ENABLE ROW LEVEL SECURITY;

-- Política: cualquiera puede leer productos (público)
CREATE POLICY "products_select_public"
  ON products FOR SELECT
  USING (true);

-- Política: solo usuarios autenticados pueden insertar
CREATE POLICY "products_insert_auth"
  ON products FOR INSERT
  WITH CHECK (auth.role() = 'authenticated');

-- Política: solo usuarios autenticados pueden actualizar
CREATE POLICY "products_update_auth"
  ON products FOR UPDATE
  USING (auth.role() = 'authenticated');

-- Política: solo usuarios autenticados pueden eliminar
CREATE POLICY "products_delete_auth"
  ON products FOR DELETE
  USING (auth.role() = 'authenticated');

-- 5. HABILITAR REALTIME (publicación)
-- Ir a: Database → Replication → Source: "supabase_realtime"
-- Agregar la tabla "products" con Evento: INSERT/UPDATE/DELETE
-- O ejecutar:
BEGIN;
  DROP PUBLICATION IF EXISTS supabase_realtime;
  CREATE PUBLICATION supabase_realtime FOR TABLE products;
COMMIT;

-- =====================================================
-- DATOS DE EJEMPLO (opcional)
-- =====================================================
INSERT INTO products (name, description, price, category, image_url, featured) VALUES
  ('Oversized Linen Blazer', 'Relaxed-fit linen blazer in natural beige. Perfect for layering.', 189.00, 'Women', 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=400&q=80', true),
  ('Cashmere Crew Neck', 'Ultra-soft cashmere sweater in oatmeal. A timeless essential.', 245.00, 'Women', 'https://images.unsplash.com/photo-1593030761757-71fae45fa0e7?w=400&q=80', true),
  ('Wide-Leg Wool Trousers', 'Tailored wide-leg trousers in charcoal wool blend.', 159.00, 'Women', 'https://images.unsplash.com/photo-1578932750294-f5075e85f44a?w=400&q=80', false),
  ('Leather Crossbody Bag', 'Genuine cognac leather crossbody with adjustable strap.', 320.00, 'Accessories', 'https://images.unsplash.com/photo-1553546895-531931aa1aa8?w=400&q=80', true),
  ('Slim Fit Oxford Shirt', 'Classic white oxford in premium cotton poplin.', 128.00, 'Men', 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400&q=80', true),
  ('Silk Midi Dress', 'Floral-print silk midi dress with v-neckline.', 280.00, 'Women', 'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=400&q=80', false),
  ('Wool Overcoat', 'Double-breasted wool overcoat in camel.', 450.00, 'Men', 'https://images.unsplash.com/photo-1539533018447-63fcce2678e3?w=400&q=80', true),
  ('Gold Hoop Earrings', '14k gold-filled medium hoop earrings.', 85.00, 'Accessories', 'https://images.unsplash.com/photo-1635767798638-3e25273a8236?w=400&q=80', false);
