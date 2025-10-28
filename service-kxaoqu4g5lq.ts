import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataResponse {
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl = 'https://jsonplaceholder.typicode.com'; // Example API

  constructor(private http: HttpClient) { }

  /**
   * Fetch data from the specified endpoint
   * @param endpoint API endpoint to fetch data from
   * @returns Observable of the response data
   */
  fetchData<T = DataResponse>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * Fetch data with custom headers
   * @param endpoint API endpoint to fetch data from
   * @param headers Optional HTTP headers
   * @returns Observable of the response data
   */
  fetchDataWithHeaders<T = DataResponse>(endpoint: string, headers?: HttpHeaders): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const options = headers ? { headers } : {};
    return this.http.get<T>(url, options);
  }

  /**
   * Post data to the specified endpoint
   * @param endpoint API endpoint to post data to
   * @param body Data to post
   * @returns Observable of the response data
   */
  postData<T = DataResponse>(endpoint: string, body: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.post<T>(url, body);
  }

  /**
   * Put data to the specified endpoint
   * @param endpoint API endpoint to put data to
   * @param body Data to put
   * @returns Observable of the response data
   */
  putData<T = DataResponse>(endpoint: string, body: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.put<T>(url, body);
  }

  /**
   * Delete data from the specified endpoint
   * @param endpoint API endpoint to delete from
   * @returns Observable of the response data
   */
  deleteData<T = DataResponse>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }
}