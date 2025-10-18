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
   * Method to get data from API
   * @param endpoint API endpoint to fetch data from
   * @returns Observable with the response data
   */
  getData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * Method to post data to API
   * @param endpoint API endpoint to send data to
   * @param data Data to be sent
   * @returns Observable with the response data
   */
  postData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.post<T>(url, data);
  }

  /**
   * Method to update data via PUT request
   * @param endpoint API endpoint to update data at
   * @param data Data to be updated
   * @returns Observable with the response data
   */
  putData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.put<T>(url, data);
  }

  /**
   * Method to delete data
   * @param endpoint API endpoint to delete data from
   * @returns Observable with the response data
   */
  deleteData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.delete<T>(url);
  }

  /**
   * Method to make a custom request with headers
   * @param endpoint API endpoint
   * @param options Custom request options
   * @returns Observable with the response data
   */
  customRequest<T>(endpoint: string, method: string = 'GET', body?: any): Observable<T> {
    const url = `${this.baseUrl}${endpoint}`;
    
    const httpOptions = {
      headers: new HttpHeaders({
        'Content-Type': 'application/json'
      })
    };

    switch (method.toUpperCase()) {
      case 'GET':
        return this.http.get<T>(url, httpOptions);
      case 'POST':
        return this.http.post<T>(url, body, httpOptions);
      case 'PUT':
        return this.http.put<T>(url, body, httpOptions);
      case 'DELETE':
        return this.http.delete<T>(url, httpOptions);
      default:
        throw new Error(`Unsupported HTTP method: ${method}`);
    }
  }
}