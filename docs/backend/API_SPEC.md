# API Spec

## Auth
POST /api/auth/register
POST /api/auth/login
POST /api/auth/google
POST /api/auth/refresh
POST /api/auth/logout

## Users
GET /api/users/me

## Households
GET /api/households/current
GET /api/households/current/members

## Stores
GET /api/stores
POST /api/stores
PUT /api/stores/:id

## Categories
GET /api/categories
POST /api/categories
PUT /api/categories/:id

## Store Category Order
GET /api/stores/:storeId/category-order
PUT /api/stores/:storeId/category-order

## Products
GET /api/products
GET /api/products/:id
POST /api/products
PUT /api/products/:id
POST /api/products/:id/image
POST /api/products/barcode/lookup

## Needs
GET /api/needs
POST /api/needs
PUT /api/needs/:id
DELETE /api/needs/:id

## Shopping Trips
GET /api/trips
POST /api/trips/start
POST /api/trips/:id/finish
GET /api/trips/:id

## Shopping Trip Items
PUT /api/trip-items/:id/result

## History / Stats
GET /api/history
GET /api/stats/top-products
GET /api/stats/recent-products
