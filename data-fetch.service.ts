import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataServiceInterface {
  getData<T>(url: string): Observable<T>;
  postData<T>(url: string, data: any): Observable<T>;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService implements DataServiceInterface {

  constructor(private http: HttpClient) { }

  getData<T>(url: string): Observable<T> {
    return this.http.get<T>(url);
  }

  postData<T>(url: string, data: any): Observable<T> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    
    return this.http.post<T>(url, data, { headers });
  }
}