import React, { useState, useEffect, useMemo } from 'react';
import { Link } from 'react-router-dom';
import { Table, Search, Database } from 'lucide-react';
import api from '../api/client';

interface TableMeta {
  name: string;
  rowCount: number;
  column_count: number;
}

const Dashboard: React.FC = () => {
  const [tables, setTables] = useState<TableMeta[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [searchTerm, setSearchTerm] = useState('');

  useEffect(() => {
    const fetchTables = async () => {
      try {
        const response = await api.get('/tables');
        setTables(response.data);
      } catch (err: any) {
        setError(err.response?.data?.message || 'Failed to fetch database tables');
      } finally {
        setLoading(false);
      }
    };
    fetchTables();
  }, []);

  const filteredTables = useMemo(() => {
    return tables.filter(t => t.name.toLowerCase().includes(searchTerm.toLowerCase()));
  }, [tables, searchTerm]);

  const stats = useMemo(() => ({
    totalTables: tables.length,
    totalRows: tables.reduce((acc, t) => acc + t.rowCount, 0)
  }), [tables]);

  if (loading) {
    return (
      <div style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center', height: '50vh', gap: '1rem' }}>
        <Database className="animate" style={{ color: 'var(--brand-primary)' }} size={48} />
        <p>Loading database schema...</p>
      </div>
    );
  }

  return (
    <div className="animate">
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-end', marginBottom: '3rem' }}>
        <div>
          <h1>Database <span className="text-brand">Explorer</span></h1>
          <p className="text-muted">Manage your PostgreSQL schema and records dynamicallly.</p>
        </div>
        <div className="stats-row" style={{ marginBottom: 0 }}>
          <div className="stat-box">
            <div className="text-muted" style={{ fontSize: '0.625rem', fontWeight: 'bold', textTransform: 'uppercase' }}>Tables</div>
            <div className="stat-value">{stats.totalTables}</div>
          </div>
          <div className="stat-box">
            <div className="text-muted" style={{ fontSize: '0.625rem', fontWeight: 'bold', textTransform: 'uppercase' }}>Total Records</div>
            <div className="stat-value" style={{ color: 'white' }}>{stats.totalRows.toLocaleString()}</div>
          </div>
        </div>
      </div>

      <div style={{ marginBottom: '2rem' }}>
        <input 
          type="text" 
          placeholder="Search tables..." 
          className="search-input"
          value={searchTerm}
          onChange={(e) => setSearchTerm(e.target.value)}
        />
      </div>

      <div className="card-grid">
        {filteredTables.map((table) => (
          <Link key={table.name} to={`/table/${table.name}`} className="table-card">
            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start' }}>
              <div style={{ padding: '0.75rem', background: 'rgba(14, 165, 233, 0.1)', borderRadius: '12px', color: 'var(--brand-primary)' }}>
                <Table size={24} />
              </div>
            </div>
            <h3 style={{ marginTop: '1.5rem', fontWeight: '800' }}>{table.name}</h3>
            <div style={{ display: 'flex', justifyContent: 'space-between', marginTop: '1rem', borderTop: '1px solid var(--border-color)', paddingTop: '1rem' }}>
              <div>
                <div className="text-muted" style={{ fontSize: '10px', textTransform: 'uppercase' }}>Rows</div>
                <div style={{ fontWeight: 'bold', color: 'var(--brand-primary)' }}>{table.rowCount.toLocaleString()}</div>
              </div>
              <div style={{ textAlign: 'right' }}>
                <div className="text-muted" style={{ fontSize: '10px', textTransform: 'uppercase' }}>Columns</div>
                <div style={{ fontWeight: 'bold' }}>{table.column_count}</div>
              </div>
            </div>
          </Link>
        ))}
      </div>
    </div>
  );
};

export default Dashboard;
