package cn.iocoder.yudao.framework.common.event.mallerp;

import lombok.AllArgsConstructor;
import lombok.Data;

/**
 * 商城交易订单变动事件（用于实时同步 ERP 销售订单、销售出库与库存）
 */
@Data
@AllArgsConstructor
public class MallOrderSyncEvent {

    public enum Action {
        CREATED,
        PAID,
        UPDATED,
        DELIVERED,
        CANCELLED,
        DELETED
    }

    private Action action;
    private Long tradeOrderId;
    private String tradeOrderNo;

}
