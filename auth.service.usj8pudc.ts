import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id: number;
  username: string;
  email: string;
  token: string;
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  constructor() {
    // Cargar usuario desde localStorage si existe
    const savedUser = localStorage.getItem('currentUser');
    if (savedUser) {
      this.currentUserSubject.next(JSON.parse(savedUser));
    }
  }

  login(username: string, password: string): Observable<any> {
    // Simulación de llamada a API de autenticación
    return new Observable(observer => {
      // Simulamos una respuesta exitosa
      setTimeout(() => {
        const mockUser: User = {
          id: 1,
          username: username,
          email: `${username}@example.com`,
          token: 'fake-jwt-token'
        };
        
        // Guardamos el usuario en localStorage
        localStorage.setItem('currentUser', JSON.stringify(mockUser));
        this.currentUserSubject.next(mockUser);
        
        observer.next({ success: true, user: mockUser });
        observer.complete();
      }, 1000);
    });
  }

  logout(): void {
    // Eliminamos el usuario de localStorage
    localStorage.removeItem('currentUser');
    this.currentUserSubject.next(null);
  }

  register(userData: { username: string, email: string, password: string }): Observable<any> {
    // Simulación de registro
    return new Observable(observer => {
      setTimeout(() => {
        const mockUser: User = {
          id: 2,
          username: userData.username,
          email: userData.email,
          token: 'fake-jwt-token'
        };
        
        localStorage.setItem('currentUser', JSON.stringify(mockUser));
        this.currentUserSubject.next(mockUser);
        
        observer.next({ success: true, user: mockUser });
        observer.complete();
      }, 1000);
    });
  }

  isAuthenticated(): boolean {
    return this.currentUserSubject.value !== null;
  }

  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  refreshToken(): Observable<any> {
    const currentUser = this.currentUserSubject.value;
    if (!currentUser) {
      return new Observable(observer => observer.error('No user logged in'));
    }

    // Simulación de refresco de token
    return new Observable(observer => {
      setTimeout(() => {
        const updatedUser = { ...currentUser, token: 'new-fake-jwt-token' };
        localStorage.setItem('currentUser', JSON.stringify(updatedUser));
        this.currentUserSubject.next(updatedUser);
        observer.next({ success: true, user: updatedUser });
        observer.complete();
      }, 1000);
    });
  }
}