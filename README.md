# SCM Backend Foundation

## Problem

Supply chain teams need a reliable base for tracking products and their current quantities before warehouses, suppliers, purchase orders, and receiving workflows are added.

## First-release user

An inventory coordinator who needs to confirm that the backend is running and retrieve product inventory from a relational database.

## In scope

- Report backend status.
- Persist a product with SKU, name, and quantity.
- Return all products through a REST endpoint.
- Keep local database credentials outside Git.

## Acceptance criteria

- `GET /api/status` returns a running status.
- `GET /api/products` returns product data stored in MySQL.
- The application starts through the Maven Wrapper on Windows.
- The local password file is ignored by Git.

## Deferred

- Warehouses and per-warehouse stock
- Suppliers
- Purchase orders and receiving
- Validation and centralized errors
- Authentication and authorization
- Automated tests
- React frontend
- Containerization and deployment

## Architecture boundary

Browser -> Spring MVC controller -> Spring Data JPA repository -> MySQL