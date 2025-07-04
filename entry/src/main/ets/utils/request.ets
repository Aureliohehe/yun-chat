import { http } from '@kit.NetworkKit'
import { messageResponse } from '../modles/messageRespose'
import { JSON } from '@kit.ArkTS'
import { promptAction } from '@kit.ArkUI'

export async function getRequestMseeage(context: string) {
  const req = http.createHttp()
  try{
    const res = await req.request(`http://api.qingyunke.com/api.php?key=free&appid=0&msg=${encodeURIComponent(context)}`)
    return JSON.parse(res.result as string) as messageResponse
  }catch (error){
    return Promise.reject(error)
  } finally {
    req.destroy()
  }
}