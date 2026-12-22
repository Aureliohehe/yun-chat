import { preferences } from '@kit.ArkData'
import { JSON } from '@kit.ArkTS'
import { current_user } from '../const'
import { userInfoModel } from '../modles/UserInfo'

const AUTH_STORE_NAME = 'yunshu_auth'
const AUTH_TOKEN_KEY = 'auth_token'
const AUTH_USER_KEY = 'auth_user'

export class AuthStore {
  static context: Context

  static getStore() {
    return preferences.getPreferencesSync(AuthStore.context || getContext(), { name: AUTH_STORE_NAME })
  }

  static saveSession(token: string, user: userInfoModel) {
    const store = AuthStore.getStore()
    store.putSync(AUTH_TOKEN_KEY, token || '')
    store.putSync(AUTH_USER_KEY, JSON.stringify(user))
    store.flush()
    AppStorage.setOrCreate(current_user, user)
  }

  static restore(context: Context) {
    AuthStore.context = context
    try {
      const store = AuthStore.getStore()
      const raw = store.getSync(AUTH_USER_KEY, '') as string
      if (raw && raw.length > 0) {
        const user = JSON.parse(raw) as userInfoModel
        if (user && user.userId && user.userId > 0) {
          AppStorage.setOrCreate(current_user, user)
        }
      }
    } catch (error) {
      console.error('restore session failed: ' + JSON.stringify(error))
    }
  }

  static clear() {
    const store = AuthStore.getStore()
    store.deleteSync(AUTH_TOKEN_KEY)
    store.deleteSync(AUTH_USER_KEY)
    store.flush()
    const emptyUser = new userInfoModel({ userName: '', avatar: '', userId: 0 })
    AppStorage.setOrCreate(current_user, emptyUser)
  }

  static getToken(): string {
    const store = AuthStore.getStore()
    return store.getSync(AUTH_TOKEN_KEY, '') as string
  }
}
