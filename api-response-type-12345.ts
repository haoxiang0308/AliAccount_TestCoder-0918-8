// Tipo TypeScript para una respuesta de API
interface ApiResponse<T = any> {
  data: T;
  status: number;
  message?: string;
  success: boolean;
  timestamp?: string;
  error?: {
    code?: string;
    message: string;
  };
}

// Tipo para una respuesta de API con datos paginados
interface PaginatedApiResponse<T> extends ApiResponse<T[]> {
  pagination?: {
    page: number;
    limit: number;
    total: number;
    totalPages: number;
  };
}

export type { ApiResponse, PaginatedApiResponse };