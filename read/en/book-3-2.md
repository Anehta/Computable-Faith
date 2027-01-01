# Credo · 3 · The inner structure of existence · 41–80

[Reading guide](README.md) · [Read together (5)](lessons.md) · [Bible passages (66)](scripture.md) · [Bible questions (265)](questions.md) · [What we assume (144)](premises.md) · [What we can conclude (49)](claims.md)

English · [简体中文](../zh-Hans/book-3-2.md) · [Language index](../../LANGUAGES.md)

> These books include machine translation. Check the Chinese originals before teaching.

This reading edition follows the original page numbers. Check the original for diagrams, formulas and experiments.

Pages · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72) · [73](#73) · [74](#74) · [75](#75) · [76](#76) · [77](#77) · [78](#78) · [79](#79) · [80](#80)

## 41

**How small can a single machine be?**

Now the question is stricter than in the dial example. Both futures must use one machine with the same steps, light and table of states. Only the starting point may differ.

Call the path with permanent light after k dark slots A. After the same interruption, B also stays lit for m slots but goes dark later. Both k and m are positive. Count the distinct states the two paths visit together.

Here we have two no answers followed by two yes answers. A needs at least four states. B needs four more slots it cannot share with A. Matching colors show only that the day’s readings agree.

**Why can they share so few slots?**

A has k plus 2 different states from slot zero to the first return of light. B needs k plus m more from slot zero through the slot before the last observed light. Even the starting state cannot repeat early. Otherwise the dark slot after the start would fall inside the lit stretch.

The two sets cannot overlap either. Different dark slots are different distances from the first light. The opening light is followed by darkness while the permanent light never is. If the two paths met at the same time, their futures would agree forever and B could never go dark again.

Add the two sets of slots we cannot reuse. This gives the minimum state count for one machine to accommodate both paths.

<code dir="ltr">Lower bound = (k + 2) + (k + m) = 2k + m + 2</code>

With k and m both 2 we get 8. The earlier result of 4 was for a single path. Here we count both paths in one system with two possible starting points.

## 42

**Try a straight line of eight cells**

Are eight states enough? Arrange them in a line from left to right. Move one place to the right whenever possible and stay at the far end once you reach it.

A starts at 4 and B at 0. The reading under each slot is fixed. A reaches the end first. B will cross another stretch of darkness.

| Day | Zero | One | Two | Three | Four | Five |
| --- | --- | --- | --- | --- | --- | --- |
| Position of A | 4 | 5 | 6 | 7 | 7 | 7 |
| Position of B | 0 | 1 | 2 | 3 | 4 | 5 |
| Light for A | On | Off | Off | On | On | On |
| Light for B | On | Off | Off | On | On | Off |

**Where the two pointers differ**

A stays at the end from day three. On day four B reaches A’s starting point, still lit. One step later B reaches A’s first dark slot. B will eventually stop at a lit slot too, but that one dark day already disproves “never dark again from day three.”

After two no answers and two yes answers, can the answer stay yes forever? To allow two starting points on one machine to disagree, seven states fall short and eight are just enough.

<code dir="ltr">Limit the two paths together to 7 states and disagreement is impossible. Allow 8 and we can write out a complete table.</code>

## 43

**The boundary case we got wrong**

What if we set the number of observed lit days to zero? We have to do more than change the formula. This is exactly where our first straight line fails.

In the last design B reaches A’s starting point on the last observed day of light. But if our observations stop at day two, we have seen no light after the interruption. Taking B to A’s lit starting point on that day would give the wrong reading for the last dark slot.

**Add two states**

A still goes through four states, a light, two dark slots and a permanent light. Give B a separate lit start and a dark waiting slot. B enters it on day one and can stay there on day two. Leave B there forever and the light never returns. In another version B enters A’s first dark slot on day two and recovers a day later than A.

| Last observation | Lit readings seen after recovery | Minimum total allowing two continuations |
| --- | --- | --- |
| Day two | 0 | 6 states |
| Day three | 1 | 7 states |
| Day four | 2 | 8 states |

Until recovery is observed, B cannot share its first two positions with the minimum set that A needs. Two additional positions suffice.

<code dir="ltr">When m = 0, the lower bound is k + 4. Use 2k + m + 2 only when m is greater than 0.</code>

With k equal to 2, even the wrong formula happens to give 6. Try a three-day interruption and the old formula gives 8 while the new construction needs only 7. A correct answer to one example still calls for a proof.

## 44

**What can we reconstruct from a complete diary?**

Imagine we really have the record from the first day on, stretching infinitely far into the future. Could we now identify the complete state behind each day?

For each day cut out that day and the entire record that follows. If two such stretches match from beginning to end, no test based on future readings of this light can distinguish those two moments. Count them as one observable state.

Read the same calendar from different positions. The first four distinct continuations differ from one another. Afterward we see only the same unbroken light.

**Build a machine from the diary**

Treat every distinct continuation as a state. Read the light from the first entry and take a step by dropping that entry. Start with the whole diary. The machine gives us the original readings day by day. Every state is reachable and any two distinct states eventually give different readings.

Remove unreachable states from both machines and combine states we can never tell apart. The same complete record then gives a unique matching of all their states.

<code dir="ltr">Identical complete calendars ⇔ The two reduced machines differ only by a renaming</code>

Hidden internal differences can remain. The smallest machine with the light staying on from day three has exactly four states. The integer clock gives the very same calendar with infinitely many states.

## 45

**Identifying the second person from a finite record**

Bring the two arguments together. We have three candidates. Independent information has already identified the first. Can a stretch of records leave only one way to match the other two?

**Try a working example**

Suppose each person visits at most four complete states. The second role requires light at slot zero, two dark slots in a row and permanent light after that. We have only the finite readings below.

| Candidate | Zero | One | Two | Three | Four | Five |
| --- | --- | --- | --- | --- | --- | --- |
| B | On | Off | Off | On | On | On |
| C | On | On | On | On | On | On |

B starts at zero on a four-position counter. C starts at the far right. B’s record meets the threshold on page 37. The samples and the upper bound already imply that B will stay lit, so we need not assume it in advance. C fails on the first day. B is therefore the only candidate for the second position.

Suppose the state limit on each path is below the sum of the dark days and the lit days we have seen since. Exactly one person passing the finite test is then equivalent to a unique full match of roles and calendars.

<code dir="ltr">The first person is known and the second uniquely identified ⇒ The third is determined too</code>

**Keep a separate question in view**

If we already know exactly one person fits the whole calendar, we can use the bound on two paths together to ask whether a finite record identifies that person. We cannot then use that argument to establish that anyone fits. The example above works without assuming someone fits.

This step identifies a candidate meeting the specified conditions. We still need reasons why this calendar describes Christ and evidence for a bound on states in actual history.

## 46

**Comparison with item 8 of the previous volume**

Only now do we open the earlier code. The numbers come from the study claims distinguished in this project. Here we compare just the three-person structure in item 8. The full creed would require much more.

The previous volume starts with a point, a reflection that returns you to where you began when applied twice, and an operation on pairs. Every member must be reachable from the starting point by these operations. Here we have derived a table independently by requiring that order make no difference and that renaming work consistently.

**How far can we match the two starting points?**

The rules for generating the structure in the previous volume imply that its pairing operation meets our requirements here. Conversely, given the table in this volume, choose any two distinct members as the starting point and its reflection. We can then complete this part of the earlier structure. We still have a choice of starting point.

| What does item 8 involve? | What the new proof can do |
| --- | --- |
| The Father, Jesus and the Holy Spirit are distinct and together exhaust the three | Accept the earlier item and we can take these three as a group. Once we name any two people in the table, the remaining one is fixed. |
| Three persons share one essence | A shared record of appearances alone cannot explain “essence.” We have yet to derive this step. |
| The necessity and perfection of this essence | These also use the earlier readings of necessity and perfection. The new operation alone leaves them open. |

Even if we match A with the Father, B and C can trade places while preserving the whole table. Interpreting the result of a pairing as the origin of a person adds a meaning absent from the table.

## 47

**Which column do we compare for item 17?**

“The Lord rose on the third day” is a confession with a subject, an event and a time. For a precise comparison, take just one column from the old model, the record of whether that same person was alive according to his human nature.

**What did the earlier model already require?**

In the earlier narrative the person is dead on the day of death. If alive on any later day, the person is also alive the next day. Apply that rule repeatedly to reach every later day. This rule of continuity was already in the earlier model.

In that reading item 17 places the first return two slots after the day of death. Book II checked that the readings from the day of death are “no, no, yes, yes …”

| Time in the new project | Matching position in the earlier project | Reading to compare |
| --- | --- | --- |
| Slot zero | Initial record before the day of death | The new project also requires an initial yes |
| Slots one and two | Day of death and the next day | No, no |
| From slot three onward | Two days after the day of death and thereafter | Always yes |

Supply a yes at slot zero. Matching a calendar that meets the earlier item 17 is then equivalent to this book’s full pattern of two days of no followed by yes forever.

<code dir="ltr">This book’s calendar pattern ⇔ An initial yes and a day-by-day match to some calendar satisfying the earlier item</code>

The earlier model also has an example in which all 31 items hold. Its corresponding column matches slot by slot too. The comparison covers just one column and gives us no derivation of the other thirty items from that column.

## 48

**Fixing the number of people, their identities and the calendar together**

What if we put as much of the earlier structure together as we can? Would that finally force one conclusion? Give this approach a fair chance by granting it many favorable conditions.

Take any group meeting the pairing requirements. Specify two distinct members A and B. We now have three people. Match A with the first person in the old model. Everyone follows the same reversible rule for time and the same test for life. Fix everyone’s readings through day two.

**Leave just one hidden difference**

Change only B’s initial switch between the two cases. The difference in that switch first appears in the record on day three.

In the case where B’s later readings can be true, there is a model meeting all 31 earlier items with a unique match on the first identity and the calendar column. Change the starting state and no one ever returns to life. However we rename the people, no matching calendar meets item 17.

Even with the same three-person operation, one shared identity, a fixed rule and test, and the same observations so far, more than one outcome on day three remains possible.

<code dir="ltr">One side matches an earlier model. On the other side no choice of names can complete the match.</code>

These examples challenge only the claim that the listed premises force the conclusion. If independent evidence identifies the initial difference or rules out one continuation, we must reason again with that evidence included.

## 49

**Does this rule out Christ?**

No. If an argument cannot establish that something happened, that same argument cannot tell us that it never happened.

**Return to the weakest starting point**

All we grant at the start is that something exists. A world with just one point qualifies. Even if we add a daily step, the only possible complete state is the same one every day. With a fixed test, this world cannot even give us “alive first and dead later.”

Allow worlds with many objects and time and we have the two continuations on page 48 again. Both have objects and meet many stronger conditions too. These counterexamples show that the existence of something alone cannot settle that column of the historical calendar.

**Which inferences have we ruled out?**

| Step that failed | Why it failed |
| --- | --- |
| Something exists, so there is a particular Lord | We lack a distinguishing reason to identify a particular person from an object. |
| They share the same necessary properties, so there is just one | Any number of people can share the same record. |
| There are three, so we have identified the Father, the Son and the Holy Spirit | We have neither interpreted the operation as essence nor ruled out a swap of identities. |
| Alive for several days, so alive forever from now on | We lack an independent reason to rule out another interruption later. |

Mathematics can take further evidence into account. When the evidence concerns what someone said, whom they saw or whether records are independent, we need to say how we obtained and checked it. We leave those matters open until then.

## 50

**How far have the three books taken us?**

The most useful change here was to make three separate questions we can test. Is something possible? Must it hold in every case? Have we identified a particular person?

| Stage | What we checked | How to read the count |
| --- | --- | --- |
| The first book | Sharing water, testimony, arguments from Scripture and a common reading. The 31 chosen conclusions can hold together in one earlier model. | 1,421 named results, already including the 265 arguments from Scripture. |
| Book II | Start again with a nonempty domain. What can we establish without names? How do we add time and identity separately? | 317 results in the independent project and 20 comparisons across books. |
| Book III | Recover objects from all mathematical operations. Study who can have all the properties, what requires three people, finite observations and how to match identities. | 314 results in the independent project and 26 comparisons across books. |

**Why resist adding up all the numbers as a measure of achievement?**

Some proofs check opposite directions of the same statement. Some give counterexamples. Others just check a calculation of dates. Reusing an earlier theorem in a new comparison gives us no second piece of independent historical evidence.

If we ask for a complete doctrine derived just from the existence of at least one thing without assuming any Christian doctrine, the new count and the cumulative count both remain zero.

<code dir="ltr">Book III explains 340 results individually. Complete doctrines derived from the existence of something alone · 0.</code>

To check a particular change, open the research progress file in the root folder. The numbers from page 6 onward follow that record. Entries 18 and 19 give a concrete example of a failure and its repair.

## 51

**What exactly did Lean 4 check?**

To keep old files from lending support to a new argument, we first compiled volume three alone in an empty directory. Only then did we build a separate environment for the first two volumes and compile the file comparing them.

**Three checks with different jobs**

- Replay the proofs. The Lean 4.14.0 kernel replayed 616 safe declarations in the standalone project and 32 in the comparison across books. Neither part added a logical axiom. The declarations include definitions and supporting results, so there are more of them than handwritten theorems.

- Test whether errors are caught. We supplied 18 deliberately wrong judgments, including a date shifted by one slot. All were rejected. Their corrected versions all passed.

- Compute examples independently. Another program listed the small tables one by one. It followed the states to the first repetition before deciding later readings and also checked 900 constructions of different lengths.

| What we listed | Range covered | Count |
| --- | --- | --- |
| Nonempty sets of possible situations | One to four objects, with someone in every scene | 32,902 |
| Tables where swapping the inputs preserves the result | One to four objects, listed first and then tested for renaming | 1,049,314 |
| Combinations of steps, starting points and readings | One to five states, with 3,413 rules for taking a step | 517,066 |

We added no logical axioms and still rely on Lean’s logical foundations. The checklist shows standard dependencies such as propositional extensionality, classical choice and quotient types. We must decide for ourselves which calendar matches real history.

In print, each page lists related theorems at the foot. In the electronic book, select a name for its explanation. The offline reader also gives the original conditions, proof and line in the source file.

## 52

**Which question should we pursue next?**

“If this really happened, which observation would differ from what we would see if it never happened?” That question takes us closer to the last step than adding more ideal properties to our assumptions.

**Turn three gaps into questions we could settle with evidence**

Who is the person? Once we know the first, the other two can still trade places. What information would become false if they did? Anything that stays the same cannot identify the second person. Next time we could start with a table of independently checkable clues to identity.

What makes someone the same person? Two identical replies can come from one person or from someone answering for them. Separate body, memory, identity and testimony to see which kind of continuity we have shown. The previous book gave a counterexample involving a substitute.

Why would life never be interrupted again? This book gives a sufficiently strong bound on the number of states. If we have no reason to think reality meets it, look for another law that rules out a further interruption. Then check whether that law simply repeats “never dies again.”

**Keep the same standard next time**

Each time we try a new condition, write down where it came from. Then build two cases as alike as possible. If they keep the condition and give opposite conclusions, save the counterexample. If we rule it out, check that at least one case remains possible.

Taking faith seriously begins with getting this step right. What follows from our premises? Where do we need to trust a witness? What remains unknown?

<code dir="ltr">This round ends with conditions on structure and evidence. Identifying the actual person still needs independent grounds.</code>

A plain-language index begins on the next page. If you came for the argument, you can close the book here.

## 53

**What does each proof tell us?**

Each theorem has a one-sentence explanation in Chinese. To check one, look here under its topic. Selecting the English name at the foot of a page also takes you directly to its explanation.

- [Leaving everything unchanged and resetting everything · 54](book-3-2.md#54)

- [How to read an operation table · 55](book-3-2.md#55)

- [Reconstructing the world along with every action · 56](book-3-2.md#56)

- [Can a relation point in one direction? · 57](book-3-2.md#57)

- [Renaming alone and arbitrary transformations · 58](book-3-2.md#58)

- [Having every property that cannot be avoided · 59](book-3-2.md#59)

- [A finite list and an infinite threshold · 60](book-3-2.md#60)

- [Seeing the same color and recognizing the same person · 61](book-3-2.md#61)

- [The condition for never being absent · 62](book-3-2.md#62)

- [The cost of testing for a common dependency · 63](book-3-2.md#63)

- [Why do two inputs imply a third person? · 64](book-3-2.md#64)

- [Working backward from three people to an operation · 65](book-3-2.md#65)

- [What if we can return a list? · 66](book-3-2.md#66)

- [Can we give the three people names? · 67](book-3-2.md#67)

- [Caring for ourselves and caring for everyone · 68](book-3-2.md#68)

- [Any number of people issuing invitations · 69](book-3-2.md#69)

- [Combining everyone’s answers · 70](book-3-2.md#70)

- [Looking for one person in the answers · 71](book-3-2.md#71)

- [Transcription and internal numbering · 72](book-3-2.md#72)

- [Recording every action · 73](book-3-2.md#73)

- [Any number of days at a fixed pace · 74](book-3-2.md#74)

- [Advancing time one step at a time · 75](book-3-2.md#75)

- [Appearing again and disappearing again · 76](book-3-2.md#76)

- [The state on the last day of the interruption · 77](book-3-2.md#77)

- [Counting complete states · 78](book-3-2.md#78)

- [What can a finite sample tell us about the future? · 79](book-3-2.md#79)

- [A rotating dial and a counter that stops · 80](book-3-2.md#80)

- [Ruling out impossible samples · 81](book-3-3.md#81)

- [An integer clock we can run backward · 82](book-3-3.md#82)

- [Hidden information at the start · 83](book-3-3.md#83)

- [A lower bound on the two paths combined · 84](book-3-3.md#84)

- [Can the same machine accommodate two futures? · 85](book-3-3.md#85)

- [When we have yet to see a single recovery · 86](book-3-3.md#86)

- [Every reading from now on · 87](book-3-3.md#87)

- [How can we eliminate differences we cannot see? · 88](book-3-3.md#88)

- [What clue to identity can the calendar give us? · 89](book-3-3.md#89)

- [The original operation in the previous volume and item 8 · 90](book-3-3.md#90)

- [The daily readings in item 17 · 91](book-3-3.md#91)

- [Comparing identity and calendar together · 92](book-3-3.md#92)

Each reference entry sums up the point of a proof in one sentence. Sometimes you need to read it with the conditions at the top of the page. For the full premises and source code, open the proof section of the offline reader. The number beside a filename is the line in the source code.

## 54

**Leaving everything unchanged and resetting everything**

Allow every mathematical function from a set to itself. The first three results explain two-way matching. Then we ask which operations we can recognize just by the way they combine in sequence.

Iso.injective Change.lean 31

A renaming that we can undo in both directions never gives distinct objects the same name.

Iso.onto Change.lean 35

Every new name has an old name to match it. No name is left without an owner.

Iso.same Change.lean 39

If two reversible matches agree at every point going forward, they must agree going backward too.

Change.identity\_only Change.lean 61

Exactly one operation leaves the result unchanged when placed before or after any operation.

Change.center Change.lean 65

Of all functions from a set to itself, only the identity can trade places with every operation in a sequence.

Change.erases Change.lean 73

Sending every input to the same place erases the effect of anything done in the previous step.

Change.represented Change.lean 75

For an operation that erases any preceding step, one input tells us every output.

Change.reset\_inj Change.lean 78

Sending everything to one destination and sending everything to a different destination give two different operations.

## 55

**How to read an operation table**

Applying one operation after another is called composition. Here we must distinguish an empty world from a world containing at least one object.

Change.points Change.lean 80

As long as there is an object, each operation that completely erases the previous step corresponds to a unique destination.

Change.composition Change.lean 88

Send everything to A, then perform an operation. The destination is where that operation sends A.

Change.determined Change.lean 90

If two operations agree after every reset, they are the same operation.

Change.closed Change.lean 99

In a nonempty world the resets form a nonempty group of operations. Placing any operation before or after a reset still gives a reset.

Change.least Change.lean 105

Every nonempty set of operations that stays closed under adding any operation before or after its members contains all resets.

Change.exceptional Change.lean 112

In an empty world even the identity operation erases every preceding step, yet we can find no destination.

Change.collision Change.lean 117

An empty world and a world with just one object have matching tables of operations, but their objects cannot be paired one to one.

## 56

**Reconstructing the world along with every action**

The two tables must match entry by entry and preserve composition. Uniqueness concerns that particular given match between the tables.

Recover.reverse Recover.lean 15

If matching operations forward preserves composition, matching them backward preserves it too.

Recover.carries Recover.lean 22

An operation that erases any previous step in one table keeps this ability in the matching table.

Recover.transports Recover.lean 30

Translate a reset to the other table and try any input to read its new destination.

Recover.decoder\_left Recover.lean 34

Translate the destination of a reset to the other table and back. We recover the original object.

Recover.acts Recover.lean 44

The match we recover from resets even agrees on what every operation does to each object.

Recover.unique Recover.lean 50

If two ways of pairing objects both explain the same match between tables of operations, the two pairings must coincide.

Recover.reconstruction Recover.lean 59

When both sides are nonempty, each pairing of operations that preserves composition comes from exactly one pairing of objects.

Recover.lifting Recover.lean 70

Given a pairing of objects, translate back to the old name, perform the operation and translate forward. This gives the corresponding table of operations.

Recover.forced Recover.lean 78

Once we match how every operation acts on every object, the translation between tables is fixed.

Recover. exact\_correspondence Recover.lean 86

For two nonempty worlds the given translation of operations preserves composition exactly when it comes from a unique renaming of objects.

## 57

**Can a relation point in one direction?**

Require the relation to stay unchanged under every one-to-one renaming. Here we have no fixed starting point that must stay in place.

Symmetry.swap Symmetry.lean 8

Pick any two objects. We can swap just their names and keep all other names in place.

Symmetry.pair Symmetry.lean 23

Take any two ordered pairs, each containing distinct objects. We can simultaneously match first to first and second to second.

Symmetry.equal\_cases Symmetry.lean 40

A relation unchanged by renaming gives the same answer whenever we compare an object with itself.

Symmetry.distinct\_cases Symmetry.lean 45

Under the same rule, whenever the two ends differ we get the same answer whichever pair we choose.

Symmetry.classification Symmetry.lean 50

A binary relation unchanged by renaming has exactly four possible forms. It can hold for no pairs, for equal pairs, for distinct pairs or for all pairs.

Symmetry.mirror Symmetry.lean 80

For a binary relation independent of names, reversing the order of two objects preserves the truth of the relation.

Symmetry.no\_strict Symmetry.lean 84

Suppose a relation can never hold in reverse when it holds forward. If every renaming preserves it, it holds nowhere.

Symmetry.no\_favorite Symmetry.lean 88

An object stays in place under every renaming exactly when every object is equal to it.

## 58

**Renaming alone and arbitrary transformations**

The first four results concern renaming within one world. The next four also require agreement when we make lists and group people in either order, even across groups of different sizes.

Intrinsic.table\_bound Intrinsic.lean 15

Even if we may consult the entire table of operations, only four kinds of relation between reset destinations remain when the names on the table get no preference.

Intrinsic.choices Intrinsic.lean 25

A function from a set to itself that respects every renaming either leaves everything in place or sends each object to its unique other.

Intrinsic.two\_only Intrinsic.lean 47

If every object has exactly one destination different from itself, then from any point the whole set consists of that point and its partner.

Intrinsic.flip\_example Intrinsic.lean 54

Reversing true and false commutes with every renaming but need not commute with every function from the set to itself.

Pick.impartial Pick.lean 13

Allow any rearrangement of input positions too and the only lists left are the empty list, everyone named or everyone in the group.

Pick.projection Pick.lean 34

In every nonempty group, choosing exactly one person in a way that respects every merger is equivalent to copying a particular fixed position.

Pick.no\_slot Pick.lean 60

If the result must be unique, all positions equal and the rule compatible with merging, there can be only one input position.

Pick.unpointed Pick.lean 67

With no input positions at all, no such way of choosing one person works for all nonempty groups.

## 59

**Having every property that cannot be avoided**

“Unavoidable” means only that in each scene something has the property. We may test every property, even one that rules out a particular candidate.

Bearer.excludes Bearer.lean 23

With someone in every scene, “we can always find someone else” fails exactly when there is a scene with this person alone.

Bearer.characterization Bearer.lean 36

An object has all the properties that someone in each scene has if and only if there is a scene where it alone is present.

Bearer.fixed\_iff Bearer.lean 43

Being always present and having every unavoidable property requires exactly that the person appear in every scene and appear alone in at least one.

Bearer.one Bearer.lean 47

Once someone is always present and has every unavoidable property, any other person always present must be that same person.

Bearer.unique Bearer.lean 51

Having exactly one such person is equivalent to someone never being absent and being able to appear alone in a scene.

Bearer.interchange Bearer.lean 59

We can combine any collection of unavoidable properties in each scene exactly when every scene contains someone who can appear alone.

Bearer.conjunction Bearer.lean 69

If we can combine any number of unavoidable properties at once, we can certainly combine any two.

Bearer.uniform Bearer.lean 74

Having one unique constant bearer is equivalent to having an object whose properties are exactly the unavoidable properties.

## 60

**A finite list and an infinite threshold**

A scene may have many objects. The question is whether one object in each scene can meet the whole list at once.

Conjunction.finite\_list Conjunction.lean 10

If each scene is nonempty and we can combine any two unavoidable properties, we can also combine any finite list.

Conjunction.finite\_scene Conjunction.lean 29

In a scene with finitely many candidates, being able to combine properties in pairs lets us find one candidate there who has all the properties at once.

Conjunction. finite\_equivalence Conjunction.lean 53

If every scene has a finite, nonempty cast, combining any two properties is equivalent to combining any number of them.

Conjunction.filled Conjunction.lean 67

The counterexample allows only scenes containing arbitrarily large natural numbers. Every such scene is indeed nonempty.

Conjunction.eventually Conjunction.lean 72

In this example a property belongs to someone in every scene exactly when every number beyond some threshold has it.

Conjunction.jointly Conjunction.lean 89

We can clear two thresholds together, so any two such properties can be met at once.

Conjunction.none\_all Conjunction.lean 95

For every candidate number there is a threshold it fails to clear that someone always clears.

Conjunction.finite\_only Conjunction.lean 101

The rule for combining two properties can hold even when combining all the properties fails.

## 61

**Seeing the same color and recognizing the same person**

If questions depend only on badge color, everyone present may give just one kind of reading. Later on this page we allow all nonempty lists.

Resolution.image Resolution.lean 14

With only one reading visible, a question about that reading gives the same result as asking it of the object that produced the reading.

Resolution.class\_only Resolution.lean 24

Having all visible unavoidable properties is equivalent to there being a scene where everyone present gives the same reading as this object.

Resolution.recovers Resolution.lean 39

If readings distinguish any two individuals, tests based on readings are as strong as direct tests of individuals.

Resolution.blurred Resolution.lean 49

Two people always appear together with badges of the same color. Both qualify by color, yet neither has all the unavoidable properties of individuals.

Resolution.bare Resolution.lean 64

Allow every nonempty list. Someone on each list having a property then means exactly that everyone has it.

Resolution.everybody Resolution.lean 74

When all nonempty lists are allowed, each object has every unavoidable property.

Resolution. unavoidable\_person Resolution.lean 76

When all nonempty lists are allowed, someone is never absent exactly when there is no one else.

Resolution.no\_name Resolution.lean 85

Given at least one scene to check, a property unchanged by every renaming that someone has in every scene must belong to everyone.

## 62

**The condition for never being absent**

Here “A depends on B” means only that B is present whenever A is. When the set of appearances strictly grows, the new person appears in at least one extra scene.

Support.chain Support.lean 19

If A cannot be present without B, and B cannot be present without C, then A cannot be present without C.

Support.profiles Support.lean 22

Two people depend on each other for their appearances exactly when their records agree scene by scene.

Support.ground Support.lean 29

With someone in every scene, the people everyone depends on are precisely those present in every scene.

Support.prevailing Support.lean 36

If each pair has a shared dependency, the people whose sets of appearances cannot be enlarged are exactly those everyone depends on.

Support.climb\_from Support.lean 44

If every object’s set of appearances can be strictly enlarged, we can start at any object and build an endless ascending chain.

Support.either Support.lean 50

Given a shared dependency for each pair, either someone never misses a scene or we can start with the chosen object and enlarge the set of appearances forever.

Support.criterion Support.lean 62

Given a candidate, no empty scenes and no endless enlargement, someone is always present exactly when every pair has a shared dependency.

Support.one\_profile Support.lean 73

Once someone is always present, there is only one pattern of appearances shared by all such people.

Support.individuals Support.lean 80

Given someone who is always present, uniqueness also requires any two members of that group to be identical.

Support.collapse Support.lean 89

Suppose someone never misses a scene. Their presence guarantees everyone’s presence exactly when everyone is always present.

## 63

**The cost of testing for a common dependency**

The first two results ask which lists preserve all dependencies. Then we give counterexamples and build a model where any number of people share one record of appearances.

Scenes.generated Scenes.lean 13

The new lists that preserve every rule of the form “if A is present, B is present” are exactly those made by taking the common members of sets of scenes and then combining the resulting groups.

Scenes.robust Scenes.lean 25

With someone in each scene, anyone always present also appears on every nonempty new list that preserves the original dependencies.

Scenes.unbounded Scenes.lean 34

In each scene let numbers above its threshold appear. Every pair has a shared dependency, yet the sets of appearances can grow forever and no one is always present.

Scenes.separated Scenes.lean 49

Let two people each appear alone. Endless growth is impossible, yet there is no shared dependency.

Scenes.common Scenes.lean 63

Choose any nonempty group of people and keep them present throughout. Add one occasional visitor. Both extra conditions still hold.

Scenes.exact\_copies Scenes.lean 83

In these examples the people always present match the chosen group one to one, whatever that group was.

## 64

**Why do two inputs imply a third person?**

Return one person from the same group each time. Swapping inputs preserves the answer and renaming everyone one to one renames the answer accordingly. The operation singles out no one in advance.

Pairing.neither Pairing.lean 22

If order and names give no advantage under the rule, swapping two distinct inputs shows that neither input can be the answer.

Pairing.no\_fourth Pairing.lean 34

If the answer is outside the two inputs, every candidate outside them must equal that answer.

Pairing.trio Pairing.lean 41

Two distinct inputs together with the output already list the whole group that meets the rules.

Pairing.size Pairing.lean 50

Given two distinct objects and an operation that respects swapping and renaming in this way, there are exactly three objects.

Pairing.diagonal Pairing.lean 54

Enter the same object twice and the only possible result is that object itself.

Pairing.value Pairing.lean 61

For equal inputs return the input. For distinct inputs return the one person left over.

Pairing.determined Pairing.lean 66

On the same group at most one single-valued operation can meet both demands.

Pairing.recovers Pairing.lean 74

Pair one input with the first answer and we recover the other original input.

Pairing.nonassoc Pairing.lean 81

With more than one person, changing the parentheses in a sequence of operations can change the answer by changing which pair we use first.

Pairing.no\_anchor Pairing.lean 89

Even if a renaming must preserve the complete table of operations, we can still move any person we name in advance.

## 65

**Working backward from three people to an operation**

Now work backward. With more than one person, requiring this operation to exist is logically equivalent to requiring three people.

Cardinal.transport Cardinal.lean 9

If three distinct people make up the whole group, they still do after any one-to-one renaming.

Cardinal.any\_pair Cardinal.lean 19

Given a group of exactly three, choose any two distinct people. We can always supply the third.

Cardinal.answer Cardinal.lean 25

With three people the rule “return the input if the two agree, otherwise return the remaining person” always has a unique answer.

Cardinal.construct Cardinal.lean 38

A group of exactly three always admits a unique operation that ignores order and gives no preference to names.

Cardinal.exact\_three Cardinal.lean 59

Once there is more than one person, the existence of such an operation is equivalent to there being exactly three.

Cardinal.unrestricted Cardinal.lean 62

Include even the empty group. A unique operation of this kind exists exactly when there is at most one member or exactly three.

Cardinal.few\_names Cardinal.lean 74

Use “blank,” “no” and “yes” to build an example with exactly three possibilities.

Cardinal.not\_two Cardinal.lean 78

No single-valued operation on a group of just two meets both requirements.

Cardinal.independent Cardinal.lean 85

With two people we can satisfy either requirement separately, yet no one operation satisfies both.

Cardinal.actual\_model Cardinal.lean 89

A concrete model has shared dependencies, no endless growth, three people always present and a unique operation of this kind.

Cardinal.single\_profile Cardinal.lean 100

If more than one person is always present and the operation exists, we get one pattern of appearances with three people sharing it. The people remain distinct.

## 66

**What if we can return a list?**

A list may include several people. Keep the requirements for arbitrary renaming and swapping the two inputs. At the end we will require a single choice again.

Options.inclusive Options.lean 14

If we may list both inputs as the answer, we can give no preference to either names or order in a group of any size.

Options.inputs Options.lean 19

For a given pair, a list that respects swaps and renaming must include both inputs or neither.

Options.outsiders Options.lean 25

For the same input pair, the list must also include either all the other people or none of them.

Options.four Options.lean 31

Each pair therefore allows only four forms of list, nobody, the two inputs, everyone else or everyone.

Options.single Options.lean 57

If the fair list for every input pair has exactly one person, we can recover a single-valued operation that meets both rules.

Options.no\_input\_only Options.lean 66

With more than one person, the operation cannot always choose its answer from the two inputs.

Options.no\_enlarging Options.lean 71

If there are already several people and this single-choice operation is possible, adding one new object makes the same requirements impossible.

## 67

**Can we give the three people names?**

Knowing who fills each of two roles goes further than identifying only the first in advance. The operation on pairs cannot supply the second identity on its own.

Names.labels Names.lean 13

We can match an ordered list of three people one to one with three distinct symbols.

Names.match\_three Names.lean 35

Given a complete ordered list of three on each side, there is just one way to pair them entry by entry in order.

Names.two\_anchors Names.lean 45

Once two distinct names in each of two groups of three are matched, the third name and the whole matching table are fixed.

Names.one\_anchor Names.lean 59

If we match only the first name, we have two different ways to match the others.

Names.operation\_natural Names.lean 67

Any one-to-one pairing between groups satisfying the rules automatically preserves the operation.

Names.order\_matters Names.lean 75

Even when the operation must be preserved, fixing the first person leaves two pairings that disagree about the second.

## 68

**Caring for ourselves and caring for everyone**

Our extra condition requires the same result whether we group people before making a list or make the list first and then combine groups. Getting on the list is one illustration of a relation.

Scope.renames Scope.lean 20

If making lists agrees with every way of merging groups, a simple change of names also preserves the rule.

Scope.test Scope.lean 25

Put the person under consideration in one group alone and everyone else in another. This tests membership in the list using just two groups.

Scope.other Scope.lean 38

When the person being considered differs from the one making the list, every group gives the same judgment as one two-person test.

Scope.two\_to\_one Scope.lean 43

If another person can be selected, merging that person with the one making the list must put their own group on the list.

Scope.self Scope.lean 54

The two-person example tells us whether someone will include themselves. Even a one-person group follows the same judgment.

Scope.universal Scope.lean 70

If the lists always agree after merging, choosing someone else even once forces the rule to choose everyone in every group.

Scope.classification Scope.lean 78

Exactly three kinds of rule work under every merger. Choose nobody, choose only oneself or choose everyone.

Scope.selfish Scope.lean 100

Listing just oneself passes every grouping test and still leaves someone out in a group of two.

Scope.others\_fail Scope.lean 104

Listing only other people gives no preference to names, yet merging names can change which groups are selected.

## 69

**Any number of people issuing invitations**

There may be infinitely many input positions or none. One person may occupy several. Even when the number of people changes, the lists must match before and after grouping.

Lists.unnamed Lists.lean 20

Take two objects that no input names. If one is selected, so is the other.

Lists.extra\_copies Lists.lean 29

In the test with a separate label at each position, if an extra object is selected, any number of extra objects will all be selected.

Lists.generic Lists.lean 40

To check which input position gets copied, one unnamed person for comparison works just as well as any number.

Lists.formula Lists.lean 58

We can reconstruct the list from two facts. Do we include an unnamed person? Which input positions do we copy?

Lists.classification Lists.lean 78

A way of listing people that works with every grouping either always selects everyone or copies only a fixed set of positions.

Lists.no\_accidental\_extra Lists.lean 96

The rule selects someone never named in at least one case exactly when it always selects everyone.

Lists.unique\_positions Lists.lean 107

If the rule always copies a fixed set of input positions, we can identify that set uniquely.

## 70

**Combining everyone’s answers**

Repeating a report of the same kind leaves the decision unchanged. A yes-or-no vote must also respect unanimous agreement in a nonempty group.

Judgment.range\_test Judgment.lean 13

A judgment ignores repeated reports exactly when it depends only on which distinct reports occur.

Judgment.mixed Judgment.lean 40

Whenever some vote yes and some no, merging repeats reduces the case to one yes and one no.

Judgment.signs Judgment.lean 54

Passing unanimous approval and rejecting unanimous opposition already put the threshold somewhere between one yes and everyone saying yes.

Judgment.classification Judgment.lean 68

If one yes and one no pass, one yes suffices. If they lose, only a unanimous yes passes.

Judgment.alternatives Judgment.lean 85

Across all nonempty groups the two conditions leave only these two ways of deciding.

Judgment.some\_rule Judgment.lean 92

Passing whenever anyone says yes respects both unanimity and merging repeats. One vote each way passes.

Judgment.all\_rule Judgment.lean 103

Requiring everyone to say yes also meets both demands. One vote each way loses.

Judgment. reversal\_impossible Judgment.lean 114

We cannot require the overall answer to reverse when all individual answers reverse and at the same time merge repeated reports freely.

## 71

**Looking for one person in the answers**

Here we allow any true-or-false question about an object. In “Does at least one hold?” the list of alternatives may have any length.

Answer.order Answer.lean 18

Consistent answers to every “at least one” question require accepting whatever follows from a claim we accept.

Answer.pinpoint Answer.lean 33

Accept “it is A” and respect negation and implication. Every answer then agrees with asking directly about A’s properties.

Answer.identifiable Answer.lean 43

If one complete set of answers represents both A and B, they must be the same object.

Answer.exact\_point Answer.lean 46

Under the rules for negation and implication, a yes to some question naming just one person is equivalent to uniquely identifying the individual represented.

Answer.coverage Answer.lean 54

Consistency with negation and arbitrary “at least one” questions forces a yes to at least one question about a single individual.

Answer.representation Answer.lean 64

Meeting these two requirements on answers is equivalent to having exactly one object whose properties agree with every answer.

Answer.no\_privilege Answer.lean 75

If we also require every renaming to preserve these answers, there must be exactly one object. The converse holds too.

Answer.diagonal Answer.lean 89

Assign each object just one yes-or-no question. Ask each question of its own object and reverse the answer. This gives a question missing from the list.

## 72

**Transcription and internal numbering**

The first four results extend yes-or-no answers to arbitrary readings. The next seven check how many questions we can fit into a table that gives each object one question number.

Readout.recode\_iff Readout.lean 13

A way of relaying readings respects all later conversions exactly when each receiving point always takes its value from one fixed source.

Readout.reports Readout.lean 26

A way of relaying yes-or-no answers respects negation and every “at least one” question exactly when it comes from a unique table of sources.

Readout.extend Readout.lean 39

Such a rule for yes-or-no answers extends uniquely to a rule for all types of readings that respects conversion.

Readout.reverse\_comp Readout.lean 63

A report goes from A to B and then to C. To trace the reading back to its source, start at C, go back through B and end at A.

Inside.fixed Inside.lean 13

Ask each question of its own object and change the answers by the same rule. If the resulting question is in the table too, the rule must leave at least one answer unchanged.

Inside.smaller Inside.lean 18

If a rule changes every answer, the question we build from the table’s own entries using that rule must be missing.

Inside.two\_answers Inside.lean 24

With two distinct possible answers, one question number per object cannot cover every question.

Inside.capacity Inside.lean 35

Given objects we can number, an internal table of this kind can list all questions exactly when all possible answers are identical.

Inside.cannot\_close Inside.lean 44

Suppose an internal table lists every question in a class closed under negation. The question made by asking each entry about its own number cannot also belong to that class.

Inside.self\_allowed Inside.lean 53

Everyone can ask “Is it me?” The difficulty comes from trying to fit every possible question into the table.

Inside.outside Inside.lean 56

Allow the questions themselves to serve as external labels and each question has a label.

## 73

**Recording every action**

The rule must apply to every system with a starting point and actions. A translation preserving actions must preserve the result. In the code the latest action goes at the front of the list.

Word.commutes Word.lean 25

If a translation preserves what each action does, translating after any sequence of actions also gives a matching result.

Word.universal Word.lean 31

Send the empty record to the starting point and respect each action. This uniquely determines how to translate every sequence into a state.

Word.remembers Word.lean 39

On the machine that only records actions, following any sequence from an empty record leaves that very sequence on file.

Word.read Word.lean 44

If a common method simply performs an action sequence, trying it once on the recorder reveals the sequence.

Word.action Word.lean 47

A rule that respects every translation preserving actions is equivalent to carrying out a unique fixed finite sequence of actions.

Word.every\_word Word.lean 58

Each finite sequence fixed in advance really does work consistently across machines.

Word.rename Word.lean 64

Rename the actions on the recorder and the resulting sequence follows the renaming entry by entry.

Word.only\_silence Word.lean 69

With at least two kinds of action, a common rule that respects the translations and also favors no action name can perform only the empty sequence.

Word.no\_labels Word.lean 82

When there are no kinds of action at all, the consistent method simply leaves us at the starting point.

## 74

**Any number of days at a fixed pace**

The first five results ask whether one way of choosing a time can work everywhere. The next five fix a machine and a starting point. Readings depend only on complete states, but we may vary the test.

Policy.clock Policy.lean 13

Try a clock counting natural numbers once. It reveals the unique fixed step count for any rule that respects all translations preserving steps.

Policy.all\_numbers Policy.lean 23

Every fixed nonnegative whole number of steps meets this consistency requirement.

Policy.not\_forced Policy.lean 27

Name any step count. Another consistent rule can take a different number of steps.

Policy.double Policy.lean 36

Switch from adding one to adding two. Starting at zero and taking the same number of steps now gives twice the result.

Policy.neutral\_pace Policy.lean 43

If even combining two steps into one must preserve the result of this same rule, it can only return the starting point.

Trace.test Trace.lean 20

A fixed test can produce a complete record if and only if every visit to a given complete state gives the same answer.

Trace.unrestricted Trace.lean 30

One path can support any record of readings exactly when it visits a different complete state each day.

Trace.single Trace.lean 43

Given the rule and the path, earlier observations settle a reading exactly when we have already observed the state for that day.

Trace.future Trace.lean 63

After observing through slot k, we know all readings exactly when the next slot returns to a complete state we have seen before.

Trace.reachable\_known Trace.lean 79

Two tests produce the same complete record exactly when they agree on every state actually visited.

## 75

**Advancing time one step at a time**

We can apply the same rule repeatedly. A repetition means a complete state occurs again. A return to the start means that state is the one in slot zero.

Step.add Step.lean 17

Take one stretch of steps and then another. We reach the same point as taking their combined number of steps straight from the start.

Step.move Step.lean 22

From two identical complete states, taking the same number of further steps still gives identical results.

Step.push Step.lean 26

A translation that preserves one step also preserves the result of any number of successive steps from the start.

Step.count Step.lean 32

Start at zero and add one each time. The reading equals the number of steps taken.

Step.injective Step.lean 37

If one step never merges distinct states, no finite number of steps merges them either.

Step.forward Step.lean 42

If a complete state recurs, every state reached later along that path recurs too.

Step.no\_early\_repeat Step.lean 50

If the state at slot k never returns, neither that slot nor any earlier slot can have its state recur later.

Step.cycle Step.lean 58

When one step never merges states, a repetition anywhere on the path is equivalent to the starting state returning.

Step.far Step.lean 68

If the starting state returns once, it will return again beyond any deadline we name.

Step.rare Step.lean 77

When one step never merges states, the state at a chosen time never returning means exactly that the whole path is free of repetitions.

## 76

**Appearing again and disappearing again**

Start with yes, then no from slot 1 through slot k. Whenever a result requires the record to be possible, keep that condition explicit.

Again.earliest Again.lean 24

With an initial yes and k no answers in a row, none of those k slots can have the starting state.

Again.minimal Again.lean 31

As long as the starting state stays away during the interruption, saying yes only at the starting state reproduces the record.

Again.admissible Again.lean 33

An initial yes followed by k no answers is possible exactly when the machine avoids the starting state during that stretch.

Again.at\_time Again.lean 38

Given that record, every allowed test says yes at a particular time exactly when the machine is back at the starting state then.

Again.infinitely Again.lean 47

If the starting state gives a yes and recurs, there will be a later yes however long we wait.

Again.weak Again.lean 52

Given a possible record of interruption, every allowed test must say yes again exactly when the starting state recurs.

Again.often\_iff Again.lean 60

Under the same premise, the conditions guaranteeing another yes also guarantee a later yes beyond any deadline.

Again.after\_loss Again.lean 65

Every test that starts with yes and gives no one step later must say yes again exactly when the starting state recurs.

Again.relapse Again.lean 75

If the interruption lasts at least one slot and the starting state recurs, no answers also recur beyond every deadline.

Again.incompatible Again.lean 85

If a no can occur beyond every deadline, there is no time from which the answer stays yes forever.

Again.no\_law Again.lean 90

A rule and a possible interruption of positive length alone cannot force every fixed test eventually to say yes forever.

Again.split Again.lean 97

Either all allowed tests say yes repeatedly without staying yes or some allowed test never says yes again.

## 77

**The state on the last day of the interruption**

Read no from slot 1 through slot k and yes forever afterward. For positive k the state at the last no determines whether this reading is possible.

Restoration.unpack Restoration.lean 14

A calendar that starts with yes, breaks for several slots and then stays yes has both an interruption and eventual continuity.

Restoration.forbid Restoration.lean 21

If a permanent yes eventually follows the interruption, the complete state of its final slot can never return.

Restoration.optimistic Restoration.lean 32

If that last state never returns, exclude all states visited during the interruption. Then every slot from the next one onward gives yes.

Restoration.pessimistic Restoration.lean 44

Under the same condition, letting only the starting state count as yes gives a calendar with just one yes at slot zero.

Restoration.criterion Restoration.lean 54

After at least one consecutive no, permanent recovery on the specified day is possible exactly when the final state of the interruption never recurs.

Restoration.eventual Restoration.lean 60

If some reading eventually recovers permanently after the interruption, there is a reading that recovers permanently as soon as the interruption ends.

Restoration.alternatives Restoration.lean 67

Whenever permanent recovery is possible, the same rule also permits another reading that never says yes again after the interruption.

Restoration. never\_compelled Restoration.lean 76

Given a possible interruption, the rule alone cannot make every reading recover permanently immediately afterward.

Restoration.all\_lengths Restoration.lean 81

If one step never merges states and one record of permanent recovery after a positive interruption is possible, then every record is possible.

Restoration.shorter Restoration.lean 85

If permanent recovery is possible after a longer interruption, a different reading can produce a shorter interruption too.

Restoration.boundary Restoration.lean 89

With an interruption of length zero, a single stationary point can give a permanent yes. We no longer need the last state to stay away.

## 78

**Counting complete states**

Count only distinct states actually reachable from the chosen starting point. Identical readings can come from different states on different days.

Size.count\_bound Size.lean 14

A list containing a sequence of distinct states must be at least as long as that sequence.

Size.segment Size.lean 28

If the states in a stretch of a path are all distinct, any upper bound on the count for the whole path must be at least the length of that stretch.

Size.grow Size.lean 35

A valid upper bound on the state count stays valid if we increase it.

Size.collision Size.lean 39

If at most n states are reachable, at least two slots from zero through n already share a state.

Size.forced\_cycle Size.lean 47

With finitely many reachable states and no merging in one step, the starting state must recur.

Size.two\_signs Size.lean 51

In such a finite system, once a yes gives way to a no, both readings recur beyond any future date.

Size.minimum Size.lean 57

Permanent recovery after an interruption of k consecutive slots takes at least k plus 2 complete states.

Size.merging Size.lean 61

If finitely many reachable states produce permanent recovery, the step function cannot be one to one on the whole state space.

Size.autonomous\_cover Size.lean 68

If slot j repeats an earlier state, no new state will ever appear afterward. We see at most j states in all.

Size.exact\_cap Size.lean 81

A bound of n covers all reachable states if and only if some state already repeats in the first n plus 1 slots.

## 79

**What can a finite sample tell us about the future?**

Let k count consecutive no answers and m the consecutive yes answers we have seen afterward. Unless we say otherwise, we have already seen at least one yes after the interruption.

Window.from\_forever Window.lean 15

If the initial answer is yes and every slot after the interruption gives yes, the entire calendar meets the target pattern.

Window.across Window.lean 27

Once we have seen a recovery, the complete state at any slot of the interruption differs from every later state in the sample.

Window.loop Window.lean 42

If a complete state repeats during the run of yes answers after recovery, the answer stays yes forever.

Window.cost Window.lean 58

After k consecutive no answers followed by m consecutive yes answers, a later no requires at least k plus m complete states.

Window.guarantee Window.lean 66

Given a positive stretch of observed recovery, an upper bound strictly below k plus m guarantees permanent recovery.

Window.universal Window.lean 70

This strict inequality works for every machine we defined. We need no wiring diagram for any particular machine.

Window.three\_observations Window.lean 73

With at most four states, two days of no followed by yes from day three through day five guarantee yes forever after.

## 80

**A rotating dial and a counter that stops**

One example goes dark again just after the sample ends. The other stays lit thereafter. They show the limits for how long we need to watch and how many states we need to produce the record.

Wheel.position Wheel.lean 14

The dial advances one position at a time. Divide the total step count by the number of positions and the remainder tells us where we are.

Wheel.wheel\_size Wheel.lean 21

A dial with a positive number of positions visits them all. Any bound covering it must be at least the number of positions.

Wheel.sample Wheel.lean 32

A dial with just k plus m positions can give an initial yes, then k no answers followed by m yes answers.

Wheel.fails\_next Wheel.lean 48

On the very next day after the last known yes this dial returns to no.

Wheel.sharp Wheel.lean 54

For positive k and m, the sample guarantees yes from then on for all allowed machines exactly when the upper bound is below k plus m.

Wheel.stops Wheel.lean 64

A different counter advances one position at a time and stops forever at position k plus 1.

Wheel.lasts Wheel.lean 71

This stopping counter produces the whole record of exactly k dark slots followed by yes forever.

Wheel.hold\_size Wheel.lean 78

Starting at zero and stopping at the end takes just k plus 2 states for the whole path.

Wheel.attainable Wheel.lean 81

With at least one dark slot, there is an example of permanent recovery exactly when we allow at least k plus 2 states.

Wheel.twin Wheel.lean 88

The dial and the stopping counter agree at every slot through the end of the observations. In the next slot one goes dark and the other stays lit.

Wheel.threshold Wheel.lean 104

With a limit of four states, yes on days three and four falls short. Seeing yes through day five suffices.

Pages · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Next entry · 81](book-3-3.md#81)

[Reading guide](README.md) · [Read together (5)](lessons.md) · [Bible passages (66)](scripture.md) · [Bible questions (265)](questions.md) · [What we assume (144)](premises.md) · [What we can conclude (49)](claims.md)
