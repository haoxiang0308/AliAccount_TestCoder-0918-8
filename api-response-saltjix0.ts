/**
 * Tipo que representa una respuesta estándar de una API
 */
type ApiResponse<T = any> = {
  /**
   * Indica si la solicitud fue exitosa
   */
  success: boolean;
  
  /**
   * Código de estado HTTP
   */
  status: number;
  
  /**
   * Mensaje descriptivo
   */
  message: string;
  
  /**
   * Datos devueltos por la API
   */
  data?: T;
  
  /**
   * Error opcional en caso de falla
   */
  error?: {
    code: string;
    message: string;
    details?: any;
  };
};

export type { ApiResponse };