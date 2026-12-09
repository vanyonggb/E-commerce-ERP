package cn.iocoder.yudao.framework.common.event.mallerp;

import lombok.AllArgsConstructor;
import lombok.Data;

/**
 * ERP 销售订单变动事件（用于实时同步商城交易订单）
 */
@Data
@AllArgsConstructor
public class ErpSaleOrderSyncEvent {

    public enum Action {
        CREATED,
        UPDATED,
        APPROVED,
        UNAPPROVED,
        DELETED
    }

    private Action action;
    private Long saleOrderId;
    private String saleOrderNo;

}
