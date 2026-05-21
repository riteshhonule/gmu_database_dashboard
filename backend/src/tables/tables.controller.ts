import { Controller, Get, Param, Query, BadRequestException } from '@nestjs/common';
import { TablesService } from './tables.service';

@Controller('tables')
export class TablesController {
  constructor(private readonly tablesService: TablesService) {}

  @Get()
  async getTables() {
    return this.tablesService.findAllTables();
  }

  @Get('enums')
  async getEnums() {
    return this.tablesService.findAllEnums();
  }

  @Get(':name/count')
  async getCount(@Param('name') name: string) {
    this.validateTableName(name);
    return this.tablesService.getTableCount(name);
  }

  @Get(':name')
  async getTableData(
    @Param('name') name: string,
    @Query('page') page: string = '1',
    @Query('limit') limit: string = '20',
    @Query('search') search?: string,
    @Query('sortBy') sortBy?: string,
    @Query('sortOrder') sortOrder: 'ASC' | 'DESC' = 'ASC',
  ) {
    this.validateTableName(name);
    const pageNum = parseInt(page, 10) || 1;
    const limitNum = parseInt(limit, 10) || 20;

    return this.tablesService.getTableData(name, pageNum, limitNum, search, sortBy, sortOrder);
  }

  private validateTableName(name: string) {
    // Basic SQL injection prevention: only allow alphanumeric and underscores
    if (!/^[a-zA-Z0-9_]+$/.test(name)) {
      throw new BadRequestException('Invalid table name format');
    }
  }
}
