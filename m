Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258766;
	b=AZ/trpNQULVSKygasOM5/ppx0npSeosdZgQu+XFH9hZ5Gd4N/F6YBceV6+bUBEgptZPl
	 uff5A6AC369lzlBwbhMIW1EqpDadvPNjN1o2qE3ddD0jCPYFSjpPhqXjm+U6u9TVHfu2Z
	 HhnubNGnqGPxnRhwPl9POHdfoMof88+NEAfCGtqrczQo3A+FgZJQ8d10D4MWH6PA3xOvR
	 We764ZvpuhZ8nB1/pBz7KwfrLMHbKZXsHa+zmUsPA48NJPJv+Xa53MnWtt1nPjPBXrD2P
	 Z9IMefO2GVGDEcTAb8bclNtOqjq6XNWvW1XLWKlt8/QezBwMVKUWkNWks0hgMS0ewnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=j5l7hsuBEO95vQCkenf8BmGXw/jniX2CJuYQffy4FKI=;
	b=k9sjjxnH6/TSEotEICUfAmL7iMya3Y3ZcKBy65PCFvUYJGagPqC3wGdGrJt+WTIhZXqX
	 JCEclYu+cllOy+QzrA3yCoh7jTBZT5AAZK1hKMVIwTD0qVk/jEkxKTX3WxqXBCZ/xvkuw
	 dgMf3f4hDWRXVKoarP9lIqAvSNy8vwu5q1ikc7h91a48zAS/cV9mDQPOHQEIK9wuj7mEj
	 OF6IJIVFsQU7UBfNqrcwgcyQeSPKP2bxNAubs1cdPdBuCHycl9KVLULjHHq/PN7wcSzNy
	 HOfXnqv7nRDESgwVX7+s6Ghyo7UhJZe2cZRc7wz7P7u/8/abqihSp7UF9JM34A1fzSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=W1I1mNiT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5270606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5270606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=W1I1mNiT
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso3741662a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:32:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797258764; cv=none;
        d=google.com; s=arc-20260327;
        b=EARRjxNVBsXdiydO65EVuQwKH/1rn/GfsFAzyUxjrfHULdsXdqwuGhRsc4aQMbpqT5
         zOGOpzrlMd/llT7SA02h9xQ7fewpc+r7GX1Rg99+o3ibrgaYOnloWmS3aktBYubknonp
         3ajGvzWPkL7arZ+PGuphNkrHo3kb4PEqNNHp/nc0cm+sX2OQkR+zlW/iiTPM8scDQvN2
         yINOYtQLL4EmY/+3sy0djFbDM10zvOHLBqeIl4QopIkUyIEKOtYHX3o6LXB3uu3kBlg2
         Z8wo9E/BweuxCGcqqpdHpfDSNuXB72ofDz6YkYT93JFJI+8kn1JAIfK9QsGrHQqzEsjR
         Mqqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=j5l7hsuBEO95vQCkenf8BmGXw/jniX2CJuYQffy4FKI=;
        fh=7sWz0xnivw+7Pxrq0zerux5ndKufU/EXe657yZnKB4Q=;
        b=FX3EVB0mvM5Ftr3l3tK5s05O/E80CvwtUzStUILlZ2/epur/EpBWyeEQ4dQt1fBG+E
         JHe5OOOKJP15rdZ17drL+7IUP1hcBxoh0rSrSSbsw1Cc8DJY0+lMU5ovYnAtQ/eZn+fu
         sB/JmuJsi3JMxNBSZksmbIAUqUmJ8DxU3nCAV03pLi+Hxf7ln7iCdVzePFJC67+31agB
         jLbZH+VC0un9Asd+7Lbm0yiTspuTjBfKV5GCYsSF8AM9N1HznnvOBzurZHdIybx4RAUR
         yvkzzRHcAiTFNYu+lsyXKw9+oA2SvBp1BuK0XZO2Z61EiHV0J5Fu6VLM11TuQwWIlDed
         zWEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797258764; x=1797863564; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j5l7hsuBEO95vQCkenf8BmGXw/jniX2CJuYQffy4FKI=;
        b=W1I1mNiTwaw8mMkts+4ObaFDLUMyVuDkw7EGrjCJ4JB7Ox9W7FPjlaohzkMzVBDBDo
         GxwMSWOa03Hg71vofRJTyQ7HM+dHN9ds3bcG/fH/lL3Mn1SDdm4AN/Kq/oXLaE8x+dCU
         niBWw4OaZL6kQohnV60ZBFIXWM3q9alISvhaaMrXJiZQruJfzgf+g3j6FWDp9P0Y23AS
         mMLnonEjebm04odZkq3zgQPVY4zAf8P8Yqwm43JVIr693oW7K94P/XQSKk75ul4MwDnX
         /StyM63DmIzlWkeIYs3RS/5E4cp4hZOUmQkzN3/ZSwqJ4tSuIxe3NLPEtda0MTDop/WG
         hGHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258764; x=1797863564;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j5l7hsuBEO95vQCkenf8BmGXw/jniX2CJuYQffy4FKI=;
        b=sNDm2p+lDjPa1cIG9OXadbQ7k0Jf5gJ3hMvJVT9uhjpWarXP2HRPnUHQndqAftJMPt
         AZttjULjtnuaenqFWuacZG+oXmQiTNz3SCVhP/LcByfyGuO+9W/Tt2AvNjut01Y6B7pY
         vJvl3IbGW3ORk9O0du8/Gfq/zpmO2CPj8mCJsHaZldm8B4gt/0Vdw68Gp507453QyTkA
         hqIyt3NKy2SQUeeE7lEyWHzB7pIMs/EWuog8oSeHdT19h/4fAHpqbsi0dW7oHmEjHOpr
         k0P/m0yz4V676J625ETBpx+ePHD2xIGA3PXSS2S03l1UjlY9NoCsXyDSPzpoSaqgFGv1
         1/+A==
X-Forwarded-Encrypted: i=1; AL+hErFZwDiWmuoxn6bmqFijebJxN2Unbj6VYuwviafBFnrt+qqrqPM4vxf5Q7ugIpyxaxIysbvjEntAi72Fi0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAIlldElrpF8Pb8q3n7vPjSeqkhM0jM3gy5AWw0qIh2mWj46EI
	uP9swzrFKJmELB89PRnSyb2A3tAxY3StJ/NIwp9RYiCaZOm3L4X83WLaIWF/5WLQpqu/k02W+Cf
	YHebCDcD+1SPVQFA8HQuy1hetieDa2tHvvhte8+HugA==
X-Gm-Gg: AZFdTZdO9htr/QEQM8jQzdMkRConbN9nhq0WO22vXlKT5OaBtUuLtAhooj28PdvhD/n
	HViD2rChJRGX9EPpQXmVdAVwgCjef5iykUSJgJi9bRh5C70DeR9iJ5yo7Y3TC+2kFxmg/+tUqPA
	YCCCLvpBGPb7wMs5aRegzsE4E+QyxtIVigy92PLGjbvqkziBqw2uh73wnQzFNqz05GLmwfeUK4J
	H3imMTtaO/d2PCJoyl/elzIW2wSsYf6AGCd3ToyLCF2FlDUO3D5rvXQN/1iRAXMnIdAiNFVutfg
	7p6Uz3AluA/j9bxN9a4kvkZrMEpH3cKnTwjDLcdLw3vkZhxut7jPBuewZMnUK/GSk+9j4ryBhm9
	kkKOqX2WRC/AyvBgLrtVkMHZ8f+pazNf8/hajvJ3QHz858rwfapmpRbu0UdFR7F/xsU9OXG22yr
	93BKhqFuZIPKfsDnQ=
X-Received: by 2002:a05:6402:90a:b0:6c7:7391:74c3 with SMTP id
 4fb4d7f45d1cf-6c773917578mr60228a12.19.1797258764068; Mon, 14 Dec 2026
 06:32:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org> <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
In-Reply-To: <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:32:32 +0100
X-Gm-Features: Aa3M54rZc9EyFSY3nTDbwD355WLlIJHcJoDe9a2NJL-neuBmrWLhgNlL7WXv1nQ
Message-ID: <CAKfTPtCJmLBqS+BJ06i760GGSCXdQRb8oMUQ=RBEENZe-7qRhw@mail.gmail.com>
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
To: Tim Chen <tim.c.chen@linux.intel.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 22:30, Tim Chen <tim.c.chen@linux.intel.com> wrote:
>
> On Fri, 2026-12-11 at 15:11 +0100, Vincent Guittot wrote:
> > When prev CPU entered idle while a task was sleeping, we assume that the
> > latter received enough running time and the lag can be cleared similarly to
> > what happens for a negative lag.
> > Track CPU's idle phase and save it when a task goes to sleep. Then check if
> > the local CPU entered idle while the task was sleeping when enqueuing the
> > waking task.
> > This only applies if the task didn't migrate at wakeup.
> >
> > Suggested-by: Peter Zijlstra (Intel) <peterz@infradead.org>
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > ---
> >  include/linux/sched.h |  1 +
> >  kernel/sched/fair.c   | 34 +++++++++++++++++++++++++++++++---
> >  kernel/sched/sched.h  |  1 +
> >  3 files changed, 33 insertions(+), 3 deletions(-)
> >
> > diff --git a/include/linux/sched.h b/include/linux/sched.h
> > index 4b592b2ad58e..db6ba89e4de8 100644
> > --- a/include/linux/sched.h
> > +++ b/include/linux/sched.h
> > @@ -593,6 +593,7 @@ struct sched_entity {
> >       u64                             vruntime;
> >       /* Approximated virtual lag: */
> >       s64                             vlag;
> > +     u32                             vlag_seq;
> >       /* 'Protected' deadline, to give out minimum quantums: */
> >       u64                             vprot;
> >       u64                             slice;
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 77f0e1ba141b..6a7c7f1ce772 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -909,10 +909,32 @@ bool update_entity_lag(struct cfs_rq *cfs_rq, struct sched_entity *se)
> >                       vlag = min(vlag, 0);
> >       }
> >       se->vlag = vlag;
> > +     se->vlag_seq = cfs_rq->idle_seq;
> >
> >       return avruntime - vlag != se->vruntime;
> >  }
> >
> > +static __always_inline
> > +void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
> > +{
> > +     struct sched_entity *se = &p->se;
> > +
> > +     WARN_ON_ONCE(se->on_rq);
> > +
> > +     if (unlikely(se->vlag == 0))
> > +             return;
> > +
> > +     /* Lag of migrating task is handled during migration */
> > +     if (flags & ENQUEUE_MIGRATED)
> > +             return;
> > +
> > +     /* CPU has been idle in between so the lag has been removed */
> > +     if (se->vlag_seq != cfs_rq->idle_seq) {
> > +             se->vlag = 0;
> > +             return;
> > +     }
> > +}
> > +
> >  /*
> >   * Entity is eligible once it received less service than it ought to have,
> >   * eg. lag >= 0.
> > @@ -8228,7 +8250,7 @@ static void
> >  enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >  {
> >       int rq_h_nr_queued = rq->cfs.h_nr_queued;
> > -     int task_new = !(flags & ENQUEUE_WAKEUP);
> > +     int task_wake = flags & ENQUEUE_WAKEUP;
> >       struct sched_entity *se = &p->se;
> >       struct cfs_rq *cfs_rq = &rq->cfs;
> >       unsigned long weight;
> > @@ -8258,7 +8280,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >       }
> >
> >       /* Wakeup of delayed tasks must be handled above. */
> > -     WARN_ON_ONCE(!task_new && se->sched_delayed);
> > +     WARN_ON_ONCE(task_wake && se->sched_delayed);
> >
> >       /*
> >        * If in_iowait is set, the code below may not trigger any cpufreq
> > @@ -8268,6 +8290,9 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >       if (p->in_iowait)
> >               cpufreq_update_util(rq, SCHED_CPUFREQ_IOWAIT);
> >
> > +     if (task_wake)
> > +             clear_entity_local_lag(cfs_rq, p, flags);
> > +
> >       curr = (cfs_rq->curr == se);
> >       /*
> >        * This can actually happen with CFS_BANDWIDTH, a task can be throttled
> > @@ -8306,7 +8331,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >        * into account, but that is not straightforward to implement,
> >        * and the following generally works well enough in practice.
> >        */
> > -     if (!task_new)
> > +     if (task_wake)
> >               check_update_overutilized_status(rq);
> >
> >       assert_list_leaf_cfs_rq(rq);
> > @@ -8412,6 +8437,9 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
> >
> >       sub_nr_running(rq, 1);
> >
> > +     if (!rq->nr_running)
> > +             WRITE_ONCE(cfs_rq->idle_seq, cfs_rq->idle_seq + 1);
>
> Hi Vincent,
>
> Two questions on when idle_seq is incremented.
>
> 1. The increment is only in the fair dequeue path. If the last fair
>    task sleeps while an RT or DL task is still on the rq, nr_running
>    is not zero here. When the RT or DL task leaves later, the CPU goes
>    idle but idle_seq does not change. A fair task that slept before
>    that keeps its lag. Is that intended? Doing the increment where the
>    CPU enters idle would cover all classes.

I moved back and forth on the condition between rq->nr_running and
cfs_rq->h_nr_queued

With cfs_rq->h_nr_queued, we inc idle_seq when a DL/RT task is still
running and the fair task migrates

>
> 2. v3 skipped the increment for DEQUEUE_SAVE. v4 does not. A
>    sched_setattr() or a nice change on the only task of the rq does a
>    dequeue and enqueue pair, so idle_seq changes though the CPU was
>    never idle. All sleeping tasks whose prev CPU is this one then lose
>    their lag at the next wakeup.

There was the case of switching to another class. Maybe I should put
the inc in idle class when we enters idle. Although with forced idle,
we can still inc cfs_rq->idle_seq whereas some task are pending


>
> Tim
>
>
> > +
> >       /* balance early to pull high priority tasks */
> >       if (unlikely(!was_sched_idle && sched_idle_rq(rq)))
> >               rq->next_balance = jiffies;
> > diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> > index c6337416d03d..7a44f208be4d 100644
> > --- a/kernel/sched/sched.h
> > +++ b/kernel/sched/sched.h
> > @@ -696,6 +696,7 @@ struct cfs_rq {
> >       u64                     sum_weight;
> >       u64                     zero_vruntime;
> >       unsigned int            sum_shift;
> > +     u32                     idle_seq;
> >
> >  #ifdef CONFIG_SCHED_CORE
> >       unsigned int            forceidle_seq;
