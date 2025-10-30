/**
 * Tipo que representa una respuesta estándar de una API
 */
type ApiResponse<T = any> = {
  // Código de estado HTTP
  status: number;
  // Mensaje descriptivo
  message: string;
  // Datos devueltos por la API
  data?: T;
  // Indica si la solicitud fue exitosa
  success: boolean;
  // Error opcional si la solicitud falló
  error?: {
    code: string;
    message: string;
  };
  // Metadatos adicionales
  metadata?: {
    timestamp: Date;
    requestId?: string;
  };
};

// Ejemplo de uso:
// type User = { id: number; name: string; email: string; };
// type GetUserResponse = ApiResponse<User>;
// type GetUsersResponse = ApiResponse<User[]>;

export type { ApiResponse };