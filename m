Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259455;
	b=QleVqZ62hI1zgNQoAgZL1ea3ep2amHIM2iJh8zy4q0gtmiWLq2V8nu/ekFKj45cXKbCU
	 YC8mAA8EADXcF6yS3i6VhVKbTvxbNQBvY7r11IgH9IfHQe/MhKWArNgs/EwylmtdX4X99
	 Blotr4POY1B/almo7yC7yjgaTZHjsYdAVH9ouQl52UJpMC8Xmd51o5IKCMk4uIXTJwSkj
	 ZXW73Er7TzKE9RjWMD5p7wFV4FXKHaqHpUtzlZWFl5cN0JTQs/7kG/8rpzLWDh8J6g1qb
	 LaoSxQgmLlIC6LLlzMlTk0/sAKvtVKbXAQEfV2ZDu6R+dw0MBe9CehLTQSdzKRzbVjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OlOna1raaW9TeAL4ey687wq4FiXfykX1XyOzpdicjns=;
	b=dcxyP0A/gWUgGHy5dRktImAX6Ue1GmHE0F2eDvtQ4QU8dVARp5bjcPjVcvLmz4rcyfel
	 kj/rQbAVMVk+02LWWviGU68m186w+lzTJ/3V5ROgnH1O4FgNLvKv9GzcEDRVFQXbHYks3
	 b2TFypByRDSmjC7o0jqne5m6S1xfbAZbeU1DzI9z2tMhugnj+cjw0dlNh1TewW1D+gLmw
	 puUx7Y4Zu0u7aJFYu1n8l/6tKfZFYYWyvXc10G9nB8KEaDWajr1h2DbJV9NlTnlvNgknr
	 E9MhWq1/vn8MY5tf/VdxNA4swQX+3SQ99bRszpO7+rE2TMgwE7aHgVpxWIPvMfnmnnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kixBl62H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044BC606A680
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 044BC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kixBl62H
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c413d329b5so2701573a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:44:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259453; cv=none;
        d=google.com; s=arc-20260327;
        b=Bf7H9jwe6js8X58u3Fg+tUpTEDVZ4dg5dBPIuf3Zgs64tLdpbGjWQeLTGysqOd2+HG
         8o4gE1PYWpusd1y7QPbyIQ/vnG6URtUV57U5ysXfVT8aXAS5eFmCkEZbsbC34mkt0pRz
         o01JuceubUz6g8PRX46CGbCtNrKLoAI23WPmqjM0ejNbTLDFNk4F5iHD9h+sXm2snl3E
         J3QppxJd7mcfBYoi/jHKJj8X6n2+2820XBF9aWR0D6BOFn/5PvlyzZjx6u/olqIYO5cf
         0hqld5bXwOJ8vxNp/5uZTGXYh+b8TPNDf4GgDBr/T2rpRqVf6wqxESceeFsHoSfFGBMW
         xWgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OlOna1raaW9TeAL4ey687wq4FiXfykX1XyOzpdicjns=;
        fh=BOqORc2Vh19gAev+ubZOSSVWjJtvYtDTl+oJGmJf5dk=;
        b=pvJ4BRCqkbPnsjiwpfDR2AU9xheGKfDL/qF1kOTDOGJjMOXtV3LNDIdWV5Zseuz/Zn
         fP0yNlpAn+H+94hVG64eVicqdVY11YfJb4clHZRoehvpBlcR9+uwepdp7SlzitmuQLao
         UC07OQ0hi/NgI5mXuolpD8K8zPe43fQPZOoMh6Fk3J+qf+H4P1TrTZ18Q5O27ezBRm1x
         mmQi8F+dSeqMGNf2duIZD32bhX3W35JnmP8orCO6kzE6cBlKTIq0rGZTRtc26deRIr5B
         Qx/pHitYX2DId1yovP3XAqTkNe4aeTO4Mzm8qYQ7rfqlWFe/YmxTGF1JBTQGiAjTnVNG
         9mzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797259453; x=1797864253; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlOna1raaW9TeAL4ey687wq4FiXfykX1XyOzpdicjns=;
        b=kixBl62HA312TkxU2d4fTfj2IY5Fh1XOo0jgZGONPyO7h2oQfpP4FqMbdmgu5FyEPG
         qPn/pq6UYvkY2A8BUhmtkyzdQRGG8LyS09gDGxybm4ZV+vF4AjHh3zGXnqWdhQA/XZk3
         fQXL/zMUUDxi1CmF1K/GeogHiBivooUMJcHr2qgc5Ed0xKji8FyqbWS7R1rPhg3oIVH3
         aN1UABkXynx2DIq3fpSRAJNqcJobLpumXCit4vI2TriPRG7EXcB05GHNu3UUBxL57XUm
         8w+8HM/6QX4MHjSDWJmeR9cobePI1llJdzJAtx7AvI2GRHlAaPNVYFJDYUEQhkYCDlcS
         Ftrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259453; x=1797864253;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OlOna1raaW9TeAL4ey687wq4FiXfykX1XyOzpdicjns=;
        b=VRJDyfds9mPfQ3YpExI9LaUS82CqUpVbz7NqmRzWXE/PB30Xfgy6n2F12gfWs34gpv
         IDk02QOF1aRGBW7vD/v9o9mwgg+falLkkPSVTRPdgqC4MhW6XRy7ufrv7/xyVRZ/GM5u
         1iCAKntqMuWu791PA+EYrgvRuw/o+1+VFJ6SZ9XDEbgLsC/VyGKQxVrhclZtnprsiNeW
         CKoPXnkEw4hxF/UFx6H6TBZqbZ5dnmUBAumD8AMPCiZ5MkhSxJJ0ohBphBdh0fdJ9bXa
         gP341NrNNrnOtNOsmB/XpAFYar88YnkP/VzHK0TXd01FGMkMKKvVU1r3jAi8yhwPd1gy
         Nyhw==
X-Forwarded-Encrypted: i=1; AL+hErGQZOWFMVlfsde0xa/HRkPtxFTkOIoRSrBAYEFk2kBSFutCAdWFfu+0BXmvnwS3hZb5CX3cpcvXG5keeOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvju9xmdBXhJmhcO1TRTosdbT27Ukczp8cbeC9elBSwO7cVpM1
	UHcVig2haOpKReVA4dNXKZaFGoWNsTDc+MjN9DrvKYACo488/47zsDFoDvE+OvwiILiAK1paG8K
	TKUqVuzNIxf0bnEqiFMqQWasjjD8q7w8JkAj7WDVOwg==
X-Gm-Gg: AZFdTZcF8AwnhiG5xqhL/exWKVtC6Lfq9KL6ZhEXpPp0iUtKoEh2beS0W2bmijBcBOS
	r6HdQva1LdpLRrfeuosA92wN74XMj1T0TvLcf10a6R1DmeoICa2V4grjDZhKL5tw0QPW90a3YP9
	AByEkotLfGqaVYuVV8n9BvEhaj0vGLHzCvYEnspay1N6fsgMgPALXuUJNhll2g0PljRZq4Y6RFV
	hC7C3cDTQ8kRuyyI1vLgUbH36s1+zM9aujsQj9BwE6g2/7gveW+eJAmnjZNnhEAW7u5oCEzPEkD
	eu93x5u7vF1QNsDqfO5jlZwwwppUWahJ57bwtnc5j1LmaLC4DToakw2hFO1gt48R9ZV7vTVtV6N
	/AL7CZzy08gxY67FjrbiiyCZ4LbPos4k9dwL8INK6kLKElOiLDvE+qQIkozIWRGI2Yg0mJA==
X-Received: by 2002:a05:6402:ce51:20b0:6c0:d552:d02e with SMTP id
 4fb4d7f45d1cf-6c36ce31f56mr2682509a12.32.1797259453285; Mon, 14 Dec 2026
 06:44:13 -0800 (PST)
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
 <20261211141119.1442608-2-vincent.guittot@linaro.org> <ax1iOMho4R5xnBeW@scheduler.schedules>
In-Reply-To: <ax1iOMho4R5xnBeW@scheduler.schedules>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:44:01 +0100
X-Gm-Features: Aa3M54prDqXru9BgOKpZodRfPTBC9ejllBD8cIeThF7gkKkbJGZJe-PuUz9XasY
Message-ID: <CAKfTPtAMswVyGjtJKSLUyNeDQgdpFYqKE1rmTY0bcev9X1v2mw@mail.gmail.com>
Subject: Re: [PATCH 01/20 v4] sched/fair: Always clear se->exec_start when migrated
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

On Sat, 12 Dec 2026 at 16:22, Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
>
> Hi Vincent,
>
> On Fri, Dec 11, 2026 at 03:10:59PM +0100, Vincent Guittot wrote:
> > Make sure that se->exec_start is always cleared when task migrates even
> > when migrating on a throttled cfs.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
>
>
> Well this needs a Fixes tag, no?
>
> I already told this at the old version, here:
> https://lore.kernel.org/all/awAajVOu5t80Z0QM@scheduler.schedules/

Fair enough.
Fixes: e1fad12dcb66 ("sched/fair: Switch to task based throttle model")

>
>
> > ---
> >  kernel/sched/fair.c | 8 ++++----
> >  1 file changed, 4 insertions(+), 4 deletions(-)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index ea90e0c3d0ce..f36aa3f31ddf 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -6589,10 +6589,6 @@ enqueue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
> >
> >       account_entity_enqueue(cfs_rq, se);
> >
> > -     /* Entity has migrated, no longer consider this task hot */
> > -     if (flags & ENQUEUE_MIGRATED)
> > -             se->exec_start = 0;
> > -
> >       check_schedstat_required();
> >       update_stats_enqueue_fair(cfs_rq, se, flags);
> >       se->on_rq = 1;
> > @@ -8248,6 +8244,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >       unsigned long weight;
> >       bool curr;
> >
> > +     /* Always clear exec_start when task migrated even for throttled one */
> > +     if (flags & ENQUEUE_MIGRATED)
> > +             se->exec_start = 0;
> > +
> >       if (task_is_throttled(p) && enqueue_throttled_task(p))
> >               return;
> >
> > --
> > 2.53.0
> >
>
> Yeah. Well something like this happens:
>
> We have TA on CPU0 that is restricted to only CPU0 and CPU1. And we have
> TB in CPU1. They are in the same cgroup.
>
> Both TA and TB get throttled and then we pin TA to CPU1. So now TA is
> throtteld, and it's going to CPU1 which is again, throttled for it's
> cgroup.
>
> So we enter the fast path in enqueue_task_fair() and leave without
> resetting exec_start.
>
> So later when TA gets unthrottled and unpinned we have a window. From
> the point that it got unthrottled to the point that it gets picked again
> and works.
>
> And if in that window, we try to migrate TA task_hot() could read the
> old and wrong exec_start for TA, resulting in bad 'n wrong results for
> it.
>
> I was normally going to test this, but I have a fever. So, I'll just
> trust my reading skills. And test later if I can...
>
> Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
>
>
> Thanks,
>
> Kayra
