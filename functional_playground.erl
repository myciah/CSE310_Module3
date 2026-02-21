%%% functional_playground.erl
%%% messing around with erlang functions while learning
%%% this file grew over time, not very organized 

-module(functional_playground).

-export([
    run/0,
    start_worker/0,
    worker/0,
    factorial/1,
    fib/1,
    manual_reverse/1,
    palindrome_check/1,
    even_only/1,
    square_all/1,
    sum_values/1,
    basic_math/3
]).

%%==================================================
%% Section 1: Process / concurrency practice
%% This section was me experimenting with Erlang processes
%% and message passing to see how spawning and receive/send works.
%%==================================================

start_worker() ->
    Pid = spawn(fun worker/0),
    Pid ! {self(), ping},
    receive
        pong ->
            io:format("got pong back~n")
    after 2000 ->
        io:format("worker timed out~n")
    end.

worker() ->
    receive
        {From, ping} ->
            From ! pong,
            worker();
        stop ->
            ok
    end.

%%==================================================
%% Section 2: Main runner / test area
%% This is basically where I call all my functions and print stuff out
%% so I can see if everything works the way I expect.
%%==================================================

run() ->
    io:format("~nRunning playground~n"),

    Numbers = [1,2,3,4,5,6],

    io:format("nums: ~p~n", [Numbers]),
    io:format("fact 5: ~p~n", [factorial(5)]),
    io:format("fib 6: ~p~n", [fib(6)]),

    io:format("reverse: ~p~n", [manual_reverse(Numbers)]),
    io:format("evens: ~p~n", [even_only(Numbers)]),
    io:format("squared: ~p~n", [square_all(Numbers)]),
    io:format("sum: ~p~n", [sum_values(Numbers)]),

    Word = [l,e,v,e,l],
    io:format("palindrome? ~p~n", [palindrome_check(Word)]),

    io:format("10 / 2 = ~p~n", [basic_math(10,2,divide)]),

    start_worker(),

    ok.

%%==================================================
%% Section 3: Math and recursion practice
%% This section is for practicing recursion with math problems
%% like factorial and fibonacci.
%%==================================================

factorial(0) -> 1;
factorial(N) when N > 0 ->
    N * factorial(N - 1).

fib(0) -> 0;
fib(1) -> 1;
fib(N) ->
    fib(N - 1) + fib(N - 2).

%%==================================================
%% Section 4: List operations
%% This section is me practicing list recursion and built-in
%% list functions like map, filter, and fold.
%%==================================================

manual_reverse(List) ->
    manual_reverse(List, []).

manual_reverse([], Acc) ->
    Acc;
manual_reverse([H|T], Acc) ->
    manual_reverse(T, [H|Acc]).

palindrome_check(List) ->
    List == manual_reverse(List).

%% Tried this but didn't end up using it
%% list_len([]) -> 0;
%% list_len([_|T]) -> 1 + list_len(T).

even_only(List) ->
    lists:filter(fun(X) -> X rem 2 == 0 end, List).

square_all(List) ->
    lists:map(fun(X) -> X * X end, List).

sum_values(List) ->
    lists:foldl(fun(X, Total) -> X + Total end, 0, List).

%%==================================================
%% Section 5: Pattern matching with function clauses
%% This section shows how Erlang can match on different atoms
%% to decide what operation to run.
%%==================================================

basic_math(A, B, add) ->
    A + B;
basic_math(A, B, subtract) ->
    A - B;
basic_math(A, B, multiply) ->
    A * B;
basic_math(A, B, divide) when B =/= 0 ->
    A / B;
basic_math(_, _, _) ->
    error(bad_math).