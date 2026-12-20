import axios from 'axios'
import router from '../router'

const instance = axios.create({
  baseURL: '/api',
  timeout: 120000
})

instance.interceptors.request.use(
  config => {
    const token = localStorage.getItem('token')
    if (token) {
      config.headers['Authorization'] = "Bearer "+token
    }
    return config
  },
  error => {
    return Promise.reject(error)
  }
)

instance.interceptors.response.use(
  response => {
    return response.data
  },
  error => {
    if (error.response?.status === 401) {
      localStorage.removeItem('token')
      localStorage.removeItem('username')
      localStorage.removeItem('userId')
      window.dispatchEvent(new Event('storage'))
      router.push('/login')
    }
    if (error.response?.status === 403) {
      const message = error.response.data?.message || '无权限操作'
      console.warn('权限拒绝:', message)
      window.dispatchEvent(new CustomEvent('api-error', { detail: { message, status: 403 } }))
    }
    console.error('请求错误:', error)
    return Promise.reject(error)
  }
)

// Properly typed request interface matching runtime behavior (interceptor returns data directly)
interface Request {
  get<T = any>(url: string, config?: any): Promise<T>
  post<T = any>(url: string, data?: any, config?: any): Promise<T>
  put<T = any>(url: string, data?: any, config?: any): Promise<T>
  delete<T = any>(url: string, config?: any): Promise<T>
}

const request: Request = {
  get: (url, config) => instance.get(url, config) as any,
  post: (url, data, config) => instance.post(url, data, config) as any,
  put: (url, data, config) => instance.put(url, data, config) as any,
  delete: (url, config) => instance.delete(url, config) as any
}

export default request
