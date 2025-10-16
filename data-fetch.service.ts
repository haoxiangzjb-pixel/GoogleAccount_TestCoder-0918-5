import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataServiceConfig {
  baseUrl: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl: string = '';

  constructor(private http: HttpClient) {}

  /**
   * Generic method to get data from an API endpoint
   * @param url The endpoint URL
   * @returns Observable with the response data
   */
  getData<T>(url: string): Observable<T> {
    return this.http.get<T>(`${this.baseUrl}${url}`);
  }

  /**
   * Generic method to post data to an API endpoint
   * @param url The endpoint URL
   * @param data The data to send
   * @returns Observable with the response data
   */
  postData<T>(url: string, data: any): Observable<T> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<T>(`${this.baseUrl}${url}`, data, { headers });
  }

  /**
   * Generic method to put data to an API endpoint
   * @param url The endpoint URL
   * @param data The data to update
   * @returns Observable with the response data
   */
  putData<T>(url: string, data: any): Observable<T> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<T>(`${this.baseUrl}${url}`, data, { headers });
  }

  /**
   * Generic method to delete data from an API endpoint
   * @param url The endpoint URL
   * @returns Observable with the response data
   */
  deleteData<T>(url: string): Observable<T> {
    return this.http.delete<T>(`${this.baseUrl}${url}`);
  }

  /**
   * Set base URL for all requests
   * @param baseUrl The base URL to set
   */
  setBaseUrl(baseUrl: string): void {
    this.baseUrl = baseUrl;
  }
}