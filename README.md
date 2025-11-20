## 📌 Flutter 新手必须完成的 3 个 Demo（学习难度从简单到进阶）

在日常开发中，我们会遇到各种功能，一般我们都会封装不同的 base 或者各种组件。
但是刚开始的时候我们需要使用原生的来进行熟悉，而不是直接使用 base。
所以我们需要先完成一些小的 demo，熟练掌握基础使用后再进行 base 的使用。
这里我设置了几个小的 demo 帮助我学习。

### 1. todo 列表 (must_do_demo_1_todoapp项目)
一个最经典的入门 Demo，目标是掌握 Flutter UI + 状态更新最基本能力。
这里我写了三个版本，使用的侧重点各有不同。
初始version1版本我学习了下面的基础知识。
👍 StatefulWidget
👍 setState 刷新 UI
👍 TextEditingController
👍 ListView.builder
👍 Flutter 基础布局（Row / Column / Expanded）

再版version2，在项目中常见的模型类和弹窗提示。所以就有了这版。
👍 model的创建
👍 AlertDialog 弹窗提示

终版version3，增加了数据存储功能。
我发现每次重启时数据都会清空。而在项目中我们一般需要存储数据 所以我加了shared_preferences 来存储数据
👍 基本的数据存储

### 2.contact 联系人项目（must_do_demo_2_contact项目）
一个简单的联系人功能，有联系人列表，添加联系人，联系人详情功能；
主要是学习了数据的传递，push， pop等操作
👍 多页面跳转
👍 Navigator.push
👍 Navigator.pop 带参数
👍 页面之间的双向通信
👍典型项目中新增页面的写法

### 3. shop 购物商城（must_do_demo_3_news项目）
一个简单的文章功能，包含了列表，刷新，状态变化，请求等功能。
初始版本news_page我学习到了FutureBuilder，之前对这个真是没有了解，它只适合“一次加载型页面”
特别适合：
页面第一次打开时加载一次数据
Banner、商品详情、配置项、用户信息等 一次性请求
新手练习（因为简单、清晰）
但是在分页加载（上拉加载更多 / 下拉刷新），局部刷新、缓存、需要复杂业务逻辑 / 多数据源合并中就很不合适
一般都是通过状态管理进行控制 例如主流的GetX
👍 简单的数据请求
👍 FutureBuilder的使用
v2版本中我添加了刷新 分页等功能
👍 super的位置
👍 RefreshIndicator刷新控件的使用
👍 刷新的正确逻辑

| 方法                        | super 位置 | 原因        |
| ------------------------- | -------- | --------- |
| **initState**             | 必须最前     | 依赖父类初始化   |
| **didChangeDependencies** | 前后都行     | 取决于依赖逻辑   |
| **didUpdateWidget**       | 一般最后     | 先处理自己的更新  |
| **dispose**               | 必须最后     | 先释放你自己的资源 |

完成这三个项目后。基本常用的开发功能都可以写了。剩下的就是进行三方库的使用学习，然后进行项目的实操了。
