// =====================================================
// ShopVerse — Supabase Client Configuration
// =====================================================
// INSTRUCCIONES:
// 1. Ve a https://supabase.com → Project Settings → API
// 2. Copia tu "Project URL" y "anon public key"
// 3. Reemplaza los valores abajo
// 4. NUNCA subas la service_role key al frontend
// =====================================================

const SUPABASE_URL = 'https://qvowxclslpfrzofliesu.supabase.co'
const SUPABASE_ANON_KEY = 'sb_publishable_EApzkXykCWhI5hhTwsEQMQ_Espb0hBp'

// NO tocar desde aquí — carga dinámica del SDK
async function initSupabase() {
  if (window.supabaseClient) return window.supabaseClient

  const { createClient } = await import('https://esm.sh/@supabase/supabase-js@2')
  window.supabaseClient = createClient(SUPABASE_URL, SUPABASE_ANON_KEY)
  return window.supabaseClient
}
