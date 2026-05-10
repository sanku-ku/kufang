package com.ruoyi.warehouse.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.warehouse.mapper.ProductMapper;
import com.ruoyi.warehouse.domain.Product;
import com.ruoyi.warehouse.service.IProductService;

/**
 * 商品信息Service业务层处理
 *
 * @author ruoyi
 * @date 2025-11-26
 */
@Service
public class ProductServiceImpl implements IProductService
{
    @Autowired
    private ProductMapper productMapper;

    /**
     * 查询商品信息
     *
     * @param productId 商品信息主键
     * @return 商品信息
     */
    @Override
    public Product selectProductByProductId(String productId)
    {
        return productMapper.selectProductByProductId(productId);
    }

    /**
     * 查询商品信息列表
     *
     * @param product 商品信息
     * @return 商品信息
     */
    @Override
    public List<Product> selectProductList(Product product)
    {
        return productMapper.selectProductList(product);
    }

    /**
     * 获取下一个商品编号
     *
     * @return 商品编号
     */
    @Override
    public String getNextProductId()
    {
        // 查询当前最大商品编号
        String maxProductId = productMapper.selectMaxProductId();

        int nextNumber;
        if (maxProductId != null && maxProductId.matches("^P\\d{3}$")) {
            // 提取数字部分并加1
            String numberStr = maxProductId.substring(1);
            int currentNumber = Integer.parseInt(numberStr);
            nextNumber = currentNumber + 1;

            // 检查是否超过最大值
            if (nextNumber > 999) {
                throw new RuntimeException("商品编号已超过最大值P999");
            }
        } else {
            // 如果没有找到符合格式的编号，从001开始
            nextNumber = 1;
        }

        // 格式化为三位数字
        return String.format("P%03d", nextNumber);
    }

    /**
     * 新增商品信息
     *
     * @param product 商品信息
     * @return 结果
     */
    @Override
    public int insertProduct(Product product)
    {
        // 自动生成商品编号
        String productId = getNextProductId();
        product.setProductId(productId);

        // 设置创建时间
        product.setCreateTime(DateUtils.getNowDate());

        // 如果没有设置删除标志，默认为0
        if (product.getDelFlag() == null) {
            product.setDelFlag("0");
        }

        return productMapper.insertProduct(product);
    }

    /**
     * 修改商品信息
     *
     * @param product 商品信息
     * @return 结果
     */
    @Override
    public int updateProduct(Product product)
    {
        product.setUpdateTime(DateUtils.getNowDate());
        return productMapper.updateProduct(product);
    }

    /**
     * 批量删除商品信息
     *
     * @param productIds 需要删除的商品信息主键
     * @return 结果
     */
    @Override
    public int deleteProductByProductIds(String[] productIds)
    {
        return productMapper.deleteProductByProductIds(productIds);
    }

    /**
     * 删除商品信息信息
     *
     * @param productId 商品信息主键
     * @return 结果
     */
    @Override
    public int deleteProductByProductId(String productId)
    {
        return productMapper.deleteProductByProductId(productId);
    }
}