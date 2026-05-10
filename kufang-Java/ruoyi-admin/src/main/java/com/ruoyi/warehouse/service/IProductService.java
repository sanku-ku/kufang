package com.ruoyi.warehouse.service;

import java.util.List;
import com.ruoyi.warehouse.domain.Product;

/**
 * 商品信息Service接口
 *
 * @author ruoyi
 * @date 2025-11-26
 */
public interface IProductService
{
    /**
     * 查询商品信息
     *
     * @param productId 商品信息主键
     * @return 商品信息
     */
    public Product selectProductByProductId(String productId);

    /**
     * 查询商品信息列表
     *
     * @param product 商品信息
     * @return 商品信息集合
     */
    public List<Product> selectProductList(Product product);

    /**
     * 获取下一个商品编号
     *
     * @return 商品编号
     */
    public String getNextProductId();

    /**
     * 新增商品信息
     *
     * @param product 商品信息
     * @return 结果
     */
    public int insertProduct(Product product);

    /**
     * 修改商品信息
     *
     * @param product 商品信息
     * @return 结果
     */
    public int updateProduct(Product product);

    /**
     * 批量删除商品信息
     *
     * @param productIds 需要删除的商品信息主键集合
     * @return 结果
     */
    public int deleteProductByProductIds(String[] productIds);

    /**
     * 删除商品信息信息
     *
     * @param productId 商品信息主键
     * @return 结果
     */
    public int deleteProductByProductId(String productId);
}
