namespace java com.example.orders
namespace py order_service

// Определение структуры клиента
struct Customer {
  1: i32 id,
  2: string name,
  3: string email,
  4: string phone
}

// Определение структуры товара в заказе
struct OrderItem {
  1: i32 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Статус заказа
enum OrderStatus {
  PENDING = 0,
  CONFIRMED = 1,
  PROCESSING = 2,
  SHIPPED = 3,
  DELIVERED = 4,
  CANCELLED = 5
}

// Определение структуры заказа
struct Order {
  1: i32 id,
  2: Customer customer,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: OrderStatus status,
  6: string createdAt,
  7: string updatedAt
}

// Исключение для обработки ошибок
exception OrderNotFoundException {
  1: string message
}

exception InvalidOrderException {
  1: string message
}

// Определение сервиса для обработки заказов
service OrderService {
  // Создать новый заказ
  Order createOrder(1: Order order) throws (1: InvalidOrderException e),
  
  // Получить заказ по ID
  Order getOrder(1: i32 orderId) throws (1: OrderNotFoundException e),
  
  // Обновить статус заказа
  bool updateOrderStatus(1: i32 orderId, 2: OrderStatus newStatus) throws (1: OrderNotFoundException e),
  
  // Получить все заказы клиента
  list<Order> getOrdersByCustomer(1: i32 customerId) throws (1: OrderNotFoundException e),
  
  // Отменить заказ
  bool cancelOrder(1: i32 orderId) throws (1: OrderNotFoundException e)
}