-- Restrict contractor profile writes to user-editable fields.
-- RLS already limits rows to the profile owner; verified remains server-managed.
revoke all privileges on table public.contractor_profiles from authenticated;
grant select on table public.contractor_profiles to authenticated;
grant insert (user_id,company_name,contact_name,phone,plz,city,trades,updated_at)
  on table public.contractor_profiles to authenticated;
grant update (user_id,company_name,contact_name,phone,plz,city,trades,updated_at)
  on table public.contractor_profiles to authenticated;
