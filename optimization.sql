explain analyze
select client_name, product_name, order_date
from(
	select
		oc.name as client_name,
        op.product_name,
        op.product_category,
        oo.order_date,
        oc.status
    from opt_orders oo
    join opt_clients oc  on oo.client_id = oc.id
    join opt_products op on oo.product_id = op.product_id
) as subquery
where order_date  >= '2024-01-01'
	and status = 'active'
	and product_category = 'Category1'
order by order_date desc
limit 100;


explain analyze
with filtered_orders as (
select client_id, product_id, order_date
    from opt_orders
    where order_date >= '2024-01-01'
    order by order_date desc
)

select
    oc.name AS client_name,
    op.product_name,
    fo.order_date
from filtered_orders fo
join opt_clients oc on fo.client_id = oc.id
join opt_products op on fo.product_id = op.product_id
where oc.status = 'active'
  and op.product_category = 'Category1'
limit 100;

create index if not exists idx_my_orders_date_product
on opt_orders(order_date desc, product_id);

create index if not exists idx_my_orders_client_link
on opt_orders(client_id);

create index if not exists idx_my_clients_active_status
on opt_clients(status);

