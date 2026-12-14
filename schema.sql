create table if not exists public.entitlements (user_id uuid primary key references auth.users(id) on delete cascade, plan text not null default 'free' check(plan in ('free','pro','business')));
create table if not exists public.monthly_usage (user_id uuid references auth.users(id) on delete cascade, month date not null, used integer not null default 0, primary key(user_id,month));
alter table public.entitlements enable row level security;
alter table public.monthly_usage enable row level security;
create or replace function public.claim_request(p_user uuid) returns jsonb language plpgsql security definer set search_path = public as $$
declare cap integer; n integer; m date := date_trunc('month', now() at time zone 'UTC')::date;
begin
select case plan when 'pro' then 300 when 'business' then 1000 else 10 end into cap from public.entitlements where user_id=p_user;
cap := coalesce(cap,10);
insert into public.monthly_usage(user_id,month,used) values(p_user,m,0) on conflict do nothing;
update public.monthly_usage set used=used+1 where user_id=p_user and month=m and used<cap returning used into n;
return jsonb_build_object('allowed',n is not null,'used',coalesce(n,cap),'limit',cap);
end; $$;
revoke all on function public.claim_request(uuid) from public, anon, authenticated;
grant execute on function public.claim_request(uuid) to service_role;
