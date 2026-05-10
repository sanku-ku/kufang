package com.ruoyi.warehouse.mapper;

import java.util.List;
import com.ruoyi.warehouse.domain.Product;

/**
 * 商品信息Mapper接口
 *
 * @author ruoyi
 * @date 2025-11-26
 */
public interface ProductMapper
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
     * 获取当前最大商品编号
     *
     * @return 最大商品编号
     */
    public String selectMaxProductId();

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
     * 删除商品信息
     *
     * @param productId 商品信息主键
     * @return 结果
     */
    public int deleteProductByProductId(String productId);

    /**
     * 批量删除商品信息
     *
     * @param productIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteProductByProductIds(String[] productIds);
}