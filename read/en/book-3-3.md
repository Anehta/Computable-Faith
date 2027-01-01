# Credo · 3 · The inner structure of existence · 81–92

[Reading guide](README.md) · [Read together (5)](lessons.md) · [Bible passages (66)](scripture.md) · [Bible questions (265)](questions.md) · [What we assume (144)](premises.md) · [What we can conclude (49)](claims.md)

English · [简体中文](../zh-Hans/book-3-3.md) · [Language index](../../LANGUAGES.md)

> These books include machine translation. Check the Chinese originals before teaching.

This reading edition follows the original page numbers. Check the original for diagrams, formulas and experiments.

Pages · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Ruling out impossible samples**

Strong enough premises may be impossible to meet. We also check that at least one machine can produce these readings.

Evidence.sample\_of\_pattern Evidence.lean 11

Take any complete calendar that stays yes forever after recovery. Every finite part from the start meets the corresponding observation requirements.

Evidence.possible Evidence.lean 14

For positive k and m the smallest bound permitting the sample is k plus the smaller of m and 2.

Evidence.useful Evidence.lean 28

For the sample to be possible and to guarantee permanent recovery, the bound must be at least k plus 2 and strictly less than k plus m.

Evidence.least\_days Evidence.lean 33

Suppose the known upper bound n is at least k plus 2. The shortest run of yes answers that gives a guarantee is exactly n minus k plus 1 days.

Evidence.every\_cut Evidence.lean 48

However many consecutive yes answers we see, as long as k plus m states are allowed we still have a counterexample to the guarantee.

Evidence.four Evidence.lean 53

With four states both the two-day and three-day runs of yes are possible. Only the longer one guarantees permanence.

## 82

**An integer clock we can run backward**

The clock adds one each step. Fix zero and preserve both the step and starting point. Only the identity function remains. We can still change the test for reading the clock.

Shift.reversible Shift.lean 16

Adding one at each step on the integer line never merges states and every position has a predecessor.

Shift.forwards Shift.lean 19

Start at zero on the integer line and add one each day. The number of the day then matches the integer reached.

Shift.unbounded Shift.lean 26

The integer clock visits a fresh state forever. No finite bound covers its reachable states.

Shift.commutant Shift.lean 32

Every function from the integer clock to itself that preserves its step shifts the whole line by a fixed distance.

Shift.rigid Shift.lean 55

If we also keep zero fixed, even the shift must be zero. Every point stays where it is.

Shift.without\_origin Shift.lean 60

With no designated starting point, a property unchanged under every renaming that preserves steps gives the same answer at any two points.

Shift.template Shift.lean 70

An integer clock and one fixed test can produce an interruption of any chosen length followed by a permanent yes.

Shift.alternative Shift.lean 77

Another test agrees throughout the infinite past up to the last day of interruption and then never says yes again.

Shift.any\_horizon Shift.lean 91

Pick any last day of observation. We can always switch to a test that agrees through that day and goes dark immediately afterward.

Shift.unforced Shift.lean 103

Fix the integer clock and the starting point. Changing just the test can produce any calendar from zero onward.

## 83

**Hidden information at the start**

Use the same reversible step and the same fixed test. This time the starting state contains a switch that the earlier readings have yet to reveal.

Hidden.orbit Hidden.lean 18

In a state that includes a switch, a step changes only the time. The switch stays put.

Hidden.reversible Hidden.lean 20

Even with the switch included in the complete state, we can still trace each step backward.

Hidden.state\_at Hidden.lean 25

Start with the switch in one position. After any number of days we reach the corresponding date with the switch unchanged.

Hidden.twin Hidden.lean 33

Both switch settings agree throughout the past through the last day of interruption. Afterward one gives a permanent yes and the other never gives yes again.

Hidden.both\_gaps Hidden.lean 50

Both starting points really do fit the initial yes and the following interruption. The premises are consistent.

Hidden.two\_outcomes Hidden.lean 54

Under the same rule and test, one starting point eventually gives yes forever while the other never gives another yes.

Hidden.same\_full\_state Hidden.lean 61

If the complete states at two times really do match, the readings after any equal number of further steps also match.

Hidden.externally\_distinct Hidden.lean 67

No translation can preserve both the daily step and the reading while taking the first starting point to the second.

## 84

**A lower bound on the two paths combined**

One calendar recovers permanently on time. Another agrees through the cutoff but later fails to match. Count all distinct states visited by the two paths together.

Diverge.mismatch Diverge.lean 16

If two records on one machine start alike, an earlier dark slot cannot share its state with a later observed slot on the other path. For the initial slot check the next reading too.

Diverge.bad\_segment Diverge.lean 34

On the path that will fail later, every state from zero up to but excluding the last known yes must be distinct.

Diverge.aligned Diverge.lean 41

If the paths meet at matching times or the failing path joins the permanent stretch of the other path too soon, they cannot diverge as required.

Diverge.apart Diverge.lean 53

None of the first k plus 2 states on the path of permanent recovery can be shared with the first k plus m states on the other path.

Diverge.cost Diverge.lean 63

Add the two disjoint sets of states. One machine must have room for at least twice k plus m plus 2 states.

## 85

**Can the same machine accommodate two futures?**

The same line with an endpoint, two starting points and one set of readings. Having seen at least one sign of recovery matters here.

Common.offset Common.lean 17

Let two pointers follow the same straight line. The leading pointer starts at slot k plus m and stops at the last slot.

Common.persistent Common.lean 27

From the leading starting point we get exactly k dark slots followed by permanent light.

Common.early Common.lean 36

From the trailing starting point the readings can match the first path throughout the sample, provided we have already observed some recovery.

Common.extinguished Common.lean 45

One slot after the last observation, the trailing pointer gives no again.

Common.witness Common.lean 53

Under the same rule and readings, these two starting points really do give the required disagreement.

Common.budget Common.lean 62

A line with twice k plus m plus 2 states has room for both paths.

Common.sharp Common.lean 72

Once we have observed recovery, a shared machine can produce this disagreement exactly when it has at least twice k plus m plus 2 states.

Common.against\_known Common.lean 78

Suppose we know one starting point gives permanent recovery and the total number of states falls below the threshold for disagreement. Another starting point matching the sample must fit the whole calendar too.

Common.seven\_or\_eight Common.lean 85

After two days of no followed by two observed days of yes, seven shared states cannot accommodate both futures. Eight can.

## 86

**When we have yet to see a single recovery**

Treat m equal to zero separately. The construction on the previous page needs a positive m.

Before.disjoint Before.lean 9

Before we have seen any recovery, the first two slots of the other path also cannot share the first k plus 2 states needed by the permanent path.

Before.cost Before.lean 32

Count both starting points together. This ambiguity takes at least k plus 4 complete states.

Before.on\_time Before.lean 62

In the extra example, starting at zero takes us to the endpoint on time and leaves us there.

Before.waits Before.lean 72

The second pointer starts at slot k plus 2 and first moves to a special waiting slot.

Before.range Before.lean 77

If never released, the second pointer stays in the waiting slot from the first step onward.

Before.later Before.lean 87

If released, the second pointer joins the original path to the endpoint one step late.

Before.different Before.lean 98

The two settings for release give the second pointer either no more yes answers or a return one day later than planned.

Before.witness Before.lean 110

Both examples of disagreement, a day late and no return at all, use just k plus 4 states.

Before.zero\_boundary Before.lean 139

Before we see any recovery, the exact lower bound for a model with disagreement is k plus 4.

Before.all\_lengths Before.lean 147

Before the first new yes, the lower bound is k plus 4. After we see a new yes it becomes twice k plus m plus 2.

## 87

**Every reading from now on**

A machine has a starting point, a step and a test for reading it. Two states are distinguishable if they give different readings on some future day.

Observer.suffix Observer.lean 27

Begin recording again at the state reached after n steps. We read the part of the original record from slot n onward.

Observer.shift Observer.lean 32

Take one step from a given state and then start reading. This drops exactly the first entry from the original record.

Observer.preserves Observer.lean 38

A translation that preserves steps and readings also preserves all future readings from every state.

Observer.agreement Observer.lean 44

Match the starting points too and the entire calendars before and after translation agree.

Observer.route Observer.lean 48

A translation preserving the start and the step matches the complete states the two sides visit on each day.

Observer.one\_route Observer.lean 52

If every state is reachable from the start, at most one translation can preserve the starting point, the step and the readings.

Observer.into\_reduced Observer.lean 58

Suppose all states on both sides are reachable and the future distinguishes states on the receiving side. Identical records give a unique translation covering that entire system.

## 88

**How can we eliminate differences we cannot see?**

Replace each state with the whole future record starting there. Distinct records give the minimum number of distinguishable states we need, though some internal states may remain hidden.

Minimal.reconstruction Minimal.lean 10

Two machines with all redundant states removed give the same record exactly when there is a unique match of their whole structures.

Minimal.path Minimal.lean 34

Take the remaining parts of a calendar as states. After n steps we have the part starting at slot n.

Minimal.actual Minimal.lean 44

A machine built from the remaining parts reads out the original calendar day by day.

Minimal.reduced Minimal.lean 50

Each of these parts is reachable, and any two distinct parts give different readings at some point.

Minimal.compress Minimal.lean 62

If every state in the original machine is reachable, there is a unique way to map it onto the machine keeping only distinguishable continuations.

Minimal.tails Minimal.lean 67

The reduced machine has at most n states exactly when two of the first n plus 1 continuations agree.

Minimal.lower Minimal.lean 74

Every upper bound on the reachable states of a machine producing the same calendar must cover the state count of the reduced machine.

Minimal.exact\_memory Minimal.lean 79

Can we produce the calendar with at most n states? We need only check whether the standard machine built from the possible continuations fits within that limit.

Minimal.price Minimal.lean 86

For permanent recovery after k consecutive dark slots with positive k, the reduced machine needs exactly k plus 2 states.

Minimal.invisible Minimal.lean 95

The same calendar can come from a finite series of steps or from an integer clock that visits new positions forever.

## 89

**What clue to identity can the calendar give us?**

The first position has already been identified independently. In looking for the second, distinguish testing just a finite sample from knowing in advance that someone fits the whole calendar.

Identify.source Identify.lean 14

If the known match for the first person must stay fixed, the source of a distinct second position must be a different qualified person.

Identify.one\_match Identify.lean 19

With three on each side and the first already identified, the entire match is unique exactly when just one of the other two qualifies.

Identify.detect Identify.lean 48

When each path uses fewer states than the observation threshold, one candidate passing the sample is equivalent to a unique match fitting the full calendar.

Identify.known\_source Identify.lean 56

Suppose we already know exactly one person fits the whole calendar and the two together have too few states to hide a disagreement. Then only that person can pass the sample.

Identify.zero\_known Identify.lean 63

If we have yet to see recovery but still know exactly one person fits, a combined count below k plus 4 states also lets us identify that person from the sample.

Recognition.fits Recognition.lean 16

Give the two candidates starting points in the same system. We can now use the combined bound for two paths in the three-person example.

Recognition.distinguishes Recognition.lean 25

In a pair of paths that diverge, exactly one person fits the whole calendar, yet the finite sample cannot identify that person uniquely.

Recognition.sharp Recognition.lean 39

If we know exactly one person fits the full record, the precise state bound that guarantees identification by finite observations depends on whether we have already seen the first recovery.

Recognition.demo\_small Recognition.lean 58

In the demonstration the path from any person’s starting point visits at most four complete states.

Recognition.demo\_sample Recognition.lean 68

Only one of the other two people in the demonstration gives no on the first two days and yes from day three through day five.

Recognition. demo\_identifies Recognition.lean 75

In that example, given the first person and a distinct second position, the finite sample determines a unique valid table of matches.

## 90

**The original operation in the previous volume and item 8**

The comparisons below import the first two books separately. Here we compare the single-valued operation in this book with the earlier generating system and ask whether the operation alone can settle three names.

Calibration.number Comparison.lean 14

The two books express “exactly three people” differently. Checking each part shows that the expressions are equivalent.

Calibration.generation Comparison.lean 23

The reflection and generation conditions in the earlier book suffice to make its pairing operation meet this book’s requirements for swaps and arbitrary renaming.

Calibration.all\_choices Comparison.lean 37

Take the operation in this book and choose any two distinct people as the starting point and its counterpart. We can complete a system that meets the earlier generation conditions.

Calibration.forget\_origin Comparison.lean 50

With more than one person, set aside the earlier starting point and reflection. The conditions on the remaining operation are exactly our two rules.

Calibration.built\_in Comparison.lean 60

The earlier interpretation includes the generation conditions by definition. The operation it carries automatically meets the new rules.

Calibration.eight Comparison.lean 63

Item 8 in the earlier book says that the Father, Jesus and the Holy Spirit are distinct and together account for all three persons in view.

Calibration.named\_points Comparison.lean 67

Under the roles given in item 8, applying the original operation to the Father and Jesus gives the remaining person.

Calibration.every\_eighth Comparison.lean 76

Once we specify which two people in the new model match the Father and Jesus, the third match and the whole table are unique.

Calibration.no\_second Comparison.lean 82

Identify only the Father and two matches still preserve the entire operation. One matches a given other person with Jesus and the other does not.

## 91

**The daily readings in item 17**

Compare just the column recording human life from the day of death in the earlier model. Its interpretation already requires life to continue after recovery.

Calibration.Days.clock Comparison.lean 100

Count the day of death as day one. Add an initial yes to the old record with yes from day three onward to obtain the new pattern.

Calibration. Days.projection Comparison.lean 115

In the column consistent both with item 17 of the previous volume and with the model of all 31 items, adding the initial yes gives an unbroken run of yes answers starting precisely on the third day.

Calibration. Days.admissible Comparison.lean 121

Some fixed test can match a calendar column of the earlier model together with day zero exactly when the complete state of day two never recurs.

Calibration.Days.same\_law Comparison.lean 128

Provided the two initial days of no are possible, the fixed rule still cannot force every permitted test to fit the calendar of item 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

If a step never merges states and we obtain the calendar including day zero and item 17, no finite upper bound can cover the states.

Calibration. Days.hidden\_state Comparison.lean 139

Under the same rule and test, two switch settings give identical earlier records. One matches the calendar of a model meeting all 31 items. The other fails even the calendar of item 17.

Calibration.Days.enough Comparison.lean 148

With at most four states, passing the sample through day five gives us a model of all 31 items that matches this column.

Calibration. Days.insufficient Comparison.lean 152

The four-position dial with the light on at days three and four cannot fit the whole calendar of the earlier item 17.

Calibration. Days.arbitrary\_length Comparison.lean 160

With no bound on states, any finite run of observed yes answers permits two continuations. One matches the column and one fails to match.

## 92

**Comparing identity and calendar together**

We still compare only one identity and one calendar column. The earlier model meets all 31 items. Other data matching those two features still need independent grounds for all 31.

Calibration.Joint.dated Comparison.lean 182

For a particular earlier model already meeting item 17, this book’s calendar pattern is equivalent to a yes on day zero and agreement day by day from death onward.

Calibration. Joint.coordinate Comparison.lean 188

Once we fix the earlier calendar conditions, comparing both the first person and the daily readings is equivalent to the new project’s condition for matching two positions.

Calibration. Joint.identification Comparison.lean 195

If the earlier model meets all 31 items and each path visits at most four states, a unique candidate passing the sample gives exactly one way to match identity using that column.

Calibration. Joint.actual\_example Comparison.lean 201

Among the earlier models we actually compiled, one has a unique match with our demonstration on the first person and one calendar column.

Calibration. Joint.same\_record Comparison.lean 210

Change the hidden switch of the chosen candidate. Everyone’s record through day two stays the same.

Calibration.Joint.detected Comparison.lean 222

With one of three people already matched to the first, turning on another person’s switch can give a unique match to those two pieces of information in the earlier model.

Calibration.Joint.nobody Comparison.lean 236

With the switch off, the calendar from death onward fails item 17 of the previous book for every person we could choose.

Calibration. Joint.all\_structure Comparison.lean 241

Keep the three-person operation, the first person, the rule, the test and the first two days fixed. A difference on day three can leave one side with a unique match and the other with none.

Pages · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[A few assumptions and Christian doctrine](book-4-1.md#1)

[Reading guide](README.md) · [Read together (5)](lessons.md) · [Bible passages (66)](scripture.md) · [Bible questions (265)](questions.md) · [What we assume (144)](premises.md) · [What we can conclude (49)](claims.md)
