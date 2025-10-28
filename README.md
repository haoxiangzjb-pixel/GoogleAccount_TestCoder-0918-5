# Order Processing Thrift Service

This project implements a Thrift service for processing orders. The service provides functionality for creating, retrieving, updating, and canceling orders.

## Files

- `order_processing.thrift` - The Thrift IDL definition for the order processing service
- `gen-py/` - Generated Python code from the .thrift file
- `order_service_impl.py` - Implementation of the Thrift service
- `order_client_example.py` - Example client code demonstrating how to use the service

## Service Definition

The service includes the following methods:

- `createOrder()` - Create a new order
- `getOrder()` - Get order by ID
- `updateOrderStatus()` - Update order status
- `cancelOrder()` - Cancel order
- `getUserOrders()` - List orders for a user
- `getAllOrders()` - Get all orders (admin function)

## How to Run

1. Start the server:
   ```bash
   python order_service_impl.py
   ```

2. Run the client example (in another terminal):
   ```bash
   python order_client_example.py
   ```

## Requirements

- Python 3.x
- Apache Thrift
- Python Thrift library (install with `pip install thrift`)

## Order Status Values

- PENDING = 0
- CONFIRMED = 1
- PROCESSING = 2
- SHIPPED = 3
- DELIVERED = 4
- CANCELLED = 5