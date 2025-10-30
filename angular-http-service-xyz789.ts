import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataServiceConfig {
  baseUrl: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl: string = '';

  constructor(private http: HttpClient) {}

  /**
   * Method to get data from a specified endpoint
   * @param endpoint The API endpoint to fetch data from
   * @returns Observable with the response data
   */
  getData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * Method to post data to a specified endpoint
   * @param endpoint The API endpoint to post data to
   * @param data The data to be sent in the request body
   * @returns Observable with the response data
   */
  postData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<T>(url, data, { headers });
  }

  /**
   * Method to update data at a specified endpoint
   * @param endpoint The API endpoint to update data at
   * @param data The data to be sent in the request body
   * @returns Observable with the response data
   */
  updateData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<T>(url, data, { headers });
  }

  /**
   * Method to delete data at a specified endpoint
   * @param endpoint The API endpoint to delete data from
   * @returns Observable with the response data
   */
  deleteData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }

  /**
   * Method to set the base URL for API requests
   * @param url The base URL to be set
   */
  setBaseUrl(url: string) {
    this.baseUrl = url;
  }
}

interface User {
  id: number;
  name: string;
  email: string;
}