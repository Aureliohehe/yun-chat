export interface userInfo{
  userName:string
  avatar:string
  userId:number
}
export class userInfoModel implements userInfo {
  userName: string = ''
  avatar: string = ''
  userId: number = 0

  constructor(model: userInfo) {
    this.userName = model.userName
    this.avatar = model.avatar
    this.userId = model.userId
  }
}


//默认用户 如果读取不到就用这个
export const DefaultUserList: userInfo[] = [{
  userName: '小彭',
  avatar: 'https://c-ssl.duitang.com/uploads/blog/202201/23/20220123222213_2899a.jpeg',
  userId: 1
},{
  userName: '老板',
  avatar: 'https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fsafe-img.xhscdn.com%2Fbw1%2F9853de1a-3985-42e6-be59-849853318793%3FimageView2%2F2%2Fw%2F1080%2Fformat%2Fjpg&refer=http%3A%2F%2Fsafe-img.xhscdn.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=auto?sec=1708069489&t=f960a72e50a399ddec92b18b3c7fc2d9',
  userId: 2
},{
  userName: '小王',
  avatar: '/assesst/goushipo.jpg',
  userId: 3
},{
  userName: '小a',
  avatar: 'https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fsafe-img.xhscdn.com%2Fbw1%2Fabf9e746-a09c-4b08-bcba-1e347a370226%3FimageView2%2F2%2Fw%2F1080%2Fformat%2Fjpg&refer=http%3A%2F%2Fsafe-img.xhscdn.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=auto?sec=1708069489&t=b47c00cad15f8dbdc390e82b95348ed2',
  userId: 4
},{
  userName: '小陈',
  avatar: 'https://img.wxcha.com/m00/17/af/718aa0fd75674e749c8f4ab9875b8d78.jpg?down',
  userId: 5
},{
  userName: '小林',
  avatar: 'https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fsafe-img.xhscdn.com%2Fbw1%2Fe9543d7c-02f3-484f-a3f0-5bfa8b2e6ef9%3FimageView2%2F2%2Fw%2F1080%2Fformat%2Fjpg&refer=http%3A%2F%2Fsafe-img.xhscdn.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=auto?sec=1708069502&t=118303a29ce4a8ef2c1a496ae880b76b',
  userId: 6
},{
  userName: '小何',
  avatar: 'https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fsafe-img.xhscdn.com%2Fbw1%2F8d90d041-784a-407f-a82e-b851fafdf746%3FimageView2%2F2%2Fw%2F1080%2Fformat%2Fjpg&refer=http%3A%2F%2Fsafe-img.xhscdn.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=auto?sec=1708069547&t=d374ebb6973f68b95ba345827a304455',
  userId: 7
},{
  userName: 'dank1ng',
  avatar: 'https://c-ssl.duitang.com/uploads/blog/202402/27/WXSOm5jLUQ3wqoX.jpeg',
  userId: 8
},{
  userName: '小武',
  avatar: 'https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fsafe-img.xhscdn.com%2Fbw1%2Fbb560b27-a0b7-4062-ae40-efe4e5a8a748%3FimageView2%2F2%2Fw%2F1080%2Fformat%2Fjpg&refer=http%3A%2F%2Fsafe-img.xhscdn.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=auto?sec=1708069619&t=8605f8477712cf9c5a1159db0cd7dab4',
  userId: 9
},{
  userName: 'zmjjkk',
  avatar: 'https://esports.val.qq.com/val/players/EDG/cq/ZmjjKK.png',
  userId: 10
}]

export const CurrentUser: userInfo = {
  userName: '小杨',
  avatar: '/assesst/xiaoyang.jpg',
  userId: 999
}