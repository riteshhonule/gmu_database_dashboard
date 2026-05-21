import React, { useState, useEffect, useCallback } from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import { ChevronLeft, Search, RefreshCw, FileJson, Table as TableIcon } from 'lucide-react';
import api from '../api/client';

const TableDetail: React.FC = () => {
  const { name } = useParams<{ name: string }>();
  const navigate = useNavigate();
  const [data, setData] = useState<any[]>([]);
  const [columns, setColumns] = useState<string[]>([]);
  const [loading, setLoading] = useState(true);
  const [total, setTotal] = useState(0);
  const [page, setPage] = useState(1);
  const [limit] = useState(20);
  const [search, setSearch] = useState('');

  const fetchData = useCallback(async () => {
    setLoading(true);
    try {
      const response = await api.get(`/tables/${name}`, { params: { page, limit, search } });
      setData(response.data.data);
      setColumns(response.data.columns);
      setTotal(response.data.meta.total);
    } catch (err) {
      console.error(err);
    } finally {
      setLoading(false);
    }
  }, [name, page, limit, search]);

  useEffect(() => { fetchData(); }, [fetchData]);

  const totalPages = Math.ceil(total / limit);

  return (
    <div className="animate">
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '2rem' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '1rem' }}>
          <button onClick={() => navigate('/')} className="btn" style={{ background: 'transparent', padding: '0.5rem' }}>
            <ChevronLeft size={24} />
          </button>
          <div>
            <h1 style={{ marginBottom: 0, fontSize: '2rem' }}>{name}</h1>
            <span className="text-muted" style={{ textTransform: 'uppercase', fontSize: '10px', fontWeight: 'bold' }}>{total.toLocaleString()} Records</span>
          </div>
        </div>
        <div style={{ display: 'flex', gap: '1rem' }}>
          <input 
            type="text" 
            placeholder="Search records..." 
            className="search-input" 
            style={{ width: '250px' }}
            value={search}
            onChange={(e) => setSearch(e.target.value)}
          />
          <button onClick={() => fetchData()} className="btn btn-primary" style={{ display: 'flex', alignItems: 'center', gap: '0.5rem' }}>
            <RefreshCw size={18} className={loading ? 'animate' : ''} />
          </button>
        </div>
      </div>

      <div className="data-table-container">
        <div style={{ overflowX: 'auto' }}>
          <table className="data-table">
            <thead>
              <tr>
                {columns.map(col => <th key={col}>{col}</th>)}
              </tr>
            </thead>
            <tbody>
              {loading ? (
                <tr><td colSpan={columns.length} style={{ textAlign: 'center', padding: '5rem' }}>Loading...</td></tr>
              ) : data.map((row, i) => (
                <tr key={i}>
                  {columns.map(col => (
                    <td key={col}>
                      <div style={{ maxWidth: '200px', overflow: 'hidden', textOverflow: 'ellipsis', whiteSpace: 'nowrap' }}>
                        {row[col] === null ? <span style={{ opacity: 0.3 }}>null</span> : String(row[col])}
                      </div>
                    </td>
                  ))}
                </tr>
              ))}
            </tbody>
          </table>
        </div>
        
        <div style={{ padding: '1.5rem', background: 'rgba(255,255,255,0.02)', display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
          <span className="text-muted">Page {page} of {totalPages}</span>
          <div style={{ display: 'flex', gap: '0.5rem' }}>
            <button disabled={page === 1} onClick={() => setPage(p => p - 1)} className="btn" style={{ background: 'rgba(255,255,255,0.1)', opacity: page === 1 ? 0.5 : 1 }}>Prev</button>
            <button disabled={page === totalPages} onClick={() => setPage(p => p + 1)} className="btn" style={{ background: 'rgba(255,255,255,0.1)', opacity: page === totalPages ? 0.5 : 1 }}>Next</button>
          </div>
        </div>
      </div>
    </div>
  );
};

export default TableDetail;
