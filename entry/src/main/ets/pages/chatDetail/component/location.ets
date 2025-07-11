import { MapComponent, mapCommon, map } from '@kit.MapKit';
import { AsyncCallback } from '@kit.BasicServicesKit';
import { geoLocationManager } from '@kit.LocationKit';
import { JSON } from '@kit.ArkTS';

interface position{
  target:target,
  zoom:number
}
interface target{
  latitude: number,
  longitude: number
}
@Component
export struct location {
  @Link nowLocation:string

  private TAG = "HuaweiMapDemo";
  private mapOptions: mapCommon.MapOptions = {
    position: {
      target: {
        latitude: 39.9,
        longitude: 116.4
      } as target,
      zoom: 10
    } as position
  }
  private callback?: AsyncCallback<map.MapComponentController>;
  private mapController?: map.MapComponentController;
  private mapEventManager?: map.MapEventManager;

  aboutToAppear(): void {
    this.callback = async (err, mapController) => {
      if (!err) {
        // 获取地图的控制器类，用来操作地图
        this.mapController = mapController;
        this.mapController.setMyLocationEnabled(true)//允许我的地位
        this.mapController.setMyLocationControlsEnabled(true)//允许我的地位逐渐显示
        //此时此刻 可以拿定位了
        this.getLocation()
      }
    }
  };
  async  getLocation(){
    try{
      const res=await geoLocationManager.getCurrentLocation()
      this.mapController?.setMyLocation({
        latitude:res.latitude,
        longitude:res.longitude,
        altitude:0,
        accuracy:0,
        speed:0,
        timeStamp:0,
        direction:0,
        timeSinceBoot:0
      })
      //地图上所看到的东西，实际上是照相机对象的镜头位置
      let cameraUpdata:map.CameraUpdate=map.newCameraPosition({
        target:{
          latitude:res.latitude,
          longitude:res.longitude
        },
        zoom:16//缩放级别
      })
      this.mapController?.moveCamera(cameraUpdata)
      AlertDialog.show({message:JSON.stringify(res)})
      //看到具体的位置
      //利用花瓣地图的浮层
      this.mapController?.addMarker({
        position:{
          longitude:res.longitude,
          latitude:res.latitude
        },
        title:"当前位置",
        clickable:true
      })
      // 在定位的位置画个圆
      this.mapController?.addCircle({
        radius:50,
        center:{
          latitude:res.latitude,
          longitude:res.longitude
        },
        // fillColor 圆圈填充色
      })
      // 要拿经纬度点的具体的街道位置
      const result= await geoLocationManager.getAddressesFromLocation({
        latitude:res.latitude,
        longitude:res.longitude
      })
      if(result.length){
        this.nowLocation=result[0].placeName as string
      }
    } catch (e) {
      AlertDialog.show({message:JSON.stringify(e)})
    }
  }
  build() {
    Row() {
      MapComponent({
        mapOptions: this.mapOptions,
        mapCallback: this.callback//地图初始化完成 会调用回调函数
      }).width('100%').height('100%')
    }
    .height('100%')
  }
}
