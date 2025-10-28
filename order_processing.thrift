namespace java com.example.orderservice
namespace py order_service

// Define an order item
struct OrderItem {
  1: i32 id,
  2: string name,
  3: double price,
  4: i32 quantity
}

// Define an order
struct Order {
  1: i32 id,
  2: string customerName,
  3: string customerEmail,
  4: list<OrderItem> items,
  5: double totalAmount,
  6: string status,
  7: string createdAt
}

// Define an exception for order processing
exception OrderProcessingException {
  1: string message
}

// Define the order processing service
service OrderService {
  // Create a new order
  i32 createOrder(1: Order order) throws (1: OrderProcessingException ex),
  
  // Get an order by ID
  Order getOrder(1: i32 orderId) throws (1: OrderProcessingException ex),
  
  // Update order status
  bool updateOrderStatus(1: i32 orderId, 2: string status) throws (1: OrderProcessingException ex),
  
  // Process an order (simulate payment, inventory check, etc.)
  bool processOrder(1: i32 orderId) throws (1: OrderProcessingException ex),
  
  // Cancel an order
  bool cancelOrder(1: i32 orderId) throws (1: OrderProcessingException ex),
  
  // Get all orders for a customer
  list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderProcessingException ex)
}