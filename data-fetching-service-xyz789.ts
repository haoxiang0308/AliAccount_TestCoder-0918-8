import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = 'https://api.example.com'; // Replace with your API base URL

  constructor(private http: HttpClient) { }

  // GET request
  getData(endpoint: string, options?: { params?: HttpParams, headers?: HttpHeaders }): Observable<any> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    return this.http.get(url, {
      params: options?.params,
      headers: options?.headers
    }).pipe(
      retry(2), // Retry failed request up to 2 times
      catchError(this.handleError)
    );
  }

  // POST request
  postData(endpoint: string, data: any, options?: { headers?: HttpHeaders }): Observable<any> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    return this.http.post(url, data, {
      headers: options?.headers
    }).pipe(
      catchError(this.handleError)
    );
  }

  // PUT request
  putData(endpoint: string, data: any, options?: { headers?: HttpHeaders }): Observable<any> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    return this.http.put(url, data, {
      headers: options?.headers
    }).pipe(
      catchError(this.handleError)
    );
  }

  // DELETE request
  deleteData(endpoint: string, options?: { headers?: HttpHeaders }): Observable<any> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    return this.http.delete(url, {
      headers: options?.headers
    }).pipe(
      catchError(this.handleError)
    );
  }

  // Error handling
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
    return throwError(() => errorMessage);
  }
}