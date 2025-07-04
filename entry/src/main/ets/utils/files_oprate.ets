import util from '@ohos.util'
import { fileIo } from '@kit.CoreFileKit'

export class FileCommon{
  // 创建文件的方法
  static createAudioFile(){
    //生成文件路径
    const path = getContext().filesDir+'/'+util.generateRandomUUID()+'.wav'
    const file = fileIo.openSync(path,fileIo.OpenMode.CREATE)//读取文件当文件不存在则创建文件  创建模式
    fileIo.closeSync(file)//关闭打开的文件
    return path //录音会存入到这个文件
  }

  //删除文件
  static delFilePath (path:string){
    // 删除文件
    if(path){
      fileIo.unlinkSync(path) //删除文件
    }
  }
}