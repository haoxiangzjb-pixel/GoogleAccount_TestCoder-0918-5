import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable, of } from 'rxjs';
import { map, tap, catchError } from 'rxjs/operators';

export interface ApiResponse<T> {
  data: T;
  status: number;
  message?: string;
}

@Injectable({
  providedIn: 'root'
})
export class ApiConnectorService {
  private baseUrl = 'https://api.example.com';
  private httpOptions = {
    headers: new HttpHeaders({
      'Content-Type': 'application/json'
    })
  };

  constructor(private http: HttpClient) { }

  /**
   * Performs a GET request to the specified endpoint
   * @param endpoint The API endpoint to call
   * @param params Optional query parameters
   * @returns Observable with API response
   */
  get<T>(endpoint: string, params?: any): Observable<ApiResponse<T>> {
    let httpParams = new HttpParams();
    
    if (params) {
      Object.keys(params).forEach(key => {
        httpParams = httpParams.set(key, params[key]);
      });
    }

    return this.http.get<T>(`${this.baseUrl}/${endpoint}`, { 
      headers: this.httpOptions.headers,
      params: httpParams 
    }).pipe(
      map(data => ({ data, status: 200 })),
      catchError(error => {
        console.error('GET request failed:', error);
        return of({ data: null as any, status: error.status, message: error.message });
      })
    );
  }

  /**
   * Performs a POST request to the specified endpoint
   * @param endpoint The API endpoint to call
   * @param body The request body
   * @returns Observable with API response
   */
  post<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    return this.http.post<T>(`${this.baseUrl}/${endpoint}`, body, this.httpOptions).pipe(
      map(data => ({ data, status: 200 })),
      catchError(error => {
        console.error('POST request failed:', error);
        return of({ data: null as any, status: error.status, message: error.message });
      })
    );
  }

  /**
   * Performs a PUT request to the specified endpoint
   * @param endpoint The API endpoint to call
   * @param body The request body
   * @returns Observable with API response
   */
  put<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    return this.http.put<T>(`${this.baseUrl}/${endpoint}`, body, this.httpOptions).pipe(
      map(data => ({ data, status: 200 })),
      catchError(error => {
        console.error('PUT request failed:', error);
        return of({ data: null as any, status: error.status, message: error.message });
      })
    );
  }

  /**
   * Performs a DELETE request to the specified endpoint
   * @param endpoint The API endpoint to call
   * @returns Observable with API response
   */
  delete<T>(endpoint: string): Observable<ApiResponse<T>> {
    return this.http.delete<T>(`${this.baseUrl}/${endpoint}`, this.httpOptions).pipe(
      map(data => ({ data, status: 200 })),
      catchError(error => {
        console.error('DELETE request failed:', error);
        return of({ data: null as any, status: error.status, message: error.message });
      })
    );
  }
}
