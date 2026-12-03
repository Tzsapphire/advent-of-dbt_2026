# Advent of dbt

Advent of dbt is a December 2026 puzzle calendar for people who already know dbt basics. Each weekday from December 1 to 16 brings a short story and a two-part challenge that teaches one feature of dbt v2, in this one dbt project, which grows a little every day. Everything runs locally on DuckDB.

# topic: 
batch tests
unit tests

##
solution

add the unit test as given:
Add this under unit_tests: in promo_orders.yml, indented like the first test:

  - name: promo_boundaries
    model: promo_orders
    given:
      - input: ref('orders')
        rows:
          - {order_id: 'before', ordered_at: '2025-12-13', subtotal_cents: 400}
          - {order_id: 'first_day', ordered_at: '2025-12-14', subtotal_cents: 400}
          - {order_id: 'last_day', ordered_at: '2025-12-25', subtotal_cents: 400}
          - {order_id: 'after', ordered_at: '2025-12-26', subtotal_cents: 400}
      - input: ref('holiday_promos')
        rows:
          - {promo_name: 'Twelve Days of Jaffles', starts_on: '2025-12-14', ends_on: '2025-12-25', discount_pct: 20}
    expect:
      rows:
        - {order_id: 'before', discount_cents: 0, total_after_promo_cents: 400}
        - {order_id: 'first_day', discount_cents: 80, total_after_promo_cents: 320}
        - {order_id: 'last_day', discount_cents: 80, total_after_promo_cents: 320}
        - {order_id: 'after', discount_cents: 0, total_after_promo_cents: 400}


returns atest fail after rtrying to vzalidate the unit test: dbt test --select "test_type:unit"
Test failed: promo_boundaries
+-----------+----------------+-------------------------+
| order_id  | discount_cents | total_after_promo_cents |
+-----------+----------------+-------------------------+
| after     | 0              | 400                     |
| before    | 0              | 400                     |
| first_day | 80             | 320                     |
| last_day  | 80 -> 0        | 320 -> 400              |
+-----------+----------------+-------------------------+

reason: this was because the unit test dates was not matching with promo_orders sql model:

before: 

select ...
...
    from orders
    left join promos
        on orders.ordered_on >= promos.starts_on
        and orders.ordered_on < promos.ends_on
...
so the promo ends on the day before that is the 24th  instead of the 25th, thas why the error because the last date could not correlate with what the unit test specified

after correction :

    from orders
    left join promos
        on orders.ordered_on >= promos.starts_on
        and orders.ordered_on <= promos.ends_on
...

Next:
validate the unit test , 
test passed

rebuild your models to update the databasee models

then count the discounts
## Crumb 1: a number, the count of orders with a discount above zero (discount_cents greater than 0).
Now, how many orders get a discount?

Note: Not every order in a promo window gets a discount. A few customers paid with vouchers they won at a raffle run by the Philly Foundation for Jaffle Lovers, so their order costs $0, and 20% of $0 is still $0. Count the orders that actually get money taken off.

solution:
i first viewed the table: 
dbt show --inline "select * from {{ref('promo_orders')}}"

then did a count : 
dbt show --inline "select count(*) from {{ref('promo_orders')}} where discount_cents>0"

### answer solution 1: 1896


#part 2
batching tests 
The test suite has grown, and every test is its own query. Run them the usual way, then batch them:
```
dbt test
dbt test --batch-tests
```

After batching: N tests batched (reduced to M queries)
Test Optimization : 7 tests batched (reduced to 2 queries)

## Crumb 2: how many queries batching saved (N minus M).

### answer: 5


# To go further:
Go further
- Add a second promo row to your test's holiday_promos input, starting the day after the first one ends. Then check that orders on both sides of the boundary get the right discount.
- Make your test fail on purpose, say by expecting 90 instead of 80, and read how dbt shows the difference.
- Turn batching on for the project, so a plain dbt test does it: add flags: with batch_tests: true under it to dbt_project.yml, and check that dbt test now reports batched tests.
- Read Unit tests and Batch tests.


