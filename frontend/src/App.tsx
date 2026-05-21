import React from 'react';
import { BrowserRouter as Router, Routes, Route } from 'react-router-dom';
import Layout from './components/Layout';
import Dashboard from './pages/Dashboard';
import TableDetail from './pages/TableDetail';
import EnumsPage from './pages/EnumsPage';

function App() {
  return (
    <Router>
      <Layout>
        <Routes>
          <Route path="/" element={<Dashboard />} />
          <Route path="/table/:name" element={<TableDetail />} />
          <Route path="/enums" element={<EnumsPage />} />
        </Routes>
      </Layout>
    </Router>
  );
}

export default App;
