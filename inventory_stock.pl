
:- dynamic inventory_item/2.

% Initial Inventory
inventory_item(laptop, 10).
inventory_item(mobile, 15).
inventory_item(keyboard, 20).

% Start
start :-
    nl,
    write('==== INVENTORY STOCK MANAGER ===='),
    nl,
    menu.

% Menu
menu :-
    write('1. Add item or increase stock'), nl,
    write('2. Sell item or reduce stock'), nl,
    write('3. Check item quantity'), nl,
    write('4. Show all items'), nl,
    write('5. Clear inventory'), nl,
    write('6. Exit'), nl,
    write('Enter your choice(1-6): '),
    read(Choice),
    handle_choice(Choice).

% Add Item or Increase Stock
handle_choice(1) :-
    write('Enter item name: '),
    read(Item),
    write('Enter quantity to add: '),
    read(Added),
    (
        integer(Added), Added > 0 ->
        (
            inventory_item(Item, OldQty) ->
            NewQty is OldQty + Added,
            retract(inventory_item(Item, OldQty)),
            assertz(inventory_item(Item, NewQty)),
            write('Stock increased successfully!'), nl,
            write('New quantity: '), write(NewQty), nl
        ;
            assertz(inventory_item(Item, Added)),
            write('New item added successfully!'), nl
        )
    ;
        write('Invalid quantity! Enter a positive number.'), nl
    ),
    menu.

% Sell Item or Reduce Stock
handle_choice(2) :-
    write('Enter item name: '),
    read(Item),
    write('Enter quantity to sell: '),
    read(Sold),
    (
        integer(Sold), Sold > 0 ->
        (
            inventory_item(Item, OldQty) ->
            (
                OldQty >= Sold ->
                NewQty is OldQty - Sold,
                retract(inventory_item(Item, OldQty)),
                assertz(inventory_item(Item, NewQty)),
                write('Sale recorded successfully!'), nl,
                write('Remaining stock: '), write(NewQty), nl
            ;
                write('Not enough stock!'), nl,
                write('Available quantity: '), write(OldQty), nl
            )
        ;
            write('Item not found!'), nl
        )
    ;
        write('Invalid quantity! Enter a positive number.'), nl
    ),
    menu.

% Check Item Quantity
handle_choice(3) :-
    write('Enter item name to check: '),
    read(Item),
    (
        inventory_item(Item, Qty) ->
        write('Item found!'), nl,
        write('Item: '), write(Item), nl,
        write('Quantity: '), write(Qty), nl
    ;
        write('Item not found!'), nl
    ),
    menu.

% Show All Items
handle_choice(4) :-
    nl,
    write('All Inventory Items:'), nl,
    (
        inventory_item(_, _) ->
        forall(
            inventory_item(Item, Qty),
            (
                write('Item: '), write(Item),
                write(' Quantity: '), write(Qty), nl
            )
        )
    ;
        write('Inventory is empty!'), nl
    ),
    menu.

% Clear Inventory
handle_choice(5) :-
    retractall(inventory_item(_, _)),
    write('Inventory cleared successfully!'), nl,
    menu.

% Exit
handle_choice(6) :-
    write('Thank you for using Inventory Stock Manager!'),
    nl.

% Invalid Choice
handle_choice(_) :-
    write('Invalid option! Please choose 1 to 6.'), nl,
    menu.
