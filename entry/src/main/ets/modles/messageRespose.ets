export interface CharResponse{
  message:string
  data:ChatData
}
export interface  ChatData{
  type:number
  info:ChatInfo
}
export interface ChatInfo{
  text:string
}
export interface messageResponse{
  result:number
  content:string
}