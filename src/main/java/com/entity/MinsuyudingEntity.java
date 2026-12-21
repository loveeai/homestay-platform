package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotEmpty;
import javax.validation.constraints.NotNull;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import java.io.Serializable;
import java.util.Date;
import java.util.List;
import lombok.*;
import org.springframework.beans.BeanUtils;
import org.springframework.format.annotation.DateTimeFormat;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.baomidou.mybatisplus.annotations.TableField;
import com.baomidou.mybatisplus.enums.FieldFill;
import com.baomidou.mybatisplus.enums.IdType;


/**
 * 民宿预订
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2026-04-04 07:58:30
 */
@TableName("minsuyuding")
@Data
public class MinsuyudingEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public MinsuyudingEntity() {
		
	}
	
	public MinsuyudingEntity(T t) {
		try {
			BeanUtils.copyProperties(t, this);
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	
	/**
	 * 主键id
	 */
    @TableId(type = IdType.AUTO)
	private Long id;
	/**
	 * 预订编号
	 */
	private String yudingbianhao;
	
	/**
	 * 民宿名称
	 */
	private String minsumingcheng;
	
	/**
	 * 图片
	 */
	private String tupian;
	
	/**
	 * 商家账号
	 */
	private String shangjiazhanghao;
	
	/**
	 * 商家名称
	 */
	private String shangjiamingcheng;
	
	/**
	 * 房间类型
	 */
	private String fangjianleixing;
	
	/**
	 * 民宿位置
	 */
	private String minsuweizhi;
	
	/**
	 * 价格/天
	 */
	private Double jiage;
	
	/**
	 * 预约数量
	 */
	private Integer shengyushuliang;
	
	/**
	 * 入住日期
	 */
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat
	private Date ruzhuriqi;
	
	/**
	 * 入住天数
	 */
	private Integer ruzhutianshu;
	
	/**
	 * 订单金额
	 */
	private Double dingdanjine;
	
	/**
	 * 订单状态
	 */
	private String dingdanzhuangtai;
	
	/**
	 * 预约时间
	 */
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date yuyueshijian;
	
	/**
	 * 账号
	 */
	private String zhanghao;
	
	/**
	 * 姓名
	 */
	private String xingming;
	
	/**
	 * 手机
	 */
	private String shouji;
	
	/**
	 * 是否支付
	 */
	private String ispay;
	
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

}
