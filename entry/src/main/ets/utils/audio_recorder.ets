//录音的方法
import { audio } from '@kit.AudioKit'
import { fileIo } from '@kit.CoreFileKit';
import { emitter } from '@kit.BasicServicesKit';

export class AudioCapture{
  //声明一个声音采集的单例对象
  static audioCapture:audio.AudioCapturer
  // 采样配置
  static  audioStreamInfo: audio.AudioStreamInfo = {
    samplingRate: audio.AudioSamplingRate.SAMPLE_RATE_16000, // 采样率
    channels: audio.AudioChannel.CHANNEL_1, // 通道
    sampleFormat: audio.AudioSampleFormat.SAMPLE_FORMAT_S16LE, // 采样格式
    encodingType: audio.AudioEncodingType.ENCODING_TYPE_RAW // 编码格式
  };
  // 录音配置
  static  audioCapturerInfo: audio.AudioCapturerInfo = {
    source: audio.SourceType.SOURCE_TYPE_MIC,
    capturerFlags: 0
  };
  //总体配置
  static  audioCapturerOptions: audio.AudioCapturerOptions = {
    streamInfo: AudioCapture.audioStreamInfo,
    capturerInfo: AudioCapture.audioCapturerInfo
  };

  //初始化声音采集器的方法
  static async  init(){
    if(!AudioCapture.audioCapture){
       AudioCapture.audioCapture=await audio.createAudioCapturer(AudioCapture.audioCapturerOptions)
    }
  }

  //释放资源
  static async  relase(){
    if(AudioCapture.audioCapture){
      AudioCapture.stateIng=false
      AudioCapture.audioCapture.release()
    }
  }

  static  stateIng:boolean=false

  //开始录音
  static async start(path:string){
    if(AudioCapture.audioCapture){
      try {
        //只有存在采集器的情况下才能收音
        await AudioCapture.audioCapture.start()//开始录音
        // 表示csck可以手机录音，但是必须把声音 输出的一段buffer写入到一个文件中，或者直接播出这个buffer
        //拿到文件的具体内容
        AudioCapture.stateIng=true
        const file= fileIo.openSync(path,fileIo.OpenMode.READ_WRITE | fileIo.OpenMode.CREATE )//如果不存在就创建文件
        //录音要一段一段的写 每次产生一段buffer buffer写入到file中去 最终完成文件的录制
        //拿原有的file的buffer的长度
        // file.fd 文件标识
        const staefile= fileIo.statSync(file.fd)//读取原有文件的内容
        let bufferSize =  staefile.size//原有文件的buffer的长度
        // bufferSize 写入文件的基准点
        //while循环 可以使用async await 可以等待，for不行 ，且当前没有明确的循环次数
        while(AudioCapture.stateIng){
          //只要这个标记开始 那么就一直擦剂一直写入文件
          let size =AudioCapture.audioCapture.getBufferSizeSync()//获取缓冲区的长度也就是buffer的长度
          let buffer = await AudioCapture.audioCapture.read(size,true)//这个报错不用管 因为我们现在用的是api12的编辑器 但是api11模拟器不支持api12的用法
          // buffer就是当前这一段的录音内容
          //有可能buffer得到的是undefined
          if(buffer){
            fileIo.writeSync(file.fd,buffer,{
              offset:bufferSize,
              length:buffer.byteLength
            })
            bufferSize+=buffer.byteLength
            emitter.emit("onBuffer",{data:{buffer}})//将buffer数组传出去
          }

        }
      }catch (error){
        AlertDialog.show({message:error.message})
      }
    }
  }

  static async stop(){
    AudioCapture.stateIng=false
    if(AudioCapture.audioCapture.state===audio.AudioState.STATE_RUNNING || AudioCapture.audioCapture.state===audio.AudioState.STATE_PAUSED){
      await AudioCapture.audioCapture.stop()//停止录音
    }
  }
}