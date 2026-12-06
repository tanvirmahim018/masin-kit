-- MASIN KIT: run this first in Supabase > SQL Editor, then seed.sql
create table settings(id int primary key default 1 check(id=1),name text,tag text,note text,wa text,email text,loc text,bkash text,dhaka int default 80,outside int default 130,logo text,banner text,qr text);
create table categories(id text primary key default gen_random_uuid()::text,name text not null,sort int default 0);
create table products(id text primary key default gen_random_uuid()::text,name text not null,cat text references categories(id) on delete set null,price numeric not null default 0,old_price numeric default 0,stock int default 0,sizes text[] default '{}',colors text[] default '{}',fabric text default '',descr text default '',imgs text[] default '{}',active boolean default true,created_at timestamptz default now());
create table orders(id bigint generated always as identity primary key,created_at timestamptz default now(),name text,phone text,address text,zone text,pay text,trx text,note text,items jsonb,subtotal numeric,delivery numeric,total numeric,status text default 'pending');
create table admins(email text primary key);

create function is_admin() returns boolean language sql stable security definer set search_path=public as
$$ select exists(select 1 from admins where lower(email)=lower(coalesce(auth.jwt()->>'email',''))) $$;

alter table settings enable row level security;alter table categories enable row level security;alter table products enable row level security;alter table orders enable row level security;alter table admins enable row level security;
create policy "read" on settings for select using(true);
create policy "admin" on settings for all using(is_admin()) with check(is_admin());
create policy "read" on categories for select using(true);
create policy "admin" on categories for all using(is_admin()) with check(is_admin());
create policy "read" on products for select using(active or is_admin());
create policy "admin" on products for all using(is_admin()) with check(is_admin());
create policy "admin" on orders for all using(is_admin()) with check(is_admin());
create policy "admin" on admins for select using(is_admin());

-- Customers cannot touch orders directly; they call this function. Prices and totals are computed here, never trusted from the browser.
create function place_order(p_name text,p_phone text,p_address text,p_zone text,p_pay text,p_trx text,p_note text,p_items jsonb) returns bigint language plpgsql security definer set search_path=public as $$
declare it jsonb;pr products;sub numeric:=0;fee numeric;lst jsonb:='[]';oid bigint;q int;
begin
 if coalesce(trim(p_name),'')='' or coalesce(trim(p_address),'')='' or length(regexp_replace(coalesce(p_phone,''),'\D','','g'))<11 then raise exception 'Invalid name, phone or address'; end if;
 if p_pay not in('bkash','cod') or (p_pay='bkash' and coalesce(trim(p_trx),'')='') then raise exception 'Invalid payment details'; end if;
 if jsonb_typeof(p_items)<>'array' or jsonb_array_length(p_items)=0 or jsonb_array_length(p_items)>50 then raise exception 'Cart is empty'; end if;
 for it in select value from jsonb_array_elements(p_items) loop
  q:=least(greatest(coalesce((it->>'qty')::int,1),1),20);
  select * into pr from products where id=it->>'id' and active for update;
  if not found or pr.stock<q then raise exception 'Out of stock: %',coalesce(pr.name,'item'); end if;
  update products set stock=stock-q where id=pr.id;
  sub:=sub+pr.price*q;
  lst:=lst||jsonb_build_object('id',pr.id,'name',pr.name,'price',pr.price,'qty',q,'size',left(coalesce(it->>'size',''),20),'color',left(coalesce(it->>'color',''),30));
 end loop;
 select case when p_zone='dhaka' then dhaka else outside end into fee from settings where id=1;
 insert into orders(name,phone,address,zone,pay,trx,note,items,subtotal,delivery,total) values(left(p_name,100),left(p_phone,20),left(p_address,300),case when p_zone='dhaka' then 'dhaka' else 'out' end,p_pay,left(coalesce(p_trx,''),40),left(coalesce(p_note,''),300),lst,sub,coalesce(fee,0),sub+coalesce(fee,0)) returning id into oid;
 return oid;
end $$;

insert into storage.buckets(id,name,public) values('media','media',true) on conflict do nothing;
create policy "media read" on storage.objects for select using(bucket_id='media');
create policy "media admin write" on storage.objects for all using(bucket_id='media' and is_admin()) with check(bucket_id='media' and is_admin());
