// 语音转化
import { speechRecognizer, textToSpeech } from '@kit.CoreSpeechKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { util } from '@kit.ArkTS';
import { fileIo } from '@kit.CoreFileKit';
import { promptAction } from '@kit.ArkUI';

export class VoiceTranslate{
  //asr 语音转文字
  static asrEngine:speechRecognizer.SpeechRecognitionEngine
  static  sessionId: string = '';
  // 创建引擎，通过callback形式返回
  // 设置创建引擎参数
  static  extraParam: Record<string, Object> = {"locate": "CN", "recognizerMode": "short"};
  static  initParamsInfo: speechRecognizer.CreateEngineParams = {
    language: 'zh-CN',
    online: 1,
    extraParams: VoiceTranslate.extraParam
  };

  //tts 文字转语音
  // 文字转语音
  private static ttsEngine: textToSpeech.TextToSpeechEngine
  private static voiceExtraParam: Record<string, Object> = {
    "style": 'interaction-broadcast',
    "locate": 'CN',
    "name": 'EngineName'
  };
  private static voiceInitParamsInfo: textToSpeech.CreateEngineParams = {
    language: 'zh-CN',
    person: 0,
    online: 1,
    extraParams: VoiceTranslate.voiceExtraParam
  };

  // 文本转语音
  static async textToVoice(speakText: string) {
    // 设置speak的回调信息
    let speakListener: textToSpeech.SpeakListener = {
      // 开始播报回调
      onStart(requestId: string, response: textToSpeech.StartResponse) {
        console.info(`onStart, requestId: ${requestId} response: ${JSON.stringify(response)}`);
      },
      // 合成完成及播报完成回调
      onComplete(requestId: string, response: textToSpeech.CompleteResponse) {
        console.info(`onComplete, requestId: ${requestId} response: ${JSON.stringify(response)}`);
      },
      // 停止播报回调
      onStop(requestId: string, response: textToSpeech.StopResponse) {
        console.info(`onStop, requestId: ${requestId} response: ${JSON.stringify(response)}`);
      },
      // 返回音频流
      onData(requestId: string, audio: ArrayBuffer, response: textToSpeech.SynthesisResponse) {
        console.info(`onData, requestId: ${requestId} sequence: ${JSON.stringify(response)} audio: ${JSON.stringify(audio)}`);
      },
      // 错误回调
      onError(requestId: string, errorCode: number, errorMessage: string) {
        console.error(`onError, requestId: ${requestId} errorCode: ${errorCode} errorMessage: ${errorMessage}`);
      }
    };
    console.log("meaagess",speakText)
    console.log("meaagess","当前是语音播报")
    if (!VoiceTranslate.ttsEngine) {
      // 文本转语音引擎创建
      VoiceTranslate.ttsEngine = await textToSpeech.createEngine(VoiceTranslate.voiceInitParamsInfo)
      VoiceTranslate.ttsEngine.setListener(speakListener);
      promptAction.showToast({message:"当前在创建引擎"})
      console.log("meaagess","当前是语音播报2")
    }else{
      console.log("meaagess","当前是语音播报231124121")
    }
    promptAction.showToast({message:"当前在创建引擎22"})
    let extraParam: Record<string, Object> = {
      "speed": 1,
      "volume": 1,
      "pitch": 1,
      "languageContext": 'zh-CN',
      "audioType": "pcm"
    }
    let speakParams: textToSpeech.SpeakParams = {
      requestId: util.generateRandomUUID(),
      extraParams: extraParam
    }
    VoiceTranslate.ttsEngine.speak(speakText, speakParams)
    promptAction.showToast({message:"语音播报"})
    console.log("meaagess","当前是语音播报3")
  }

  static async  voiceToText(path:string,callback:(resule:string)=>void){
    if(!VoiceTranslate.asrEngine){
      //1.创建引擎
      VoiceTranslate.asrEngine=await speechRecognizer.createEngine(VoiceTranslate.initParamsInfo)
    }
    // 2.判断是否正在识别 如果正在识别
    if(VoiceTranslate.asrEngine.isBusy()){return}
    // 3.设置监听对象的回调
    // 创建回调对象
    let setListener: speechRecognizer.RecognitionListener = {
      // 开始识别成功回调
      onStart(sessionId: string, eventMessage: string) {
        console.info(`onStart, sessionId: ${sessionId} eventMessage: ${eventMessage}`);
      },
      // 事件回调
      onEvent(sessionId: string, eventCode: number, eventMessage: string) {
        console.info(`onEvent, sessionId: ${sessionId} eventCode: ${eventCode} eventMessage: ${eventMessage}`);
      },
      // 识别结果回调，包括中间结果和最终结果
      onResult(sessionId: string, result: speechRecognizer.SpeechRecognitionResult) {
        console.info(`onResult, sessionId: ${sessionId} sessionId: ${JSON.stringify(result)}`);
        //识别后的结果
        callback(result.result)
      },
      // 识别完成回调
      onComplete(sessionId: string, eventMessage: string) {
        console.info(`onComplete, sessionId: ${sessionId} eventMessage: ${eventMessage}`);
      },
      // 错误回调，错误码通过本方法返回
      // 如：返回错误码1002200006，识别引擎正忙，引擎正在识别中
      // 更多错误码请参考错误码参考
      onError(sessionId: string, errorCode: number, errorMessage: string) {
        console.error(`onError, sessionId: ${sessionId} errorCode: ${errorCode} errorMessage: ${errorMessage}`);
      }
    }
    // 设置回调
    VoiceTranslate.asrEngine.setListener(setListener);
    // 4.开始监听
    let audioParam: speechRecognizer.AudioInfo = {audioType: 'pcm', sampleRate: 16000, soundChannel: 1, sampleBit: 16};
    let extraParam: Record<string, Object> = {"vadBegin": 2000, "vadEnd": 3000, "maxAudioDuration": 40000};
    let recognizerParams: speechRecognizer.StartParams = {
      sessionId: util.generateRandomUUID(),//每次生成一个新的id
      audioInfo: audioParam,
      extraParams: extraParam
    };
    VoiceTranslate.sessionId=recognizerParams.sessionId
    // 调用开始识别方法
    VoiceTranslate.asrEngine.startListening(recognizerParams);//开始监听
    // 5.写入文件
    VoiceTranslate.writeAudio(path)
  }
  //写入音频流文件
  static async  writeAudio(path:string){
    const file=fileIo.openSync(path,fileIo.OpenMode.READ_WRITE)
    try {
      //打开文件
      let buf:ArrayBuffer=new ArrayBuffer(1280) //每次传递给音频流的存储空间
      // 这个文件一直在增加
      let totalSize:number = 0//这个是用来累加的
      while(totalSize<fileIo.statSync(file.fd).size){
        //要把file文件的1280的字节内容读取到buff里面去，再把buff写入到音频流去识别
        fileIo.readSync(file.fd,buf,{
          offset:totalSize,
          length:1280
        })

        VoiceTranslate.asrEngine.writeAudio(VoiceTranslate.sessionId,new Uint8Array(buf))
        // 写入文件必须有间隔
        await new Promise<boolean>((resolve)=>setTimeout(()=>resolve(true),40))//强制当前进程休眠40ms
        totalSize+=1280
      }
    }catch (error){
      AlertDialog.show({message:error})
    } finally {
      fileIo.closeSync(file.fd)//关闭文件后还要继续终止识别
      VoiceTranslate.stopTrans()
    }
  }
  static stopTrans(){
  if(VoiceTranslate.asrEngine && VoiceTranslate.asrEngine.isBusy() && VoiceTranslate.sessionId){
    VoiceTranslate.asrEngine.finish(VoiceTranslate.sessionId)
  }
  }
}