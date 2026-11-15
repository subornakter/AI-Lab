:- dynamic todo/1.
start:-
    nl, write('----TO-DO LIST MANAGER----'),nl,
    menu.
menu:-
   nl,
   write('1.Add Task'),nl,
   write('2.Remove Task'),nl,
   write('3.show Tasks'),nl,
   write('4.Exit'),nl,
   write('Choose an option(1-4): '),
   read(Choice),
   handle_choice(Choice).
handle_choice(1):-
     write('Enter task to add: '),read(Task),
     assertz(todo(Task)),
     write('Task added.'),nl,
     menu.
handle_choice(2):-
     write('Enter task to remove: '),read(Task),
     ( retract(todo(Task))
     -> write('Task removed.'),nl
      ; write('Task not found.'),nl
      ),
     menu.
   
handle_choice(3):-
      write('Current To-Do List:'),nl,
      ( todo(_) 
      -> forall(todo(T),format('- ~w~n',[T]))
      ; write('Your list is Empty.'),nl
      ),
      menu.
handle_choice(4):-
      write('Goodbye!'),nl.
handle_choice(_):-
      write('Invalid option.'),nl,
      menu.   
