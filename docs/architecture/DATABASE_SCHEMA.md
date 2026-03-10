# Database Schema

## users
- id
- name
- email
- password_hash
- google_id
- created_at
- updated_at

## households
- id
- name
- created_at

## household_members
- id
- household_id
- user_id
- created_at

## stores
- id
- household_id
- name
- color
- icon
- created_at

## categories
- id
- household_id
- name
- icon
- created_at

## store_category_order
- id
- store_id
- category_id
- sort_order

## products
- id
- household_id
- name
- normalized_name
- category_id
- default_store_id
- image_url
- barcode
- default_quantity
- default_unit
- default_note
- is_favorite
- usage_count
- last_added_at
- last_bought_at
- created_at
- updated_at

## needs
- id
- household_id
- product_id
- store_id
- quantity
- unit
- note
- status
- created_by_user_id
- created_at
- updated_at
- resolved_at

## shopping_trips
- id
- household_id
- store_id
- started_by_user_id
- started_at
- finished_at
- status

## shopping_trip_items
- id
- shopping_trip_id
- need_id
- product_id
- planned_qty
- bought_qty
- result
- note
- is_new_during_trip
- created_at
- completed_at
- completed_by_user_id

## activity_log
- id
- household_id
- user_id
- action_type
- entity_type
- entity_id
- metadata_json
- created_at
