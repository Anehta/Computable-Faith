# Credo · 2 · From existence to Christ? · 41–72

[Reading guide](README.md) · [Read together (5)](lessons.md) · [Bible passages (66)](scripture.md) · [Bible questions (265)](questions.md) · [What we assume (144)](premises.md) · [What we can conclude (49)](claims.md)

English · [简体中文](../zh-Hans/book-2-2.md) · [Language index](../../LANGUAGES.md)

> These books include machine translation. Check the Chinese originals before teaching.

This reading edition follows the original page numbers. Check the original for diagrams, formulas and experiments.

Pages · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**How do we say “at least this many”?**

First make sure we can count the required number of objects. Then combine smaller questions into a table of answers by number.

Equality.fill\_depth Spectrum.lean 43

Asking in succession for more distinct objects adds the same number of nested quantifiers.

Equality.makes\_space Spectrum.lean 50

Once we find a given number of distinct objects, no shorter list can contain them all.

Equality.fill\_correct Spectrum.lean 64

Given some distinct objects in hand, we can find the required number of fresh ones exactly when the total capacity suffices.

Equality.atLeast\_correct Spectrum.lean 85

The sentence we wrote for “at least this many” really does express a lower bound on the count.

Equality.capacity Spectrum.lean 88

A room with a fixed number of seats can seat a group exactly when the people are no more numerous than the seats.

Equality.sharp Spectrum.lean 98

To test whether there is at least one more object, stopping one short gives a wrong answer. In general we cannot lower the bound on the check.

Equality.word\_ok Spectrum.lean 109

Writing a program’s yes or no as a logical sentence preserves its answer.

Equality.yes\_branch Spectrum.lean 112

When the condition holds, we need only the first of the two answers.

Equality.no\_branch Spectrum.lean 117

When the condition fails, we need only the second answer.

## 42

**Which questions are beyond the language itself?**

We use only first-order logic, equality and variables with no further meaning. Adding names, colors or relations calls for a new study.

Equality.profile\_correct Spectrum.lean 126

Turn the answers for each count into a sequence of questions. For every count beyond the chosen limit, use the final answer again.

Equality.profile\_depth Spectrum.lean 140

The questions about counts stay within the chosen limit on nesting.

Equality.sizes\_only Spectrum.lean 153

In a language with equality alone, every sentence with no open variables can be replaced by a combination of thresholds on the count. This works in finite and infinite domains.

Equality.spectra Spectrum.lean 165

List the truth values for each size starting at zero. Sentences using only equality express exactly the lists that eventually stop changing.

Equality.formula\_fixed Spectrum.lean 189

With just one place left to identify an object and no extra names or relations, renaming everything preserves the judgment.

Equality. formulas\_cannot\_name Spectrum.lean 193

If a formula of this kind selects exactly one object, there cannot have been two distinct objects to begin with.

Equality.no\_parity Spectrum.lean 197

No single sentence using only equality can test whether the size is even for every positive finite size.

Equality.nat\_room Spectrum.lean 205

However many places we specify, there are enough distinct natural numbers to fill them.

Equality.no\_finiteness Spectrum.lean 209

Any sentence using equality alone that holds in every finite nonempty domain also holds in the infinite domain of all natural numbers.

## 43

**Existing here and existing everywhere**

Necessity is always relative to the possibilities we admit. Finding something here gives us no right to assume every case is nonempty.

Possibility.unavoidable Possibility.lean 21

When each thing must come with everything it needs, a case is nonempty exactly when the common source is present.

Possibility.necessary\_iff Possibility.lean 25

When all dependencies are respected, the common source is present in every case exactly when each case is nonempty.

Possibility. one\_necessary\_source Possibility.lean 30

Combine the three rules for a common source with two conditions on each world. Each world is nonempty and contains whatever its members need. Then one unique source is present everywhere.

Possibility. path\_characterization Possibility.lean 42

Every list that respects the dependencies and includes A must include B exactly when we can follow dependencies from A to B.

Possibility. robust\_necessity Possibility.lean 46

Among all nonempty lists respecting the dependencies, the common source alone is indispensable to every list.

Possibility. no\_modal\_shortcut Possibility.lean 59

Even with something here and a unique source in the diagram, allowing one empty list rules out anything being present everywhere.

Possibility.shifting Possibility.lean 69

A and B take turns. Someone is always present, yet no one is present every time.

Possibility. common\_by\_omission Possibility.lean 82

Suppose no list is empty, we can combine the absences from any two lists, and one list is finite. At least one person is never absent.

Possibility.endless\_loss Possibility.lean 106

Keep raising the starting point of the list of integers. Each list is nonempty and we can keep narrowing it down. Eventually every integer drops out.

Possibility. indistinguishable\_doubles Possibility.lean 114

Two people may always appear together even when all the rules hold. Constant presence alone leaves uniqueness open.

## 44

**If people are present together, why is their number still uncertain?**

Narrowing the list as far as possible shows only that everyone left is always present. We still have to ask whether any two can be told apart.

Presence.minimum Presence.lean 23

If we can combine absences and have one finite list, some list contains exactly the people who are always present.

Presence.iff\_minimum Presence.lean 49

Given one finite list, we can combine any two sets of absences exactly when a list exists containing all and only the people always present.

Presence.unique\_pattern Presence.lean 55

The conditions on the lists ensure at least one person is always present. All such people share one pattern of appearances.

Presence.unique\_bearer Presence.lean 61

Requiring a list that separates each pair of distinct people gives us the further guarantee that only one person is always present.

Presence.joint\_room Presence.lean 72

In the example where one person is optional and all others are always present, we can preserve the absences from two lists at once.

Presence.necessary\_room Presence.lean 80

In this example everyone except the optional person is always present.

Presence.mem\_enum Presence.lean 92

The finite list of numbers we generate really does include every number in the specified range.

Presence.any\_size Presence.lean 103

Any positive integer can be the exact number of people always present. Even if the lists vary, those people can share a single pattern of appearances.

## 45

**How do individual dependencies form a path?**

Here we follow arrows from results back to conditions. Ending every path, rejoining branches and connecting the diagram each address a different problem.

Path.one Dependence.lean 20

A single direct dependency is already a path of dependence.

Path.append Dependence.lean 22

If you can reach A and then go from A to B, joining the two paths takes you to B.

Path.along Dependence.lean 27

A property preserved along each edge is preserved all the way to the other end of any finite path.

Ground.pinned Dependence.lean 56

Tracing back from a point with no prerequisites takes us only to that point itself.

Ground.bound Dependence.lean 61

If every backward search ends, we can get from any point to one with no further prerequisites.

Ground.normal Dependence.lean 72

If every backward search ends and every fork can rejoin, we reach just one ultimate starting point from a given place.

Ground.transport Dependence.lean 90

If every backward search ends and branches can rejoin, two points connected when we ignore arrow directions lead back to the same ultimate starting point.

Ground.one\_source Dependence.lean 100

A nonempty network, termination of every backward search, branches that can rejoin and a connected diagram together guarantee a unique common source.

Forks.without\_contact Forks.lean 11

Keep termination and the rule for forks but allow two isolated points. We can lose the common source.

Forks.without\_join Forks.lean 28

Keep connectedness and termination but let one thing depend on two unrelated conditions. Again we can lose the common source.

## 46

**Does having a source rule out tracing back forever?**

Being able to reach the same place eventually differs from having every path come to an end.

Ground.near\_forward Dependence.lean 106

Any route we could follow along the arrows remains open after we erase the directions.

Ground.near\_backward Dependence.lean 111

Erase the directions and we can also follow a route along the arrows in reverse.

Ground.conditions Dependence.lean 116

With a common source there are no isolated parts. The branches of every fork can meet at the source.

Ground.exact Dependence.lean 122

In a nonempty network where every backward search ends, having a unique common source is equivalent to being connected with every fork able to rejoin.

Ground.unique\_primitive Dependence.lean 126

Once we have a common source with no prerequisites, there is no second independent starting point in the diagram.

Ground.rank Dependence.lean 129

If a level marked by a natural number strictly decreases with every backward step, the search must end.

Forks.without\_stop Forks.lean 51

Each number depends on a larger one. The diagram is connected and branches can meet, yet we never reach a starting point.

Forks. termination\_not\_required Forks.lean 76

At every step we can go straight to zero or keep going to larger numbers. There is still a unique common source, yet some paths never end.

## 47

**What can we learn from the records?**

Being able to look up an answer requires only a correspondence. It leaves open whether anyone has learned to use it or can control the outcome.

Info.readable\_iff Information.lean 35

We can look up an answer from a signal alone exactly when the answer is the same in any two situations giving that signal.

Info.complete\_iff Information.lean 45

A signal answers every yes-or-no question about the trials if and only if distinct trials always give distinct signals.

Info.propagate Information.lean 54

Suppose there is one common source, every backward search ends and inputs determine downstream results. Identical records at the source then give identical records throughout the network.

Info.source\_criterion Information.lean 63

In this deterministic network the source can distinguish all trials exactly when the records of the whole network together can distinguish them.

Info.first\_difference Information.lean 71

If the network changes and inputs determine downstream results, only the source can change while all its direct inputs stay fixed.

Info.frozen Information.lean 83

When inputs determine downstream results and every backward search ends, fixing the common source fixes the whole network.

Info.powers Information.lean 87

If the signal distinguishes every case, being able to set it to any possible value is equivalent to being able to realize any attainable description of a case.

Info.signal\_not\_control Information.lean 96

The same display distinguishes two situations. One controller can select both and another can select only one. Seeing the difference gives no guarantee of control.

Info.internal\_limit Information.lean 106

If each state can encode only one question, at least one yes-or-no question about the states will be missing from the list.

Info.two\_laws Information.lean 118

Two points with a single one-way dependency meet all three conditions. Paths end, branches can rejoin and the diagram is connected.

Info.need\_local\_law Information.lean 129

Allow a downstream point to change on its own. The source can stay fixed while the combined records still tell two cases apart.

## 48

**How can we connect two names?**

First require consistent clues. Read each same-person link in either direction and follow the links one by one along a chain.

Names.rev Names.lean 25

If a chain of same-person clues leads from A to B, it also leads from B to A.

Names.trans Names.lean 30

If the evidence links A to B as the same person, and also links B to C in that way, it links A to C.

Names.same Names.lean 32

If every same-person clue is reliable, a chain of these clues still identifies one person.

Names.conflict Names.lean 40

If a reliable record says names from two different groups refer to different people, the people in those groups must be distinct.

Names.card Names.lean 48

Two names are connected by same-person links exactly when the lists of names reachable from each are identical.

Names.faithful Names.lean 55

With no conflict, we can assign a different person to each connected group of names and satisfy all the clues.

Names.consistent Names.lean 59

Assigning all names to people is possible exactly when no pair explicitly called different is also connected by same-person links.

Names.equality Names.lean 65

With consistent clues and no limit on the number of people, two names must refer to the same person only if a chain of same-person clues connects them.

## 49

**When can we rule out another person?**

Can we merge two names? Compare a similar question in the network. If everyone must pass through one person, does that rule out other successful teams?

Names.fuse Names.lean 71

Once we replace B’s number with A’s, both have the same number.

Names.changed Names.lean 73

When we merge just two groups of numbers, any previously distinct numbers that become equal must come from those two groups.

Names.can\_merge Names.lean 82

If no clue says that the two groups name different people, treating them as one person still fits every known condition.

Names.inequality Names.lean 92

With consistent clues, two names must refer to different people if and only if at least one clue between the two groups says the people are different.

Names.undecided Names.lean 98

With neither a same-person chain nor evidence of different people, we can arrange one case with a single person and another with two.

Names.elimination Names.lean 104

If the list really does include everyone and we have ruled out all other candidates, we can identify the one who remains.

Network.aligns Network.lean 10

In the test network, the person who decides whether the team covers all routes is the very person every route to a public terminal must pass through.

Network.one Network.lean 24

Mark both terminals as people too. There is still only one person through whom all routes must pass.

Network.both\_teams Network.lean 36

That one person alone can cover all routes. The others can also succeed by covering both terminals.

Network.weaker Network.lean 44

Even with just one person on every route, both teams in a division can succeed. The two requirements differ in strength.

## 50

**Which points must every route pass through?**

Specify which points we may use along a path. If a path through that region exists, we can study which points every route needs.

Route.start Routes.lean 19

A region allowing a complete route must include its starting point.

Route.last Routes.lean 24

A region allowing a complete route must also include its destination.

Route.relax Routes.lean 29

Widen the region and every previously open route stays open.

Route.prepend Routes.lean 34

Add one step at the front and include the new starting point in the region to make a longer route.

Route.append Routes.lean 38

Two paths that meet end to end in the same region also form a path in that region.

Route.plain Routes.lean 43

Lift the restrictions on points along the way and every previously open route remains open.

Route.paths Routes.lean 48

If a path exists, we can follow it when every point is allowed.

Route.tails Routes.lean 53

From each point along an allowed route we can continue to its original destination.

Route.trim Routes.lean 58

Removing points unreachable from an earlier starting place preserves this part of the route through the current starting point.

RouteOrder.closed Routes.lean 71

If tracing back one step at a time must end, tracing back at least one step at a time cannot go on forever either.

RouteOrder.lower\_of\_ne Routes.lean 80

Getting from A to a different point B takes at least one step.

RouteOrder.no\_loop Routes.lean 85

If every backward search ends, no positive number of steps can take us back to the same place.

## 51

**In what order must we pass through those points?**

Trace a message from recipient back to source. If every route back from B passes through C, then C is closer to the source than B or is B itself.

RouteOrder.antisym Routes.lean 89

Suppose every backward search must stop. If we can trace A back to B and B back to A, they must be the same position.

RouteOrder.minimal Routes.lean 95

When every backward search ends, any nonempty set of candidate points has at least one from which we can trace back to no other candidate.

RouteOrder.self Routes.lean 108

Every route starting at a point includes that point.

RouteOrder.endpt Routes.lean 109

All routes to a given destination include that destination.

RouteOrder.transfer Routes.lean 111

If a required point is different from the starting point, it remains unavoidable after any first step.

RouteOrder.below Routes.lean 114

If we can reach the source, we can also reach every point that lies on all paths to it.

RouteOrder.comesAfter Routes.lean 117

Every path to the source goes through A. Every path from A to the source goes through B. So the original path must go through B too.

RouteOrder.if\_children Routes.lean 120

Before we reach the source, if a point is unavoidable after every possible first step, it is already unavoidable.

RouteOrder.compare Routes.lean 127

The points on every route from a given place to the source have an order. At least one of any two lies on every route from the other to the source.

RouteOrder.nearest Routes.lean 142

From any nonempty group of shared unavoidable points we can pick the one closest to the source. All the others must pass through it to reach the source.

## 52

**When do pairwise meetings imply that one person is present throughout?**

Count only points marked as people in advance. Routes can share a machine without sharing a single person.

Bottleneck.flip Bottleneck.lean 25

If the routes from A and B share an unavoidable point, swapping A and B preserves that fact.

Bottleneck.backwards Bottleneck.lean 29

If the marks on two paths have no overlap, swapping the paths leaves them disjoint.

Bottleneck.consolidate Bottleneck.lean 35

Suppose each possible next step backward on this side shares an unavoidable person with the other side. We can find one person both sides must already pass through.

Bottleneck.advance Bottleneck.lean 48

If the sides have no unavoidable person in common, a side still short of the source can take at least one backward step and keep that property.

Bottleneck.lift Bottleneck.lean 55

Suppose two routes share no people. If the point we want to add shares no person with the other route, we can safely add that step.

Bottleneck.base Bottleneck.lean 63

When one end is already the source and the two sides share no unavoidable person, we can directly choose two routes that share no people.

Bottleneck.disjoint\_routes Bottleneck.lean 70

If every backward search ends, two sides with no unavoidable person in common have complete routes that share no people at all.

Bottleneck.pair\_iff Bottleneck.lean 92

Every pair of routes traced back from the two recipients shares a person exactly when there is one person neither side can avoid.

Bottleneck.common Bottleneck.lean 113

Given a source and a recipient, suppose every backward search ends and every pair of complete routes shares a person. Among the people on every route, exactly one is closest to the source.

Bottleneck.from\_gate Bottleneck.lean 130

If one person is on every route, any two routes will of course meet that person.

Bottleneck.criterion Bottleneck.lean 133

Under our network conditions, testing whether every pair of routes shares a person is equivalent to testing for a unique common messenger closest to the source.

Bottleneck.failure Bottleneck.lean 139

If no person is on every route through the network, we can pick two routes that share no people.

## 53

**Tracing differences in what we receive back to the sender**

Put all the recipients’ messages together. If inputs determine outputs, a difference in the outputs leads back to a difference upstream.

Transmission.trace\_change Transmission.lean 22

In a network where inputs determine downstream results, different records at the recipient let us trace a path of differences all the way back to the source.

Transmission. carries\_difference Transmission.lean 40

If downstream records distinguish two trials, the record at every unavoidable post must distinguish them too.

Transmission.clarity Transmission.lean 46

If the records received distinguish all cases, the record at any post common to every route also distinguishes them all.

Transmission.source\_clear Transmission.lean 54

If the records received distinguish all cases, the record at the source also distinguishes them all.

Transmission.read\_together Transmission.lean 58

Under these conditions the source and the shared post can answer the same yes-or-no questions about the trials from their records.

Transmission.source Transmission.lean 91

Under the full network conditions there is a unique common source. It is present in every case and its records distinguish all trials.

Transmission.channel Transmission.lean 97

For such a source there is exactly one closest human post common to every route. It occupies a different place from the source and distinguishes just as many trials.

Transmission.combined Transmission.lean 104

Bringing the two arguments into one network identifies both the unique common source and the shared post closest to it.

Transmission.no\_visibility Transmission.lean 111

If downstream records fail to distinguish all trials, we can give an example where the source distinguishes trials that the unavoidable post cannot.

## 54

**Combining lists from infinitely many people**

Begin with a general mathematical method. Add one person at a time and allow any chain of nested lists to be combined.

Chain.le\_self Chain.lean 26

Everyone on a list belongs to that list.

Chain.antisym Chain.lean 28

If each of two lists contains the other, they list the same people.

Chain.trans Chain.lean 31

Everyone on list A is on list B. Everyone on list B is on list C. So everyone on list A is on list C.

Chain.member Chain.lean 34

Combine the people from several lists and each original list is contained in the combined one.

Chain.extend Chain.lean 50

Adding a chosen person keeps everyone already on the list.

Chain.compareWith Chain.lean 52

Compare any stage with a stage that meets the rule for adding one person at a time. The other stage either fits inside it or already contains its next step.

Chain.tight Chain.lean 72

Every stage we build as specified meets the rule for adding one person at a time.

Chain.tower Chain.lean 102

Lists grown in the specified way can be compared. Of any two, one must contain the other.

Chain.top Chain.lean 108

Choose someone new whenever anyone is missing and allow nested lists to be combined. We can eventually include everyone.

Chain.induction Chain.lean 120

Suppose a property holds for the empty list, survives adding any person and survives combining nested lists. Then it holds for the list of everyone.

## 55

**How much do three voting rules imply together?**

More yes votes cannot hurt. Reversing every vote reverses the result. Counting rows first and columns first gives the same answer on every square table.

Selection.endpoints Selection.lean 31

If more yes votes cannot hurt and reversing all votes reverses the outcome, unanimous rejection loses and unanimous approval wins.

Selection.exclusive Selection.lean 36

Under these two rules, two teams with no shared members cannot each carry the proposal on their own.

Selection.no\_split Selection.lean 40

When all three voting rules hold, two teams that lose separately also lose together.

Selection.chain\_limit Selection.lean 68

Take a chain of nested losing teams of any length. The three rules guarantee that even the combined team loses.

Selection.single Selection.lean 86

Even with infinitely many voters, the three rules ensure that someone can carry the proposal with a single vote.

Selection.individual Selection.lean 95

Suppose more yes votes cannot hurt and reversing every vote reverses the result. If one person can win alone, the proposal must lose without that person.

Selection.identity Selection.lean 106

If the result of every vote always matches both A’s vote and B’s vote, A and B must be the same person.

Selection.exactly\_one Selection.lean 109

Together the three rules give a unique deciding voter. The result always agrees with that person’s answer.

Selection.point\_laws Selection.lean 114

Choosing one deciding voter in advance and taking that person’s answer as the result really does satisfy all three rules.

Selection.as\_point Selection.lean 117

If a rule agrees with one person’s vote in every ballot, it is the same function as reading that vote directly.

Selection.characterization Selection.lean 122

The three voting conditions together are equivalent to having exactly one voter whose vote always determines the result.

Selection.no\_anonymous Selection.lean 132

With two distinct people, we cannot keep all three conditions and also insist that swapping any two votes never changes the result.

## 56

**What can change if we drop one rule?**

Check the three conditions on small examples. Then ask separately about helping everyone together and helping each person individually.

Choices.more\_mono Choices.lean 19

When a majority of three already approves, one more yes vote cannot cause a loss.

Choices.more\_dual Choices.lean 25

Reverse all three votes and the majority result reverses too.

Choices.table\_result Choices.lean 33

On the same three-person square table, taking row majorities first wins and taking column majorities first loses.

Choices.without\_exchange Choices.lean 36

Majority voting among three meets the first two rules. Without the row and column rule, one person need not decide the outcome.

Choices.without\_dual Choices.lean 46

Let one yes vote suffice. More yes votes cannot hurt and rows and columns agree, but reversing all votes may keep the result unchanged. No one voter has to decide it.

Choices.without\_mono Choices.lean 62

Always take the opposite of a particular vote. This respects reversal and the order of counting, yet more yes votes can hurt. The rule copies no one’s vote.

Choices.common Choices.lean 82

Suppose success for everyone together follows the three rules and no individual beneficiary has two disjoint successful teams. One and the same person then decides success for each beneficiary.

Choices. joint\_can\_hide\_backups Choices.lean 99

Even when everyone’s success together depends on one person, a particular beneficiary may have other helpers. Check “everyone together” and “each person” separately.

## 57

**Whom do we encounter on every path?**

A team succeeds when every complete route meets at least one member of the team.

Cuts.increasing Cuts.lean 23

Once a team covers all routes of transmission, adding people keeps every route covered.

Cuts.presence Cuts.lean 28

Given a recipient and a reachable source, someone can cover every route alone exactly when that person is on every route.

Cuts.all\_or\_none Cuts.lean 40

If a team fails, the remaining people must succeed. This condition is equivalent to requiring every pair of routes to share a person.

Cuts.sole Cuts.lean 61

Everyone except a given person fails even together exactly when there is a route that meets no other messenger.

Cuts.exact\_person Cuts.lean 76

A team’s success depends only on whether a particular person joins exactly when every route meets that person and at least one route meets only that person.

Cuts.dual\_point Cuts.lean 89

In a network with a root where tracing backward always ends, exactly one side of each division succeeds if and only if someone is on every route and is the only person on at least one route.

Cuts.coincide Cuts.lean 103

For these rules about covering routes, if exactly one side succeeds in every division, all three voting conditions already hold.

Cuts.no\_second Cuts.lean 111

If exactly one side succeeds in every division, two distinct people cannot each cover all routes alone.

## 58

**Being able to help and being willing to help**

There are two ways to use a voucher. First specify what can be done and what it costs. Then compare the choices under different ways of scoring.

Gift.singles Gift.lean 23

If names make no difference to the score, any two outcomes benefiting just one person should have equal scores.

Gift.strict\_iff Gift.lean 31

Suppose all single recipients count equally and helping one more person always improves the result. An alternative strictly beats helping just one person exactly when it helps at least two.

Gift.capacity Gift.lean 57

Under the voting rules, if each person lacks an independent backup team, exactly one participant can bring success to everyone alone and is needed by every successful team.

Gift.outcome Gift.lean 74

If the key participant can benefit everyone alone and chooses to give up their own share, exactly the other people benefit.

Gift.offered Gift.lean 78

Under these assumptions about ability and scoring, there is a unique key person who can transfer their benefit to others. The result improves strictly when at least two others benefit.

Gift.still\_more Gift.lean 90

Giving a particular person extra points can still preserve the rule that keeping all current recipients and adding one more improves the result.

Gift.reversal Gift.lean 101

For the same two uses of the voucher, giving extra weight only to oneself can reverse the preference while still valuing each extra recipient.

Roster.sample Roster.lean 10

With enough distinct objects on a list, we can match each of a given number of labels to a different object.

Roster.expand Roster.lean 25

If we can match each person in A with a different person in B, then B has room for at least as many people as A.

Roster.capacity\_of Roster.lean 29

If everyone fits into a finite set of separate seats, there is an exact count. We can list that many people and no more.

Roster.finite\_score Roster.lean 41

For any finite population there is a way of scoring that ignores names and rewards helping one more person while keeping all earlier recipients.

Roster.test\_case Roster.lean 81

Give three people the same options for redeeming a voucher. Two ways of valuing an additional recipient can still disagree about giving up the voucher.

## 59

**The timing of a message and the lifetime of its sender**

Two trials have identical earlier inputs and different later answers. At the unavoidable post the person must speak in person while alive.

History.view\_iff History.lean 54

Two records agree up to a time when they match at every moment at or before that time.

History.causal History.lean 62

If inputs up to each time determine results up to that time, the whole input history determines the whole result.

History.lost\_signal History.lean 68

At a post reserved for a living person speaking in person, no message goes out at a moment when that person is dead.

History.silent History.lean 74

Suppose the earlier records agree, the person stays dead throughout the later interval and no one can send a message in their place. The records at the post still agree in both trials.

History.living\_window History.lean 85

If earlier inputs agree but new replies differ, and the difference must go through a post where only a living person can speak in person, that person was alive for at least one moment in between.

History.actual\_again History.lean 94

Link a confirmed death with a later moment when the very same person is alive. This gives the sequence of living again after death.

History.same\_bearer History.lean 101

Under the full network conditions, suppose the same unavoidable person really died. A new reply that meets the conditions for personal speech implies that the person was alive again within the given interval.

History.next\_slot History.lean 110

If the time range shrinks to just the next interval, the activity in question takes place in that interval.

History.fresh\_origin History.lean 117

In a network where downstream points cannot change without cause or see the future, a difference in new replies must reflect a new difference at the source.

## 60

**Testing prerecorded and live answers**

A terminal connects to just one relay post. Changing the wiring may leave the output unchanged, so records alone can lead us to identify the wrong person as unavoidable.

Relay.src Relay.lean 34

With the wiring in the relay experiment, every point leads back to the same source that depends on no other point.

Relay.graph Relay.lean 43

This wiring meets the three conditions. Tracing backward ends, branches can rejoin and the whole diagram is connected.

Relay.gate Relay.lean 52

The messenger connected to the terminal lies on every complete route.

Relay.short Relay.lean 63

For each terminal we can give a complete route with just three points, the terminal, the person connected to it and the source.

Relay.unique\_gate Relay.lean 69

Follow that shortest route. No messenger other than the one connected to the terminal can be on every route.

Relay.first Relay.lean 77

This messenger is the common messenger closest to the source.

Relay.signal Relay.lean 91

Send a signal at the chosen time and the signal record distinguishes the two input values.

Relay.echo Relay.lean 96

If receipt cannot precede sending and two send logs agree up to a given time, delayed delivery cannot create an earlier difference.

Relay.causalPast Relay.lean 106

When a message is sent at or before receipt, this relay experiment uses no input before it exists.

Relay.laws Relay.lean 117

If sending precedes receipt or they happen together, the relay experiment meets all the network conditions listed here.

## 61

**How does the time difference affect our judgment?**

Use interval 0 for life before death and interval 1 for death. Compare explanations of a message received only in interval 2.

Relay.original Relay.lean 128

The source in the experiment is present in every case and its record distinguishes all cases.

Relay.channel Relay.lean 131

The unavoidable post occupies a different point from the source and passes on enough information to distinguish every case.

Relay.chosen\_iff Relay.lean 135

A person is the first unavoidable intermediary we seek if and only if the connection actually passes through that person.

Relay.timing Relay.lean 141

In this experiment a new reply requires sending after the original cutoff and receipt by the new deadline. Those conditions also suffice.

Relay.involved Relay.lean 170

Every human post gives its output at the same time. Requiring that only the living speak is therefore equivalent to requiring all these people to be alive when they send.

Cases.died Cases.lean 26

On both calendars the person we chose was alive earlier and dead on day one.

Cases.recovered Cases.lean 30

On these calendars the switch for a later return to life determines exactly whether the chosen person lives again.

Cases.still Cases.lean 39

On the calendar with no return to life, that person remains dead from day one onward.

Cases.old Cases.lean 57

A recording made in advance allows the person to live again later or to remain dead forever. Both cases fit the experiment.

Cases.newTrial Cases.lean 62

The alternative in which the person lives again and gives a new answer at the time also meets all the conditions.

Cases.late\_but\_old Cases.lean 67

No delay in delivering the earlier recording makes it a new reply in the sense of identical earlier records followed by different answers.

## 62

**How does a script chosen in advance work?**

Send a number at the start. An automatic system uses it to select a reply. This construction allows any lookup table and leaves its real-world feasibility open.

Archive.coding Archive.lean 38

Put a common format marker on each public record and we can still tell which original contents were the same.

Archive.key\_read Archive.lean 42

Give each trial a number of its own. Reading it once distinguishes the trials.

Archive.read Archive.lean 47

If the public records were distinct to begin with, applying the same publishing format keeps them distinct.

Archive.key\_iff Archive.lean 51

In this construction two different trials can have identical histories at the source or the key post only before the number is sent.

Archive.causal\_iff Archive.lean 67

We can publish all records on time without using future information early exactly when different trials have identical outputs before the number arrives.

Archive.laws Archive.lean 89

When the trials have distinct records and none differ before the number arrives, our system meets every requirement for the network.

Archive.role Archive.lean 99

The prearranged system still has a valid common source and an unavoidable post that passes on all the distinguishing information.

Archive.active Archive.lean 105

As long as everyone is alive when the number is handed over, later automatic publication respects the rule that people speak in person only while alive.

Archive.fresh\_iff Archive.lean 112

With the correct time order, a new difference appears exactly when the number goes out after the original cutoff and the public records differ by the new deadline.

## 63

**How long a public record do we need?**

Without an independent limit on when the script was chosen, we can keep every public message exactly the same and still give opposite outcomes for life.

Archive.recordable Archive.lean 147

Suppose every trial has a distinct public record. If we assign numbers at the start, we can deliver those exact records whether or not the person later returns to life.

Archive.no\_public\_test Archive.lean 155

Allow the script to be chosen in advance and even a public record of any length can fit two opposite calendars of life. Both pass the network checks.

Archive.compatible\_live Archive.lean 163

Some records that diverge only later can also come from a person who has returned to life and answers on the spot. These meet the conditions for a genuinely new reply.

Archive.remove\_duplicates Archive.lean 171

Treat identical public records as a single output. Each original trial can still recover its complete record.

Archive.nobody Archive.lean 184

In one story of two people, one dies and stays dead while the other stays alive. No one lives again after death.

Archive.stronger\_target Archive.lean 194

If we allow advance arrangements, even a record following a specified personal route cannot guarantee any stronger claim that requires someone to live again after death.

Archive.existence\_only Archive.lean 202

If a claim requires at least one person to live again after death, the mere existence of something cannot establish it across every nonempty domain and every calendar of life.

Archive.both\_signs Archive.lean 209

In the same nonempty domain we can arrange for someone to live again after death or for no one to do so.

Archive.all\_logs Archive.lean 217

If we allow advance choice of a script and unlimited lookup tables, every set of public records permits opposite outcomes for life. This includes repeated records.

## 64

**What can the same message rule out?**

Fixing the public record differs from fixing the complete records at every point. Even the latter may leave later life unsettled.

Cases.fresh Cases.lean 70

The example of a reply on the spot meets the requirement of identical earlier records and different new replies on day two.

Cases.same\_visible\_history Cases.lean 73

An earlier recording and an answer on the spot can use the same wiring and give identical records at every public terminal at all times.

Cases.output\_is\_sensitive Cases.lean 79

Even answers that accurately reflect two different inputs may have been recorded in advance.

Cases.both Cases.lean 86

Fix the names, the routes and all messages in the network. We still have one calendar where the person lives again and one where the person never does.

Cases.even\_identified Cases.lean 94

Even if the same person fills the roles of source and messenger, the earlier recording still allows both outcomes for life.

Cases.strong\_independence Cases.lean 100

All these structural conditions together with a confirmed death guarantee neither a later return to life nor continued absence of life.

Cases.stronger Cases.lean 108

If a stronger claim requires the chosen person to live again after death, the conditions shared by these experiments cannot guarantee that stronger claim either.

Cases.from\_existence Cases.lean 113

In this model the bare fact of a nonempty domain certainly cannot establish claims that even the stronger experimental conditions fail to establish.

Cases.next\_life Cases.lean 120

Suppose only this person may speak in person at the post, the person is dead on day one and a genuinely new reply appears on day two. The person is alive on day two.

## 65

**On what day is the person first alive again?**

Test an automated reply, one person filling two roles and the same records under different wiring separately. The date still needs evidence for both limits.

Cases.realized Cases.lean 128

We can write out a concrete mathematical example of the conditional argument above. Its premises fit together.

Cases.machine Cases.lean 131

Allow a machine to answer after the person dies and even a truly new reply later gives no guarantee that the person was alive again.

Cases.no\_identification Cases.lean 139

Keep the full experiment, the death and the later new reply. One person can fill both the source and the post, or two people can fill them separately.

Cases. same\_records\_different\_gate Cases.lean 148

Keep the messages at every point and change only the wiring. A different person can become the one through whom every route must pass.

Calendar.unique\_time Calendar.lean 19

After one death, two different dates cannot both be the first day back to life.

Calendar.interval Calendar.lean 22

To establish a first return on a given day, rule out life in the intervening period and confirm life by that day. Together these also suffice.

Calendar.third\_iff Calendar.lean 34

Count the day of death as day one. A first return on day three means exactly that the person is still dead on day two and alive on day three.

Calendar.date Calendar.lean 48

If the person is dead on every earlier day in the interval and a new reply requiring that person is verified at the deadline, we can identify the first day back to life.

Calendar.inclusive Calendar.lean 56

Combine death, continued absence of life on day two, a new reply on day three and the rule requiring a personal reply in one network. We get a first return on day three and a time of life after death.

## 66

**How precisely does a fresh answer pin down the day?**

Keep the replies fixed and change only the calendar of life. Find the entries that must say “alive” and those that may remain blank.

Calendar.dies Calendar.lean 73

Whichever return date after day one we choose for this calendar, day one meets the definition of being dead.

Calendar.when Calendar.lean 76

On a calendar where life resumes and continues from a given day, that really is the first day back to life.

Calendar.test\_at Calendar.lean 84

If the person returns by the time of sending and sends by the time of receipt, death, personal speech and transmission can all meet the conditions in this type of experiment.

Calendar.any\_time Calendar.lean 91

Keep the new reply and all sending data fixed. The first return to life can fall on any day after day one up to and including the day of the reply.

Calendar.fixed\_data Calendar.lean 98

The same reply on day three fits both a return on day two and a first return on day three.

Calendar.actual\_third Calendar.lean 106

One concrete example has death on day one, no life on day two, a new reply on day three and a first return that day. These conditions can hold together.

Coverage.sound Coverage.lean 26

“A person can speak only while alive” requires exactly that every moment of personal speech be counted among the moments of life.

Coverage.range Coverage.lean 31

Given the times known to be alive and the range of possible life, the permitted calendars lie exactly between those bounds and include every day of personal speech.

Coverage.extremes Coverage.lean 38

Whenever the conditions have a solution, both the smallest and the largest possible sets of days alive give valid calendars.

Coverage.complete Coverage.lean 47

However many dates we name, to check whether the required states hold on every permitted calendar we need only check the two extreme calendars.

## 67

**How far can we extend the record of activity?**

Compare asking about every interval with asking many times or even infinitely many times.

Coverage.forced Coverage.lean 57

With no other laws about life, a day is guaranteed to be a day of life exactly when the existing record or confirmed personal speech requires it.

Coverage.excluded Coverage.lean 61

When the constraints fit together, the person must be dead on a given day exactly when the allowed range of life excludes it.

Coverage.after\_iff Coverage.lean 65

To guarantee life at least once after a given day, a record or personal speech must force at least one later day to be a day of life.

Coverage.finite\_limit Coverage.lean 74

If independent guarantees and personal messages stop at a finite date, we can always add a later day without life. Continued life forever remains unproved.

Sequence.earlier Sequence.lean 15

When the earlier records of two trials agree throughout, we can move the cutoff earlier and the later difference in answers still remains.

Sequence.forever Sequence.lean 21

Death, continued absence of life the next day, a required personal role and genuinely new replies every day from day three onward suffice to establish continued life day by day from day three.

Sequence.past Sequence.lean 46

A system that sends just one signal at a given time in each trial can operate entirely on information already available at each moment.

Sequence.laws Sequence.lean 53

If all the trials have distinct signal times, this single-signal arrangement meets the network conditions.

Sequence.base Sequence.lean 67

Even with one signal per trial, we can have a common source and an unavoidable post that passes on all the information.

## 68

**A continuing stream of answers and a continuing life**

Testing every day from day three gives the strongest guarantee about time. To identify the person, we still need two overlapping records of permission.

Sequence.voice Sequence.lean 74

These trials meet the personal speech rule if and only if every speaker is alive at every moment when that person might speak.

Sequence.ask Sequence.lean 84

Compare a trial with an earlier signal to one with a later signal. We can detect a new difference when the earlier signal goes out.

Sequence.repeated Sequence.lean 100

Arrange the trials so that a signal is possible every day from day three. We can then test for new replies day by day.

Sequence.achieved Sequence.lean 106

We give a concrete example meeting all the network conditions with death on day one, no life on day two and a test for new replies every day from day three.

Sequence.intermittence Sequence.lean 120

Even infinitely many valid new replies on days three, five, seven and so on leave room for a day without life in between.

Identification.utterance Identification.lean 20

When the trials differ by just one interval and identical earlier records give way to different new replies, the unavoidable post actually sends something in that interval in at least one trial.

Identification. earlier\_source Identification.lean 38

In this deterministic network, checking that earlier records agree throughout the network is equivalent to checking just the earlier records at the common source.

Identification.listed Identification.lean 46

If only listed people may send messages, the person at the unavoidable post in the interval of the new reply must be on the list.

Identification.identify Identification.lean 54

Two intervals give new replies. If the same person holds the same post throughout and only one candidate is on both lists of eligible people, we can identify that person.

## 69

**How can two tests identify B?**

After the general argument for identifying a person, check three fixed candidates one by one. A list tells us who is eligible. We still need to establish who acted.

Identification.named\_date Identification.lean 63

Use the network and the two replies to identify the common post and the person holding it. Add confirmed death, no life on day two and the personal speech rule to establish a first return on day three.

Identification. named\_series Identification.lean 81

Also require a test for new replies in every interval from day three. Then continued life follows for the same person identified by the two lists.

Lists.overlap Lists.lean 38

Only B can be on the lists of eligible people in both intervals.

Lists.not\_single Lists.lean 41

Each list has two distinct eligible people. Neither list alone identifies one unique candidate.

Lists.past Lists.lean 46

The three-person experiment never uses information that arrives only later.

Lists.laws Lists.lean 56

This particular wiring diagram for three people meets every condition for transmission.

Lists.pin Lists.lean 69

In this device, whenever a human post sends a signal, the wiring identifies B’s post and the time assigned to that trial.

Lists.access Lists.lean 79

Every personal output from the device meets the eligibility requirements at the time it occurs.

Lists.personal Lists.lean 84

With B in charge throughout, every human output from the device occurs while the person responsible is alive.

Lists.before Lists.lean 89

In the example B was alive earlier, dead on day one and still dead on day two.

## 70

**Taking turns as a counterexample to the earlier definition of time**

Check the three-person example first, then compare the calendar of life with the previous book. The comparison imports the earlier interpretations separately.

Lists.repeated Lists.lean 92

In every interval from day three onward we can find two trials with identical histories up to that point and different replies afterward.

Lists.realized Lists.lean 110

In the example we built, we find a unique first unavoidable post and identify B as its holder. We establish that B first returns to life on day three and remains alive on day four.

Lists.continued Lists.lean 116

The same three-person experiment also meets the conditions for continuing the test every day. This establishes continued life from day three onward.

Lists.relay Lists.lean 124

Let A and C take turns. A living, authorized person still sends each message, while B can remain dead throughout.

Comparison.exact17 Comparison.lean 28

Under the reading adopted in the previous book, item 17 is equivalent to a first return to life according to human nature on day three.

Comparison.transport17 Comparison.lean 36

Once we match the person and the day of death explicitly, item 17 in the previous book and the first return on day three in the new calendar imply each other.

Comparison.pattern17 Comparison.lean 41

The previous book already requires life to continue. Once item 17 holds, that settles the state of every day after death.

Comparison.projection Comparison.lean 56

Compare just the calendar of life from the day of death. Any calendar that fits item 17 can also fit an example from the previous book where all 31 items hold. This result concerns just that column.

Comparison.instantiates Comparison.lean 68

The example with continued life from day three matches the time column of a model in the previous book that meets all 31 items.

## 71

**Comparison with item 17 of the previous volume**

Check only the calendar of life from the day of death. We still need to supply the previous book’s other conditions separately.

Comparison.never Comparison.lean 73

The calendar with no return to life cannot fit item 17 in the previous book.

Comparison.old\_independent Comparison.lean 77

The same recorded message and person can fit two calendars. One matches the time column of the full earlier example. The other fails even item 17.

Comparison. fresh\_independent Comparison.lean 87

Even when a new reply and a real return to life after death are established, the first date can vary. One calendar meets the earlier time conditions and another fails them.

Comparison.alternative Comparison.lean 102

Once we match the person and time, confirm the absence of life on day two and a new personal reply on day three. Item 17 then follows under the earlier reading.

Comparison.nonvacuous Comparison.lean 111

A valid set of data really does meet those extra requirements together. The conclusion holds without any contradiction among the conditions.

Comparison.complete\_time Comparison.lean 121

With new replies every day and the other requirements in place, the calendar can fit a complete earlier model. The earlier example still supplies the other columns.

Comparison.gaps\_matter Comparison.lean 132

Even with a first return on day three, the calendar with gaps between alternate days of replies fails the earlier requirement of continuity. It cannot fit the full reading of item 17.

Comparison.read\_day Comparison.lean 143

Choose any starting date and person. With a genuine match between the calendars, we can check the claim about the first return across them.

## 72

**Back to the assumption that something exists**

In any nonempty domain we can fill in two opposite calendars of life if the other mathematical conditions leave the calendar free.

Comparison.named\_route Comparison.lean 150

We leave open which role is decisive. From the network, the two lists of qualifications and the new response, we derive who takes on the task and that the first recovery occurs on the third day. Identifying this person with the person in the previous volume takes a separate argument.

Comparison.three\_people Comparison.lean 161

The example with three people gives a calendar consistent with item 17 in the previous volume. The dates line up. We have yet to establish that the person in the experiment is the historical Jesus.

Comparison.no\_name\_rescues Comparison.lean 171

In an example where no one lives again after death, even choosing names and dates freely afterward cannot give us a match for item 17.

Comparison.necessary\_part Comparison.lean 186

If the calendar of a person’s death and life fits a complete model from the previous volume, it also fits item 17 of that model.

Comparison.arbitrary\_name Comparison.lean 197

Pick any candidate. We can make two calendars agree through day two. After that, one matches the time column of the complete earlier example and the other fails item 17 for everyone.

Comparison.free\_background Comparison.lean 216

Any additional background with a nonempty example that leaves the calendar of life free still permits those two opposite completions.

Comparison. from\_bare\_existence Comparison.lean 224

A nonempty domain alone neither guarantees that someone dies and returns as item 17 requires nor rules out a calendar that fits the full earlier example.

Pages · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[The inner structure of existence](book-3-1.md#1)

[Reading guide](README.md) · [Read together (5)](lessons.md) · [Bible passages (66)](scripture.md) · [Bible questions (265)](questions.md) · [What we assume (144)](premises.md) · [What we can conclude (49)](claims.md)
