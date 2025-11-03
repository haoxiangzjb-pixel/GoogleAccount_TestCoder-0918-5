import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

export interface ApiResponse<T> {
  data: T;
  status: number;
  message: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataConnectorService {
  private apiUrl = 'https://jsonplaceholder.typicode.com'; // Example API

  constructor(private http: HttpClient) { }

  /**
   * GET request to fetch data from API
   * @param endpoint The API endpoint to call
   * @param options Optional HTTP parameters
   * @returns Observable with the response data
   */
  getData<T>(endpoint: string, options?: { params?: HttpParams }): Observable<ApiResponse<T>> {
    const url = `${this.apiUrl}/${endpoint}`;
    return this.http.get<T>(url, options)
      .pipe(
        retry(1),
        catchError(this.handleError),
        // Wrapping response in ApiResponse interface
        // In a real application, you might want to return just T
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * POST request to send data to API
   * @param endpoint The API endpoint to call
   * @param body The data to send in the request body
   * @returns Observable with the response data
   */
  postData<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    const url = `${this.apiUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    
    return this.http.post<T>(url, body, { headers })
      .pipe(
        catchError(this.handleError)
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * PUT request to update data
   * @param endpoint The API endpoint to call
   * @param body The data to update
   * @returns Observable with the updated data
   */
  putData<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    const url = `${this.apiUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    
    return this.http.put<T>(url, body, { headers })
      .pipe(
        catchError(this.handleError)
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * DELETE request to remove data
   * @param endpoint The API endpoint to call
   * @returns Observable that completes when the delete is successful
   */
  deleteData<T>(endpoint: string): Observable<ApiResponse<T>> {
    const url = `${this.apiUrl}/${endpoint}`;
    
    return this.http.delete<T>(url)
      .pipe(
        catchError(this.handleError)
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * Error handling method
   * @param error The HTTP error
   * @returns Error observable
   */
  private handleError(error: any) {
    let errorMessage = '';
    if (error.error instanceof ErrorEvent) {
      // Client-side error
      errorMessage = `Error: ${error.error.message}`;
    } else {
      // Server-side error
      errorMessage = `Error Code: ${error.status}\nMessage: ${error.message}`;
    }
    console.error(errorMessage);
    return throwError(() => new Error(errorMessage));
  }
}