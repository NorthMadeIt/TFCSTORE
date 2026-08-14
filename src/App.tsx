import { AppRoutes } from './routes/AppRoutes'
import { Header } from './components/layout/Header'
import { Footer } from './components/layout/Footer'
import { BottomNav } from './components/layout/BottomNav'
import { CartDrawer } from './components/cart/CartDrawer'
import { useAuth } from './hooks/useAuth'

function App() {
  useAuth() // hydrate auth state

  return (
    <div className="flex min-h-screen flex-col">
      <Header />
      <main className="flex-1">
        <AppRoutes />
      </main>
      <Footer />
      <BottomNav />
      <CartDrawer />
    </div>
  )
}

export default App
