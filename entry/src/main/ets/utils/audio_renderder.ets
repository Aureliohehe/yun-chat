import { audio } from '@kit.AudioKit'
import { AudioCapture } from './audio_recorder'
import { fileIo } from '@kit.CoreFileKit'

export class AudioRenderer{
  static renderModel:audio.AudioRenderer//实例
  // 采样配置
  static audioStreamInfo:audio.AudioStreamInfo= {
    samplingRate: audio.AudioSamplingRate.SAMPLE_RATE_16000, // 采样率
    channels: audio.AudioChannel.CHANNEL_1, // 通道
    sampleFormat: audio.AudioSampleFormat.SAMPLE_FORMAT_S16LE, // 采样格式
    encodingType: audio.AudioEncodingType.ENCODING_TYPE_RAW // 编码格式
  }//采样配置，必须要和录音的配置一样
  static audioRendererInfo:audio.AudioRendererInfo={
    rendererFlags:0,//音频渲染器 0 普通 1 底时延（当前不支持）
    usage:audio.StreamUsage.STREAM_USAGE_VOICE_COMMUNICATION//语音场景（电影、游戏、来电、消息等）
  }
  static audioRendererOptions:audio.AudioRendererOptions={
    streamInfo:AudioRenderer.audioStreamInfo,
    rendererInfo:AudioRenderer.audioRendererInfo
  }
  static async  init(){
    // 初始化方法
    if(!AudioRenderer.renderModel){
      //当实例不存在的时候创建实例
      AudioRenderer.renderModel=await audio.createAudioRenderer(AudioRenderer.audioRendererOptions)
    }
  }
  //音频暂停
  static async stop(){
    if(AudioRenderer.renderModel){
      await AudioRenderer.renderModel.stop()//暂停方法
    }
  }
  //音频释放
  static async relase(){
    if(AudioRenderer.renderModel){
      await AudioRenderer.renderModel.release()//释放方法
    }
  }
  static async start(path:string,callBack?:()=>void){
    //先管一下状态
    // 如果你在播的情况下 还能播吗?
    // 什么情况下能播?暂停 停止 准备
    const stateList=[
      audio.AudioState.STATE_PREPARED,
      audio.AudioState.STATE_STOPPED,
      audio.AudioState.STATE_PAUSED,
    ]
    if(stateList.includes(AudioRenderer.renderModel.state)){
      // 此时可播放
      await AudioRenderer.renderModel.start()//启动播放
      // 读写文件 filePath的文件 一段段的读取 读完拉到 关闭文件 停止播放
      const file= fileIo.openSync(path,fileIo.OpenMode.READ_ONLY)//读这个文件的buffer一段段的读取 1280
      const stat=fileIo.statSync(file.fd)//获取文件的详细信息
      const buffer=AudioRenderer.renderModel.getBufferSizeSync()//获取缓冲区长度
      let buf=new ArrayBuffer(buffer)//创建一个缓冲区对象 长度是音频采集器长度的长度
      let totalSize=0
      while(totalSize<0){
        fileIo.readSync(file.fd,buf,{
          offset:totalSize,
          length:buffer
        })
        //坑点-write是个异步方法需要一段段的去播放 需要写入完这一段以后 再去写入下一段
        await AudioRenderer.renderModel.write(buf)//往音频采集器写入缓冲区内容
        if(AudioRenderer.renderModel!.state.valueOf()===audio.AudioState.STATE_RELEASED){
          // 如果渲染器的状态为released则关闭文件
          fileIo.closeSync(file)
        }
        // 此时要继续
        totalSize+=buffer
      }
      fileIo.closeSync(file.fd)
      AudioRenderer.stop()//关闭
      callBack&&callBack()
    }else{
      return
    }
  }
}