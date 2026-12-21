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
 * 民宿信息
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2026-04-04 07:58:30
 */
@TableName("minsuxinxi")
@Data
public class MinsuxinxiEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public MinsuxinxiEntity() {
		
	}
	
	public MinsuxinxiEntity(T t) {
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
	 * 民宿名称
	 */
	private String minsumingcheng;
	
	/**
	 * 图片
	 */
	private String tupian;
	
	/**
	 * 房间类型
	 */
	private String fangjianleixing;
	
	/**
	 * 民宿位置
	 */
	private String minsuweizhi;
	
	/**
	 * 房间数量
	 */
	private Integer fangjianshuliang;
	
	/**
	 * 剩余数量
	 */
	private Integer shengyushuliang;
	
	/**
	 * 价格/天
	 */
	private Double jiage;
	
	/**
	 * 房间设施
	 */
	private String fangjiansheshi;
	
	/**
	 * 房间简介
	 */
	private String fangjianjianjie;
	
	/**
	 * 商家账号
	 */
	private String shangjiazhanghao;
	
	/**
	 * 商家名称
	 */
	private String shangjiamingcheng;
	
	/**
	 * 是否审核
	 */
	private String sfsh;
	
	/**
	 * 审核回复
	 */
	private String shhf;
	
	/**
	 * 最近点击时间
	 */
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date clicktime;
	
	/**
	 * 点击次数
	 */
	private Integer clicknum;
	
	/**
	 * 收藏数
	 */
	private Integer storeupnum;
	
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

}
