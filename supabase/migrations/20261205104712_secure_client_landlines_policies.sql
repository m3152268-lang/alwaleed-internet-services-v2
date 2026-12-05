drop policy if exists "authenticated users can manage client landlines" on public.client_landlines;
drop policy if exists "approved_users_read_only" on public.client_landlines;
drop policy if exists "owner_full_access" on public.client_landlines;
create policy "approved_users_read_only" on public.client_landlines
for select to authenticated using (public.is_approved_user());
create policy "owner_full_access" on public.client_landlines
for all to authenticated using (public.is_app_owner()) with check (public.is_app_owner());
