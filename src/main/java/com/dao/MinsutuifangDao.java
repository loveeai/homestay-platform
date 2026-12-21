package com.dao;

import com.entity.MinsutuifangEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.MinsutuifangVO;
import com.entity.view.MinsutuifangView;


/**
 * 民宿退房
 * 
 * @author 
 * @email 
 * @date 2026-04-04 07:58:30
 */
public interface MinsutuifangDao extends BaseMapper<MinsutuifangEntity> {
	
	List<MinsutuifangVO> selectListVO(@Param("ew") Wrapper<MinsutuifangEntity> wrapper);
	
	MinsutuifangVO selectVO(@Param("ew") Wrapper<MinsutuifangEntity> wrapper);
	
	List<MinsutuifangView> selectListView(@Param("ew") Wrapper<MinsutuifangEntity> wrapper);

	List<MinsutuifangView> selectListView(Pagination page,@Param("ew") Wrapper<MinsutuifangEntity> wrapper);

	
	MinsutuifangView selectView(@Param("ew") Wrapper<MinsutuifangEntity> wrapper);
	

}
