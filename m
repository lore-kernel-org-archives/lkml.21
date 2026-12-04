Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796375760;
	b=RI8mbChqsFuaVB3CI+wSZZlYSeKqOGvPeNk7EIbLMOWyjN7f7kg5gsLqP6WyqPudEnNq
	 yE7bPPoHJsiJFVqYndKKKbIbpvI9SVq5vi9uQiPDNOMrGQS3ZNpScMMNQLA478BH7f5nF
	 NTnG4BF505uNsdC+GEg/hX6bBSv3R0eL3/+Z4zdY+HhmlvApr0FdLURwM8036M3vvU2oC
	 NG89151CRkvVYkxH69p6qrqsqSaOJuDZi3Wf8ws0MaqDy2pqHVLoCzazfNc6NcaPc04Va
	 EiajaqPxj9LMJwI8NZFjkbPUtrf6Z6OPdslLF3Q9oUVifzZ4pitV06gy2UmQzcckHpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xiBwjJSTDFT+M0o4cBUgywMcXH0Ji0bX10Z7OVlyZM0=;
	b=qBiGFuNHdqGmdj7Z+BvS/ONHjbOPpnn6rmPDMt27ZL9anU7pOG1yBV/928l6STOyqZWx
	 N7bDRRwIBqz5SFbNa1L+/2RV7K5QJjeZJ3mr9GddaPeogxHK3OL1rqWlqgfDFW7oEiQ4L
	 pv7m3pU0c0/Lho+b4xV4CW8sswAtXUEWD+JaLiW8nd8oaPxI+VhNdmo9kGfmjnJN6r8+M
	 sShpk/wJ7phGj2R2YI1H4j+LA5tHJN+0AEWCnSvXv7PRGW/z7G58mEJbNlhnOJbDBIIGt
	 ekLrUTGXmhVqzEo5C8V6YxfPYJ5aq9Ld0R20o54mwIZBoizM7IqIcAGvbNCoQ179M4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zyl+9EGg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EB3606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01EB3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zyl+9EGg
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso836522a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:15:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796375758; cv=none;
        d=google.com; s=arc-20260327;
        b=HCqeB950+fKGiyGlWz0wtN1W6sr5v40SpDwGjQpeeI0a9eEBYUM7FO8OjLQmhunkB3
         7jQv3FURgdPU6ImnC9SYIcx6pEjuAGcpxUheg9/A55yfFMMK2zreigehd6XRIN6TYjFC
         A4/vXMQUsMMimBaPqjIaC0BsqC9T0vwrMyzJ/99Xq/ii71yGyqZB/akFl/E62GHgxrb1
         0gOOsHrpMYCixe9RYJAbXaIVrAOV/Fwhjqk/CMY46BxebJOgoLRXTrG091naCRkMQ1LM
         XHI+Xf60l4wCaXZ3T2Y+6ywsKtfgQfKPcj/vjbwti5Li2WwJzYXnetYnwuHahRDZQ/a1
         kcqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xiBwjJSTDFT+M0o4cBUgywMcXH0Ji0bX10Z7OVlyZM0=;
        fh=HA+AF1BublS86xWWFRdUPCF7aZGOX0MROcgUGzQ2fXQ=;
        b=eLedaqKd5vZ18Ym/6bLC7idgPMSy2jniqbhaSjl6rsmHjBPnuCrLSUsRRbi7Rpvl+k
         RFWdg2wNU2LUTqrCYkABDZ4W8iAxPgGzuFf1XhOvpnXgsO7EVy+Cj5hvz+ZVydZeqsyD
         8PFJ8d3RRiaimk7XYOy1Fz0CqJfos8/mOphwfD7LF3p+sR2Z6D2tCN+M0rDFvoFZxqI3
         K3gvg84OJPYBiZkRLED2P2snUsWFd1cyIkoTtAfkJ6IULwcFgZ33/bZC8VNqIExCgRX0
         Ucty3OYg36mnA4QGRqWCmNJ1LyC0urOXkV/RDGpww/m22Fu6RYBDY9PsRZkLrRB5Vemg
         ruWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796375758; x=1796980558; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xiBwjJSTDFT+M0o4cBUgywMcXH0Ji0bX10Z7OVlyZM0=;
        b=zyl+9EGgXjDPeOuOw7EVDZ3HxBNadMBojVApMn/p8QW8h+yoWndYG6YripmwpgYoGf
         3LTEKZyB3Pt78Ojm/6HJ6Z9eXsRlbEGTYhQq1r6/jjaQJdba+B5/e5jOS3l558It0XAa
         89Pb0tSDUMRr4aHehkXMk5wbsEUBkSCY0gykml9nQ/FBm5kqlKN/abGUzeK3LyZOCtST
         WRqKP/izuSxLREXgEp22q7QNwpKaKahB1YBAEwNdW6sUBUoV2lXtNNzR0NRcO1QXgaCQ
         /ABXTWTYEPtYhd2JTpVsA4RZSk0UziOHDc+ozODdCjmRFbIy1zcSGtyaIjQHbpGOp2sY
         iOoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375758; x=1796980558;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xiBwjJSTDFT+M0o4cBUgywMcXH0Ji0bX10Z7OVlyZM0=;
        b=CCno0k8912kccDAHyGskAm5lx8QEc94OUJFambK9pYKcDpaaU5tygkHk6oCyBpyJzE
         5G7daQsA1NaJ7XFVVzhu4y2sIzjQur0y8OpAAqI9wpyDipomxYnHfxGTChqo/YMePReE
         dtdIj4Jv3xh0uZsb3fwgSL65dbBg3+gG+UuDRz5dfUTqvmqQiBUffLf9p1XEr8xfHFer
         xyR49Ev1SVd0/lWvnutw8cuK9sgmdujh+JCCrHQ/eTgd5HnnVp/6fO9VdoppQWIRGZ/J
         0hJQfOaPszfrJKwVqsU1nf87wHUBel5jDon5KcvIIszL9orG9LpSoykV7xo+y4r+IZtu
         2+/w==
X-Forwarded-Encrypted: i=1; AL+hErEtbLwYsZ4XPGVLKAR9zTu0FGkBryNo12vNRRPjLl0tlOTwfSmKiS59aQM63esHX7juPJygOP7vKua4Qpc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8B4/bsXkGEITeF+LioD1ijA23EA0iNru5P1pr+ex1aY5bVKFc4
	haHaYb1xXTYbhQZeAM+Twigj7L9gobPyqWZBSrE7C1eWfGRO2YVxIlgfvLU90YX/20YY06ZhPek
	tAVriq4j40nUJQAJ5yMgdPQR3WOQynVyES/PacxdGJA+a12e3qq15
X-Gm-Gg: AZFdTZciZgSz96380vdK/zT3svn7TI4cONSX+y/CJ4igkBFaJhr4CyCkJ0fkt+BBuqD
	4wxME86ztBjt0eJhcmWggdpGfLzdAO/cyoVxUzBLc+j7Y2vaKdn7wDPND9NhP4MsUE14Xk0QydP
	oxzPd1+jj12RMJ+1KwqgvBuvPu7O7g/35f3TRU64EOQP9R2rY+za/+Tn/IkzZMGmUz+vClMm6P8
	FaFueyp3TAqQ+mBZBftD1vHiiWXjtTnJMh07El6QlyhjHcGVW1kVBsGZMYXNizAASizj0eh9m7N
	elSavqiwxyvYl2VNiV50AHf5344Gd3kzoJpFQ7d/0ytA4xFTXhxouQdvO3TPuuve8rNDBd34NQW
	vGJtm0fpK30duRScAe8N4C8XETgAcSj9R2TA2eNaiLmNsWRclrSK0P0w+F7uUB7cbJ4pz9Q==
X-Received: by 2002:a05:6402:e9b:b0:6ba:c8f5:180d with SMTP id
 4fb4d7f45d1cf-6bcc0c4eb6emr870965a12.19.1796375758312; Fri, 04 Dec 2026
 01:15:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMgFczAf+kRMSxM3BLzFMquuhGhqxRbjWDP9DKiuNQaJrt0T2g@mail.gmail.com>
In-Reply-To: <CAMgFczAf+kRMSxM3BLzFMquuhGhqxRbjWDP9DKiuNQaJrt0T2g@mail.gmail.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Fri, 4 Dec 2026 10:15:46 +0100
X-Gm-Features: Aa3M54r5-XR_S58lvKh0eoxokBskipCsz6pz1P3uXwFz7QTOYAvHgXzsG0-_Qo0
Message-ID: <CAKfTPtB+n6vuozMZYV+fBTgFDvP4z0K0o99GfKvzWoyj+jbZYQ@mail.gmail.com>
Subject: Re: [REGRESSION] sched: 333238da9a19 makes 1-CPU TCP loopback
 ping-pong ~25% slower (lost wakeup preemption)
To: Jiri Vozar <jvozar@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 00:26, Jiri Vozar <jvozar@redhat.com> wrote:
>
> Hi Vincent, Peter,
>
> Commit 333238da9a19 ("sched: Update time before requeueing delayed
> entities") makes TCP loopback ping-pong between two tasks that share a
> CPU about 20-25% slower. Our performance CI found it in two places:
> Fedora ELN 7.2-rc6 -> 7.3-rc5, and the RHEL 6.12 backport of the same
> commit. Reverting only that commit removes the regression. Tracing
> shows that the waker is no longer preempted on wakeup: it blocks in
> read() instead, so every round trip needs two wakeups instead of one.
>
> I don't think the commit is wrong; it computes the requeued entity's
> lag correctly. Please tell me whether this is a known trade-off, or
> whether the requeue placement should behave differently.
>
> Setup
> -----
> - Machine: 2 x Intel Xeon 6740P, nosmt (96 CPUs), 2 NUMA nodes.
> - Boot: isolcpus=nohz_full=rcu_nocbs=72,78,84,90.
> - Benchmark: libmicro "pipe" TCP mode, two processes ("-x tcp -m mp")
>   or two threads ("-m mt"), 1-byte messages:
>
>     nice -n 19 numactl -m<node> -C 72,78,84,90 bench pipe -s 1 -x tcp -m mp
>
>   Isolated CPUs are not load balanced, so both tasks end up on CPU 72.
>   On a normal boot the tasks get spread over two CPUs and there is no
>   difference.
> - Sched features: defaults (DELAY_DEQUEUE, DELAY_ZERO, PLACE_LAG,
>   RUN_TO_PARITY, PREEMPT_SHORT, NO_NEXT_BUDDY), base_slice 2.8ms.
> - Preemption model (kernel default, no preempt= on the cmdline):
>   lazy on 7.3, voluntary on RHEL 6.12.
>
> Results
> -------
> usecs/op, median of 3 runs on the same host, lower is better (nice 0
> gives the same split: 5794 vs 4514 for 7.3-rc5 rebuilt vs reverted):
>
>                                      tcp     tcp     tcp    unix
>   kernel                          2-proc   2-thr  1-task  2-proc
>   7.2-rc6 (Fedora ELN)              4673    4504    2086    4570
>   7.3-rc5 (Fedora ELN)              5838    5693    2104    3058
>   7.3-rc5 rebuilt, unmodified       5723    5572    2073    3053
>   7.3-rc5 rebuilt, commit reverted  4527    4379    2064    3382
>   RHEL 6.12 without the backport    4978    4782    2393    3321
>   RHEL 6.12 with the backport       6075    5744    2393    3241
>   RHEL 6.12 rebuilt, unmodified     6057    5693    2403    3281
>   RHEL 6.12 rebuilt, commit
>     reverted                        4880    4732    2404    3255
>
>   TCP 2-proc / 2-thr: +25% / +26% on ELN, +22% / +20% on RHEL.
>   "commit reverted" = only 333238da9a19 reverted, same toolchain.
>
> In 7.3 the update_curr() sits in enqueue_task_fair() ahead of the
> ENQUEUE_DELAYED branch, since 68e37487810a ("sched/fair: Fix flat
> hierarchy"). The "reverted" kernel moves it below the
> requeue_delayed_entity() call, so it is skipped for delayed requeues
> only.
>
> What changes
> ------------
> 1. How the CPU changes hands. I counted sched_switch events from one
>    ping-pong task to the other on CPU 72 during 2s of the 2-process
>    test. R means the sender was preempted while still runnable; S
>    means it blocked in read().
>
>      kernel                      R (preempted)   S (blocked)
>      6.12 without backport              96,407        97,169
>      6.12 with backport                      7       184,512
>      7.3-rc5, commit reverted          151,404       154,088
>      7.3-rc5                               853       252,166
>
> 2. The wakeup decision. bpftrace on enqueue_task_fair() and
>    wakeup_preempt_fair() for wakeups of the ping-pong peer on CPU 72,
>    over a whole 2-process run at nice 19 (the CI setting):
>
>                                    7.3-rc5 rebuilt   7.3-rc5 reverted
>      wakee was sched_delayed               3.2%            72%
>      wakeup set NEED_RESCHED_LAZY          0.5%          98.6%
>      delayed wakee re-placed (lag->0)     99.9%           0.2%
>
> My reading of the mechanism, for two equal-weight tasks A (running,
> waker) and B (wakee):
>
> - Without the commit, B has just blocked with a small negative lag, so
>   it is delay-dequeued. A's reply wakes it from the loopback receive
>   path, and requeue_delayed_entity() evaluates B's lag against a stale
>   V, because A's runtime since it was picked is not yet accounted. B
>   keeps its negative lag and its old vruntime and deadline.
>   wakeup_preempt_fair() -> update_curr() then charges A and moves it
>   past B, so A is no longer eligible. In a nice-0 trace of the
>   reverted kernel, this update averaged 4.3us of vruntime against B's
>   1.9us lead. pick_eevdf() returns B, and A is lazily preempted on
>   return from write(). B replies before A reaches read(), so A never
>   sleeps. That is one wakeup per round trip, and the pattern sustains
>   itself.
>
> - With the commit, V is current at the requeue. B's lag comes out
>   >= 0, DELAY_ZERO clamps it to 0, and B is re-placed at V (equal to
>   A's vruntime) with a fresh deadline, V + slice. That deadline is
>   usually later than A's. When it isn't, A is still inside its
>   RUN_TO_PARITY-protected slice. Either way A stays eligible and
>   protected, so nothing preempts it. A carries on into read(), blocks,
>   and has to be woken by B's reply. That is two wakeups per round
>   trip. On the busy CPU that costs about +17% instructions and +27%
>   cycles per switch, and +20-26% time/op for TCP. From then on every
>   wakeup is a normal one, with the wakee placed at the waker's
>   vruntime, so this pattern also sustains itself.
>
> On both kernels the wakeup preempts exactly when A is past B after
> the update. There are no exceptions in 6.0M traced nice-0 wakeups:
>
>                                     7.3-rc5 rebuilt   7.3-rc5 reverted
>   wakeups (nice 0, whole run)             3,424,085          2,579,611
>   wakee was sched_delayed                     10.4%              72.2%
>   delayed wakee re-placed (lag->0)            99.9%               0.2%
>   preempted (A past B)                       17,229          2,523,946
>   not preempted (A at or behind B)        3,406,741             55,622
>
> The commit does not change that rule. It changes how often A ends up
> past B, through the re-placement of the delayed wakee.
>
> Unix-socket ping-pong is not hurt by this commit: on 7.3 it gets
> about 10% faster (3382 -> 3053), and on RHEL 6.12 it is neutral.
> Most of the -33% unix gain between 7.2 and 7.3 comes from other
> changes. We have not worked out why the unix case reacts
> differently.
>
> Questions
> ---------
> - Is this an expected consequence of computing the requeue lag
>   correctly? Is the 1-CPU synchronous ping-pong case acceptable
>   collateral?

Yes, This is the correct behavior and this is something we discussed
there as well:
https://lore.kernel.org/all/CAKfTPtCJVBpZNm7bVUSQZ01Q-iStNZvdz6BiNw1NN9+7y0+=mA@mail.gmail.com/


> - If not: should a delayed entity whose lag gets clamped to 0 on
>   requeue keep its old deadline instead of getting a fresh one? Or
>   should synchronous wakeups be handled differently here?
>
> I can test patches on the same hardware, or rerun on a vanilla upstream
> build if that helps.
>
> #regzbot introduced: 333238da9a19
>
> Thanks,
> Jiri Vozar
> Red Hat Kernel Performance QE
