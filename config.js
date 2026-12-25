// Replace these two values with your Supabase Project URL and Anon Public Key
// Found in Supabase Dashboard -> Project Settings -> API
const SUPABASE_URL = "https://gczplkpaaqjfvwiehkqg.supabase.co";
const SUPABASE_ANON_KEY = "sb_publishable_ev4_Ie7zyOb-Uv07s7XzrA_9oIJ5S0v";

const supabaseClient =
  SUPABASE_URL.includes("YOUR_PROJECT_ID") || SUPABASE_ANON_KEY.includes("YOUR_PUBLIC_ANON_KEY")
    ? null
    : supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
