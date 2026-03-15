

% Mini Expert System: Mobile Tariff Advisor

% client(Name, Segment).
% usage_profile(Name, CallsPerMonth, GbPerMonth).
% tariff(Id, MinCalls, MaxCalls, MinGb, MaxGb, Price).
% recommended_tariff(Name, TariffId).


% CLIENTS

client(ivan, regular).
client(olena, vip).
client(petro, new).
client(maria, regular).
client(andrii, vip).
client(nataliia, new).
client(serhii, regular).

% USAGE PROFILES

usage_profile(ivan, 200, 10).
usage_profile(olena, 50, 80).
usage_profile(petro, 30, 5).
usage_profile(maria, 400, 15).
usage_profile(andrii, 100, 60).
usage_profile(nataliia, 70, 20).
usage_profile(serhii, 500, 5).

% TARIFF PLANS

tariff(basic, 0, 100, 0, 10, 10).
tariff(call_plus, 100, 500, 0, 20, 15).
tariff(internet_plus, 0, 200, 20, 100, 20).
tariff(premium, 200, 1000, 50, 200, 30).


% RULES

% Internet-heavy users
recommended_tariff(Client, internet_plus) :-
    usage_profile(Client, Calls, Gb),
    Gb > 50,
    Calls < 200.

% Many calls users
recommended_tariff(Client, call_plus) :-
    usage_profile(Client, Calls, Gb),
    Calls > 200,
    Gb < 20.

% Premium users
recommended_tariff(Client, premium) :-
    usage_profile(Client, Calls, Gb),
    Calls > 200,
    Gb > 50.

% Light users
recommended_tariff(Client, basic) :-
    usage_profile(Client, Calls, Gb),
    Calls < 100,
    Gb < 10.

% FINDALL EXAMPLE

all_recommended_tariffs(Client, Tariffs) :-
    findall(T, recommended_tariff(Client, T), Tariffs).


% USER INTERFACE

advise_tariff_for(Client, Tariff) :-
    recommended_tariff(Client, Tariff).

list_all_tariffs(Client, Tariffs) :-
    all_recommended_tariffs(Client, Tariffs).
