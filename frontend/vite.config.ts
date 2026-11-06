import react from '@vitejs/plugin-react'
import { defineConfig } from 'vite'

// https://vite.dev/config/
export default defineConfig({
  plugins: [react()],
  // CORS i backend tillåter bara http://localhost:5173,
  // så avbryt i stället för att byta till en annan port
  server: { port: 5173, strictPort: true },
})