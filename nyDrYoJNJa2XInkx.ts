import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiResponse<T = any> {
  data?: T;
  message?: string;
  status?: number;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = 'https://api.example.com'; // Replace with your API base URL

  constructor(private http: HttpClient) { }

  /**
   * GET request
   * @param endpoint API endpoint to call
   * @returns Observable of the API response
   */
  getData<T>(endpoint: string): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<ApiResponse<T>>(url);
  }

  /**
   * POST request
   * @param endpoint API endpoint to call
   * @param body Request body
   * @returns Observable of the API response
   */
  postData<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.post<ApiResponse<T>>(url, body, {
      headers: new HttpHeaders({
        'Content-Type': 'application/json'
      })
    });
  }

  /**
   * PUT request
   * @param endpoint API endpoint to call
   * @param body Request body
   * @returns Observable of the API response
   */
  putData<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.put<ApiResponse<T>>(url, body, {
      headers: new HttpHeaders({
        'Content-Type': 'application/json'
      })
    });
  }

  /**
   * DELETE request
   * @param endpoint API endpoint to call
   * @returns Observable of the API response
   */
  deleteData<T>(endpoint: string): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<ApiResponse<T>>(url);
  }

  /**
   * Custom GET request with headers
   * @param endpoint API endpoint to call
   * @param headers Additional headers to include
   * @returns Observable of the API response
   */
  getDataWithHeaders<T>(endpoint: string, headers: HttpHeaders): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<ApiResponse<T>>(url, { headers });
  }
}