---
title: About
description: Short tech leadership exercises that began as habits from my 20 years of engineering work, written down to train the next group of tech leads.
layout: page
---

# About

Hi, I'm Yannis, and I have spent about 20 years in software engineering. These katas are short exercises for the moments of tech leadership that keep coming back, and each one started as a habit I picked up along the way.

20 years of habits,\
written down for the next lead

## A Habit That Took Years

I first broke production very early in my career. The rollback was slow, and for a few hours I was convinced the company would close because of me. Looking back, the impact was barely worth mentioning, but at the time I was devastated.

A few days later the team went out for drinks, and someone gave me advice I still use: "Anticipate failure. Write down what might go wrong. Then, hope you never have to think about it again." I no longer remember who said it.

The advice only stuck after a few more incidents and near misses. I started listing what could go wrong before any change I cared about, and now and then the list changed the plan. I can't point to the moment it turned into a habit.

That list is now the [Pre-Mortem Minute]({{< relref "/katas/002-pre-mortem-minute" >}}). Before you commit to a technical approach, you write "This has failed in production. Why?", list 3 specific reasons, and check whether your plan addresses the most plausible one.

Years later, I [replayed that first incident](https://yrizos.com/writing/leadership-micro-katas/) with the kata in mind. The most plausible risk was a schema migration that ran on deploy with no tested way to reverse it, and running it on its own before the code change would have removed that risk. I can't be sure I would have caught it, only that I never gave myself the chance.

## Why I Wrote Them Down

Habits like this matter most once you move into a lead role, because the feedback that used to reward them goes quiet. The advice gets vaguer at the same time, and a goal like "communicate more clearly" gives you nothing to do at 11:42 on a Tuesday.

Nothing pushed me to write any of this down until March 2026, when we started [training the next group of tech leads](https://blog.talentlms.io/posts/the-job-before-the-job/) at [Epignosis](https://www.epignosishq.com/) and I needed something I could hand over. I extracted the katas from my internal presentation and published them in the open, so anyone can clone, fork, or argue with them.

## Where to Start

Each kata takes 10 to 15 minutes and needs no team, coach, or permission, and you don't need to be a tech lead yet to practice one. I suggest staying with one kata for a week and keeping a short note around three questions:

- Did the moment arise?
- What did I do?
- What would I change?

If the moment never comes up, that is worth knowing too.

I can't promise results. I have seen these katas work, for me and for people I passed them to over the years, and I have also seen ones that worked for me fall flat for someone else. A few I have abandoned myself.

## Contributing

The most useful contribution is to [pick a kata]({{< relref "/#katas" >}}) and practice it. A week is usually enough to show where it could be clearer, or which moments the catalog doesn't cover yet.

When you want to turn what you noticed into a change, the katas live in a [public GitHub repository](https://github.com/yrizos/leadership-micro-katas), and contributions of any size are welcome:

- New katas for engineers preparing for a lead role
- Clearer versions of existing katas that keep the same behavior
- Fixes to examples and documentation

Every kata started as a habit. The next one could be yours.
