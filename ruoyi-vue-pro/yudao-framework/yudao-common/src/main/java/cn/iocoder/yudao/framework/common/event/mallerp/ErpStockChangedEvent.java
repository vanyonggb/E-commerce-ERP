package cn.iocoder.yudao.framework.common.event.mallerp;

import lombok.AllArgsConstructor;
import lombok.Data;

/**
 * ERP 库存变动事件（用于实时同步商城 SKU/SPU 库存）
 */
@Data
@AllArgsConstructor
public class ErpStockChangedEvent {

    /**
     * ERP 产品编号
     */
    private Long productId;

}
