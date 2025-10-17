import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataResponse {
  // Define your data structure here based on your API response
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private apiUrl = 'https://api.example.com'; // Replace with your actual API URL

  constructor(private http: HttpClient) { }

  /**
   * Fetches data from the API
   * @returns Observable containing the API response
   */
  getData(): Observable<DataResponse> {
    return this.http.get<DataResponse>(this.apiUrl);
  }

  /**
   * Fetches data from a specific endpoint
   * @param endpoint The API endpoint to fetch from
   * @returns Observable containing the API response
   */
  getDataFromEndpoint(endpoint: string): Observable<DataResponse> {
    return this.http.get<DataResponse>(`${this.apiUrl}/${endpoint}`);
  }

  /**
   * Posts data to the API
   * @param data The data to send
   * @returns Observable containing the API response
   */
  postData(data: any): Observable<DataResponse> {
    return this.http.post<DataResponse>(this.apiUrl, data);
  }

  /**
   * Updates data at the API
   * @param id ID of the resource to update
   * @param data The updated data
   * @returns Observable containing the API response
   */
  updateData(id: string, data: any): Observable<DataResponse> {
    return this.http.put<DataResponse>(`${this.apiUrl}/${id}`, data);
  }

  /**
   * Deletes data from the API
   * @param id ID of the resource to delete
   * @returns Observable containing the API response
   */
  deleteData(id: string): Observable<DataResponse> {
    return this.http.delete<DataResponse>(`${this.apiUrl}/${id}`);
  }
}