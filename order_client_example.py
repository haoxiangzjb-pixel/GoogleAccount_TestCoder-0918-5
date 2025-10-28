#!/usr/bin/env python
# -*- coding: utf-8 -*-

import sys
import os
import time
sys.path.append(os.path.dirname(__file__) + '/gen-py')

from thrift import Thrift
from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol

from order_service import OrderService
from order_service.ttypes import *

def run_client_example():
    # Make socket
    transport = TSocket.TSocket('localhost', 9090)

    # Buffering is critical. Raw sockets are very slow.
    transport = TTransport.TBufferedTransport(transport)

    # Wrap in a protocol
    protocol = TBinaryProtocol.TBinaryProtocol(transport)

    # Create a client to use the protocol encoder
    client = OrderService.Client(protocol)

    # Connect!
    transport.open()

    try:
        # Create an order item
        item1 = OrderItem(
            productId=1,
            productName="Laptop",
            quantity=1,
            price=999.99
        )
        
        item2 = OrderItem(
            productId=2,
            productName="Mouse",
            quantity=2,
            price=29.99
        )

        # Create an order
        order = Order(
            userId=123,
            items=[item1, item2],
            totalAmount=0,  # Will be calculated by the server
            status=OrderStatus.PENDING,
            createdAt=int(time.time()),
            updatedAt=int(time.time())
        )

        # Create the order
        print("Creating order...")
        order_id = client.createOrder(order)
        print(f"Order created with ID: {order_id}")

        # Get the order
        print(f"Getting order with ID: {order_id}")
        retrieved_order = client.getOrder(order_id)
        print(f"Retrieved order: ID={retrieved_order.orderId}, Status={retrieved_order.status}, Total={retrieved_order.totalAmount}")

        # Update order status
        print(f"Updating order status to CONFIRMED...")
        success = client.updateOrderStatus(order_id, OrderStatus.CONFIRMED)
        print(f"Status update successful: {success}")

        # Get user orders
        print(f"Getting all orders for user {retrieved_order.userId}")
        user_orders = client.getUserOrders(retrieved_order.userId)
        print(f"User has {len(user_orders)} orders")

        # Cancel the order
        print(f"Cancelling order with ID: {order_id}")
        cancel_success = client.cancelOrder(order_id)
        print(f"Order cancelled successfully: {cancel_success}")

    except OrderNotFoundException as e:
        print(f"Order not found: {e.message}")
    except InvalidOrderException as e:
        print(f"Invalid order: {e.message}")
    except Thrift.TException as tx:
        print(f'Thrift exception: {tx.message}')

    # Close!
    transport.close()

if __name__ == "__main__":
    run_client_example()