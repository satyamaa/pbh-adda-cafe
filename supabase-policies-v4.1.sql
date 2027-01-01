-- PBH Adda Cafe V4.1: minimum policies for public menu + customer order submission
-- Run this AFTER the original V4 schema script.
-- Admin CRUD should be protected with Supabase Auth/RLS before production.

create policy "Public can create customers"
on public.customers for insert to anon, authenticated
with check (true);

create policy "Public can read own customer by phone is not enabled"
on public.customers for select to anon, authenticated
using (false);

create policy "Public can create orders"
on public.orders for insert to anon, authenticated
with check (true);

create policy "Public can create order items"
on public.order_items for insert to anon, authenticated
with check (true);

create policy "Public can read active coupons"
on public.coupons for select to anon, authenticated
using (is_active = true);

create policy "Public can read active tables"
on public.cafe_tables for select to anon, authenticated
using (is_active = true);

-- Do not add public SELECT policies for customers, orders, order_items or loyalty_points.
