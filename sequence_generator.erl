-module(sequence_generator).
-export([generate_and_save/0, generate_sequence/0]).

% Generate a sequence using list comprehension
generate_sequence() ->
    [X * 2 || X <- lists:seq(1, 10)].

% Generate sequence and save to a file with random name
generate_and_save() ->
    Sequence = generate_sequence(),
    RandomName = generate_random_filename(),
    FileName = RandomName ++ ".txt",
    ok = file:write_file(FileName, io_lib:format("~p~n", [Sequence])),
    io:format("Sequence ~p saved to file: ~s~n", [Sequence, FileName]),
    FileName.

% Generate a random filename using current time
generate_random_filename() ->
    {MegaSecs, Secs, MicroSecs} = os:timestamp(),
    RandomStr = integer_to_list(MegaSecs) ++ integer_to_list(Secs) ++ integer_to_list(MicroSecs),
    "sequence_" ++ RandomStr.