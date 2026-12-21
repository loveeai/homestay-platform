import VueRouter from 'vue-router'
//引入组件
import Index from '../pages'
import Home from '../pages/home/home'
import Login from '../pages/login/login'
import Register from '../pages/register/register'
import Center from '../pages/center/center'
import Storeup from '../pages/storeup/list'
import payList from '../pages/pay'

import yonghuList from '../pages/yonghu/list'
import yonghuDetail from '../pages/yonghu/detail'
import yonghuAdd from '../pages/yonghu/add'
import shangjiaList from '../pages/shangjia/list'
import shangjiaDetail from '../pages/shangjia/detail'
import shangjiaAdd from '../pages/shangjia/add'
import fangjianleixingList from '../pages/fangjianleixing/list'
import fangjianleixingDetail from '../pages/fangjianleixing/detail'
import fangjianleixingAdd from '../pages/fangjianleixing/add'
import minsuxinxiList from '../pages/minsuxinxi/list'
import minsuxinxiDetail from '../pages/minsuxinxi/detail'
import minsuxinxiAdd from '../pages/minsuxinxi/add'
import minsuyudingList from '../pages/minsuyuding/list'
import minsuyudingDetail from '../pages/minsuyuding/detail'
import minsuyudingAdd from '../pages/minsuyuding/add'
import minsuruzhuList from '../pages/minsuruzhu/list'
import minsuruzhuDetail from '../pages/minsuruzhu/detail'
import minsuruzhuAdd from '../pages/minsuruzhu/add'
import minsutuifangList from '../pages/minsutuifang/list'
import minsutuifangDetail from '../pages/minsutuifang/detail'
import minsutuifangAdd from '../pages/minsutuifang/add'
import pingjiaxinxiList from '../pages/pingjiaxinxi/list'
import pingjiaxinxiDetail from '../pages/pingjiaxinxi/detail'
import pingjiaxinxiAdd from '../pages/pingjiaxinxi/add'
import News from '../pages/news/news-list'
import NewsDetail from '../pages/news/news-detail'
import newstypeList from '../pages/newstype/list'
import newstypeDetail from '../pages/newstype/detail'
import newstypeAdd from '../pages/newstype/add'
import chatmessageList from '../pages/chatmessage/list'
import chatmessageDetail from '../pages/chatmessage/detail'
import chatmessageAdd from '../pages/chatmessage/add'
import friendList from '../pages/friend/list'
import friendDetail from '../pages/friend/detail'
import friendAdd from '../pages/friend/add'

const originalPush = VueRouter.prototype.push
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}

//配置路由
export default new VueRouter({
	routes:[
		{
      path: '/',
      redirect: '/index/home'
    },
		{
			path: '/index',
			component: Index,
			children:[
				{
					path: 'home',
					component: Home
				},
				{
					path: 'center',
					component: Center,
				},
				{
					path: 'pay',
					component: payList,
				},
				{
					path: 'storeup',
					component: Storeup
				},
				{
					path: 'yonghu',
					component: yonghuList
				},
				{
					path: 'yonghuDetail',
					component: yonghuDetail
				},
				{
					path: 'yonghuAdd',
					component: yonghuAdd
				},
				{
					path: 'shangjia',
					component: shangjiaList
				},
				{
					path: 'shangjiaDetail',
					component: shangjiaDetail
				},
				{
					path: 'shangjiaAdd',
					component: shangjiaAdd
				},
				{
					path: 'fangjianleixing',
					component: fangjianleixingList
				},
				{
					path: 'fangjianleixingDetail',
					component: fangjianleixingDetail
				},
				{
					path: 'fangjianleixingAdd',
					component: fangjianleixingAdd
				},
				{
					path: 'minsuxinxi',
					component: minsuxinxiList
				},
				{
					path: 'minsuxinxiDetail',
					component: minsuxinxiDetail
				},
				{
					path: 'minsuxinxiAdd',
					component: minsuxinxiAdd
				},
				{
					path: 'minsuyuding',
					component: minsuyudingList
				},
				{
					path: 'minsuyudingDetail',
					component: minsuyudingDetail
				},
				{
					path: 'minsuyudingAdd',
					component: minsuyudingAdd
				},
				{
					path: 'minsuruzhu',
					component: minsuruzhuList
				},
				{
					path: 'minsuruzhuDetail',
					component: minsuruzhuDetail
				},
				{
					path: 'minsuruzhuAdd',
					component: minsuruzhuAdd
				},
				{
					path: 'minsutuifang',
					component: minsutuifangList
				},
				{
					path: 'minsutuifangDetail',
					component: minsutuifangDetail
				},
				{
					path: 'minsutuifangAdd',
					component: minsutuifangAdd
				},
				{
					path: 'pingjiaxinxi',
					component: pingjiaxinxiList
				},
				{
					path: 'pingjiaxinxiDetail',
					component: pingjiaxinxiDetail
				},
				{
					path: 'pingjiaxinxiAdd',
					component: pingjiaxinxiAdd
				},
				{
					path: 'news',
					component: News
				},
				{
					path: 'newsDetail',
					component: NewsDetail
				},
				{
					path: 'newstype',
					component: newstypeList
				},
				{
					path: 'newstypeDetail',
					component: newstypeDetail
				},
				{
					path: 'newstypeAdd',
					component: newstypeAdd
				},
				{
					path: 'chatmessage',
					component: chatmessageList
				},
				{
					path: 'chatmessageDetail',
					component: chatmessageDetail
				},
				{
					path: 'chatmessageAdd',
					component: chatmessageAdd
				},
				{
					path: 'friend',
					component: friendList
				},
				{
					path: 'friendDetail',
					component: friendDetail
				},
				{
					path: 'friendAdd',
					component: friendAdd
				},
			]
		},
		{
			path: '/login',
			component: Login
		},
		{
			path: '/register',
			component: Register
		},
	]
})
