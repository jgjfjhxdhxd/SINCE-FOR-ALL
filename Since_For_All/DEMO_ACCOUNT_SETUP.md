# Since For All — Demo student account

This test account was agreed for checking sign-in, student profiles, wallet purchases, and course access.

- Email: `mohamed.ahmed.demo@sinceforall.test`
- Password: `Mohamed@2026SFA`
- Display name: محمد أحمد
- Role: student
- Stage: prep
- Grade: 3
- Track: general
- Initial wallet balance: 50,000 EGP

## Create the Auth user once

Supabase Dashboard → Authentication → Users → Add user.
Create the user with the email and password above, and mark/confirm the email as confirmed because `.test` is a reserved testing domain and cannot receive mail. Then run the SQL below in SQL Editor.

```sql
do $$
declare
  v_uid uuid;
begin
  select id into v_uid
  from auth.users
  where lower(email)=lower('mohamed.ahmed.demo@sinceforall.test');

  if v_uid is null then
    raise exception 'Create the demo user in Supabase Authentication first.';
  end if;

  update public.profiles
  set full_name='محمد أحمد', role='student', stage='prep', grade=3, track='general'
  where id=v_uid;

  if not found then
    raise exception 'Student profile row was not created by the Auth trigger.';
  end if;

  insert into public.wallets(user_id,balance)
  values(v_uid,50000)
  on conflict(user_id) do update set balance=excluded.balance;
end $$;
```

This is a test-only account. Do not use it as a real student's account. The setup SQL intentionally funds the wallet to 50,000 EGP when run.
