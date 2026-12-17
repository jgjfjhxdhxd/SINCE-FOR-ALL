-- Since For All — one-time demo student provisioning
-- Admin-only SQL. The demo Auth account must already exist.
-- Never put a service-role key or this SQL in frontend code.

do $$
declare
  v_email text := 'nenon5170@gmail.com';
  v_uid uuid;
begin
  select id into v_uid
  from auth.users
  where lower(email)=lower(v_email);

  if v_uid is null then
    raise exception 'The demo Auth account does not exist. Create it from the student signup page first.';
  end if;

  update public.profiles
  set full_name='محمد أحمد', role='student', stage='prep', grade=3, track='languages'
  where id=v_uid;

  insert into public.wallets(user_id,balance)
  values(v_uid,50000)
  on conflict(user_id) do nothing;

  -- Fund only an untouched zero-balance wallet; never reset a wallet after purchases.
  update public.wallets
  set balance=50000
  where user_id=v_uid and balance=0;
end $$;

-- Current demo account has already been created and funded with 50,000 EGP.
-- Do not run this block again after purchase testing unless the balance is intentionally reset.
