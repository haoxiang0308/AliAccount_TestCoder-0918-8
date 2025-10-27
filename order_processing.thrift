namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Enum for order status
enum OrderStatus {
    PENDING = 1,
    CONFIRMED = 2,
    PROCESSING = 3,
    SHIPPED = 4,
    DELIVERED = 5,
    CANCELLED = 6
}

// Struct for order items
struct OrderItem {
    1: i32 product_id,
    2: string product_name,
    3: i32 quantity,
    4: double price
}

// Struct for order
struct Order {
    1: i64 order_id,
    2: string customer_id,
    3: list<OrderItem> items,
    4: double total_amount,
    5: OrderStatus status,
    6: i64 created_at,
    7: i64 updated_at
}

// Exception for order not found
exception OrderNotFoundException {
    1: string message
}

// Exception for invalid order
exception InvalidOrderException {
    1: string message
}

// Main service definition
service OrderService {
    // Create a new order
    i64 createOrder(1: Order order) throws (1: InvalidOrderException e),
    
    // Get order by ID
    Order getOrder(1: i64 order_id) throws (1: OrderNotFoundException e),
    
    // Update order status
    bool updateOrderStatus(1: i64 order_id, 2: OrderStatus status) throws (1: OrderNotFoundException e),
    
    // Get all orders for a customer
    list<Order> getOrdersByCustomer(1: string customer_id),
    
    // Cancel an order
    bool cancelOrder(1: i64 order_id) throws (1: OrderNotFoundException e),
    
    // Process payment for an order
    bool processPayment(1: i64 order_id) throws (1: OrderNotFoundException e, 2: InvalidOrderException e)
}