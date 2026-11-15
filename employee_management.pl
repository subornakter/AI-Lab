
:- dynamic employee/3.

% Initial Employees
employee(101, rahim, 25000).
employee(102, karim, 30000).
employee(103, sumaiya, 35000).

start :-
    nl,
    write('==== EMPLOYEE MANAGEMENT SYSTEM ===='),
    nl,
    menu.

menu :-
    write('1. Add Employee'), nl,
    write('2. Update Salary'), nl,
    write('3. Delete Employee'), nl,
    write('4. Show All Employees'), nl,
    write('5. Search Employee'), nl,
    write('6. Exit'), nl,
    write('Enter choice: '),
    read(Choice),
    handle_choice(Choice).

% Add Employee
handle_choice(1) :-
    write('Enter Employee ID: '), read(ID),
    write('Enter Name: '), read(Name),
    write('Enter Salary: '), read(Salary),
    (
        employee(ID, _, _) ->
        write('Employee already exists!'), nl
    ;
        assertz(employee(ID, Name, Salary)),
        write('Employee added successfully!'), nl
    ),
    menu.

% Update Salary
handle_choice(2) :-
    write('Enter Employee ID: '), read(ID),
    (
        employee(ID, Name, OldSalary) ->
        write('Enter New Salary: '), read(NewSalary),
        retract(employee(ID, Name, OldSalary)),
        assertz(employee(ID, Name, NewSalary)),
        write('Salary updated successfully!'), nl
    ;
        write('Employee not found!'), nl
    ),
    menu.

% Delete Employee
handle_choice(3) :-
    write('Enter Employee ID: '), read(ID),
    (
        retract(employee(ID, _, _)) ->
        write('Employee deleted successfully!'), nl
    ;
        write('Employee not found!'), nl
    ),
    menu.

% Show All Employees
handle_choice(4) :-
    nl,
    write('All Employee Records:'), nl,
    (
        employee(_, _, _) ->
        forall(
            employee(ID, Name, Salary),
            (
                write('ID: '), write(ID),
                write(' Name: '), write(Name),
                write(' Salary: '), write(Salary), nl
            )
        )
    ;
        write('No employees available!'), nl
    ),
    menu.

% Search Employee
handle_choice(5) :-
    write('Enter Employee ID: '), read(ID),
    (
        employee(ID, Name, Salary) ->
        write('Employee Found!'), nl,
        write('Name: '), write(Name), nl,
        write('Salary: '), write(Salary), nl
    ;
        write('Employee not found!'), nl
    ),
    menu.

% Exit
handle_choice(6) :-
    write('Thank you!'), nl.

% Invalid Choice
handle_choice(_) :-
    write('Invalid choice!'), nl,
    menu.
