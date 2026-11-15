:- dynamic student/2.
start:-
nl,
write('=== STUDENT GRADEBOOK SYSTEM ==='),nl,
menu.
menu:-
nl,
write('1.Add Student Record.'),nl,
write('2.Update Student Grade.'),nl,
write('3.Delete Student'),nl,
write('4.Show All Students'),nl,
write('5.Exit'),nl,
write('Choose an option(1-5): '),
read(Choice),
handle_choice(Choice).
handle_choice(1):-
     write('Enter Student name: '),
     read(Name),
     write('Enter Student Grade: '),
     read(Grade),
     ( student(Name, _)
     -> write('Student Already Exists!'),nl
     ; assertz(student(Name,Grade)),
       write('Student record added successfully!'),nl
     ),
     menu.
handle_choice(2):-
     write('Enter Student name: '),
     read(Name),
     (student(Name,OldGrade)
     -> write('Enter New Grade: '),
        read(NewGrade),
        retract(student(Name,OldGrade)),
        assertz(student(Name,NewGrade)),
        write('Student grade updated successfully!'),nl
      ; write('Student not found!'),nl
      ),
      menu.
handle_choice(3):-
     write('Enter student name to Delete: '),
     read(Name),
     ( retract(student(Name, _))
     -> write('Student Deleted Successfully!'),nl
     ;  write('Student not found!'),nl
     ),
     menu. 
handle_choice(4):-
    nl,
    write('===All student Records==='),nl,
    (student(_, _)
    -> forall(
             student(Name,Grade), format('Name: ~w| grade: ~w~n',[Name,Grade]))
    ; write('No student records found.'),nl
    ),
    menu.
handle_choice(5):-
    write('Thank you for using Student Gradebook!'), nl.
handle_choice(_):-
    write('Invalid option!'),nl,
    menu.
    
