Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796109383;
	b=shlrN+Wf3GnKuM/6pIcayptDJM3PH+FD+HQ7JKfvHVc+C9CuMvKGSNUjjvR7wlIcJrKZ
	 5S2o1sMb0yb+fmFlsJM1ivpKtkWOwbwiK4xn2akbzE+yLjScgjr3mqXrP0oaHqEI7Hr1A
	 5K0ZTL3H1i//mcA9hLCSt1SALiO3sx7kOBhfVBmtwj3NDRx690GpgSIAoN326WhN9gejU
	 ava+fl+APiLHNasVOXx58ATchfT/ubu0oayUWCTFCCgTuwquVTcJA1/infoEd9aiP4HDP
	 h8wmvClEeBrSsqGhYVq+bBs91v1sQgR+8+rff2Ky6EvptDnkWXPiCYaS7Tn9fDH068g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=G5YWGIXK/wz8gxVnUjJpzmFCCgNkcidO0ofA4FElqUk=;
	b=turXukjopzfAi6xSCdDBDTVlmklMuedjrK1GIXmhfW8iODQkJ6qfjrEfljHE3POotp89
	 yQ/UUEwlXXiWxZG/OnwlZsyZw5q+0+cffDTh5wJ+iB5thUATAhlbJrmd3vNqRqkhb5/NP
	 LDFuMkqRTqQzyExG87CJ4Ym93FpGItKu3pBQXJbs3hJt2veVzTttr4vs0lLiXYwZ/HzEw
	 JEI+Owy6vPeWyT16fiHJXFg5d+oYYcNeUDdvawxLjGauOKtj8aMtOQRlCM+bf45/yM05s
	 OcgdBRMR6mGph0Nom1YDjqZiJ+0aA2AhkYawG6PZPG5wGD8j/8NwQK0EZo8wfYyjPBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t0zWcgpv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5D7606A339
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C5D7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t0zWcgpv
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so7195334a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:16:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796109377; cv=none;
        d=google.com; s=arc-20260327;
        b=pPXRykpN5uo6VOBAUYU08C3aRt3yuSII04G0hZJmrUNxU4dAQK9oLeIgs9HLcO+/GI
         zcg7AzfIxiBcXPY2RbC5x01KLC4S6LxUstWH4Y29kZofg5Bk15WZ3OvObknkf3epEvVm
         DZgRVpRSumZf/YhfvlaisK7h+LiYNwrIpTu7XU6WsXiZ0OHK0MxjXPu3DBzfNDM5E2Qq
         i+JHMKXvMimwZY3sJ/nL6NHT8Y8G6/63hWYQSVvg1oPuUkRGDuebJ4KZSjwvbv4LhfCl
         Eqo72wwPrz/TiPr8s9i+8SVfM+xgME+7xGz3fb89FwMzE5MHm86miseo5QUdVG7IaLAV
         nukQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=G5YWGIXK/wz8gxVnUjJpzmFCCgNkcidO0ofA4FElqUk=;
        fh=AWaDv35SMV9fmhe5logCUvB03J8C1geGGPkkH88fqsw=;
        b=BPC8dvqgMotmNnzk/uk2ZSFYaDv3+wmb0B6u3ESXHTUkfR6jmHxYHgWp/a2e99biNr
         m67QlMMoihURKBpSPO/tQJXvxPm67bQ42609sPaLNx3aB+ST2/GZ3nnLQRkWVmHhOQHU
         Q7ipjBOpwZvlxdGQ8KQB4IOvC0kZHbQfkXTBF53ESP9oOzkf6/Wit1blpW9zVj1CONXI
         +IR95MfJGldErBJm7nKlxGDxHjtlqW6RtA53eYomVk4p8kQ/eytDk9HwVGBxXIYJ0WuJ
         x8WL8PgMPDd/K4etiKHs6KUardJsK9cRVcZLrnvlfQ+q1RO8bPZ1ZslKEIlJa4hHL/S4
         hemQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796109377; x=1796714177; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5YWGIXK/wz8gxVnUjJpzmFCCgNkcidO0ofA4FElqUk=;
        b=t0zWcgpvKVDuSCrucCuQVgDBeaxkJOI4EVGwfVxs3qaW+/KNmUxseoi6m9kpkNP/AP
         y2VXDQ9w/smTiHqgmIL/0cUPtOKDzcP1/g+y6yIsS3H00MIfAmqCtYZwsH1sfOFZw1cn
         UBFIWNHosXWGXJwjPUN6kZ6X0X8zK3jVwTYFl3E+Gf9ujAwGa23VcCkneEzP5LYvL9I2
         cILv/xs0aOkO/yOvfiHneJwKkhIptC0IBLtkCWSE3czWiB/QqTA8dL3G9PmxJewucR8N
         1wdaOPYmCQjDC0rHk3LLKzyN/qKYDqmUZoJSCaPa8nYw8NCUuj4kZ8TDRUAfQSHpuTs5
         2/wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109377; x=1796714177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G5YWGIXK/wz8gxVnUjJpzmFCCgNkcidO0ofA4FElqUk=;
        b=Tfw8A3WQF4wgkSPoGvuW7pOn/aI7s0Bzv2P5BuJN+cm1bhTPQ0BAc9M5ImcIZnnaza
         j2UaXsWR4oE1rmx/NG7XJgmQDJ63bXkXB6arEJxcsKaiFALP6RSRbu4ghbjQn5B0IoQB
         l4oglAyjlrKc8RlDkZ11BLPqYDcgcCfQ7cpR2wA51/YwLmgUUg0uXvYtWB4MPILGU4Q6
         VrqC2RsrxFqqK799lMkFp3UBJI+DCs0bZyQjavzsg+O9OYLVEdyv7zCDRZQ+oIxMct1T
         HeTH2xCITCD2mq93HBXDpd89Ff/IMTZP34pw2BxfFT9i37l218KgANzN7raGWIZ0TSCw
         rrIw==
X-Forwarded-Encrypted: i=1; AL+hErFvIzRn1wwTGlISqke9q5JiPR2LWuLUqv15MG/AKCdTwzua1Wk5IeH8u08tCnvvG2QLOjd3+iYjWYOrXck=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Tmyn7QPLX2N3bGgh+PjyLAo7vijVwQoASnwV5huoaouBs0KUZ
	0QfwnlJrfSMXN3xDJKyspdBU1ahdJ+E0UfYojNSkwq5sU65syZDhjEIArWHpePh7s/xHObn+08r
	pq/4yHfhBoRVjxNNFRilhuE85gzWJT/zJWzVcJaqCjQ==
X-Gm-Gg: AZFdTZf50oyzY2BQbXBG1EoY3zjl6hPVFr+bfrDEIc/M8Vo/2gAeXESRQgj1BIXU6bc
	6HyqO6VnfyhlQmpQ426hLr+iFGZB6dW4hnB+fMEFOQL/J2GDBeKq9gs087isXT/JNrc7nr0vPut
	ahL0S81o6Ipk+Iqp3pd1qOdE1lBW4IaEOOs3efwrJe+vLwtQkmuJl5xS+3NwrqOC6JeU9W/EqOB
	L+1GaHWKWPrS+hGA4zVRtrW9RCww+ZvD6Xh9BuZ5+m2+zaqCSLcUoXdDcjxxAv1yUxe0EB3J9aH
	o2o0aP+YThtF83EPqhoLa0uPj+sRU0Cowqp7gR2lVRUfLOLAJFIxgR+CCNqqq9aW7I+cn/KIDKU
	aLtVCiJ2RtwWVPM5KzBORbn36SiKD+u1+HRvfG10tcj+lSuPIUmzlfGTEf/HKTe+SkUq7DzqVVR
	EPZtAnabFeryePvg==
X-Received: by 2002:a05:6402:1d4f:b0:6b7:dda4:f72c with SMTP id
 4fb4d7f45d1cf-6ba729046bamr20595028a12.44.1796109376608; Mon, 30 Nov 2026
 23:16:16 -0800 (PST)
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
In-Reply-To: <a34edd1e-d6e2-4f10-85ad-a566c0b21e3d@amd.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 1 Dec 2026 08:16:05 +0100
X-Gm-Features: Aa3M54oDKQIAohiDk9one4dhmAjiirNIG2ZERR63ok0a-Cw-ob4CSH8x2q88BGo
Message-ID: <CAKfTPtBE3uiLoAzES4gzZgDJCo=FBZo9redznNhdzJ7M9U7YUQ@mail.gmail.com>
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

On Tue, 1 Dec 2026 at 04:49, K Prateek Nayak <kprateek.nayak@amd.com> wrote:
>
> Hello Zhongqiu,
>
> On 11/30/2026 7:14 PM, Zhongqiu Han wrote:
> > Hi Christian,
> >
> > Thanks for the patch.
> >
> > On 11/30/2026 4:10 AM, Christian Loehle wrote:
> >> Schedutil was restricted to SMP when the scheduler did not provide
> >> utilization data on UP. Commit cac5cefbade9 ("sched/smp: Make SMP
> >> unconditional") enabled PELT accounting on UP, but schedutil's Kconfig
> >> restrictions remained.
> >
> > [Adding Rafael, Viresh and linux-pm]
> >
> > The Kconfig change looks fine, but one thing may be worth discussing:
> > on a single CPU rq->sd is NULL, so the blocked load update never runs
> > and rq->avg_rt/avg_dl don't decay until another RT/DL task runs.
> > Couldn't that leave the frequency stuck high? Should NULL-domain CPUs
> > decay these from the tick, like scx_tick() does?
>
> Yes, it does make sense to update the averages if we get a tick on a
> NULL domain CPU - isolated ones should not get a tick and the remote
> handlers should do the right thing for the regular nohz ones.
>
> Something like below perhaps:

Instead of spreading this here and there, we should better reuse what
is already available, i.e.: update blocked load during the periodic
tick and when entering idle.
we have sched_balance_trigger and sched_balance_newidle which return
early in UP case, we need to make sure that they will update blocked
load in case of UP

>
>   (Only build tested)
>
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 2d9d3d686261..16fffd6381e5 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -10386,6 +10386,15 @@ static void put_prev_task_fair(struct rq *rq, struct task_struct *prev, struct t
>         struct cfs_rq *cfs_rq = &rq->cfs;
>         struct sched_entity *nse = NULL;
>
> +       /*
> +        * Task from a different class will run next - if it is a higher
> +        * priority class, we'll need to decau its averages next or if
> +        * it is a lower priority class, blocked averages for fair needs
> +        * decaying. Notify there may be some blocked load to decay.
> +        */
> +       if (next && next->sched_class != &fair_sched_class)
> +               rq->has_blocked_load = 1;
> +
>  #ifdef CONFIG_FAIR_GROUP_SCHED
>         if (next && next->sched_class == &fair_sched_class)
>                 nse = &next->se;
> @@ -11548,18 +11557,18 @@ static inline void update_blocked_load_tick(struct rq *rq)
>         WRITE_ONCE(rq->last_blocked_load_update_tick, jiffies);
>  }
>
> -static inline void update_has_blocked_load_status(struct rq *rq, bool has_blocked_load)
> -{
> -       if (!has_blocked_load)
> -               rq->has_blocked_load = 0;
> -}
>  #else /* !CONFIG_NO_HZ_COMMON: */
>  static inline bool cfs_rq_has_blocked_load(struct cfs_rq *cfs_rq) { return false; }
>  static inline bool others_have_blocked(struct rq *rq) { return false; }
>  static inline void update_blocked_load_tick(struct rq *rq) {}
> -static inline void update_has_blocked_load_status(struct rq *rq, bool has_blocked_load) {}
>  #endif /* !CONFIG_NO_HZ_COMMON */
>
> +static inline void update_has_blocked_load_status(struct rq *rq, bool has_blocked_load)
> +{
> +       if (!has_blocked_load)
> +               rq->has_blocked_load = 0;
> +}
> +
>  static bool __update_blocked_others(struct rq *rq, bool *done)
>  {
>         bool updated;
> @@ -15073,8 +15082,11 @@ void sched_balance_trigger(struct rq *rq)
>          * Don't need to rebalance while attached to NULL domain or
>          * runqueue CPU is not active
>          */
> -       if (unlikely(on_null_domain(rq) || !cpu_active(cpu_of(rq))))
> +       if (unlikely(on_null_domain(rq) || !cpu_active(cpu_of(rq)))) {
> +               if (rq->has_blocked_load)
> +                       sched_balance_update_blocked_averages(cpu_of(rq));
>                 return;
> +       }
>
>         if (time_after_eq(jiffies, rq->next_balance))
>                 raise_softirq(SCHED_SOFTIRQ);
> diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> index 32f76551a0c5..dc2ead0b06cc 100644
> --- a/kernel/sched/sched.h
> +++ b/kernel/sched/sched.h
> @@ -1235,7 +1235,6 @@ struct rq {
>  #ifdef CONFIG_NO_HZ_COMMON
>         unsigned int            nohz_tick_stopped;
>         atomic_t                nohz_flags;
> -       unsigned int            has_blocked_load;
>         unsigned long           last_blocked_load_update_tick;
>         call_single_data_t      nohz_csd;
>  #endif /* CONFIG_NO_HZ_COMMON */
> @@ -1337,6 +1336,7 @@ struct rq {
>
>         struct list_head cfs_tasks;
>
> +       unsigned int            has_blocked_load;
>         struct sched_avg        avg_rt;
>         struct sched_avg        avg_dl;
>  #ifdef CONFIG_HAVE_SCHED_AVG_IRQ
> ---
>
> I think the setting rq->has_blocked_load in put_prev_task_fair() is safe
> for SMP too since this is only checked from nohz handler for the
> nohz_idle_cpus - nohz CPU would have populate this anyway when going
> idle from nohz_balance_enter_idle().
>
> If the load was decayed fully and a short running task (short enough to
> not accumulate any PELT segments) runs, the rq->has_blocked_load
> indicator would be set spuriously and get corrected soon at next nohz
> balance trigger. On null domain CPUs, only the tick care about it.
>
> Thoughts?
>
> --
> Thanks and Regards,
> Prateek
>
