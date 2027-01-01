# Credo · 4 · A few assumptions and Christian doctrine · 1–40

[Reading guide](README.md) · [Read together (5)](lessons.md) · [Bible passages (66)](scripture.md) · [Bible questions (265)](questions.md) · [What we assume (144)](premises.md) · [What we can conclude (49)](claims.md)

English · [简体中文](../zh-Hans/book-4-1.md) · [Language index](../../LANGUAGES.md)

> These books include machine translation. Check the Chinese originals before teaching.

This reading edition follows the original page numbers. Check the original for diagrams, formulas and experiments.

Pages · [1–40](book-4-1.md#1) · [41–76](book-4-2.md#41)

[1](#1) · [2](#2) · [3](#3) · [4](#4) · [5](#5) · [6](#6) · [7](#7) · [8](#8) · [9](#9) · [10](#10) · [11](#11) · [12](#12) · [13](#13) · [14](#14) · [15](#15) · [16](#16) · [17](#17) · [18](#18) · [19](#19) · [20](#20) · [21](#21) · [22](#22) · [23](#23) · [24](#24) · [25](#25) · [26](#26) · [27](#27) · [28](#28) · [29](#29) · [30](#30) · [31](#31) · [32](#32) · [33](#33) · [34](#34) · [35](#35) · [36](#36) · [37](#37) · [38](#38) · [39](#39) · [40](#40)

## 1

**A few axioms and Christian doctrine**

From “something exists” to “my Lord,” what must we believe at each step?

A plain-language argument with formal verification in Lean 4 · December 2026

## 2

**Begin with the step we are most confident about**

Opening

Two debatable premises give a concrete result. Each deserves a hearing on its own.

Everything created came into being through the Word. No one can bring their own essence into existence.

Suppose the essence of the Word was created. By the first statement, it too came into being through the Word. The second statement rules that out. If both hold, the essence of the Word is uncreated.

This is the first step I suggest we keep. The first statement is a reading of John 1:3. The second explains how we understand “through”. It applies to every agent and never mentions the Word by name.

**The next steps raise different questions**

Who is the Word? We still have to identify the Word with Jesus. The two statements above give us no name.

Who is the Christ? What a book calls Jesus, how he understood himself and whether this identity is true each require support.

Is he my Lord? Someone bears the title Lord. He has authority over me. I am willing to trust and follow him. We can ask about each of these statements separately.

This book keeps the claim that at least one thing exists. The number of complete doctrines derived from that alone is still zero. Which claims can we derive once we allow more premises? What is missing if we want to identify Christ? Turn to pages 43 through 58. To check the lower bound by hand, read pages 70 through 73.

If you are asking only whether Jesus is the Christ and my Lord, go to pages 14, 15 and 58. To take as few answers for granted as possible, begin on page 57.

[John 1:3](scripture.md#jhn)

## 3

**How to read this book**

Opening

To start with our main claims, choose one of the first three rows. Follow the title or page number to the corresponding page.

To check a number, look for the Lean name in the footer. The initial Canon. is omitted. In the original offline reader, open the proof index and enter the last part of the name. You will find the explanation in Chinese, the original statement, its dependencies and its source code.

The research log in the original root folder preserves trial calculations, counterexamples, revisions and further checks in chronological order.

## 4

**Why do we formalize these proofs?**

Chapter one

An argument often goes wrong in the little step we introduce with “so”.

A conclusion follows logically from your axioms if it must be true in every possible world in which all those axioms hold.

A possible world here is one complete way to fill in the people, times and relations we allow. Where our premises say nothing, several choices may fit. For instance, a record may tell us that someone said something without telling us whether it was true.

**Ask three questions first**

Can the premises hold together? If no assignment satisfies them, even conflicting conclusions follow formally. We begin by giving at least one workable example.

Can we find a counterexample? A single assignment preserving the premises while defeating the conclusion rules out necessity. It challenges that step of the argument.

What if we drop a sentence? Remove it and try to make all the other conditions true while the conclusion fails. If you succeed, you have found the work that sentence does.

What does Lean 4 check? We express the sentences as precise conditions and write out the argument as a proof. Lean checks each inference. We still need to discuss how accurately we expressed the original words, whether the testimony is reliable and whether the event actually took place.

## 5

**What do we gain from “at least one thing exists”?**

Chapter one

Call this A0. The thing may be unnamed. We leave its kind unspecified.

There is at least one thing in a room. It might be a chair. Can we tell that a person is in the room? Can we tell that someone there is called Jesus? We have already taken an extra step if we turn “something exists” into “someone exists.”

**Two ways of using existence**

In a domain without names, start by allowing the domain to be empty. Adding A0 rules this out. Now the statement that something exists can provide an actual object in a proof.

If we start with names like Father, Word and Jesus, we already need objects for the names to refer to. Different names can refer to one object. Providing this interpretation is itself a choice in making the model.

Here is our convention. We ask for the description with names only if A0 holds. Read the other conditions as conditional on there being an object. To assert an actual fact we need grounds for saying that the domain is nonempty.

Why count A0 separately? In an empty domain every condition beginning “If anything exists” passes automatically, but none yields an actual conclusion. With our convention, restoring A0 costs exactly one slot. In a language that already has names, existence is often part of the background.

When the text below refers to “five more premises,” it counts A0 separately. Chapter ten points out where A0 is included. We explain the choice of persons, the order of days, and the meanings of words separately.

## 6

**Can we first identify a source without a name?**

Chapter one

Set the personal names in the Bible aside. Consider only what was created and through what it came to be.

Start with one initial work and find a source

→

Take any other work and find a source the two share

→

The source is the same because at most one thing is uncreated

**Try three claims in addition to A0**

An initial work. If any created thing exists, there is a work such that none of the sources through which it came to be is created.

A shared source. Every two created things share at least one source. We allow the pair to consist of the same thing twice, so each created thing also has a source.

At most one. At most one essence is uncreated. We have already introduced a strong assumption of uniqueness.

**Why do these three claims suffice?**

Choose the initial work. It has a source and that source is uncreated. Pair the work with any other work. Their common source must also be uncreated. Since at most one thing is uncreated, we find the very same source each time.

Conversely, a source of every work must be a source of the initial work, so it can only be the one we found. We thus obtain a unique uncreated essence and a unique common source.

An important empty case. Suppose nothing was created. A0 and the limit of at most one uncreated thing still give us exactly one object. There is then no work on which to test the claim that it is the source of all works.

## 7

**Why we allow some chains of reasoning to go back forever**

Chapter one

For the result on the previous page we need just one initial work when created things exist. This asks less than forbidding every infinite chain of prior sources.

Imagine a numbered table. The object numbered 0 is uncreated. All the others are works, each with 0 as a source. The only source of 1 is 0. From 2 onward each work can also be traced back to a higher number.

012←3←4←5← …

The source numbered 0 is common to all works. The arrows show an additional relation between works that can go on forever.

This table has a shared source and a suitable initial work. Nothing has to create itself. Yet starting from 2, we can keep following another line back forever. We really have dropped a stronger condition than the conclusion requires.

**Can we drop another claim?**

| Remove | What the remaining conditions still allow |
| --- | --- |
| At least one thing exists | Nothing exists, so we cannot find the object we seek. |
| The condition about an initial work | Everything is created. Each pair has a source in common but nothing is uncreated. |
| A shared source | One work has no source. It is still true that the work has no created source. |
| At most one | Both are uncreated, so uniqueness fails. |

How far are we from Christ? The result says nothing about personality, will, love or historical identity. We need a further interpretation to identify the common source with the Word.

## 8

**Starting with Jesus’ own words**

Chapter two

Start with a clear question. Is Jesus the Christ, and is he Lord?

In John 4:25 the woman speaks of the coming Messiah. Jesus then answers that he, the one speaking to her, is that person. In John 13:13 he also accepts the disciples calling him Teacher and Lord.

**Five possible premises**

Q1 · Christ. In the first passage “he” refers to the Messiah the woman has been speaking about. Jesus applies the title to himself in the story.

Q2 · Lord. We take “Lord” in the second passage as the title under discussion. If the speaker uses it only as a courtesy, we have to narrow the conclusion accordingly.

Q3 · Accurate reporting. For these two claims about himself, if the account says he spoke the words, he really did say them.

Q4 · Sincerity. If he made either of these claims about himself, he really believed it.

Q5 · Self-knowledge. For these two titles, if he believed a title applied to him, he was right.

What exactly follows? Accept all five and the same Jesus bears both titles, Christ and Lord. The five premises leave open whether “Lord” necessarily means full divinity and whether the hearers have put their trust in him.

For the passages see the local index to the Chinese Union Version. Rules Q3 through Q5 apply to both titles.

[John 4:25](scripture.md#jhn) · [John 13:13](scripture.md#jhn)

## 9

**From a statement to a fact**

Chapter two

Follow the same three steps once for each statement about himself. Both titles then belong to the same person.

Written down · Two passages

→

Actually said · Accurate reporting

→

Meant it · Sincere speech

→

True · Correct judgment

**Try taking one premise away**

| What we remove | What the remaining conditions still allow |
| --- | --- |
| Reading of the first passage | We may have only “Lord.” The argument for “Christ” lacks even a starting point. |
| Reading of the second passage | We may have only “Christ.” The title “Lord” remains unsettled. |
| Accurate reporting | Both statements appear in the book, yet the speaker never said them. |
| Sincerity about himself | The speaker said the words but may have meant something else. |
| Accurate self-knowledge | The account is accurate and the speaker sincere, yet the speaker’s judgment about himself may be wrong. |

These are hypothetical cases for testing the argument. A model allowing an error in a report gives no proof that the report actually contains an error.

Why list these five separately? Someone may trust the report deeply and still have reservations about unfailing self-knowledge. Writing them separately lets readers point to the exact step where they disagree.

## 10

**Can we reduce five assumptions to three?**

Chapter two

Yes. It saves two lines. We can also state exactly how strong the combined guarantee is.

Keep the first two premises and combine the last three into a single guarantee.

In these two accounts, whatever Jesus affirms about himself regarding these two titles is true.

**From left to right**

Each passage affirms one title. Accept the combined guarantee and we get “Jesus is the Christ and is Lord.”

**Now from right to left**

Suppose both titles truly apply. As long as we consider just these two, the record cannot go wrong by affirming either. That gives us exactly the combined guarantee.

The combined guarantee for these passages ⇔ Both titles truly apply

We assume that each passage really does affirm one title. The two-way arrow means each side implies the other.

How strong is this route? The first two premises are readings of Scripture. The third and fourth need reasons concerning the documents and the person. The fifth carries the most weight. For these two titles alone, once the first four are given, accepting the fifth already carries the weight of the conclusion.

With independent grounds for trusting the speaker, the deduction remains useful. If our only reason is that we want the conclusion, we have gained no support.

## 11

**Two routes that do not require an infallible self-description**

Chapter two

Take just the title “Christ” first. We could examine how Andrew identified Jesus or what sign John the Baptist saw.

**Four steps with Andrew**

John 1:41–42 brings several people together. Andrew calls the man he met the Messiah. He takes Peter to meet that same man. The man Peter meets is Jesus.

These three statements establish that Andrew called Jesus the Messiah. To conclude that Jesus really is the Messiah, we must also accept a fourth statement, that Andrew identified him correctly this time.

**Five steps with John the Baptist**

| Step | What we need |
| --- | --- |
| Report | We have a report of the sign of the Spirit coming down and remaining on Jesus. |
| Fact | That sign really did occur to the person in view. |
| Identification | Whoever bears the sign has the role of baptizing with the Holy Spirit. |
| Uniqueness | At most one person holds that role. |
| Existence | There is a Messiah who holds that role. |

The last two steps identify the same person under two descriptions of the office. Given the first four steps, the last statement is equivalent to “Jesus is the Christ.” Luke 3:15–16 gives the context. The last statement is not a direct quotation.

See also John 1:29–34. The sign also includes the Spirit remaining on him.

[John 1:41-42](scripture.md#jhn) · [Luke 3:15-16](scripture.md#luk) · [John 1:29-34](scripture.md#jhn)

## 12

**If we call him “Christ,” why also call him “Lord”?**

Chapter two

In Luke 20:41–44 Jesus asks why David calls the Christ his Lord.

We add two readings of this exchange. The first extends the title in the passage to the Messiah under discussion. The second accepts that the person David calls Lord here truly bears that title. Use the first to find the person and the second to go from a form of address to an identity.

**Among the original 20 candidates**

| Where “Christ” comes from | Where “Lord” comes from | Fewest premises needed |
| --- | --- | --- |
| Jesus’ own words | Jesus’ own words | 5 |
| Jesus’ own words | David’s form of address | 6 |
| Andrew’s identification | David’s form of address | 6 |
| The sign seen by John the Baptist | David’s form of address | 7 |
| Andrew’s identification | Jesus’ own words | 8 |
| The sign seen by John the Baptist | Jesus’ own words | 9 |

The first row can share three guarantees. In each of the six rows, removing any item breaks that route. Only the first row is shortest here. We ignore the order of the items.

What about the other four candidates? They check whether the Word and Jesus refer to the same person. When we ask only about the two titles of Jesus, they cannot replace any item above. That changes if we ask whether the Word also bears these titles.

[Luke 20:41-44](scripture.md#luk)

## 13

**What does “my” add?**

Chapter three

“This person is Lord,” “this person has authority over me” and “I am willing to trust and obey him” are three different statements.

Knowing someone is a judge still leaves the question of jurisdiction over my case. Even if the judge has jurisdiction, I may refuse to acknowledge it. The analogy helps distinguish the three claims and covers only one aspect of the relationship between God and people.

Title · This person may be called Lord

Relationship · His authority extends to this person

Response · This person is willing to trust and obey him

**Can we make two cases that are almost identical?**

Yes. Accept all 20 earlier conditions about titles and all 53 later conditions concerning the earlier questions. Keep even the answers to all 265 questions fixed. Until we specify how lordship relates to an individual, we can let it extend to this person or leave this person outside it.

Now add every new condition about lordship. His authority does extend to this person. Whether the person is willing to trust and obey still depends on their own response.

In this chapter “my Lord” means that he deserves the title Lord and his authority extends to me. To add “I believe” requires my own response. Logic cannot make a commitment for me.

## 14

**From the role of final judge to a personal relationship**

Chapter three

This route requires no guarantee of accuracy for every statement someone makes about himself. It needs seven other premises, with A0 kept separate.

H1 · The person in view. Jesus holds the office of judging all the living and the dead. We take just that office from Acts 10:42 here.

H2 · Where I come in. I am within that scope. Without even a premise about me, “something exists” certainly falls short.

H3 · A Christ. There is a Christ who holds that same office. In the translation used here, 2 Timothy 4:1 names Jesus. At this point we deliberately keep only the assertion that someone holds the office.

H4 · A unique office. At most one person has this office of final judgment over all the living and the dead. This rules out two people sharing that final office.

H5 · Mission. Christ’s mission includes being Lord of the living and the dead. We take this as the scope of Romans 14:9.

H6 · Fulfillment. For this purpose the intended authority becomes a reality. Reading it as something God wills and will certainly accomplish needs independent support.

H7 · The title Lord. Anyone with that authority may be called Lord.

How does the reasoning work? Jesus in the first premise and the person in the third hold the same unique office, so Jesus is the Christ. The mission includes me and is fulfilled, so his authority extends to me. The final premise gives us the corresponding title.

[Acts 10:42](scripture.md#act) · [2 Timothy 4:1](scripture.md#2ti) · [Romans 14:9](scripture.md#rom)

## 15

**Where is this argument most vulnerable?**

Chapter three

We deliberately test the parts hardest to defend. Each of the next three points requires interpretation beyond arithmetic.

**First, who can judge?**

1 Corinthians 6:2 says the saints will judge the world. Matthew 19:28 also says that the followers will share in judgment. If participation and holding the final office amount to the same thing, the premise “at most one” becomes difficult to defend. This argument limits the office to final judgment over all. That limitation still needs a reason.

**Second, can a purpose go unfulfilled?**

The expression “so that” in Romans 14:9 states a purpose. Someone can set out to help a sick person without any guarantee of saving them. Moving from mission to authority requires us also to accept that this is a purpose God will certainly fulfill. Isaiah 46:10 gives context for the discussion. Applying it to this mission is still a matter of interpretation.

**Third, have we hidden the conclusion in a premise?**

Suppose Jesus holds this office and at most one person can hold it. Then “a Christ holds this office” and “Jesus is the Christ” imply each other. Going forward we use uniqueness. Going backward we simply give Jesus as the example.

How should we assess that? With independent grounds for the premise about the office, this argument helps identify the person. If the only ground is “I already believe he is the Christ,” we have gone in a circle.

[1 Corinthians 6:2](scripture.md#1co) · [Matthew 19:28](scripture.md#mat) · [Romans 14:9](scripture.md#rom) · [Isaiah 46:10](scripture.md#isa)

## 16

**One for each person or the same one for everyone?**

Chapter three

“Everyone has a judge” and “one judge has jurisdiction over everyone” change meaning when we change the order.

| A hypothetical example | Judges the first case | Judges the second case | Has the identity in question |
| --- | --- | --- | --- |
| A | Yes | No | Yes |
| B | No | Yes | Yes |
| C | Yes | Yes | No |

There are two cases. A judges only the first, B only the second and C both. Give A and B a particular identity that C lacks. Every case now has a judge with that identity. But only C judges both cases and C lacks the identity.

Even if we know exactly one judge has jurisdiction over both cases, “each case has such a judge” still cannot identify that judge for us.

**Why can’t the two earlier Scripture questions do this for us?**

E09 and F09 each consider a living or dead person in relation to the scope of judgment. We would have to match the two scopes exactly, identify the person across the cases and establish that the judgment is final. Putting two question numbers together gives us none of that automatically.

A way to complete the argument for one case. Suppose Jesus and a Christ have the same authority over my case, and only one person can have it in this case. We can still identify the person. Uniqueness in this particular case now carries the weight.

## 17

**Once we accept item 20, how many more steps do we need at a minimum?**

Chapter three

Item 20 says Jesus judges everyone in view and includes distinct living and dead people. Say explicitly that we read this judgment as the office of final judgment and choose one of the people.

**The two questions have different shortest routes**

For the titles alone, use H3 and H4 to identify the Christ. Then use the two readings of David’s form of address to identify the Lord. That adds four premises.

To include authority over this person, use H3 and H4 to identify the Christ. Then use H5, H6 and H7 for the mission, its fulfillment and the title. That adds five premises.

| Source | David’s form of address | Fulfillment of the mission | Jesus’ own words |
| --- | --- | --- | --- |
| The office of final judgment | 4 / 6 | 5 / 5 | 6 / 8 |
| Jesus’ own words | 6 / 8 | 7 / 7 | 5 / 7 |
| Andrew | 6 / 8 | 7 / 7 | 8 / 10 |
| John the Baptist | 7 / 9 | 8 / 8 | 9 / 11 |

Choose a row for the source of “Christ” and a column for the source of “Lord.” In each cell the left number covers just the titles. The right also covers authority over the individual. Statements about himself can share three guarantees and the mission can share two steps. Each question has twelve routes that lose their force if we remove any step.

How do we count four and five? Add H3 through H7 to the original 20 candidates. Item 20 already supplies H1 and the case in question supplies H2. If we cannot take those two for granted, we must return to all the original conditions of this route. Four added to A0 alone would fall short.

## 18

**Why can’t the Word also be a creature?**

Chapter Four

Expand the argument from page two. Make a temporary assumption and follow it to see whether it clashes with a condition we have already accepted.

Suppose for the moment that the essence of the Word was created

If every created thing came through the Word, his essence must have come through the Word himself. But if an agent cannot create itself, his essence cannot have come through the Word himself. The two claims conflict.

**Why try these two rules?**

Every created thing came through the Word. We read John 1:3 as covering the whole range of created things. If we temporarily suppose the essence of the Word is in that range, we have to include it too. We cannot exclude it in advance.

An agent cannot bring its own essence into existence. If it must already have that essence to do the creating, it cannot first gain the essence through that very act. This reasoning takes “through” to describe a real act of bringing something into being.

What have we learned? Together the two rules rule out the possibility that the essence of the Word is created. We have now established part of what it means to distinguish being begotten from being created. We have yet to identify the historical Jesus. Nor does this step by itself establish full divinity.

[John 1:3](scripture.md#jhn)

## 19

**The word “other” changes the conclusion**

Chapter Four

Now change just one phrase. Read “all created things” as “all created things except the Word.”

Imagine a tiny example. Both the essence of the Word and a work he made are on the list of created things. The work came through the Word. His essence did not come through himself. The other persons do not bring their own essences into being either.

| Check each statement in this same example | Result |
| --- | --- |
| An agent does not produce its own essence | Passes |
| Everything created apart from the Word came into being through the Word. | Passes |
| The Word and Jesus refer to the same person. He alone is begotten. | Can hold together |
| Everything created came into being through the Word. If we suppose that the Word was created, the rule would apply even to the Word. | Fails |
| The essence of the Word is uncreated | Fails |

**What does the counterexample challenge?**

The example gives us no proof that the Word was created. It shows only that making an exception to “all” takes the force out of the argument on the previous page. We must return to the passage and its context to choose a reading.

A stronger option. Suppose every essence distinct from the Father’s is created. Then the uncreated essence of the Word must be the Father’s essence. The premise itself rules out any other uncreated essence. It still leaves the Father and the Word distinct as persons.

## 20

**Five different starting assumptions answer only three earlier questions**

Chapter Four

These five premises are quite different from the five about Jesus’ own words. We begin without any formula about the passion, the resurrection or the three persons.

| Scope | What we accept first |
| --- | --- |
| About bringing things into being | Every created thing came through the Word. No agent can produce its own essence. |
| About identity | The Word is begotten. Jesus is begotten. At most one person fills the role of the one begotten in the sense used here. |

The Word is begotten, Jesus is begotten and at most one person is begotten in this sense. Hence the Word is Jesus. Substitute this identity in “all came through the Word” to get “all came through Jesus.” The rule against self-creation then rules out his essence being created.

| Earlier question | Result | What this step did |
| --- | --- | --- |
| 05 | The Word and Jesus are the same person. Exactly one person is begotten. | As strong as the three identity conditions together. |
| 10 | All things came through Jesus | Once we have the identity, we can replace “the Word” with “Jesus.” |
| 09 | Jesus is begotten and his essence is uncreated. | We are given that he is begotten. The universal claim together with the rule against self-creation shows that his essence is uncreated. |

Why say “only”? Assign true or false freely to the other 28 questions. For every choice we can give an example meeting these five conditions. Only the three questions above are guaranteed. Even with a choice among nine conditions on creation, we need all five of these to guarantee the three results together.

## 21

**Another way to identify the same person**

Chapter Four

When someone says “this is the one I spoke about,” whom do they mean?

John 1:14–15 speaks of the Word and John’s testimony. In 1:29–30 John sees Jesus and refers back to his own earlier words. We can trace the reasoning step by step and connect these two names without assuming that only one person is begotten.

First, accept that the earlier statement recalled in the first passage concerned the Word.

Second, accept that the earlier statement recalled in the second passage concerned Jesus.

Third, take the two references to point back to the same earlier statement.

Fourth, that statement referred to at most one person.

It follows that the Word and Jesus are the same person. The key is the third step. Someone can say “I saw him yesterday” twice about two different people. The same words need not refer back to a single occasion of speaking.

What does this route add? It offers another way to identify the person. It leaves open whether he is the only Son, is uncreated or bears the title Lord. If we just want to know whether the names refer to the same person, starting with pronouns and the narrative may make each step easier to discuss.

This is a conditional analysis of reference. Matching written forms or repeated phrases alone cannot force the references to be identical.

[John 1:14-15](scripture.md#jhn) · [John 1:29-30](scripture.md#jhn)

## 22

**An argument by contradiction about the resurrection**

Chapter Five

Begin with the event and leave the date for later. We take three claims from two passages Paul wrote to the Corinthians.

A hearer in common. At least one person described in chapter six as justified is also among those addressed by the warning in chapter fifteen. See 1 Corinthians 6:11.

Justification changes one's standing. Such a justified person is no longer “still in your sins” in the sense of chapter fifteen. This is an interpretation of how the two passages use their terms.

Paul's warning. If Christ has not risen, every person addressed in chapter fifteen is still in their sins. See 1 Corinthians 15:17.

**Consider the hearer common to both passages**

Suppose for a moment that the resurrection never happened. The third claim says this person is still in sin. The first two say this person is free of that condition. The same person cannot be both in it and free of it in the same sense, so our assumption of no resurrection fails.

This book uses classical logic to move from “it is impossible that there was no resurrection” to “there was a resurrection.” If we accept only constructive reasoning, what we have here so far is a double negation.

What does it cost us? Once we accept the first two claims, the third claim and the resurrection itself imply each other. This tests how claims of faith constrain one another. The reverse inference alone supplies no historical evidence.

[1 Corinthians 6:11](scripture.md#1co) · [1 Corinthians 15:17](scripture.md#1co)

## 23

**Dating the resurrection to the third day needs both a lower and an upper bound**

Chapter Five

Count the day of death as day one. Day two adds one day and day three adds two. That says nothing about a full seventy-two hours having passed.

Day one · The day of death

→

Day two · Still dead by assumption

→

Day three · The latest day allowed

**We want the first return to life**

Given that the resurrection took place, we must also establish that he was still dead on day two and alive again at least once by day three. In a table that counts by days, only day three fits between the two limits. The first return is now fixed and unique.

Do we have enough for the lower bound? Luke 23:56 says the women rested on the Sabbath. The women are the subject of the sentence. We need an extra judgment to say Jesus was still dead on day two.

Do we have enough for the upper bound? Matthew 28:1 and 28:9 describe the visit to the tomb and an encounter. To use the encounter to set a date, we need to accept that they met the same person, that he was truly alive and that the days follow the proposed order.

Why not quote 1 Corinthians 15:4 directly? We can accept the testimony that he rose on the third day. To see whether that day follows from other material, we must also investigate the limits above. These are different questions.

[Luke 23:56](scripture.md#luk) · [Matthew 28:1](scripture.md#mat) · [Matthew 28:9](scripture.md#mat) · [1 Corinthians 15:4](scripture.md#1co)

## 24

**From a return to life to life without further interruption**

Chapter Five

Coloring the first three slots of a calendar leaves the rest of the future open. To reach any distant day we need a rule we can apply over and over.

If he is alive on a day after rising, he will be alive the next day too. This is the rule of continuity we take from Romans 6:9. From a starting day we reach the next day, then one more. Repeat the rule and we can reach any given finite day number.

**Minimum counts for the questions about life**

| What we want to guarantee | Fewest premises | What else do we need? |
| --- | --- | --- |
| The resurrection event | 3 | A hearer common to both passages, the meaning of justification and the warning about what would follow otherwise. |
| Item 17 · The third day | 5 | Add two limits to the three premises for the event. Still dead the next day and alive again by the third day. |
| Item 18 · Lasting life after rising | 8 | The three event premises, life by the third day, the state of each nature on the day of death, the person who bears the human nature and the rule of continuity. |
| Item 23 · Giving life | 5 | The three event premises, someone in whom the Spirit dwells and a promise that includes those in whom the Spirit dwells. |
| Satisfy all three questions together | 11 | Count a reused condition just once. |

One premise we might count twice. Item 18 requires only continued life from the third day onward. A return on day two would still meet that requirement. So its eight premises leave out “still dead the next day.” Item 17 needs that very premise.

The table compares only the eleven listed conditions about life. It makes no estimate of historical probability.

[Romans 6:9](scripture.md#rom)

## 25

**How far can we get by connecting creation and resurrection?**

Chapter Five

Now take just nine conditions on creation and identity and eleven on life. Accept no earlier question in full as a premise.

| Group of conditions | Earlier questions this group can settle |
| --- | --- |
| Creation and identity | 04 · Scope of creation · 05 · Identity of the person in a role · 09 · Uncreated · 10 · Through the Son |
| Resurrection and life | 17 · Third day · 18 · Continued life · 23 · Raising those in whom the Spirit dwells |

The seven results can hold in one and the same case. More strongly, choose any answers for the other twenty-four and we can still give an example meeting all twenty conditions and all seven results.

**Why keep this result?**

Showing that the conditions can hold together rules out success due only to contradictory premises. Getting exactly seven shows us which claims still need new reasons. It also corrects our earlier habit of judging results by their headings.

The old heading for item 05 mentions the one Lord Jesus Christ. The formula only addresses the relation between Jesus and the Word and the question of who is begotten. Even if 05 holds, the question of the title remains open.

How should we read the number seven? These are seven precisely defined questions. Some restate conditions on identity and others involve substantial reasoning. Calling them seven complete doctrines would overstate the result.

## 26

**What did we overlook when we said six assumptions would suffice?**

Chapter Six

We can keep the same 31 questions and still need different numbers of extra conditions depending on which cases we allow.

Take the full reading in Book I as given and 22 of the 31 questions are already settled. Of the nine remaining, item 17 gives 18, which gives 23. Item 21 also gives 20. So we need only accept 03, 07, 17, 21, 22 and 25 directly.

**Look at how much we have already put into that starting point**

| How we write the interpretation | Fields after full expansion | Fields requiring proofs |
| --- | --- | --- |
| Original reading in Book I | 277 | 133 |
| Data table with free choices in this book | 114 | 0 |

Open the earlier interpretation layer by layer. Set aside wrappers used only to group things. We find 277 fields at the bottom, 133 of which require a proof already supplied. A field may be a general rule, a particular fact or something implied by other conditions.

Put the same conclusions back into a table containing only data on people, dates, relations and the like. Bring back the full earlier interpretation and check each of the 31 formulas against the original. The freer setting we now study lets us fill in the data in more ways.

Why avoid the label “133 axioms”? Proof fields can duplicate one another or imply one another. Counting fields cannot tell us how many independent premises we have. The new table has no proofs filled in, but it still uses named objects, dates expressed as natural numbers and single-valued functions.

See the table of field checks in this book’s verification folder for the list of fields. The appendix gives short Chinese names for the earlier questions.

## 27

**Counting the cost while keeping the earlier background assumptions**

Chapter Six

This whole page takes the reading in Book I as given. The numbers count only what we must add.

| What choices do we allow? | Minimum | Least we can add |
| --- | --- | --- |
| Allow direct acceptance of item 17 | 6 | Include resurrection on the third day among the starting assumptions. |
| Rule out taking 17 directly | 7 | Keep 18 and add a limit for the next day. |
| Also rule out taking 18 directly | 8 | Accept the event and add the earliest and latest possible dates. |
| Even the event itself cannot be given directly | 9 | Require agreement with the observations and testimony that distinguishes whether the event happened, then give both limits on the date. |

**How many claims are in one sentence?**

Separate knowledge from ability, distinguish who receives glory and split other claims. Counting whole questions gave 192 possible sets of answers. Splitting them into twelve parts gives 1,536, and meeting every goal now takes ten parts accepted directly. Recording the event and its reports separately distinguishes still more cases.

We also tried restating questions as rules about comparison, images, continued reign and other matters. Some versions are equivalent on their own. Others are interchangeable once the remaining conditions are given. Making a sentence sound like a deep principle tells us little about whether it is easier to accept.

Why keep this older experiment? It asks what else we need once we have accepted the entire earlier interpretation. To see how far we can get from fewer assumptions, try the experiment on the next page.

## 28

**How do the 31 questions bear on one another if we keep only the language?**

Chapter Six

Now take away the earlier proof requirements. Just two rules describe all the restrictions on the possible answers to the 31 questions.

First, conclusions 06 and 13 together imply conclusion 05. By 06, exactly one person is begotten. By 13, Jesus is the Word and is begotten. So Jesus is that one person.

Second rule · If 04 holds, at least one of 01 or 08 holds and at least one of 05 or 13 holds, then 09 follows.

For the second argument, Jesus and the Father have the same essence. By 04, every created essence differs from the Father’s essence. Add the fact that Jesus is begotten and we have precisely what 09 asks us to establish.

**How do we know these are the only two restrictions?**

We have explained the forward direction. The reverse takes more work. Choose any answer sheet obeying both rules. The program builds objects, roles, times and relations from that sheet. Then it proves question by question that the answers it produces match exactly.

97 × 2²⁴ = 1,627,389,952

The seven related questions allow 97 patterns. Each of the other twenty-four allows two answers. Together that gives 1,627,389,952 combinations. We can establish this without storing more than a billion answer sheets.

If we may accept only the earlier questions themselves, we can omit exactly 05 and 09. Each of the other 29 is indispensable. This depends on our present way of expressing the claims and may change in another theological language.

## 29

**How many commitments can a sentence conceal?**

Chapter Six

Write “the first holds and the second holds and …” all the way to the thirty-first. Of course that takes only one sentence on paper.

Try a different count. Let a rule inspect only the answers to the earlier questions. If three specified answers determine the judgment however we vary the rest, say the rule needs to inspect at most three questions. The logic inside the rule can be as complex as we like.

| Total number of sentences | Minimum number of questions each sentence must be allowed to inspect | One possible grouping |
| --- | --- | --- |
| 1 | 29 | 29 |
| 2 | 15 | 15 + 14 |
| 3 | 10 | 10 + 10 + 9 |

**Why is this a lower bound?**

Suppose our rules fit together and guarantee all the earlier answers. If they never look at one of the 29 indispensable positions, change just that entry to false. The construction on the last page still gives a model for this answer sheet. Every rule misses the change, yet one answer is now wrong.

Each key position must therefore be visible to at least one rule. To meet the bound, divide the positions into groups and require every entry in each group to be true.

How far does this go? Three rules checking at most nine entries each can cover at most 27. That falls short. Allow ten entries each and we can do it. Introduce new concepts about people or relations beyond the answer sheet and we must analyze the problem again.

## 30

**Which assumptions can replace each other?**

Chapter Six

Compare 53 candidates together, the 31 earlier questions, 9 conditions on creation, 11 on life and 2 that link them.

**Two extra links**

Life and the event. If Jesus is alive according to his human nature after the day of death, we affirm the resurrection event. This step fails if the event and life are just two unrelated columns.

Two dates. The incarnation begins no later than the day of death. The earlier conditions on the two natures can then supply the human nature borne after resurrection.

**How do we find all the ways?**

Look first for cases that fail. To guarantee 10, for instance, we need either 10 itself or “all things came through the Word.” Leave out both and even with every other available choice we can still make 10 fail.

Work through the different kinds of failure. We get 41 groups of gaps. Choose at least one item from each group to block its counterexample. We proved the reverse as well. Cover every gap and all 31 questions hold.

53 items to choose from

→

41 groups of gaps to cover

→

84 plans in which every item is indispensable

Two senses of “minimum.” In all 84 plans removing any one item leaves too little. The lengths range from 29 to 38. Just two plans reach the shortest length of 29.

## 31

**Fewer assumptions or fewer answers taken for granted?**

Chapter Six

We record two things separately. The first column limits how many earlier questions we accept directly. The last two count how many items we need in total.

| Most earlier questions we can accept directly | Allow 17 and 18 directly | Forbid 17 and 18 directly |
| --- | --- | --- |
| 24 | 38 | 38 |
| 25 | 33 | 36 |
| 26 | 31 | 35 |
| 27 | 30 | 35 |
| 28 | 29 | 35 |
| 29 to 31 | 29 | 35 |

If we can accept whole answers as premises, there are two shortest lists. One accepts 29 whole answers. The other accepts 28 and adds “All things came into being through the Word.” In the second list we have changed just one item to an equivalent statement, given that we have already settled the identity.

To take as few earlier answers as possible for granted, we must still accept 24 directly in this collection. Other conditions can supply the remaining 7. At 23, the available candidates no longer cover the questions.

My choice. First avoid presenting assumptions as deductions, then remove unnecessary commitments. To compare the full collection I begin with plans that accept 24 questions directly. For an individual doctrine I begin with the shortest proof of that particular claim.

The right column excludes only taking 17 and 18 whole. We can still use the counterfactual warning, a guarantee of accurate reporting or other strong conditions.

## 32

**Unpacking a list of 38 assumptions**

Chapter Six

P82 in the offline experiment. Start with 24 earlier questions accepted directly. Then add the four items and ten items below.

**First group · 24 earlier questions**

01, 02, 03, 06, 07, 08, 11, 12, 13, 14, 15, 16, 19, 20, 21, 22, 24, 25, 26, 27, 28, 29, 30, 31. These still include the claim that three persons share one essence, as well as the birth of Jesus. The appendix lists what we accept for each item.

**Second group · Four conditions on creation**

Every created thing came through the Word. No one can produce their own essence. Give one example of a visible creature and one of an invisible creature. Earlier items 06 and 13 already supply the identity and 01 and 08 supply the common essence. We can reuse the other commitments.

**Third group · Ten conditions on life**

A common hearer, the situation after justification, the counterfactual warning, still dead the next day, alive again by the third day, alive according to the divine nature on the day of death, bearing human nature, no further death, someone in whom the Spirit dwells and the promise to raise those in whom the Spirit dwells.

Why leave out “dead according to human nature on the day of death”? Earlier item 15 already gives the state of the Word on that day. The identity then gives us the state of Jesus that day.

How do the other seven questions fit? Identity conditions give 05. Creation conditions cover 04, 09 and 10. Life conditions cover 17, 18 and 23. Some steps are deductions and some substitute one name for another. Covering seven questions does not amount to seven independent discoveries.

## 33

**A closer reading of the earlier questions**

Chapter Seven

Suppose we check every box on the earlier answer sheet. Are these details of the narrative guaranteed too? Let the proofs tell us exactly how far we can go.

| What to ask next | What the earlier question guarantees | What could still happen |
| --- | --- | --- |
| 12 · Conception and birth | We have information about the mother of the child born and a name in the conception record. | The two records use different numbers for the children. |
| 15 · Order of events in the passion | The sentence comes before death, the cross before burial and the sentence before burial. | Crucifixion and death are placed at the same moment. |
| 19 · Ascension and appearance | Both events have a time. | The two dates can coincide. |
| 26 · The words of the prophets | The Spirit is at work in the first and last passages we chose. | A passage in between may still differ. |
| 31 · Those who are welcomed | Everyone welcomed enjoys the promise. There is also someone who continues to live. | No one is marked as welcomed. |

**Why reopen these five questions?**

Take item 12. Only the conception entry gives the name and only the entry for the child born gives the mother. To say “the child Mary bore is named Jesus,” we must identify the children across the entries and then identify the Word with Jesus.

Where does this finding apply? We test the formulas kept for individual questions after removing their background. The full interpretation in Book I comes with many further proofs. We cannot simply attribute the gaps here to every model in Book I.

## 34

**What do six additional assumptions add?**

Chapter Seven

Keep the original questions and add a stronger test separately. That lets us compare the early results with the revised ones step by step.

01 · The same child. Match the child in the conception record with the child in the birth record. With 05 and 12, the name of the child born really does refer to Jesus.

02 through 04 · The order of the passion. The sentence comes before the cross, the cross before death and death before burial. We compare the sequence of events. Several can still happen on the same day.

05 · Ascension and return. Require the ascension to be strictly earlier than the return. This still leaves much of what it means to sit at the Father’s right hand unexpressed.

06 · Someone is actually welcomed. Choose one such person. By 31 this very person lives on from the chosen starting point, dwells together with God, has no tears and never dies again.

**One question we deliberately left open**

We did not require the first and last passages to stand for every text under discussion. Include that question and we have seven details to check. The three questions about the order of the passion allow five patterns. Each of the other four allows two answers. That gives exactly 80 combinations.

Even once we add all six requirements, the seventh question can go either way. The program also gives a counterexample for each one. Leave out any one detail and a complete case is still possible with all six others true and that one false.

Why can’t we choose freely among 128 combinations? If the sentence comes no earlier than the cross and the cross no earlier than death, that breaks the earlier condition that the sentence precedes death. The old questions still constrain the new ones.

## 35

**What does it mean to prove an answer to a Bible question?**

Chapter Eight

Book I took 265 questions with definite truth conditions from the local Scripture text. Many questions are themselves statements of the form “if … then …”

For example, F01 asks whether accepting the confession of faith in 1 Corinthians 8:6 implies two claims, that all things come from the Father and that all things came into being through the Lord Jesus. The two interpretations listed give that conditional result. Whether we accept the confession remains open.

232 must be true

1 must be false

32 remain open

Link the shared references in the seven agreed groups. In the combined set 232 conclusions must be true, 1 must be false and 32 remain open. Take the questions separately and 231 conclusions follow while 34 remain open. The two counts use different background assumptions.

**Which one conclusion must be false?**

The exact claim in T05 is “the Son is a created being.” The linked questions identify the Son with the Word, rule out self-creation and read all things as coming through the Word. Together these yield the denial. This argument denies neither the sending of the Son nor his obedience.

Read the column for the claim being tested first. A heading often names a topic for discussion. The formula states exactly what we are affirming or denying. The Scripture lookup beside the text explains each letter, lists the premises and shows which readings can still vary.

[1 Corinthians 8:6](scripture.md#1co)

## 36

**How far can we reduce 605 uses of premises?**

Chapter Eight

One entry is a numbered condition in a question. The same verse can appear in several questions. An interpretation may cite no verse at all.

383 · Scripture

189 · Interpretations

19 · Norms

10 · Conditions for examples

4 · Premises of faith

**Decide first what we must preserve**

Every possible answer sheet in the earlier collection must remain possible after we cut the list. Conversely, the cuts must allow no new sheet that was previously ruled out. We must even preserve which combinations of answers to the 32 open questions are possible.

In this particular collection we could already vary the 32 open answers freely together. So preserving every settled positive and negative conclusion preserves precisely the possible answer sheets. We have to prove this step. Other collections may behave differently.

**Before applying the filter**

We need 518 entries in every plan. The remaining choices give 40 combinations from which nothing more can be removed. For total lengths 526, 527, 528, 529 and 530 there are respectively 4, 12, 14, 8 and 2 plans.

A caution about 526. This is a lower bound for choosing from these 605 existing entries. Combine equivalent premises, allow rewritten rules or choose different questions and we must compute it again.

## 37

**Keeping three extra premises to avoid a shortcut**

Chapter Eight

Apply the revision already made in Book I. Set aside six entries as starting points. This filter handles just the shortcuts and repetitions listed explicitly.

| Entries removed | Why examine them? |
| --- | --- |
| R07.1、R08.1 | Gives us directly the very resurrection event we want to investigate. |
| N03.2 | Directly states that the Son is uncreated. |
| G02.1 | Gives us directly a judgment about grace that the linked questions can supply. |
| R06.1、R05.1 | Repeats a condition in a linked question. |

**Two remaining plans with no dispensable entries**

Both plans share 525 entries and also use C01.1 and C01.2 for the question of being uncreated. They differ at the last step, in how they establish the resurrection event from these questions.

529 entries · Add R05.2 and R06.2. If there was no resurrection, faith is in vain. Accept also that faith is not in vain. The resurrection follows. The latter premise carries a commitment of faith.

530 entries · Add R10.1, R10.2 and R10.3. We have the report, we accept that it cannot be mistaken on this matter and we use the corresponding rule to establish the event.

What does the choice mean? Under this filter the plan with 529 is uniquely shortest. One fewer entry cannot tell us which plan deserves our trust. Either way we need evidence for the key commitment.

## 38

**What can we lose even if we keep every answer?**

Chapter Eight

Consider a small question. When Scripture gives us a large number, does that authorize us to stop forgiving once we have used up the count?

The original K08 gives only a contrast between numbers. It supplies no rule allowing refusal beyond that count. The original conditions allow either answer about that permission. So the question remains open.

Remove even the original contrast between numbers and permission remains unsettled. The answer sheet stays the same, yet now we can choose even whether Scripture gave that contrast. Lean gives an example changing just this, violating K08.1 alone while meeting the shortest plan of 529 entries.

529 entries preserve every answer sheet

596 entries preserve every detail

**What if every detail must stay the same?**

Preserving every possible way to fill all 807 basic judgments takes at least 596 original entries. Of these 593 are fixed. Choose the last three from three separate groups with 2, 5 and 2 options respectively.

Before filtering we have 20 shortest plans. After filtering we have 2. Both keep “faith is not in vain” and “the report about this event is reliable.” They use different rules to connect those statements.

Why keep more? For readers who want to trace the grounds of the study, 529 entries preserve too little. Even 596 covers only the interpretations already expressed in these statements.

## 39

**Five groups of questions about life as a disciple**

Chapter Eight

After the 31 topics of the creed, the guide in Book I gives five groups of material on life as a disciple. We check the 25 questions they cite, group by group.

| Group | Questions | Settled | Original minimum | After filtering |
| --- | --- | --- | --- | --- |
| Loving God, our neighbors and our enemies | 6 | 6 | 14 | 14 |
| Forgiveness and repentance | 4 | 3 | 6 | 6 |
| Grace, faith and works | 4 | 4 | 6 | 7 |
| Service and self-denial | 5 | 5 | 11 | 11 |
| Prayer, the Lord’s Supper and sending | 6 | 6 | 12 | 12 |
| All five groups together | 25 | 24 | 49 | 50 |

**Why does one question remain open?**

It is K08 on the previous page. We have a number, but no rule saying when that number lets us stop. If each act of repentance renews the duty, we still need to ask whether the duty ever runs out. Restoring a relationship, rebuilding trust and protecting people are separate questions.

Take the command to love our enemies. Even if we accept a duty to love others, whom does that include? Extending our concern from those close to us to our enemies is a substantive moral commitment.

These 25 questions are already among the 265. They examine selected arguments from five themes. Much of the ethics of discipleship lies beyond them. Each minimum in the table preserves the original result for each question, including the ones left open.

## 40

**Can we count a shared assumption just once?**

Chapter Nine

Before we combine claims from the creed with questions about Scripture, we must say which statements refer to the same thing.

First, we take the resurrection event in the Bible questions to be the resurrection of Jesus in the earlier claims. This identifies the event but leaves its date open.

Second, we take the statement that the Son is uncreated in the Bible questions to mean that the divine essence of Jesus is uncreated. The human nature he took on does not thereby become eternal.

Both agreements about meaning work in either direction. We can use a result from the Bible questions in the argument about the creed, and vice versa. Other terms that happen to share a name may have different meanings.

The claims about the event and the essence in the earlier question ⇔ the two judgments in the Scripture question

**An example using the earlier set of 38 premises**

If the argument about the creed supplies both claims, the Bible questions need only the 525 premises common to all the sets. Keeping R05.2 and R06.2 as well lets the Bible questions supply the resurrection event in place of the three steps previously needed. Keep the two premises of C01 as well and another set can dispense with one more condition.

Why keep two counts? On one side we count whole claims from the earlier list and rules of interpretation. On the other we count numbered places for premises in the Bible questions. Showing the two units side by side lets us see where the work has shifted.

Pages · [1–40](book-4-1.md#1) · [41–76](book-4-2.md#41)

[Next entry · 41](book-4-2.md#41)

[Reading guide](README.md) · [Read together (5)](lessons.md) · [Bible passages (66)](scripture.md) · [Bible questions (265)](questions.md) · [What we assume (144)](premises.md) · [What we can conclude (49)](claims.md)
