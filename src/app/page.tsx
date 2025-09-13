import { Metadata } from 'next'
import { HeroSection } from '@/components/sections/hero-section'
import { FeaturesSection } from '@/components/sections/features-section'
import { HowItWorksSection } from '@/components/sections/how-it-works-section'
import { GameplaySection } from '@/components/sections/gameplay-section'
import { CommunitySection } from '@/components/sections/community-section'
import { HealthSection } from '@/components/sections/health-section'
import { TestimonialsSection } from '@/components/sections/testimonials-section'
import { PricingSection } from '@/components/sections/pricing-section'
import { CTASection } from '@/components/sections/cta-section'
import { Header } from '@/components/layout/header'
import { Footer } from '@/components/layout/footer'

export const metadata: Metadata = {
  title: 'TRB - Territorio Runner Bikers | Conquista Canarias',
  description: 'Conquista tu espacio, corre y pedalea Canarias. El primer ecosistema gamificado donde corredores y ciclistas conquistan territorios reales en las Islas Canarias.',
  openGraph: {
    title: 'TRB - Territorio Runner Bikers | Conquista Canarias',
    description: 'El primer ecosistema gamificado donde corredores y ciclistas conquistan territorios reales en las Islas Canarias.',
    images: [
      {
        url: '/images/og-home.jpg',
        width: 1200,
        height: 630,
        alt: 'TRB - Conquista territorios reales en Canarias',
      },
    ],
  },
  twitter: {
    card: 'summary_large_image',
    title: 'TRB - Territorio Runner Bikers | Conquista Canarias',
    description: 'El primer ecosistema gamificado donde corredores y ciclistas conquistan territorios reales en las Islas Canarias.',
    images: ['/images/twitter-home.jpg'],
  },
}

export default function HomePage() {
  return (
    <>
      <Header />
      <main className="flex-1">
        {/* Hero Section */}
        <HeroSection />
        
        {/* Features Overview */}
        <FeaturesSection />
        
        {/* How It Works */}
        <HowItWorksSection />
        
        {/* Gameplay & Gamification */}
        <GameplaySection />
        
        {/* Community & Social */}
        <CommunitySection />
        
        {/* Health & Fitness */}
        <HealthSection />
        
        {/* Testimonials */}
        <TestimonialsSection />
        
        {/* Pricing */}
        <PricingSection />
        
        {/* Final CTA */}
        <CTASection />
      </main>
      <Footer />
    </>
  )
}