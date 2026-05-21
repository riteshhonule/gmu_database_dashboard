import React, { useState, useEffect } from 'react';
import { Tag, Loader2, Search, Hash, ChevronRight } from 'lucide-react';
import api from '../api/client';

interface EnumType {
  name: string;
  values: string[];
}

const EnumsPage: React.FC = () => {
  const [enums, setEnums] = useState<EnumType[]>([]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState('');

  useEffect(() => {
    const fetchEnums = async () => {
      try {
        const response = await api.get('/tables/enums');
        const data = Array.isArray(response.data) ? response.data : [];
        setEnums(data);
      } catch (err) {
        console.error('Failed to fetch enums', err);
        setEnums([]);
      } finally {
        setLoading(false);
      }
    };
    fetchEnums();
  }, []);

  const filteredEnums = enums.filter(e => e.name.toLowerCase().includes(searchTerm.toLowerCase()));

  if (loading) {
    return (
      <div style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center', height: '50vh', gap: '1rem' }}>
        <Loader2 className="animate" style={{ color: 'var(--brand-primary)' }} size={48} />
        <p className="text-muted font-bold">Introspecting Schema Types...</p>
      </div>
    );
  }

  return (
    <div className="animate">
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-end', marginBottom: '3rem' }}>
        <div>
          <h1>System <span className="text-brand">Enumerations</span></h1>
          <p className="text-muted">Global user-defined types (ENUMs) extracted from public schema.</p>
        </div>
        <div className="stat-box" style={{ flex: 'none', width: '200px' }}>
          <div className="text-muted" style={{ fontSize: '10px', fontWeight: 'bold', textTransform: 'uppercase' }}>Total Types</div>
          <div className="stat-value">{enums.length}</div>
        </div>
      </div>

      <div style={{ marginBottom: '2rem' }}>
        <input 
          type="text" 
          placeholder="Filter enum types..." 
          className="search-input"
          value={searchTerm}
          onChange={(e) => setSearchTerm(e.target.value)}
        />
      </div>

      <div className="card-grid" style={{ gridTemplateColumns: 'repeat(auto-fill, minmax(350px, 1fr))' }}>
        {filteredEnums.map((e) => (
          <div key={e.name} className="table-card" style={{ cursor: 'default', display: 'flex', flexDirection: 'column', height: '100%' }}>
            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '1.5rem' }}>
              <div style={{ display: 'flex', alignItems: 'center', gap: '0.75rem' }}>
                <div style={{ padding: '0.6rem', background: '#f0f9ff', borderRadius: '12px', color: 'var(--brand-primary)' }}>
                  <Hash size={20} />
                </div>
                <h3 style={{ margin: 0, fontSize: '1.1rem', fontWeight: 800, color: '#0f172a' }}>{e.name}</h3>
              </div>
              <span style={{ fontSize: '10px', fontWeight: 900, background: '#f1f5f9', padding: '4px 8px', borderRadius: '6px', color: '#64748b' }}>
                {e.values.length} VALUES
              </span>
            </div>
            
            <div style={{ 
              display: 'grid', 
              gridTemplateColumns: '1fr 1fr', 
              gap: '0.5rem',
              flex: 1
            }}>
              {Array.isArray(e.values) && e.values.map(val => (
                <div key={val} style={{ 
                  background: '#ffffff', 
                  padding: '8px 12px', 
                  borderRadius: '10px', 
                  fontSize: '0.75rem', 
                  fontWeight: 600,
                  color: '#334155',
                  border: '1px solid #f1f5f9',
                  display: 'flex',
                  alignItems: 'center',
                  gap: '0.5rem',
                  boxShadow: '0 1px 2px rgba(0,0,0,0.02)'
                }}>
                  <div style={{ width: '6px', height: '6px', borderRadius: '50%', background: 'var(--brand-primary)', opacity: 0.5 }}></div>
                  {val}
                </div>
              ))}
            </div>
          </div>
        ))}
      </div>
    </div>
  );
};

export default EnumsPage;
