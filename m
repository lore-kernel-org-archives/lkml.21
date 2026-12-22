Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797960697;
	b=t73Ypyp6wLXYDnQxSsD/zoS2rpg7D/ycXV/n8RfAu8HjjgGc3po/9mVzltlIfIXTtvJA
	 fmLtV0steIY7dvHRAYn9d3Ns3M4BD+93PrFP9rmj8EQkLcQ1CwWzY/6CEymBG/9IGzYpc
	 FCW1gZt62vNIC2Fdn3fLZXss5jnXLoftO0Ae/lAasxmw7l4VQiMH6GZhBCovuUzKqOdUp
	 TvVidkjsAMhcAow4o4tdnkbiQWjBBYGqIxS8KHBboF/EBX3JHr1Rklk/Z7dGaGDBo2To3
	 isUS4dfH7wH4lq7cfaJjpJIJCC+OqOdTVbCIFJKgTxlqSvb/dnQJrbvogPjlFOPIXXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QbhPG9EILSkqisB8cnBKBbaFs/QKqw0n2oRMiHZLvl8=;
	b=S6t27RaVoUqwBeF3K5q7Zuf+haM8oGlibeCcCHU3+a3FptggtjdYRKGYr2K6A3ebil5D
	 JSuwSzxt7lWZ4fi46jT9s94D5n7FJD88O4aujFMgb60+3MAB6iIgwsc8eV0uP6bXOPYJo
	 j5/POYW/p4wZY+Uqb6aV0GQ5+A/PJQGEwJNV9Xpnfag4cLQy3UtWIXCM9xMTGfCOaMc3o
	 AthpKvZnPg+v5myCKgQFNQZeHDj/rCKrYZ/x9tEhfIknXz7tTRwMHIzQ62Al+rd/fFxaB
	 rf85cYyJzVd5WgUX1xajDdBIUMmmKn6gXBOCngxlToE78FmIU7ocAR5DiEUlwQqdLJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LcLagoEP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61673606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61673606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LcLagoEP
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so1176528a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:31:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797960696; cv=none;
        d=google.com; s=arc-20260327;
        b=owJdDhCNoaDQA+/znuOpV6CZmJ/OsEbu50SNmZ5M37QUVoSOb8IB9atFS13+OvB7DI
         GH0JrxNba8D1qFDjOTGz8Ae5ZfEOfxGoCV0HhGQ5pgtzqFlbzS7cGsOzAExU3E515l/h
         221UpzsKAtxhgEc8gtKTkbSNUbRzVT932VXJhJ/j93AmzTEw02tXl9f9+Hu0soxhwJOO
         VpLXI0eNFzb3iqufiUsU2P4roVhXDWwHIGcyKnDYbWb7bsknYlCkegf+5s+/ZNFAVbpO
         coIa2mXlG2h54MyvWkRTDvx7cYvV5qd5KxMEdITPFInmgewH1KFj8db2EGldXa7ALP0Z
         gPZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QbhPG9EILSkqisB8cnBKBbaFs/QKqw0n2oRMiHZLvl8=;
        fh=uFB/QB6YjlA2+xhty84n5G5uHUROrluN8uV8vY2P7ms=;
        b=OXfCwv/jsK9WmtcLIq5Ci4Exugq0bEJplqwGKftpnDAYuXiSMouMRnPsjROGURlcGL
         2KyYQxRef90ufJNmAZ9aXMYS0Ayfe6tiI4WsJDQdT28/cUX1qK7jp7Luy3WZD1TwldyK
         fWdSlS8N+USI0LT/RfJXepz4x8yk0ILXrEb2oCKEPzfUCGvFk9LE7A2q8s9lPUZupwHf
         +mUlDkcxxH845KAdY5/lxNPthWMWpW6icLmEOq5yN1+Z3Tk3iO5UOm7ZrVPLTJISiER+
         4FzWimgRkun1HV2N5Z2oZbpvP9YxyOBWGpr+gMxUR+FT2EXN7r44jptJ08q6EqYpoW2L
         NbSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797960696; x=1798565496; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QbhPG9EILSkqisB8cnBKBbaFs/QKqw0n2oRMiHZLvl8=;
        b=LcLagoEPfUMxE7iz+BXD8zZd0ZC2Yn6lmWG/dUbZStxqdXGbJZnwh5pUCANA+vLxmO
         SJ1oXwya3wFnNCfHvTCjCMkrADZ/1avb6buD1OBXwrUqieVIaLWQ5VcbW+kszPx6OZrx
         B8wPz9Nb92/4LvLaSbcTlwKl4JRNjNQIiOwReI7H3983mdkq2aw2yQ2UGkjTmw+9MC79
         oVayf6KnfX8QVaV9OLzBBKyUfi9OEeKhvhzt5YtUpWtREofsafMSkEBFXgpu02flO0U6
         PBR4dMi7iwwJsRAll79H1evjOXW4VmV7UjEdwWsj3tx0bvZyT2zlP1Vb7lqcIPqoVlU4
         XSyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960696; x=1798565496;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QbhPG9EILSkqisB8cnBKBbaFs/QKqw0n2oRMiHZLvl8=;
        b=g24By6SLen2CVY4oH2fm/af2aiCveQ7BLOsQh4IZZEL2NwjmnMVvTCeKChIlP0Ey08
         msxNHBr5A1HrFWuL03UQllfuJDtfaAbPusZE1t2qt3NoUoXFXdKvbB9ldOGH8gtKPVGs
         3ITgwglmJp1hCQyZU+1Vi6qQn+mU9Z+njSU+WVpmW3DfPMMq03/vlD7Jzc/W2jyybHhu
         Q2IkA5ncaKGaJibYqz86wgS6PB47pKMwAjaFC4nqCW0dQxyqP9K1ajPTAhTRpaeD+YXG
         xRX6lVB3ldwAZ/3sJVBurnb/M5zBbuWq9/soF4Ta8eKVXKNI4aAwBdaA6qYJYS/vhuWi
         sWeQ==
X-Forwarded-Encrypted: i=1; AL+hErG04FlmIdE4lQ6avkN/AwNmsQnBLssDsPNFEVko5OSCzUckubJ6t1FHCKqNFCPa6eNvFeYIT1H6gwh2324=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVyyQKecPU/6KOMbqzBFjnq67OMx9tXt7EElcsI54wYV4Vpxs0
	8gTFihFgh4y1buUdV1jW6QvjP1Y79p3+42J557BYhVXo1bbm+vtO7xohqN0aWm1mS8klP9rPHhP
	N3WiFoFOgkkIC5g4BU/NKzYm32/4TtML4itD87R4ijg==
X-Gm-Gg: AZFdTZcjViKIY5v+Y+XJ50Qsml5aRBr9OmrDQElGfGx81OCdCJLF7B659whCKun+d8d
	SMsfkS1JlMJp+c9or+wbxrX0SyaCshxOXCtWx70yQAVWo+GZnJethkh5nYHdXVIITyXeIdxYVMG
	xfxZ7oMnLdQwoBPEWTr+YD/Z2Zio8QTM3bjW4NqW+7o20WvY+Hkcah0qPPfGlFj/8cTXHUP2UQd
	KTsGZqUHCeV1u/0WEzmLRuv4L7csbiYk69Ja92ZyW60uJVSwM7nz4DDkwfIaonq1lzbXdhAK0So
	zh5IH/YMYLIMa6R1uQ3T9zj9uVmuU8fbZM7bNUtZ4rzGy88e/fcgYktHw8rrQE5FpkDc8nEjKOV
	1u1rMZY8x75Ey4NH67yiCq5+6i1tF8dY7xZEU0yxOvVwDHGSotlYvl0WzlD+GFS/5bi4NGKsRMg
	IEC9xINYEA03L/2+A=
X-Received: by 2002:a05:6402:5111:b0:6c4:998c:5281 with SMTP id
 4fb4d7f45d1cf-6d2fed38241mr1785321a12.7.1797960695645; Tue, 22 Dec 2026
 09:31:35 -0800 (PST)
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
 <23499135-871f-40bf-a23e-ba79c2bddfce@arm.com> <CAKfTPtCWRDC2wFAcSqn9Wdf=k3EZ+mFry66nGKfqJPQhqih+-Q@mail.gmail.com>
 <790450a4-5f3e-4fe3-8b42-0eaba0cdcf47@arm.com>
In-Reply-To: <790450a4-5f3e-4fe3-8b42-0eaba0cdcf47@arm.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 22 Dec 2026 18:31:23 +0100
X-Gm-Features: Aa3M54rwBgB00Ln44gsOqhJFQXiV3lK1UumJS86FQyaWwuv0kXKnJJMfja9oOmI
Message-ID: <CAKfTPtCkHa38A4dhMpHFnD-LUAzN3hFB2KmOxFGJNsGFmoW28Q@mail.gmail.com>
Subject: Re: [PATCH 00/20 v4] Improving latency of short slice tasks
To: Lukasz Luba <lukasz.luba@arm.com>
Cc: qyousef@layalina.io, christian.loehle@arm.com, sched-ext@lists.linux.dev, 
	changwoo@igalia.com, arighi@nvidia.com, tj@kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kprateek.nayak@amd.com, vschneid@redhat.com, mgorman@suse.de, 
	bsegall@google.com, rostedt@goodmis.org, dietmar.eggemann@arm.com, 
	juri.lelli@redhat.com, peterz@infradead.org, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev, mingo@redhat.com, 
	rafael@kernel.org, void@manifault.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 18:57, Lukasz Luba <lukasz.luba@arm.com> wrote:
>
>
>
> On 12/21/26 17:21, Vincent Guittot wrote:
> > Hi Lukasz,
> >
> > On Fri, 18 Dec 2026 at 19:14, Lukasz Luba <lukasz.luba@arm.com> wrote:
> >>
> >> Hi Vincent,
> >>
>
>
> [snip]
>
> >>
> >>     * Mainline EEVDF already gave a large reduction in wakeup latency.
> >>       For the 4 threads, p95 fell from 2585 us at the default to
> >>       748 us at 500 us (-71%) and 380 us at 100 us (-85%).
> >
> > Yeah, setting the slice already helps improving latency
> >
> >>
> >>     * With the series, p95 for those threads fell a further 31% at
> >>       500 us (517 us) and 23% at 100 us (292 us) compared with
> >>       mainline at the same slice.
> >
> > Good to see further improvements with this patchset which should cover
> > more use cases
>
> Exactly what I was looking for.
>
> >
> >>
> >>     * The series had little effect on mean board power above idle
> >>       at matched slices. The difference from mainline was +0.2 mW
> >>       at 500 us and +1.7 mW at 100 us. On both kernels, shorter
> >
> > Thanks for testing the power
> >
> >
>
> No worries, I will get more of those soon-ish. You know the limitation:
> those power numbers are from 57 tasks of rt-app, which is quite
> artificial heavy floating point math computation, mainly in processor's
> registers w/o big impact on data caches and bigger context.
> My goal is also to check the migration cost in a more 'data' heavy
> workloads, since this side-effect +78% migrations worries me a bit.
>
> [snip]
>
>
> >>
> >> Looking at all 57 threads, the difference in migration counts between
> >> kernels was already visible at the default slice. These are mean
> >> sched_migrate_task counts per run and the A55 share of task runtime.
> >>
> >>                     Migrations/run          A55 runtime (%)
> >>     Slice (us)    mainline    series      mainline    series
> >>     ----------    --------   -------      --------    ------
> >>           2800      6721.1   11642.5          71.5      78.0
> >>            500      6817.5   11974.9          71.8      77.8
> >>            100      6686.9   11892.5          72.2      78.4
> >
> > The increase in migration can be explained (at least partly) by the
> > handling of several short tasks waking up on the same idle CPU. With
> > the patchset, a short slice task that doesn't run at wakeup because
> > another one wakes up on the same CPU will be migrated to a better CPU.
> >
>
> You are right, I went through that path suspecting those idle cpus and
> here are some test results.
>
> ------------------------------------
> Results are at 500 us slice
>
>
> Each row has all patches up to + including the one printed.
> (e.g. comparing 17/20 with 18/20 isolates the FEEC change.)
>
>    4 tasks   SensorService, CameraData, ispout_2 and DisplaySync.
>              Only these four requested a shorter slice.
>    All 57    All rt-app tasks, including the four above.
>    A55       Share of rt-app CPU time spent on the four A55 CPUs.
>    Power     avg board input power above idle, in mW.
>
>                      Wakeup p95 (us)
>    Through          4 tasks    All 57    Migr/run     A55     Power
>    -------          -------    ------    --------    -----    -----
>     06/20             800.0    1728.8      6871.8    72.4%    515.9
>     07/20             819.6    1723.6      6786.9    73.1%    507.0
>
>     17/20             814.5    1751.9      6666.6    72.9%    510.5
>     18/20             526.5    1624.8     11836.4    78.1%    513.6

The rework helps to improve wakeup p95

>
>     19/20             579.8    1624.4     11748.4    77.8%    520.9
>     20/20             487.7    1575.1     11835.2    78.1%    512.3

and taking into account slice further improve the p95

>
>
>
> I counted sched_migrate_task events for all 57 tasks. At 500 us,
> the number of wakeups was similar (37,025 vs 37,006 per run).
>
>    Migrations per run                17/20      18/20     Change
>    ------------------------------  -------    -------    -------
>    Between A55 CPUs                  457.5     3498.5    +3041.0
>    A55 to A76 or vice versa         6059.2     7344.6    +1285.4
>    Within an A76 pair                 33.5      827.0     +793.5
>    Between A76 pairs                 116.4      166.3      +49.9
>    Total                            6666.6    11836.4    +5169.8
>
>
> It loosk like we are mainly migrating inside the clusters,
> not that much cross cluster migrations.
> (we have 3 clusters: 4xA55, 2xA76, 2xA76).
>
> Here are compared 17/20 with 18/20 at each slice. The 2800 us row
> uses the default slice for all tasks.
>
>                 4 tasks p95 (us)     Migrations/run     Power (mW)
>    Slice (us)    17/20    18/20      17/20     18/20   17/20   18/20
>    ----------   ------   ------    -------   -------   -----   -----
>          2800   2873.2   2731.0     6805.7   11752.2   491.7   512.2
>           500    814.5    526.5     6666.6   11836.4   510.5   513.6
>           100    371.0    304.4     6856.9   11851.7   511.2   528.2
>
> The migration increase was present even at the default slice. At
> 500 us the power difference was small (+3.1 mW).
> The differences were larger:
> - at 100 us (+17.0 mW)
> - at the default slice (2800us) (+20.5 mW).
>
>
> So as you can see the power extra cost is very small, for these
> rt-app tasks. Although, in some other scenarios we might see a bit worse
> power. This would be an interesting trade-off because having
> e.g. ~800us wakeup at p95 vs. w/ v4 ~490us at p95 looks very
> attractive (w/ only < 1% power cost).
>
> Let me know if you have any particular experiment in mind.
> I will try to arrange it...

Thanks a lot for all those tests.
I'm preparing a new version that will fix a few more issues compared to v4
