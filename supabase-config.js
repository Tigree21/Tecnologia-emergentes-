// =====================================================
// ShopVerse — Supabase Client Configuration
// =====================================================
// INSTRUCCIONES:
// 1. Ve a https://supabase.com → Project Settings → API
// 2. Copia tu "Project URL" y "anon public key"
// 3. Reemplaza los valores abajo
// 4. NUNCA subas la service_role key al frontend
// =====================================================

const SUPABASE_URL = 'https://XXXXXXXXXXXX.supabase.co'
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inh4eHh4eHh4eHh4eHh4eHh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDEyMzQ1NjcsImV4cCI6MjA1NjgxMDU2N30.xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx'

// NO tocar desde aquí — carga dinámica del SDK
async function initSupabase() {
  if (window.supabaseClient) return window.supabaseClient

  const { createClient } = await import('https://esm.sh/@supabase/supabase-js@2')
  window.supabaseClient = createClient(SUPABASE_URL, SUPABASE_ANON_KEY)
  return window.supabaseClient
}
