namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Типы для заказа
struct Order {
  1: i32 id,
  2: string customer_name,
  3: string customer_email,
  4: list<OrderItem> items,
  5: double total_amount,
  6: string status,
  7: string created_at
}

struct OrderItem {
  1: i32 product_id,
  2: string product_name,
  3: i32 quantity,
  4: double price
}

// Запрос для создания заказа
struct CreateOrderRequest {
  1: string customer_name,
  2: string customer_email,
  3: list<OrderItem> items
}

// Ответ на создание заказа
struct CreateOrderResponse {
  1: bool success,
  2: string message,
  3: i32 order_id
}

// Запрос для получения заказа
struct GetOrderRequest {
  1: i32 order_id
}

// Ответ на получение заказа
struct GetOrderResponse {
  1: bool success,
  2: string message,
  3: Order order
}

// Запрос для обновления статуса заказа
struct UpdateOrderStatusRequest {
  1: i32 order_id,
  2: string status
}

// Ответ на обновление статуса заказа
struct UpdateOrderStatusResponse {
  1: bool success,
  2: string message
}

// Определение сервиса
service OrderService {
  // Создать новый заказ
  CreateOrderResponse createOrder(1: CreateOrderRequest request),
  
  // Получить информацию о заказе
  GetOrderResponse getOrder(1: GetOrderRequest request),
  
  // Обновить статус заказа
  UpdateOrderStatusResponse updateOrderStatus(1: UpdateOrderStatusRequest request),
  
  // Получить все заказы клиента
  list<Order> getCustomerOrders(1: string customer_email)
}