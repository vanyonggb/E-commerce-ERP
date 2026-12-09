package cn.iocoder.yudao.server.bridge;

import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.util.StrUtil;
import cn.iocoder.yudao.framework.common.event.mallerp.ErpSaleOrderSyncEvent;
import cn.iocoder.yudao.framework.common.event.mallerp.ErpStockChangedEvent;
import cn.iocoder.yudao.framework.common.event.mallerp.MallOrderSyncEvent;
import cn.iocoder.yudao.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.iocoder.yudao.module.erp.dal.dataobject.finance.ErpAccountDO;
import cn.iocoder.yudao.module.erp.dal.dataobject.product.ErpProductDO;
import cn.iocoder.yudao.module.erp.dal.dataobject.sale.ErpCustomerDO;
import cn.iocoder.yudao.module.erp.dal.dataobject.sale.ErpSaleOrderDO;
import cn.iocoder.yudao.module.erp.dal.dataobject.sale.ErpSaleOrderItemDO;
import cn.iocoder.yudao.module.erp.dal.dataobject.sale.ErpSaleOutDO;
import cn.iocoder.yudao.module.erp.dal.dataobject.sale.ErpSaleOutItemDO;
import cn.iocoder.yudao.module.erp.dal.dataobject.stock.ErpWarehouseDO;
import cn.iocoder.yudao.module.erp.dal.mysql.finance.ErpAccountMapper;
import cn.iocoder.yudao.module.erp.dal.mysql.product.ErpProductMapper;
import cn.iocoder.yudao.module.erp.dal.mysql.sale.ErpCustomerMapper;
import cn.iocoder.yudao.module.erp.dal.mysql.sale.ErpSaleOrderItemMapper;
import cn.iocoder.yudao.module.erp.dal.mysql.sale.ErpSaleOrderMapper;
import cn.iocoder.yudao.module.erp.dal.mysql.sale.ErpSaleOutItemMapper;
import cn.iocoder.yudao.module.erp.dal.mysql.sale.ErpSaleOutMapper;
import cn.iocoder.yudao.module.erp.dal.mysql.stock.ErpWarehouseMapper;
import cn.iocoder.yudao.module.erp.enums.ErpAuditStatus;
import cn.iocoder.yudao.module.erp.enums.stock.ErpStockRecordBizTypeEnum;
import cn.iocoder.yudao.module.erp.service.stock.ErpStockRecordService;
import cn.iocoder.yudao.module.erp.service.stock.ErpStockService;
import cn.iocoder.yudao.module.erp.service.stock.bo.ErpStockRecordCreateReqBO;
import cn.iocoder.yudao.module.product.dal.dataobject.sku.ProductSkuDO;
import cn.iocoder.yudao.module.product.dal.dataobject.spu.ProductSpuDO;
import cn.iocoder.yudao.module.product.dal.mysql.sku.ProductSkuMapper;
import cn.iocoder.yudao.module.product.dal.mysql.spu.ProductSpuMapper;
import cn.iocoder.yudao.module.trade.dal.dataobject.order.TradeOrderDO;
import cn.iocoder.yudao.module.trade.dal.dataobject.order.TradeOrderItemDO;
import cn.iocoder.yudao.module.trade.dal.mysql.order.TradeOrderItemMapper;
import cn.iocoder.yudao.module.trade.dal.mysql.order.TradeOrderMapper;
import cn.iocoder.yudao.module.trade.enums.delivery.DeliveryTypeEnum;
import cn.iocoder.yudao.module.trade.enums.order.TradeOrderRefundStatusEnum;
import cn.iocoder.yudao.module.trade.enums.order.TradeOrderStatusEnum;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.event.EventListener;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * MALL 商城 <-> ERP 系统 双向实时联动桥接器
 *
 * 1. ERP 库存变动 -> 实时同步商城 SKU/SPU 库存（按 bar_code 映射）
 * 2. ERP 销售订单增删改/审核/反审核 -> 实时同步商城交易订单（按订单号 no 映射）
 * 3. 商城交易订单创建/支付/改价/改备注/发货/取消/删除 -> 实时同步 ERP 销售订单、销售出库与仓库库存
 */
@Component
@Slf4j
public class MallErpSyncBridge {

    private static final ThreadLocal<Boolean> IN_SYNC = ThreadLocal.withInitial(() -> Boolean.FALSE);

    @Resource
    private ErpProductMapper erpProductMapper;
    @Resource
    private ErpStockService erpStockService;
    @Resource
    private ErpStockRecordService erpStockRecordService;
    @Resource
    private ErpWarehouseMapper erpWarehouseMapper;
    @Resource
    private ErpCustomerMapper erpCustomerMapper;
    @Resource
    private ErpAccountMapper erpAccountMapper;
    @Resource
    private ErpSaleOrderMapper erpSaleOrderMapper;
    @Resource
    private ErpSaleOrderItemMapper erpSaleOrderItemMapper;
    @Resource
    private ErpSaleOutMapper erpSaleOutMapper;
    @Resource
    private ErpSaleOutItemMapper erpSaleOutItemMapper;

    @Resource
    private ProductSkuMapper productSkuMapper;
    @Resource
    private ProductSpuMapper productSpuMapper;
    @Resource
    private TradeOrderMapper tradeOrderMapper;
    @Resource
    private TradeOrderItemMapper tradeOrderItemMapper;

    // ==================== 1. ERP 库存变动 -> 实时同步商城 SKU/SPU 库存 ====================

    @EventListener
    public void onErpStockChanged(ErpStockChangedEvent event) {
        if (event == null || event.getProductId() == null) {
            return;
        }
        syncErpStockToMall(event.getProductId());
    }

    public void syncErpStockToMall(Long erpProductId) {
        ErpProductDO product = erpProductMapper.selectById(erpProductId);
        if (product == null || StrUtil.isBlank(product.getBarCode())) {
            return;
        }
        BigDecimal totalErpStock = erpStockService.getStockCount(erpProductId);
        int mallStock = Math.max(0, totalErpStock.intValue());

        List<ProductSkuDO> skus = productSkuMapper.selectList(
                new LambdaQueryWrapperX<ProductSkuDO>().eq(ProductSkuDO::getBarCode, product.getBarCode()));
        if (CollUtil.isEmpty(skus)) {
            return;
        }
        for (ProductSkuDO sku : skus) {
            productSkuMapper.updateById(new ProductSkuDO().setId(sku.getId()).setStock(mallStock));
            // 汇总该 SPU 下所有 SKU 的总库存回写 SPU
            List<ProductSkuDO> spuSkus = productSkuMapper.selectListBySpuId(sku.getSpuId());
            int spuStock = spuSkus.stream()
                    .mapToInt(s -> s.getStock() != null ? s.getStock() : 0)
                    .sum();
            productSpuMapper.updateById(new ProductSpuDO().setId(sku.getSpuId()).setStock(spuStock));
        }
        log.info("[MallErpSync][ERP库存->商城] productId={}, barCode={}, syncedStock={}",
                erpProductId, product.getBarCode(), mallStock);
    }

    // ==================== 2. ERP 销售订单变动 -> 实时同步商城订单 ====================

    @EventListener
    public void onErpSaleOrderSync(ErpSaleOrderSyncEvent event) {
        if (Boolean.TRUE.equals(IN_SYNC.get()) || event == null) {
            return;
        }
        IN_SYNC.set(Boolean.TRUE);
        try {
            switch (event.getAction()) {
                case CREATED -> syncErpSaleOrderCreatedToMall(event.getSaleOrderId());
                case UPDATED -> syncErpSaleOrderUpdatedToMall(event.getSaleOrderId());
                case APPROVED -> syncErpSaleOrderStatusToMall(event.getSaleOrderNo(), true);
                case UNAPPROVED -> syncErpSaleOrderStatusToMall(event.getSaleOrderNo(), false);
                case DELETED -> syncErpSaleOrderDeletedToMall(event.getSaleOrderNo());
            }
        } catch (Exception ex) {
            log.error("[MallErpSync][ERP销售单->商城] 同步失败: event={}", event, ex);
        } finally {
            IN_SYNC.set(Boolean.FALSE);
        }
    }

    private void syncErpSaleOrderCreatedToMall(Long saleOrderId) {
        ErpSaleOrderDO erpOrder = erpSaleOrderMapper.selectById(saleOrderId);
        if (erpOrder == null) {
            return;
        }
        if (findTradeOrderByNo(erpOrder.getNo()) != null) {
            return;
        }
        List<ErpSaleOrderItemDO> erpItems = erpSaleOrderItemMapper.selectListByOrderId(saleOrderId);
        ErpCustomerDO customer = erpOrder.getCustomerId() != null ? erpCustomerMapper.selectById(erpOrder.getCustomerId()) : null;

        int totalFen = yuanToFen(erpOrder.getTotalProductPrice());
        int payFen = yuanToFen(erpOrder.getTotalPrice());
        int discountFen = yuanToFen(erpOrder.getDiscountPrice());
        int productCount = erpOrder.getTotalCount() != null ? Math.max(1, erpOrder.getTotalCount().intValue()) : 1;

        TradeOrderDO tradeOrder = new TradeOrderDO()
                .setNo(erpOrder.getNo())
                .setType(0)
                .setTerminal(31)
                .setUserId(1001L)
                .setUserIp("127.0.0.1")
                .setStatus(TradeOrderStatusEnum.UNPAID.getStatus())
                .setProductCount(productCount)
                .setCommentStatus(false)
                .setPayStatus(false)
                .setTotalPrice(totalFen)
                .setDiscountPrice(discountFen)
                .setDeliveryPrice(0)
                .setAdjustPrice(0)
                .setPayPrice(payFen)
                .setDeliveryType(DeliveryTypeEnum.EXPRESS.getType())
                .setReceiverName(customer != null && StrUtil.isNotBlank(customer.getContact()) ? customer.getContact() : "ERP客户")
                .setReceiverMobile(customer != null && StrUtil.isNotBlank(customer.getMobile()) ? customer.getMobile() : "13800000000")
                .setReceiverAreaId(310115)
                .setReceiverDetailAddress(customer != null ? customer.getName() + "（ERP同步订单）" : "ERP同步订单")
                .setRefundStatus(TradeOrderRefundStatusEnum.NONE.getStatus())
                .setRefundPrice(0)
                .setCouponId(0L)
                .setCouponPrice(0)
                .setUsePoint(0)
                .setPointPrice(0)
                .setGivePoint(0)
                .setRefundPoint(0)
                .setVipPrice(0)
                .setRemark("[ERP同步] " + StrUtil.blankToDefault(erpOrder.getRemark(), ""));
        tradeOrderMapper.insert(tradeOrder);

        insertMallItemsFromErpItems(tradeOrder.getId(), erpItems);
        log.info("[MallErpSync][ERP销售单->商城] 已同步创建商城订单 no={}", erpOrder.getNo());
    }

    private void syncErpSaleOrderUpdatedToMall(Long saleOrderId) {
        ErpSaleOrderDO erpOrder = erpSaleOrderMapper.selectById(saleOrderId);
        if (erpOrder == null) {
            return;
        }
        TradeOrderDO tradeOrder = findTradeOrderByNo(erpOrder.getNo());
        if (tradeOrder == null) {
            syncErpSaleOrderCreatedToMall(saleOrderId);
            return;
        }
        int totalFen = yuanToFen(erpOrder.getTotalProductPrice());
        int payFen = yuanToFen(erpOrder.getTotalPrice());
        int discountFen = yuanToFen(erpOrder.getDiscountPrice());
        int productCount = erpOrder.getTotalCount() != null ? Math.max(1, erpOrder.getTotalCount().intValue()) : 1;

        tradeOrderMapper.updateById(new TradeOrderDO()
                .setId(tradeOrder.getId())
                .setTotalPrice(totalFen)
                .setDiscountPrice(discountFen)
                .setPayPrice(payFen)
                .setProductCount(productCount)
                .setRemark("[ERP同步] " + StrUtil.blankToDefault(erpOrder.getRemark(), "")));

        // 重建商城订单项
        tradeOrderItemMapper.delete(new LambdaQueryWrapperX<TradeOrderItemDO>()
                .eq(TradeOrderItemDO::getOrderId, tradeOrder.getId()));
        List<ErpSaleOrderItemDO> erpItems = erpSaleOrderItemMapper.selectListByOrderId(saleOrderId);
        insertMallItemsFromErpItems(tradeOrder.getId(), erpItems);
        log.info("[MallErpSync][ERP销售单->商城] 已同步更新商城订单 no={}", erpOrder.getNo());
    }

    private void syncErpSaleOrderStatusToMall(String saleOrderNo, boolean approved) {
        TradeOrderDO tradeOrder = findTradeOrderByNo(saleOrderNo);
        if (tradeOrder == null) {
            return;
        }
        if (approved && TradeOrderStatusEnum.isUnpaid(tradeOrder.getStatus())) {
            tradeOrderMapper.updateById(new TradeOrderDO()
                    .setId(tradeOrder.getId())
                    .setStatus(TradeOrderStatusEnum.UNDELIVERED.getStatus())
                    .setPayStatus(true)
                    .setPayTime(LocalDateTime.now()));
            log.info("[MallErpSync][ERP审核->商城] 商城订单已同步为待发货 no={}", saleOrderNo);
        } else if (!approved && TradeOrderStatusEnum.isUndelivered(tradeOrder.getStatus())) {
            tradeOrderMapper.updateById(new TradeOrderDO()
                    .setId(tradeOrder.getId())
                    .setStatus(TradeOrderStatusEnum.UNPAID.getStatus())
                    .setPayStatus(false));
            log.info("[MallErpSync][ERP反审核->商城] 商城订单已回退为待支付 no={}", saleOrderNo);
        }
    }

    private void syncErpSaleOrderDeletedToMall(String saleOrderNo) {
        TradeOrderDO tradeOrder = findTradeOrderByNo(saleOrderNo);
        if (tradeOrder == null) {
            return;
        }
        tradeOrderItemMapper.delete(new LambdaQueryWrapperX<TradeOrderItemDO>()
                .eq(TradeOrderItemDO::getOrderId, tradeOrder.getId()));
        tradeOrderMapper.deleteById(tradeOrder.getId());
        log.info("[MallErpSync][ERP删除->商城] 已同步删除商城订单 no={}", saleOrderNo);
    }

    private void insertMallItemsFromErpItems(Long tradeOrderId, List<ErpSaleOrderItemDO> erpItems) {
        if (CollUtil.isEmpty(erpItems)) {
            return;
        }
        List<TradeOrderItemDO> mallItems = new ArrayList<>();
        for (ErpSaleOrderItemDO item : erpItems) {
            ErpProductDO erpProduct = erpProductMapper.selectById(item.getProductId());
            ProductSkuDO sku = (erpProduct != null && StrUtil.isNotBlank(erpProduct.getBarCode()))
                    ? productSkuMapper.selectOne(new LambdaQueryWrapperX<ProductSkuDO>()
                    .eq(ProductSkuDO::getBarCode, erpProduct.getBarCode()).last("LIMIT 1"))
                    : null;
            int priceFen = yuanToFen(item.getProductPrice());
            int payFen = yuanToFen(item.getTotalPrice());
            mallItems.add(new TradeOrderItemDO()
                    .setUserId(1001L)
                    .setOrderId(tradeOrderId)
                    .setSpuId(sku != null ? sku.getSpuId() : 0L)
                    .setSpuName(erpProduct != null ? erpProduct.getName() : "ERP商品#" + item.getProductId())
                    .setSkuId(sku != null ? sku.getId() : 0L)
                    .setPicUrl(sku != null && StrUtil.isNotBlank(sku.getPicUrl()) ? sku.getPicUrl() : "/logo.gif")
                    .setCount(item.getCount() != null ? Math.max(1, item.getCount().intValue()) : 1)
                    .setCommentStatus(false)
                    .setPrice(priceFen)
                    .setDiscountPrice(0)
                    .setDeliveryPrice(0)
                    .setAdjustPrice(0)
                    .setPayPrice(payFen)
                    .setCouponPrice(0)
                    .setPointPrice(0)
                    .setUsePoint(0)
                    .setGivePoint(0)
                    .setVipPrice(0)
                    .setAfterSaleStatus(0));
        }
        tradeOrderItemMapper.insertBatch(mallItems);
    }

    // ==================== 3. 商城订单变动 -> 实时同步 ERP 销售单、出库单与库存 ====================

    @EventListener
    public void onMallOrderSync(MallOrderSyncEvent event) {
        if (Boolean.TRUE.equals(IN_SYNC.get()) || event == null) {
            return;
        }
        IN_SYNC.set(Boolean.TRUE);
        try {
            switch (event.getAction()) {
                case CREATED, PAID -> upsertErpSaleOrderFromMall(event.getTradeOrderId());
                case UPDATED -> syncMallOrderUpdatedToErp(event.getTradeOrderId());
                case DELIVERED -> syncMallOrderDeliveredToErp(event.getTradeOrderId());
                case CANCELLED, DELETED -> syncMallOrderRemovedToErp(event.getTradeOrderNo());
            }
        } catch (Exception ex) {
            log.error("[MallErpSync][商城订单->ERP] 同步失败: event={}", event, ex);
        } finally {
            IN_SYNC.set(Boolean.FALSE);
        }
    }

    private ErpSaleOrderDO upsertErpSaleOrderFromMall(Long tradeOrderId) {
        TradeOrderDO tradeOrder = tradeOrderMapper.selectById(tradeOrderId);
        if (tradeOrder == null) {
            return null;
        }
        List<TradeOrderItemDO> mallItems = tradeOrderItemMapper.selectListByOrderId(tradeOrderId);
        int erpStatus = Boolean.TRUE.equals(tradeOrder.getPayStatus())
                ? ErpAuditStatus.APPROVE.getStatus()
                : ErpAuditStatus.PROCESS.getStatus();

        BigDecimal totalPrice = fenToYuan(tradeOrder.getPayPrice());
        BigDecimal totalProductPrice = fenToYuan(tradeOrder.getTotalPrice());
        BigDecimal discountPrice = fenToYuan(tradeOrder.getDiscountPrice());
        BigDecimal totalCount = BigDecimal.valueOf(tradeOrder.getProductCount() != null ? tradeOrder.getProductCount() : 1);

        ErpSaleOrderDO exist = erpSaleOrderMapper.selectByNo(tradeOrder.getNo());
        if (exist != null) {
            erpSaleOrderMapper.updateById(new ErpSaleOrderDO()
                    .setId(exist.getId())
                    .setStatus(erpStatus)
                    .setTotalCount(totalCount)
                    .setTotalPrice(totalPrice)
                    .setTotalProductPrice(totalProductPrice)
                    .setDiscountPrice(discountPrice)
                    .setRemark("[商城同步] " + StrUtil.blankToDefault(tradeOrder.getRemark(), "")));
            return erpSaleOrderMapper.selectById(exist.getId());
        }

        Long customerId = getDefaultCustomerId();
        Long accountId = getDefaultAccountId();
        ErpSaleOrderDO erpOrder = new ErpSaleOrderDO()
                .setNo(tradeOrder.getNo())
                .setStatus(erpStatus)
                .setCustomerId(customerId)
                .setAccountId(accountId)
                .setSaleUserId(1L)
                .setOrderTime(tradeOrder.getCreateTime() != null ? tradeOrder.getCreateTime() : LocalDateTime.now())
                .setTotalCount(totalCount)
                .setTotalPrice(totalPrice)
                .setTotalProductPrice(totalProductPrice)
                .setTotalTaxPrice(BigDecimal.ZERO)
                .setDiscountPercent(BigDecimal.ZERO)
                .setDiscountPrice(discountPrice)
                .setDepositPrice(BigDecimal.ZERO)
                .setOutCount(BigDecimal.ZERO)
                .setReturnCount(BigDecimal.ZERO)
                .setRemark("[商城同步] " + StrUtil.blankToDefault(tradeOrder.getRemark(), ""));
        erpSaleOrderMapper.insert(erpOrder);

        List<ErpSaleOrderItemDO> erpItems = buildErpOrderItemsFromMall(erpOrder.getId(), mallItems);
        if (CollUtil.isNotEmpty(erpItems)) {
            erpSaleOrderItemMapper.insertBatch(erpItems);
        }
        log.info("[MallErpSync][商城订单->ERP] 已同步生成 ERP 销售订单 no={}", tradeOrder.getNo());
        return erpOrder;
    }

    private void syncMallOrderUpdatedToErp(Long tradeOrderId) {
        TradeOrderDO tradeOrder = tradeOrderMapper.selectById(tradeOrderId);
        if (tradeOrder == null) {
            return;
        }
        ErpSaleOrderDO erpOrder = erpSaleOrderMapper.selectByNo(tradeOrder.getNo());
        if (erpOrder == null) {
            upsertErpSaleOrderFromMall(tradeOrderId);
            return;
        }
        erpSaleOrderMapper.updateById(new ErpSaleOrderDO()
                .setId(erpOrder.getId())
                .setTotalPrice(fenToYuan(tradeOrder.getPayPrice()))
                .setRemark("[商城同步] " + StrUtil.blankToDefault(tradeOrder.getRemark(), "")));
        log.info("[MallErpSync][商城改价/备注->ERP] 已同步更新 ERP 销售单 no={}, newPrice={}",
                tradeOrder.getNo(), fenToYuan(tradeOrder.getPayPrice()));
    }

    private void syncMallOrderDeliveredToErp(Long tradeOrderId) {
        TradeOrderDO tradeOrder = tradeOrderMapper.selectById(tradeOrderId);
        if (tradeOrder == null) {
            return;
        }
        // 1. 确保 ERP 销售订单存在且为已审核状态
        ErpSaleOrderDO erpOrder = upsertErpSaleOrderFromMall(tradeOrderId);
        if (erpOrder == null) {
            return;
        }
        if (!ErpAuditStatus.APPROVE.getStatus().equals(erpOrder.getStatus())) {
            erpSaleOrderMapper.updateById(new ErpSaleOrderDO()
                    .setId(erpOrder.getId()).setStatus(ErpAuditStatus.APPROVE.getStatus()));
        }

        // 2. 幂等校验：防止重复生成出库单
        String saleOutNo = "XSCK-" + tradeOrder.getNo();
        if (erpSaleOutMapper.selectByNo(saleOutNo) != null) {
            return;
        }

        Long warehouseId = getDefaultWarehouseId();
        if (warehouseId == null) {
            return;
        }

        // 3. 创建并审核 ERP 销售出库单
        ErpSaleOutDO saleOut = new ErpSaleOutDO()
                .setNo(saleOutNo)
                .setStatus(ErpAuditStatus.APPROVE.getStatus())
                .setCustomerId(erpOrder.getCustomerId())
                .setAccountId(erpOrder.getAccountId())
                .setSaleUserId(erpOrder.getSaleUserId())
                .setOutTime(LocalDateTime.now())
                .setOrderId(erpOrder.getId())
                .setOrderNo(erpOrder.getNo())
                .setTotalCount(erpOrder.getTotalCount())
                .setTotalPrice(erpOrder.getTotalPrice())
                .setReceiptPrice(erpOrder.getTotalPrice())
                .setTotalProductPrice(erpOrder.getTotalProductPrice())
                .setTotalTaxPrice(BigDecimal.ZERO)
                .setDiscountPercent(BigDecimal.ZERO)
                .setDiscountPrice(erpOrder.getDiscountPrice())
                .setOtherPrice(BigDecimal.ZERO)
                .setRemark("[商城发货自动出库] 物流单号: " + StrUtil.blankToDefault(tradeOrder.getLogisticsNo(), "无需物流"));
        erpSaleOutMapper.insert(saleOut);

        List<ErpSaleOrderItemDO> erpItems = erpSaleOrderItemMapper.selectListByOrderId(erpOrder.getId());
        BigDecimal totalOutCount = BigDecimal.ZERO;
        for (ErpSaleOrderItemDO orderItem : erpItems) {
            ErpSaleOutItemDO outItem = new ErpSaleOutItemDO()
                    .setOutId(saleOut.getId())
                    .setOrderItemId(orderItem.getId())
                    .setWarehouseId(warehouseId)
                    .setProductId(orderItem.getProductId())
                    .setProductUnitId(orderItem.getProductUnitId())
                    .setProductPrice(orderItem.getProductPrice())
                    .setCount(orderItem.getCount())
                    .setTotalPrice(orderItem.getTotalPrice())
                    .setTaxPercent(BigDecimal.ZERO)
                    .setTaxPrice(BigDecimal.ZERO)
                    .setRemark("商城发货出库");
            erpSaleOutItemMapper.insert(outItem);

            // 扣减 ERP 仓库库存并写入库存明细流水（自动触发 ErpStockChangedEvent 同步商城库存）
            erpStockRecordService.createStockRecord(new ErpStockRecordCreateReqBO(
                    orderItem.getProductId(),
                    warehouseId,
                    orderItem.getCount().negate(),
                    ErpStockRecordBizTypeEnum.SALE_OUT.getType(),
                    saleOut.getId(),
                    outItem.getId(),
                    saleOut.getNo()));
            totalOutCount = totalOutCount.add(orderItem.getCount());
        }

        // 回写 ERP 销售订单出库数量
        erpSaleOrderMapper.updateById(new ErpSaleOrderDO()
                .setId(erpOrder.getId()).setOutCount(totalOutCount));
        log.info("[MallErpSync][商城发货->ERP] 已自动生成销售出库单 {} 并扣减库存", saleOutNo);
    }

    private void syncMallOrderRemovedToErp(String tradeOrderNo) {
        if (StrUtil.isBlank(tradeOrderNo)) {
            return;
        }
        ErpSaleOrderDO erpOrder = erpSaleOrderMapper.selectByNo(tradeOrderNo);
        if (erpOrder == null) {
            return;
        }
        erpSaleOrderItemMapper.deleteByOrderId(erpOrder.getId());
        erpSaleOrderMapper.deleteById(erpOrder.getId());
        log.info("[MallErpSync][商城取消/删除->ERP] 已同步删除 ERP 销售订单 no={}", tradeOrderNo);
    }

    private List<ErpSaleOrderItemDO> buildErpOrderItemsFromMall(Long erpOrderId, List<TradeOrderItemDO> mallItems) {
        List<ErpSaleOrderItemDO> result = new ArrayList<>();
        if (CollUtil.isEmpty(mallItems)) {
            return result;
        }
        for (TradeOrderItemDO mallItem : mallItems) {
            ErpProductDO erpProduct = null;
            if (mallItem.getSkuId() != null && mallItem.getSkuId() > 0) {
                ProductSkuDO sku = productSkuMapper.selectById(mallItem.getSkuId());
                if (sku != null && StrUtil.isNotBlank(sku.getBarCode())) {
                    erpProduct = erpProductMapper.selectOne(new LambdaQueryWrapperX<ErpProductDO>()
                            .eq(ErpProductDO::getBarCode, sku.getBarCode()).last("LIMIT 1"));
                }
            }
            if (erpProduct == null) {
                continue;
            }
            BigDecimal count = BigDecimal.valueOf(mallItem.getCount() != null ? mallItem.getCount() : 1);
            BigDecimal unitPrice = fenToYuan(mallItem.getPrice());
            BigDecimal itemTotal = fenToYuan(mallItem.getPayPrice());
            result.add(new ErpSaleOrderItemDO()
                    .setOrderId(erpOrderId)
                    .setProductId(erpProduct.getId())
                    .setProductUnitId(erpProduct.getUnitId())
                    .setProductPrice(unitPrice)
                    .setCount(count)
                    .setTotalPrice(itemTotal)
                    .setTaxPercent(BigDecimal.ZERO)
                    .setTaxPrice(BigDecimal.ZERO)
                    .setOutCount(BigDecimal.ZERO)
                    .setReturnCount(BigDecimal.ZERO)
                    .setRemark("商城订单同步"));
        }
        return result;
    }

    // ==================== 辅助查询与金额换算 ====================

    private TradeOrderDO findTradeOrderByNo(String no) {
        if (StrUtil.isBlank(no)) {
            return null;
        }
        return tradeOrderMapper.selectOne(new LambdaQueryWrapperX<TradeOrderDO>()
                .eq(TradeOrderDO::getNo, no).last("LIMIT 1"));
    }

    private Long getDefaultCustomerId() {
        ErpCustomerDO customer = erpCustomerMapper.selectOne(
                new LambdaQueryWrapperX<ErpCustomerDO>().orderByAsc(ErpCustomerDO::getSort, ErpCustomerDO::getId).last("LIMIT 1"));
        return customer != null ? customer.getId() : 1001L;
    }

    private Long getDefaultAccountId() {
        ErpAccountDO account = erpAccountMapper.selectOne(
                new LambdaQueryWrapperX<ErpAccountDO>().orderByDesc(ErpAccountDO::getDefaultStatus).orderByAsc(ErpAccountDO::getId).last("LIMIT 1"));
        return account != null ? account.getId() : 1001L;
    }

    private Long getDefaultWarehouseId() {
        ErpWarehouseDO warehouse = erpWarehouseMapper.selectOne(
                new LambdaQueryWrapperX<ErpWarehouseDO>().orderByDesc(ErpWarehouseDO::getDefaultStatus).orderByAsc(ErpWarehouseDO::getId).last("LIMIT 1"));
        return warehouse != null ? warehouse.getId() : null;
    }

    private int yuanToFen(BigDecimal yuan) {
        if (yuan == null) {
            return 0;
        }
        return yuan.multiply(BigDecimal.valueOf(100)).setScale(0, RoundingMode.HALF_UP).intValue();
    }

    private BigDecimal fenToYuan(Integer fen) {
        if (fen == null) {
            return BigDecimal.ZERO;
        }
        return BigDecimal.valueOf(fen).divide(BigDecimal.valueOf(100), 2, RoundingMode.HALF_UP);
    }

}
