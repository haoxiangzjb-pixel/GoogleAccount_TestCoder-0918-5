namespace py order_service
namespace java com.example.order

struct Order {
  1: i64 id,
  2: string customer_name,
  3: list<string> items,
  4: double total_amount,
  5: string status,
  6: i64 created_at
}

exception OrderNotFoundException {
  1: string message
}

exception OrderProcessingException {
  1: string message
}

service OrderService {
  Order createOrder(1: string customer_name, 2: list<string> items),
  Order getOrder(1: i64 order_id) throws (1: OrderNotFoundException not_found),
  bool cancelOrder(1: i64 order_id) throws (1: OrderNotFoundException not_found),
  list<Order> listOrders(1: string status),
  Order updateOrderStatus(1: i64 order_id, 2: string status) throws (1: OrderNotFoundException not_found, 2: OrderProcessingException processing_error)
}
