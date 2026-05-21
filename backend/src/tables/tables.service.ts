import { Injectable, InternalServerErrorException, NotFoundException } from '@nestjs/common';
import { DataSource } from 'typeorm';

@Injectable()
export class TablesService {
  constructor(private dataSource: DataSource) {}

  async findAllTables() {
    try {
      const query = `
        SELECT 
          table_name as name,
          (SELECT count(*) FROM information_schema.columns WHERE table_name = t.table_name) as column_count
        FROM information_schema.tables t
        WHERE table_schema = 'public'
        AND table_type = 'BASE TABLE'
        ORDER BY table_name;
      `;
      
      const tables = await this.dataSource.query(query);
      
      // Enhance with row counts and parse column_count
      const tablesWithCount = await Promise.all(
        tables.map(async (table) => {
          const countRes = await this.dataSource.query(`SELECT COUNT(*) FROM "${table.name}"`);
          return {
            name: table.name,
            column_count: parseInt(table.column_count, 10),
            rowCount: parseInt(countRes[0].count, 10),
          };
        }),
      );

      return tablesWithCount;
    } catch (error) {
      throw new InternalServerErrorException('Failed to fetch tables: ' + error.message);
    }
  }

  async getTableCount(tableName: string) {
    try {
      const result = await this.dataSource.query(`SELECT COUNT(*) FROM "${tableName}"`);
      return { count: parseInt(result[0].count, 10) };
    } catch (error) {
      throw new NotFoundException(`Table "${tableName}" not found or error occurred`);
    }
  }

  async getTableData(
    tableName: string,
    page: number,
    limit: number,
    search?: string,
    sortBy?: string,
    sortOrder: 'ASC' | 'DESC' = 'ASC',
  ) {
    try {
      const offset = (page - 1) * limit;
      
      // Get columns to build dynamic search if needed
      const columnsRes = await this.dataSource.query(`
        SELECT column_name 
        FROM information_schema.columns 
        WHERE table_name = $1 AND table_schema = 'public'
      `, [tableName]);
      
      const columns = columnsRes.map(c => c.column_name);

      let query = `SELECT * FROM "${tableName}"`;
      const params = [];

      if (search && columns.length > 0) {
        const searchConditions = columns
          .map((col, idx) => `CAST("${col}" AS TEXT) ILIKE $1`)
          .join(' OR ');
        query += ` WHERE ${searchConditions}`;
        params.push(`%${search}%`);
      }

      if (sortBy && columns.includes(sortBy)) {
        query += ` ORDER BY "${sortBy}" ${sortOrder}`;
      }

      query += ` LIMIT ${limit} OFFSET ${offset}`;

      const data = await this.dataSource.query(query, params);
      const totalCountRes = await this.getTableCount(tableName);

      return {
        data,
        columns,
        meta: {
          total: totalCountRes.count,
          page,
          limit,
          totalPages: Math.ceil(totalCountRes.count / limit),
        },
      };
    } catch (error) {
      throw new InternalServerErrorException(`Failed to fetch data for "${tableName}": ` + error.message);
    }
  }

  async findAllEnums() {
    try {
      const query = `
        SELECT 
          t.typname AS name,  
          JSON_AGG(e.enumlabel ORDER BY e.enumsortorder) AS values
        FROM pg_type t 
        JOIN pg_enum e ON t.oid = e.enumtypid  
        JOIN pg_catalog.pg_namespace n ON n.oid = t.typnamespace
        WHERE n.nspname = 'public'
        GROUP BY t.typname
        ORDER BY t.typname;
      `;
      return await this.dataSource.query(query);
    } catch (error) {
      throw new InternalServerErrorException('Failed to fetch enums: ' + error.message);
    }
  }
}
