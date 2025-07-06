import { media } from '@kit.MediaKit'

export class Avplayer{
  avplayer:media.AVPlayer | null=null//初始属性
  async init(){
    this.avplayer=await media.createAVPlayer()//创建avplayer
    this.watchStateBack()//监听avplayer的状态变化
  }
  watchStateBack(){
    this.avplayer?.on("stateChange",(state:string)=>{
      switch (state){
        //只要给avplayer的url或者fdsrc赋值就可以触发初始化
        case 'initialized': // avplayer 设置播放源后触发该状态上报
          console.info('AVPlayer state initialized called.');
          this.avplayer?.prepare();//初始化后调准备播放
          break;
        case 'prepared': // prepare调用成功后上报该状态机，当前已经准备好了
          console.info('AVPlayer state prepared called.');
          this.avplayer?.play(); // 调用播放接口开始播放
          break;
        case 'playing': // play成功调用后触发该状态机上报
          console.info('AVPlayer state playing called.');
          break;
        case 'paused': // pause成功调用后触发该状态机上报，当前是暂停
          console.info('AVPlayer state paused called.');
          setTimeout(() => {
            console.info('AVPlayer paused wait to play again');
            this.avplayer?.play(); // 暂停3s后再次调用播放接口开始播放
          }, 3000)
          break;
        case 'completed': // 播放结束后触发该状态机上报
          console.info('AVPlayer state completed called.');
          // this.avplayer?.stop(); //调用播放结束接口
          // 重置avplayer
          this.avplayer?.reset()
          break;
        case 'stopped': // stop接口成功调用后触发该状态机上报
          console.info('AVPlayer state stopped called.');
          this.avplayer?.reset(); // 调用reset接口初始化avplayer状态
          this.avplayer?.reset()
          break;
        case 'released':
          console.info('AVPlayer state released called.');
          this.avplayer?.reset()
          break;
        case 'error':
          this.avplayer?.reset()
          break;
        default:
          console.info('AVPlayer state unknown called.');
          break;
      }
    })
  }

  //play播放方法
  play(fileName:string){
    // 资源管理器获取文件的方法
    const fileDes=getContext().resourceManager.getRawFdSync(fileName)
    this.avplayer!.fdSrc=fileDes// 赋值url或者fdsrc会造成avplay的初始化
  }
}