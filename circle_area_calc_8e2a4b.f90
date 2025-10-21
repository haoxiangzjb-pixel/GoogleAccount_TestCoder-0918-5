program circle_area
    implicit none
    real, parameter :: pi = 3.141592653589793
    real :: radius, area
    
    write(*,*) 'Circle Area Calculator'
    write(*,*) 'Enter the radius of the circle:'
    read(*,*) radius
    
    area = pi * radius * radius
    
    write(*,*) 'Radius:', radius
    write(*,*) 'Area of the circle:', area
    
end program circle_area