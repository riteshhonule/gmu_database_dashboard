import React, { useState } from 'react';
import { Link, useLocation } from 'react-router-dom';
import { 
  Database, 
  LayoutDashboard, 
  Sun, 
  Moon, 
  Bell,
  LogOut,
  Tag
} from 'lucide-react';
import { motion, AnimatePresence } from 'framer-motion';

const Layout: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const location = useLocation();

  return (
    <div className="app-container">
      {/* Sidebar */}
      <aside className="sidebar">
        <div style={{ display: 'flex', alignItems: 'center', gap: '0.75rem', marginBottom: '3rem' }}>
          <div style={{ 
            width: '40px', 
            height: '40px', 
            background: 'var(--brand-primary)', 
            borderRadius: '10px',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center'
          }}>
            <Database color="white" size={20} />
          </div>
          <div>
            <h2 style={{ fontSize: '1.1rem', margin: 0, fontWeight: 800 }}>GMU</h2>
            <span style={{ fontSize: '9px', color: 'var(--brand-primary)', fontWeight: 'bold', letterSpacing: '1px' }}>ADMIN CONSOLE</span>
          </div>
        </div>

        <nav style={{ flex: 1 }}>
          <Link
            to="/"
            style={{
              display: 'flex',
              alignItems: 'center',
              gap: '0.875rem',
              padding: '0.875rem 1rem',
              borderRadius: '12px',
              textDecoration: 'none',
              color: location.pathname === '/' ? 'white' : '#64748b',
              background: location.pathname === '/' ? 'var(--brand-primary)' : 'transparent',
              marginBottom: '0.5rem',
              transition: 'all 0.2s',
              fontWeight: 600,
              fontSize: '0.9rem'
            }}
          >
            <LayoutDashboard size={18} />
            <span>Dashboard</span>
          </Link>

          <Link
            to="/enums"
            style={{
              display: 'flex',
              alignItems: 'center',
              gap: '0.875rem',
              padding: '0.875rem 1rem',
              borderRadius: '12px',
              textDecoration: 'none',
              color: location.pathname === '/enums' ? 'white' : '#64748b',
              background: location.pathname === '/enums' ? 'var(--brand-primary)' : 'transparent',
              marginBottom: '0.5rem',
              transition: 'all 0.2s',
              fontWeight: 600,
              fontSize: '0.9rem'
            }}
          >
            <Tag size={18} />
            <span>Enums</span>
          </Link>
        </nav>

        <div style={{ marginTop: 'auto', borderTop: '1px solid #e2e8f0', paddingTop: '1.5rem' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: '0.75rem', padding: '0 0.5rem' }}>
            <div style={{ width: '32px', height: '32px', borderRadius: '50%', background: '#f1f5f9', display: 'flex', alignItems: 'center', justifyContent: 'center', color: '#64748b' }}>
              <Bell size={16} />
            </div>
            <div style={{ flex: 1 }}>
              <p style={{ fontSize: '0.8rem', fontWeight: 700, margin: 0 }}>Senior Admin</p>
            </div>
            <LogOut size={16} color="#94a3b8" style={{ cursor: 'pointer' }} />
          </div>
        </div>
      </aside>

      {/* Main Content */}
      <main className="main-content">
        <header style={{ 
          display: 'flex', 
          justifyContent: 'space-between', 
          alignItems: 'center', 
          marginBottom: '2.5rem' 
        }}>
          <div>
            <span className="text-muted" style={{ fontWeight: 600, textTransform: 'uppercase', letterSpacing: '0.05em', fontSize: '0.75rem' }}>
              {location.pathname === '/' ? 'Overview' : `Tables / ${location.pathname.split('/').pop()}`}
            </span>
          </div>
          <div style={{ display: 'flex', gap: '1rem', alignItems: 'center' }}>
            <button style={{ background: '#f1f5f9', border: 'none', padding: '0.5rem', borderRadius: '8px', cursor: 'pointer' }}>
               <Sun size={18} color="#64748b" />
            </button>
          </div>
        </header>

        <AnimatePresence mode="wait">
          <motion.div
            key={location.pathname}
            initial={{ opacity: 0, y: 5 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: -5 }}
            transition={{ duration: 0.2 }}
          >
            {children}
          </motion.div>
        </AnimatePresence>
      </main>
    </div>
  );
};

export default Layout;
