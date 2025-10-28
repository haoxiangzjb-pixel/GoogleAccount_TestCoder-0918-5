#!/usr/bin/env python
# -*- coding: utf-8 -*-

import sys
import random
import time
import os
import logging
sys.path.append(os.path.dirname(__file__) + '/gen-py')

from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol
from thrift.server import TServer

from order_service import OrderService
from order_service.ttypes import *
from order_service.constants import *

class OrderServiceHandler:
    def __init__(self):
        # In-memory storage for demonstration
        self.orders = {}
        self.next_order_id = 1

    def createOrder(self, order):
        """Create a new order"""
        print(f"Creating order for user {order.userId}")
        order.orderId = self.next_order_id
        order.status = OrderStatus.PENDING
        order.createdAt = int(time.time())
        order.updatedAt = int(time.time())
        
        # Calculate total amount if not provided
        if order.totalAmount == 0:
            order.totalAmount = sum(item.price * item.quantity for item in order.items)
        
        self.orders[self.next_order_id] = order
        order_id = self.next_order_id
        self.next_order_id += 1
        
        print(f"Order {order_id} created successfully")
        return order_id

    def getOrder(self, orderId):
        """Get order by ID"""
        if orderId not in self.orders:
            raise OrderNotFoundException(message=f"Order with ID {orderId} not found")
        return self.orders[orderId]

    def updateOrderStatus(self, orderId, status):
        """Update order status"""
        if orderId not in self.orders:
            raise OrderNotFoundException(message=f"Order with ID {orderId} not found")
        
        order = self.orders[orderId]
        order.status = status
        order.updatedAt = int(time.time())
        return True

    def cancelOrder(self, orderId):
        """Cancel order"""
        if orderId not in self.orders:
            raise OrderNotFoundException(message=f"Order with ID {orderId} not found")
        
        order = self.orders[orderId]
        # In a real system, you might have validation here to ensure the order can be cancelled
        order.status = OrderStatus.CANCELLED
        order.updatedAt = int(time.time())
        return True

    def getUserOrders(self, userId):
        """List orders for a user"""
        user_orders = []
        for order in self.orders.values():
            if order.userId == userId:
                user_orders.append(order)
        return user_orders

    def getAllOrders(self):
        """Get all orders"""
        return list(self.orders.values())

def start_server():
    handler = OrderServiceHandler()
    processor = OrderService.Processor(handler)
    transport = TSocket.TServerSocket(host='127.0.0.1', port=9090)
    tfactory = TTransport.TBufferedTransportFactory()
    pfactory = TBinaryProtocol.TBinaryProtocolFactory()

    server = TServer.TSimpleServer(processor, transport, tfactory, pfactory)

    print("Starting order processing server on port 9090...")
    server.serve()

if __name__ == "__main__":
    start_server()