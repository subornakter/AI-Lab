
:- dynamic book/3.

% Initial Book Records
book(prolog_basics, john, available).
book(artificial_intelligence, peter, available).
book(data_structures, david, borrowed).

% Start
start:-
    nl,
    write('===== LIBRARY BOOK MANAGEMENT SYSTEM ====='), nl,
    menu.

% Menu
menu:-
    nl,
    write('1. Add New Book'), nl,
    write('2. Update Book Status'), nl,
    write('3. Remove Book'), nl,
    write('4. Show All Books'), nl,
    write('5. Search Book'), nl,
    write('6. Exit'), nl,
    write('Enter your choice (1-6): '),
    read(Choice),
    handle_choice(Choice).

% 1. Add Book
handle_choice(1):-
    write('Enter book title: '),
    read(Title),
    write('Enter author name: '),
    read(Author),
    write('Enter book status: '),
    read(Status),
    ( book(Title, _, _)
    -> write('Book already exists!'), nl
    ; (Status = available ; Status = borrowed)
    -> assertz(book(Title, Author, Status)),
       write('Book added successfully.'), nl
    ; write('Invalid status!'), nl
    ),
    menu.

% 2. Update Book Status
handle_choice(2):-
    write('Enter book title: '),
    read(Title),
    ( book(Title, Author, OldStatus)
    -> write('Enter new status: '),
       read(NewStatus),
       (NewStatus = available ; NewStatus = borrowed)
       -> retract(book(Title, Author, OldStatus)),
          assertz(book(Title, Author, NewStatus)),
          write('Book status updated successfully.'), nl
       ; write('Invalid status!'), nl
    ; write('Book not found!'), nl
    ),
    menu.

% 3. Remove Book
handle_choice(3):-
    write('Enter book title: '),
    read(Title),
    ( retract(book(Title, _, _))
    -> write('Book removed successfully.'), nl
    ; write('Book not found!'), nl
    ),
    menu.

% 4. Show All Books
handle_choice(4):-
    nl,
    write('Library Book Records:'), nl,
    ( book(_, _, _)
    -> forall(
         book(Title, Author, Status),
         format('Title: ~w | Author: ~w | Status: ~w~n',
                [Title, Author, Status])
       )
    ; write('No books found.'), nl
    ),
    menu.

% 5. Search Book
handle_choice(5):-
    write('Enter book title: '),
    read(Title),
    ( book(Title, Author, Status)
    -> write('Book Found!'), nl,
       format('Title: ~w~n', [Title]),
       format('Author: ~w~n', [Author]),
       format('Status: ~w~n', [Status])
    ; write('Book not found!'), nl
    ),
    menu.

% 6. Exit
handle_choice(6):-
    write('Thank you for using the Library Management System!'), nl.

% Invalid Choice
handle_choice(_):-
    write('Invalid option!'), nl,
    menu.
