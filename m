Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322065;
	b=0U0fUS5+FpIp+gzDlknsUWkOWJezDLUUl2iVGmfK0AUBYOZ0OygS5kJoFw+bn5+yDsh6
	 uecWDG/f95niCEdN4/eLh4D2GvN0ELYOdrQ0QOl7K/mYgEkk3fSdAGbKcrdfkMkQPEKnC
	 2ZzU4NwgqIFesQ95NK98Bh9J6K29crziANJV+oAZlQEAs4m0KfrsRF8Q24qBxQr7TjLVG
	 aFrsnuwtKs/Xn831M8J32Na8JNB04XSQu71XFro1wcXMmbq8wUJ52J6v5o4zCO4/mAUox
	 m51Mb+crU0yckfJ0B6wq+EiFBnBtzr4FwOFgl6efMvMGbsyUimoaZUnf+GJvsxwmS4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8HAd0THGs8emrWwJHi5ilsY0YiKJzTgE4aEBsa4G2uA=;
	b=10gHGM99PJwv9wAWlBZFeWZVJUSO3+Dil86A9R9fGqvDEioJ951gBzoYRQPOJa9UvHgK
	 54WGaEE93EjOVN7iL6eOjla1tjvmo+lMHviUbN02VN40LpmLcY/w+uwj8OwO81GdOqCyc
	 VNIo+OFJXVtzBRsOjH/zhS3aPUNOdWQsGox1pmvMcFpEP2ggSn+Ywt2DZMAORsmmTps2w
	 Id04LTxbpv8pWRmiTtX1FmHATXFairEd9qdjpLvgzKfsg47tS5dzrgUftaWaQOVldwn60
	 0Czu3xfeDCuw3d9xf9tOjHLXP8UavdK7Qz/0wa0gkJgB9x1R6tHUj1qQh5Q1ADuZFjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jO0hisFQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94097606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94097606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jO0hisFQ
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso778933a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:07:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322063; cv=none;
        d=google.com; s=arc-20260327;
        b=noFjU0aMlP2K6qUz+EjJjJwWrjMH2VLAvNdWMaZGkozoAjpMcbsj/A02pCBPbg3Lrf
         Vd4+RHXVXV/lUSKbGIDswl2y7aJiykIGnxQYb9Iu8w+qnIkrhQfKQSkIUGUTTMXi2CSN
         3nx6nK6g8M9GyC+EFK8U0c8qBKZM7YMLhhQAjbcA2IDVn/g5oUVYPVDwdhiTFEdQXbWf
         ePdJ4JPXe7xPXpbwTg3L3OHFYBE1dEUsIXqEUNn7h0DzlYBTasLAslDD/z8Sog/89cFx
         Z1VfRwNuxOl5pkdb0c3PnRvWgZC69RnCFJozOc6rnBsmyWWw7RBsijVcG9tLhaslPFIi
         gKuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8HAd0THGs8emrWwJHi5ilsY0YiKJzTgE4aEBsa4G2uA=;
        fh=cVSkMfipYZWHS7LwrLyiEdW+fAjMJnkR1LYe5/kG/Ic=;
        b=E0sbwebMoKYd+RVG0lYLV27uUgK9vIMLaAoBDs5KstRThzvgzPCiuOiozi0N0xMxqT
         uVOLwBel1N14sPT8vFRu9sHrQpFFX2Jad+5VX4Nv11VLnPquy7Eu8WCakUPfZDwgyFNS
         UI5t2r4TGWMbSqoq18LVO/Qzy5vQrORsFyB6kjQdPZWNs+LqHMZpIBXLlhxuKP0UTK/X
         oO9UmLkRVDfjakFCaJBQC+KO33rB06JszLci6CweYS0sC7Wyn8ph7qTatBGBb0SDRA1U
         187JouOHI/+Or8J6AzMD87WdvFqi2x/jG3J4G9P5qjpugagLBqT0BPVeLmEIQD5QNTBO
         NPZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797322063; x=1797926863; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HAd0THGs8emrWwJHi5ilsY0YiKJzTgE4aEBsa4G2uA=;
        b=jO0hisFQTkC0Of+qVmbrBJEEfy70js1MteR9LgpwWDCLAHn2VCBeqqw0iPopvlTimq
         o5/GcpQePadr/wAdEQtiVsTDkI6q/MCcfbtuFT6VRZFyMR3BJWieXMDIi5ly2UT5ZwoT
         39YRGj0SALdTtazItR5lmTK10grTxgyF9+arh57Eqfsvn2bNkh0SsGXcni+ULuP7li6B
         FKnoaPTq9HUxChIah/REryo9Z4Flv3OMSel3qEG5FvUQCNATWpi3/E3JtOXbFMsBFafZ
         YB/zhybOAt2JvDSpq1irIRzTxim6XnW2yiZp26UzxRtWgfxv7QWZP+mUUaN0s2IF7Tuc
         avIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322063; x=1797926863;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8HAd0THGs8emrWwJHi5ilsY0YiKJzTgE4aEBsa4G2uA=;
        b=Q1rIdAzVvN0HL2ZohOOLpnTwiHOKwWmAIt+lweUVZk5+LeTAqYBLDZSh4q7rnFmvc2
         bIdtOG/Mms7cJw4j5WYV8qOE88f+xvDLAnVdArh5XGTu+f6qQf6hVdQ7llSSBMxE4SGq
         qdlt9D1UaD3euhZRpdEcknMM6xRflI0rs4TgAKwMc33AXvi9agVNCx0pFnVXJNOBXQ/J
         yBxwS1/Sbs5zuXuwxUNhtE32mFCkgx01QxkTzoPRz4rdvCKHxmXmO0cZEn5fDua1J5tS
         Z1b/SvOmo1oCav2Z4JbkauuqFzzQFSNj3bfg+1g64eOIM9G4aUX4ibyv7gGDhq6jVm+j
         98gg==
X-Forwarded-Encrypted: i=1; AL+hErFc3vasLyaW25uplFH7KhgNG7TtIIXGZgrlRLw94eflFgyHaljA/YhNZB4CGCq9xDnkZI6k1FENWsOZBHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfROqXiqTUbpklk+ixxIbQW2LKqy8DxkRyxhFqIChOm3Rr2mel
	uODGiz8ANgfxRGQbRrHntGnope5VgqM7Y+sqKCi/7XVFBWmFurgAFoEVhQfZrnMWibSdgTTJRRm
	l803/rJzemwStgMrtLKXv8qHTb89dUGtOQel8/DXVTg==
X-Gm-Gg: AZFdTZcQVu2r+/qc+K5tvmnqvBBlEob6Z/kX9TTfZHFrvaXL/lF+XoMFT13QueTP+4b
	7Djvu5nExpxmB6MnPnr9ozEPlr5O8UlbLc/bw7Ivx02X9enRCx2qXuMN4IT8S2ymlmY9gUct4m1
	/AjnUV5UdHVFaWsrFq4y1qt11GLEGMcI1Gueu7PwtQzjjtVxwY9F3kh24TwDjYAZCcX6hy8MS2U
	duFmgK7sRFMNk2BB1UCEtbmdivqzdyn2QLl/gr1YYIHHfMM4+m2A4G23BXG34jqMPcc17DuscGH
	KcCis2esaXbW0o0Vu87/EnZiv2gQ5hz+JPU4SpXDhJpv3d1hp5ATHdW+Fy6xdxdEpE7+P7CNCQb
	YzLUkwwOQVVpTIw4vmzkdNCP/RnyVA9JNATbglTR1geRxeNoAb+Uxfc8mQhKbmlBLj1JWSq7UMs
	93TwSrHx1SqWmMLw==
X-Received: by 2002:a05:6402:c6cd:20b0:6c7:cf16:faab with SMTP id
 4fb4d7f45d1cf-6c7cf16fdcdmr600498a12.11.1797322062933; Tue, 15 Dec 2026
 00:07:42 -0800 (PST)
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
 <20261211141119.1442608-4-vincent.guittot@linaro.org> <ayAUZrRcVaOU1I3L@scheduler.schedules>
In-Reply-To: <ayAUZrRcVaOU1I3L@scheduler.schedules>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 09:07:31 +0100
X-Gm-Features: Aa3M54rtgYTDk06bR1eDuSLSgm-jIsnCzEgmBwShN_STgTO2tQyJcZQR9pfsfIA
Message-ID: <CAKfTPtAosLFJCLF0PvhULyYiuk5SKM-zbn2uOXW+t7kaOeXjOw@mail.gmail.com>
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 22:00, Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
>
> Hi Vincent,
>
> On Fri, Dec 11, 2026 at 03:11:01PM +0100, Vincent Guittot wrote:
>
> [snip..]
>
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
>
>
> nit: Wouldn't this be better as clear_task_local_lag()?

Yes, it was in my list of change but been lost while rebasing
> I would be ashamed of myself if I didn't tell you this nit.
>
> [snip..]
>
> Now. I already covered a similar case on 1/20. Here, it is the same
> case:
>
> We have 2 tasks in our cgroup TA and TB. TA is on CPU0 while TB is on
> CPU1. Then they get throttled and TA gets pinned to CPU1 so it early
> returns in enqueue_task_fair() when it migrates. So
> this clear_entity_local_lag() thingie does not work.
>
> Then both TA and TB get unthrottled in CPU1, we
> call enqueue_task_fair() but this time there is no migration flag. So
> clear_entity_local_lag() just look at the vlag_seq value of TA from CPU0,
> and compares it to the idle_seq value of CPU1. And that is a bug.
>
> If I'm not missing anything tho.
>
> I thought I found this first until I looked at Sashiko's review and
> well got pretty annoyed. Ugh.
>
> Prateek had a similar issue with this throttling stuff too.
> About when every task on a cfs_rq gets throttled, we count that as the
> cfs_rq going idle.
>
> So I had some solutions in mind for both of them.
>
> The one that I chose is to reset the tasks vlag_seq in tg_unthrottle_up()
> so that we don't reset the lag of the unthrottled task for the time that
> it was throttled. This fixes both issues in the same time.
>
> So maybe we could do something like so:
>
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index b9394d6e270c..4a74b8de6fe6 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -7236,6 +7236,12 @@ static int tg_unthrottle_up(struct task_group *tg, void *data)
>
>                 list_del_init(&p->throttle_node);
>                 p->throttled = false;
> +               /*
> +                * Do not clear lag in clear_entity_local_lag() for
> +                * an unthrottled task. It was throttled so it was
> +                * waiting for CPU even when the CPU was idle.
> +                */
> +               p->se.vlag_seq = rq->cfs.idle_seq;

Let me run more test but that's look reasonnable

>                 enqueue_task_fair(rq, p, ENQUEUE_WAKEUP);
>         }
>
>
> So I decided to run some tests. This review is getting too long. Hope ya
> didn't get bored reading :-).
>
> I'll again use the same thing that I used on 1/20 for migrating TA. But
> this time I'll watch idle_seq and vlag_seq.
>
> Well yeah the bug happens. The fix seems to work. Although I didn't
> prove it. I could run more tests tho.
>
> What y'all think about this? (Prateek, Vincent)
>
> Now I'm gonna sleep. I'm probably going to worry about 90% of the things that I
> wrote when I wake up.
>
>
> Cheers,
>
> Kayra
