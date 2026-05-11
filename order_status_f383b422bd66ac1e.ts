/**
 * 订单状态枚举
 */
enum OrderStatus {
  /** 待支付 */
  Pending = 'PENDING',
  /** 已支付 */
  Paid = 'PAID',
  /** 已发货 */
  Shipped = 'SHIPPED',
  /** 运输中 */
  InTransit = 'IN_TRANSIT',
  /** 已完成 */
  Completed = 'COMPLETED',
  /** 已取消 */
  Cancelled = 'CANCELLED',
  /** 退款中 */
  Refunding = 'REFUNDING',
  /** 已退款 */
  Refunded = 'REFUNDED'
}

export default OrderStatus;
