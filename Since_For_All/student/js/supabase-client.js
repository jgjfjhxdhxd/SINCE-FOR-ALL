// Supabase SDK loader: try jsDelivr first (loaded by HTML), then Unpkg.
(function () {
  function initialize() {
    if (!window.supabase || !window.SFA_SUPABASE_URL || !window.SFA_SUPABASE_KEY) {
      throw new Error('تعذر تحميل مكتبة Supabase. تحقق من الإنترنت أو جرّب تحديث الصفحة.');
    }
    window.db = window.supabase.createClient(window.SFA_SUPABASE_URL, window.SFA_SUPABASE_KEY, {
      auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: true, storage: window.localStorage, storageKey: 'sfa-auth-session', flowType: 'pkce' }
    });
    window.sfaUser = null;
    window.sfaProfile = null;
    window.sfaWallet = null;
    window.sfaRefresh = async function () {
      // Read the persisted browser session first; getUser() requires a network round-trip
      // and can falsely make a valid login look unsuccessful on a temporary network error.
      const { data: sessionData, error: sessionError } = await db.auth.getSession();
      if (sessionError) throw sessionError;
      const user = sessionData?.session?.user || null;
      sfaUser = user;
      sfaProfile = null; sfaWallet = null;
      if (user) {
        let profile = null, pe = null;
        // The signup trigger creates the profile in the same transaction, but retry briefly
        // to tolerate replication/cache timing immediately after OTP confirmation.
        for (let attempt = 0; attempt < 3; attempt++) {
          const result = await db.from('profiles')
            .select('id,full_name,role,stage,grade,track').eq('id', user.id).maybeSingle();
          profile = result.data; pe = result.error;
          if (pe || profile) break;
          await new Promise(resolve => setTimeout(resolve, 250));
        }
        if (pe) throw pe;
        if (profile) sfaProfile = profile;
        const { data: wallet, error: we } = await db.from('wallets')
          .select('balance').eq('user_id', user.id).maybeSingle();
        if (we) throw we;
        if (wallet) sfaWallet = wallet;
      }
      return { user, profile: sfaProfile, wallet: sfaWallet };
    };
    db.auth.onAuthStateChange((event, session) => {
      if (event === 'SIGNED_OUT') { window.sfaUser=null; window.sfaProfile=null; window.sfaWallet=null; }
      else if (session?.user) { window.sfaUser=session.user; }
    });
    window.sfaLogout = async function () { const {error}=await db.auth.signOut(); if(error) throw error; location.replace('index.html'); };
  }

  window.sfaReady = new Promise((resolve, reject) => {
    try {
      if (window.supabase) { initialize(); resolve(); return; }
      const fallback = document.createElement('script');
      fallback.src = 'https://unpkg.com/@supabase/supabase-js@2';
      fallback.onload = () => { try { initialize(); resolve(); } catch (e) { reject(e); } };
      fallback.onerror = () => reject(new Error('تعذر تحميل مكتبة Supabase من مصادرها. تحقق من الإنترنت أو إعدادات حجب المواقع.'));
      document.head.appendChild(fallback);
    } catch (e) { reject(e); }
  });
})();
