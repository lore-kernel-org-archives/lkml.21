Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796110619;
	b=DJCyFGfzx7H5XzTlMrgCEKhuy2DURgTDZ3SGndWRC+RxdwG79I62RNxhYxcj1gjs4Yic
	 4C2SQz9jTAaD+YZALuHw2OtxX5mhGJdl9t5v2oYdLz9xYL4b2LEYeCnSJJsGGmQ8knK6y
	 cVK5VQlFpQCL6LeUGExNqzG0DeXeNUi8w9AziXWweNwvzlhW+nSkMuLQKb4atJiKhVjTB
	 5cMhQyi5DMGpLEEcjgvLzxQF/loaXlmmT74Qbwrl/STzZk2k5acr5KtfyRyJfovFnzCOB
	 SbYtusdInYxfYM7IpsWnM70aLqQiejGZCRuhrvgSXpKufoge4eKAM1j8c8U8clCwYnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jmnSKmt8DrEgMJ7drTOPqfM9lFHPlB+bL/lEA7A+8Qk=;
	b=h9OuWnqrjBE6nZBdVJTafeXyoY8vsIDkt+UOakiA7oBizzgQQsDtjQhQt34wQrX9MRy2
	 WpjTL1c8WUWelXpY86p6e/b/tz0AlH6mZEcyRujQs4eZcaQf4wy71a+vWfSHxNr5AfbqE
	 A1QmVZ63HSMs3WBfyBKrLn8j5VTmAPW+2EnpLnJ9hjGdRWWoHbXBvM1AlUEByaP4Jly7Z
	 RusA9I8/BOtsvIpC7vqDu6rYUrxTF9RQ5DUkKReO68BzOyZqQe6inYJB/UcJ4qadCHQ34
	 BaECpFyKJCW2YIM7ifzVNT9cIfNSsko3DPEHDOUy742teqcby04Bk1fAAtjg9POSJMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="wehQ+Ho/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93C4606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C93C4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wehQ+Ho/
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so14523695a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:36:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796110617; cv=none;
        d=google.com; s=arc-20260327;
        b=QOsWymqSjKX3G6AxjS6ggKBDU3WC2I56sq8XajIn8RmfRAWiueIFI2CHZ5cSF4VSFP
         LJL0QPIfGk8+SSB5hd9nA+tPAI7ZQc/fEKh2gQ9n51jRjLFTrDVMpzIeHdFs18EzqQOf
         ZGZD2BoG812v1sirAp16auUl0Ave4t6Cdl+XrXG5iDDpaQdhZ3jvFJKVJXHP054yqiR6
         WB2OguWEqZfTRS/HN6UAuKAb3hSitv14Zh5jDBg4Dhqcx3n5tgA3CgQYXXrMXfQ82eWA
         /aEdshM4JC+VT4Qoejy3AJJE0NBXkx99F47e3KILLXrO91vNCoI1cma7JCDccnDojIkD
         A+JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jmnSKmt8DrEgMJ7drTOPqfM9lFHPlB+bL/lEA7A+8Qk=;
        fh=kEqphNmnxXd78DwztuSgVDyHL7JYEfa7UHzI5fcgv5U=;
        b=VCVwC04igU2WwBgW9VVgjdOQ7V5ovdh+Sd4ic/Qtw8rqA3YthugRI1MUYEXxy5JHor
         85pziOvYGIpf6O2s66hzuvrKZxXOmPeG2vtsvhDx55H+DUYmh6GW4EVuM3DRD3FtzB+V
         JmEd/30gsqvLXIoO9rNL6VmEy68M9jZytWE8xuqfKRieXDqONT5ja8yGaJ4wy2u2g6YQ
         uorKIv+Aqb5o3YhW/Pz58ucnX55NRxxnhS1YT2e9xaoUQUCBKLBzFqbQG+ahfZt5h+cx
         il3BVsIE+VjVABIqZ0dPTb8hXg+A9YPVhRP/Q19+YtFqwf2KSszUOwJ1H5m3uFFH4eQn
         f+Xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796110617; x=1796715417; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jmnSKmt8DrEgMJ7drTOPqfM9lFHPlB+bL/lEA7A+8Qk=;
        b=wehQ+Ho/oHzqTXSXsm/2sKp/zeR5rfFPciKZvxFVlt2rUhcD2yr1ikfxWS1d9G87zH
         v89cAHQW4uG8rBhVDFq7fQihqa7oAWz5u5GK1gjotHGVGDh2nhMxQLbfjHs3faPVrNUA
         2q+tCpZfdC0TBBtR9I5wncfAJF9MsCW5mBztVC11tkInBgyHJm2bWt+KecfhlVODMFgW
         6MGEn1jAHMH8eE3x673ol10jN5ueylhxrCDMmcMZdzGphQsU+N3+qfhJNXqxxx/zabgG
         sMhQhZ7CTVp7UVo4wkQbVtMaM1/L0+Hpy5MT073gaZI7pKC3Vt5ovlwkmA3SLoqsY5Wc
         Y3VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110617; x=1796715417;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jmnSKmt8DrEgMJ7drTOPqfM9lFHPlB+bL/lEA7A+8Qk=;
        b=Wsk7sDh7OgbvOMikiEuK/0HC8hqqSdqFzUnVcNLE9I/03ZS13K0TmXUnSZez4dKvHz
         ufDlWFGShkmtH7lKh1poimvt4eLJiJDVKk/vRwxbzSFPbVsVaQ/LrGx2lNxP+LZz827M
         wiz2xYcFMNOTcjB67eH7cnnklIIJJijADpZPwMWhOp0f9iV776NKGPcvugEPBPHqNUJl
         nA9pALluB7hUmTF+EfuEDW6VEC7l8RCMKb6SrrwrqiZDlLyrSEkNX7FJNOUJoxjoPfWv
         wOLcUVzJzeN4onxsn5RN57HSPQiCsGbr2zsv1hAx56NkfRJR8rwSzspJy0MOAAAjXP20
         BbaQ==
X-Forwarded-Encrypted: i=1; AL+hErGQ03kcRViDGbupmrogbzzDYGbGNI1LPYXPwX9llUAafoskjI67NoK+g2DOgGduhMb2YpJNrU+4kajIkzI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Sbmx1tuS/RBkIbfuDRgPfLl+oOIwM+Ct/PDUJ/XKczea8nRaz
	MAdJhE6KiV0RDuyDBFvkv5D4SppAEzrckq5e5dGL4228cudYfB1sQFuIBIuYDhQfPXYxN+iGLgQ
	TsoISrrLdEnZZjm06RC9f0BsmMRA98EBDwGHWHZB2VA==
X-Gm-Gg: AZFdTZcjXh2OBfQX6vM3+dmcZJpLnGNLisIyL3CsBQWRa8J6uE1EJrmhSekj/XJVw5l
	HiS9dmF9MIT64FKA1cnmUl8thVp2oHDA0+mzEyQnKDnNPFYzCxNH6J3mpV3FxXOPLndV167dzWP
	5Aueni52eTd7+A1w/leCv1EEB1++nd97z8NqGy+nxiH47pqMr2WXIbtWLAzLk6E4984CghBaEZg
	PaXmrGt8cPXB5dFP3mY9CKTXiMd/Pb62wIw+fNtCK7Ysb9OA6XGXPV2MWJ4CeTdd+RbIdui/ZE3
	vonDdflMOhQjlLDqTP36fGgjMfHguqXlbIp/KeI/POn7GeuQ76ncbFq3OIFmbkBRQSms2nPepMP
	rrWhoAlhj29EHKgD4reoCSQcUEGxnTFPNGr7kDOyEbmKwukvDsHRBMyBDnd/Aek6Nr84w
X-Received: by 2002:a05:6402:2807:b0:6bb:791:1784 with SMTP id
 4fb4d7f45d1cf-6bb07912394mr17141691a12.4.1796110616905; Mon, 30 Nov 2026
 23:36:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129201053.80590-1-christian.loehle@arm.com>
 <80895dfb-a8d0-4ac5-af0d-8641ff8d3a93@oss.qualcomm.com> <a34edd1e-d6e2-4f10-85ad-a566c0b21e3d@amd.com>
 <CAKfTPtBE3uiLoAzES4gzZgDJCo=FBZo9redznNhdzJ7M9U7YUQ@mail.gmail.com>
In-Reply-To: <CAKfTPtBE3uiLoAzES4gzZgDJCo=FBZo9redznNhdzJ7M9U7YUQ@mail.gmail.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 1 Dec 2026 08:36:44 +0100
X-Gm-Features: Aa3M54orSVmSfDz8N3Jb4922qi6omwaTEK18sd4IVclJsrCoIWnvhFQ72_2Inhc
Message-ID: <CAKfTPtC+QULO3yD3vvzvk57cyD-DVw=A+F3WdUt-FJaFgmrC9Q@mail.gmail.com>
Subject: Re: [PATCH] cpufreq: schedutil: Allow use on UP kernels
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
	Christian Loehle <christian.loehle@arm.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, mehmet.fide@gmail.com, linux-kernel@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	"open list:CPU FREQUENCY SCALING FRAMEWORK" <linux-pm@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 08:16, Vincent Guittot <vincent.guittot@linaro.org> wrote:
>
> On Tue, 1 Dec 2026 at 04:49, K Prateek Nayak <kprateek.nayak@amd.com> wrote:
> >
> > Hello Zhongqiu,
> >
> > On 11/30/2026 7:14 PM, Zhongqiu Han wrote:
> > > Hi Christian,
> > >
> > > Thanks for the patch.
> > >
> > > On 11/30/2026 4:10 AM, Christian Loehle wrote:
> > >> Schedutil was restricted to SMP when the scheduler did not provide
> > >> utilization data on UP. Commit cac5cefbade9 ("sched/smp: Make SMP
> > >> unconditional") enabled PELT accounting on UP, but schedutil's Kconfig
> > >> restrictions remained.
> > >
> > > [Adding Rafael, Viresh and linux-pm]
> > >
> > > The Kconfig change looks fine, but one thing may be worth discussing:
> > > on a single CPU rq->sd is NULL, so the blocked load update never runs
> > > and rq->avg_rt/avg_dl don't decay until another RT/DL task runs.
> > > Couldn't that leave the frequency stuck high? Should NULL-domain CPUs
> > > decay these from the tick, like scx_tick() does?
> >
> > Yes, it does make sense to update the averages if we get a tick on a
> > NULL domain CPU - isolated ones should not get a tick and the remote
> > handlers should do the right thing for the regular nohz ones.
> >
> > Something like below perhaps:
>
> Instead of spreading this here and there, we should better reuse what
> is already available, i.e.: update blocked load during the periodic
> tick and when entering idle.
> we have sched_balance_trigger and sched_balance_newidle which return
> early in UP case, we need to make sure that they will update blocked
> load in case of UP
>
> >
> >   (Only build tested)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 2d9d3d686261..16fffd6381e5 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -10386,6 +10386,15 @@ static void put_prev_task_fair(struct rq *rq, struct task_struct *prev, struct t
> >         struct cfs_rq *cfs_rq = &rq->cfs;
> >         struct sched_entity *nse = NULL;
> >
> > +       /*
> > +        * Task from a different class will run next - if it is a higher
> > +        * priority class, we'll need to decau its averages next or if
> > +        * it is a lower priority class, blocked averages for fair needs
> > +        * decaying. Notify there may be some blocked load to decay.
> > +        */
> > +       if (next && next->sched_class != &fair_sched_class)
> > +               rq->has_blocked_load = 1;

I was specifically mentioning this part
We update blocked load only when there is no toher task and not when
other class preempt us at the beg of sched_balance_newidle(). We
should call it when UP too

> > +
> >  #ifdef CONFIG_FAIR_GROUP_SCHED
> >         if (next && next->sched_class == &fair_sched_class)
> >                 nse = &next->se;
> > @@ -11548,18 +11557,18 @@ static inline void update_blocked_load_tick(struct rq *rq)
> >         WRITE_ONCE(rq->last_blocked_load_update_tick, jiffies);
> >  }
> >
> > -static inline void update_has_blocked_load_status(struct rq *rq, bool has_blocked_load)
> > -{
> > -       if (!has_blocked_load)
> > -               rq->has_blocked_load = 0;
> > -}
> >  #else /* !CONFIG_NO_HZ_COMMON: */
> >  static inline bool cfs_rq_has_blocked_load(struct cfs_rq *cfs_rq) { return false; }
> >  static inline bool others_have_blocked(struct rq *rq) { return false; }
> >  static inline void update_blocked_load_tick(struct rq *rq) {}
> > -static inline void update_has_blocked_load_status(struct rq *rq, bool has_blocked_load) {}
> >  #endif /* !CONFIG_NO_HZ_COMMON */
> >
> > +static inline void update_has_blocked_load_status(struct rq *rq, bool has_blocked_load)
> > +{
> > +       if (!has_blocked_load)
> > +               rq->has_blocked_load = 0;
> > +}
> > +
> >  static bool __update_blocked_others(struct rq *rq, bool *done)
> >  {
> >         bool updated;
> > @@ -15073,8 +15082,11 @@ void sched_balance_trigger(struct rq *rq)
> >          * Don't need to rebalance while attached to NULL domain or
> >          * runqueue CPU is not active
> >          */
> > -       if (unlikely(on_null_domain(rq) || !cpu_active(cpu_of(rq))))
> > +       if (unlikely(on_null_domain(rq) || !cpu_active(cpu_of(rq)))) {
> > +               if (rq->has_blocked_load)
> > +                       sched_balance_update_blocked_averages(cpu_of(rq));

Why not simply trigger the softirq ? We already have the periodic
update filtering in place

> >                 return;
> > +       }
> >
> >         if (time_after_eq(jiffies, rq->next_balance))
> >                 raise_softirq(SCHED_SOFTIRQ);
> > diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> > index 32f76551a0c5..dc2ead0b06cc 100644
> > --- a/kernel/sched/sched.h
> > +++ b/kernel/sched/sched.h
> > @@ -1235,7 +1235,6 @@ struct rq {
> >  #ifdef CONFIG_NO_HZ_COMMON
> >         unsigned int            nohz_tick_stopped;
> >         atomic_t                nohz_flags;
> > -       unsigned int            has_blocked_load;
> >         unsigned long           last_blocked_load_update_tick;
> >         call_single_data_t      nohz_csd;
> >  #endif /* CONFIG_NO_HZ_COMMON */
> > @@ -1337,6 +1336,7 @@ struct rq {
> >
> >         struct list_head cfs_tasks;
> >
> > +       unsigned int            has_blocked_load;
> >         struct sched_avg        avg_rt;
> >         struct sched_avg        avg_dl;
> >  #ifdef CONFIG_HAVE_SCHED_AVG_IRQ
> > ---
> >
> > I think the setting rq->has_blocked_load in put_prev_task_fair() is safe
> > for SMP too since this is only checked from nohz handler for the
> > nohz_idle_cpus - nohz CPU would have populate this anyway when going
> > idle from nohz_balance_enter_idle().
> >
> > If the load was decayed fully and a short running task (short enough to
> > not accumulate any PELT segments) runs, the rq->has_blocked_load
> > indicator would be set spuriously and get corrected soon at next nohz
> > balance trigger. On null domain CPUs, only the tick care about it.
> >
> > Thoughts?
> >
> > --
> > Thanks and Regards,
> > Prateek
> >
