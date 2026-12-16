Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461867;
	b=RvCFB/mPKCetIOwR9HSql5MALzMvTVjzhoWyImjsYwbIAZs1h2pN6rYj4cDvy1BePRd2
	 rn7E2z6v2qcQw3OV2beaEzckIvtHiGalC7nBYocSRHS0uwc29fb4aawvQPwS6VHGKd5q5
	 Bh/f9oR8h0Qvbh8iGcRVLGdW79Zu0+kdm8Lg8qLZu5i/Fr0Wk63rwBhcLSX0a3GjyWs56
	 PqyZSvcFQ8H3CZ3QVva4XtGdCGi7Qb10hNH0EkjyRCG9LioPGPSbP3tUulCyOPODw/ANH
	 8k6uQQHQx8exe5w6McHTQUx7BaCpSNCmClw5dXfeVFMJgy1wV6rIkNe72eSsrn1g4Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=CaK6/oM6qyxIORWKxIaVL6sVdVP5Tx850SuLWZuC2jQ=;
	b=xgnQ+55zi6kK63coeOc36G7kV4rO+bzqnXoi+q+duHo0UoBjyJ83Yn+kdMJHv83gADB5
	 NahiVXiRgPhqClsdEH4IG/l3jDqwah0o8PbYm0rCbtHJkX6ePt/vvAAdHkA7fNZroVu51
	 n8sIguwrBpb1ao6NpaEHJo1dgyvdJ52Agj4ZUFf6b4iroU0Mwg63sIkdrTWGPnrB8ep1o
	 wSma3LxOFpzhQz4KK+d42iq6VUDsfCGRllgZzx4m5jjNFMw8GJuu3wPoviXMvwa7Xj4RI
	 299JqIoHuyKNxnZqiC7qvTwjVkK+cXF+j6RhieyMscctH3PDv6q5HH+mSJoP/IdzT1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4GRCUvt;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A11606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A11606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4GRCUvt
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so191295e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797461866; x=1798066666; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CaK6/oM6qyxIORWKxIaVL6sVdVP5Tx850SuLWZuC2jQ=;
        b=U4GRCUvtPK59j5yzZcGHiBjwCMgyPRL4aB/U6Vgqnb29EqGWCP4XkXnpuZPU1gb1Mq
         d+tfd0uvheH79xTdInCLrKlHIoal1OpNCo26xdSQ17d4ZHINhZ8cEBEUBdUW5pfRzWrO
         ke4Ej+TQxS05SwC6WjyzrKI2H1NI2ZzXYBY93AN3wNFLOuSO79hniRa1sS7IvRpbII8t
         Riqn1cj614Ffq9YCFS9/yZgNTazSDiaBSMSI5XgfXjQlVi3ChP8DOVusF9Fh1QqiLRyR
         rd3TlHnC3BrjamiR0L7m9bI/U1g6Q+6evE92gisRdQpYfBmJaBx1XL0UFHTcMI4GygYx
         zjgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461866; x=1798066666;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CaK6/oM6qyxIORWKxIaVL6sVdVP5Tx850SuLWZuC2jQ=;
        b=b/fFO8qRu6TvDQcrwQMXkgFNdcm5i/XJ8ri/QHBLt4MVCUX+SDwsTYnjR7y6gUSVwy
         eLrx0XMzsUZcfZtqhw8yaViUEPvj8PHNdiPKsTXj3dJGPeCJJj5cuZocwzwi79Zcc0jk
         tC7Slq67tdJB601MMVs+48whDHbznothO29tdxlIHjDYcCn/Df4nZ91F2xfxdqk+jg+r
         6ZojoTdA9TvcErZEcSTUzR4idt395jHB9cMS1xsU2cVSKU9S3yfZFZiIc4XKs8Z4X09g
         WY3TBC8T+Aw2s8XdETgrUj1Ycf4i2Jhg96sFyb52KzEFHY+WxsghylusF3zO7qsRu52M
         0gCw==
X-Forwarded-Encrypted: i=1; AL+hErG6vjEoTpZKyFisZCiTPlGxwN7s7mvh0I+T7ggNZBdEwUPegsavngpwpJLNfXUyknmf9Dh5cyHVdTzAhPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeRrOWN9ZOiCsS/sNcSnz64aRXuiBfy5MZuD7jiu+3hvwxaw/f
	48DBP9Z++wNE+wJbw088R5h/++FTbY5J/fwXFBqXJE4tBL19hKhWr2bE
X-Gm-Gg: AZFdTZf6kgcYHDFv8hNdAsu9/Ogv5JpkoGPX/OQIyTRIGtxRyO6AqxXUTtj4qv9nAiP
	KWNNTSA6yf7KBJ76oJgpLewJ6VKtbaNvzqCJLjU+BBCEl0ntmcCG/RG/MFBJ3V25RyQFhGeDqMW
	4FiIfkDprCYN19EjTctzP2PTP2TGmEWwF/Va1dDrVKjtvrsUdiHNUBMZTQ/AvxYEhVfYaHdmUHU
	mNs+zeh5aidwzjONGkLqpSuZozcz7Y+oAFwocEiPxgRSgH/06bvNldRQCW/FWwvNUBOr23Z+TDN
	QFI6ZBCJ8G37+6lxYRio3v9vbeEsqImegj70zaO8fA/mfk3lOOi5B8Kfh6GAFu4fdkAzNRducsm
	MqujUKbBPUP7sWDkRjRA3pqiPnR+Gtc0s0vdZ1U82WiLKlao3pj78zXDzT5aKRmiHsGHWAU0Nux
	OmDooEkA+89bn2rXUJubhTPfMF2N/8QeMZl/5lx2ct8xsD/7z4r85QXnfO1D1SCAjeBeDLu/BCK
	cWpwNKIcLpJCcop/Gp0P00yWUEEN+yC36XdIDacVEvlmC6KLY9KZiXqE87tVnyshX/o+uQqPQBt
	OdRXZmbJRp8QZwUqLQiu2U+5AL+1+/JFVcEqiXaRyEtgmYMl3nM/lbp7a81cLjGh1ar6wXTsOCt
	6SA==
X-Received: by 2002:a05:600c:c096:b0:4bd:9169:cfd4 with SMTP id 5b1f17b1804b1-4bd92bfdae0mr63997265e9.0.1797461865615;
        Wed, 16 Dec 2026 14:57:45 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm192422875e9.15.2026.12.16.14.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:57:45 -0800 (PST)
Date: Thu, 17 Dec 2026 01:57:41 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: zhidao su <soolaugust@gmail.com>, 
	Peter Zijlstra <peterz@infradead.org>, Tim Chen <tim.c.chen@linux.intel.com>, mingo@redhat.com, 
	juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <ayKdfqM1CY_RKCeT@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
 <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
 <20261215103723.GA1925483@noisy.programming.kicks-ass.net>
 <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
 <ayFGYs8LuRNTorAg@scheduler.schedules>
 <179734668668.2168950.11576230504418038432@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
 <ayKY7iNsNdyvJZuC@vingu-cube>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayKY7iNsNdyvJZuC@vingu-cube>

On Wed, Dec 16, 2026 at 02:58:06PM +0100, Vincent Guittot wrote:
> Le mardi 15 déc. 2026 à 22:58:06 (+0800), zhidao su a écrit :
> > > FWIW, looking at DEQUEUE_SAVE alone is not enough as Prateek said
> > > earlier in one of the versions. Class changes use it too. And in that
> > > case we need to really increase it.
> > 
> > Agreed, DEQUEUE_SAVE alone is too broad. I re-tested with the condition
> > 
> >   if (!rq->nr_running && (!(flags & DEQUEUE_SAVE) ||
> >                           (flags & DEQUEUE_CLASS)))
> > 
> > on the v4 series:
> > 
> > - setpriority() on the only runnable task (flags=0xa, DEQUEUE_SAVE|
> >   DEQUEUE_NOCLOCK): no idle_seq bump; the sleeping pr/ttyS0 task kept
> >   vlag=19612 (seq=0, idle_seq=0) across its wakeups.
> > - a fair->RT class change via sched_setscheduler() (flags=0x4e,
> >   includes DEQUEUE_CLASS): idle_seq bumped, then sleeping tasks lost
> >   their lag via reason=seq, as expected for a real class leave.
> > 
> > I also checked the other DEQUEUE_SAVE users: a cgroup group move
> > (flags=0xe, DEQUEUE_SAVE|DEQUEUE_MOVE|DEQUEUE_NOCLOCK) did not bump
> > idle_seq; affinity migration and CPU hotplug use the same initial
> > DEQUEUE_SAVE, and the actual move uses DEQUEUE_NOCLOCK, where the
> > migration stopper keeps rq->nr_running > 0, so no bump happened either
> > way (a pre-existing limitation, not caused by this condition).
> > 
> > I might be missing another flag or path that should count as the fair
> > queue going idle (DEQUEUE_MOVE, hotplug?), but "skip DEQUEUE_SAVE
> > unless DEQUEUE_CLASS" seems to separate the two cases. Is that the
> > right direction, or is there a better way to tell a transient same-task
> > dequeue from a class-leave dequeue?
> 
> After some tests and more thought, I came to the below which:
> - use a ENQUEUE_THROTTLE flag to skip clear_entity_loacl_lag including patch 5

Yup. I had something like that in mind. We already have
DEQUEUE_THROTTLE, now it has a brother.

> - move back to cfs_rq->h_nr_queued because as Peter said, lag is about fair
>   tasks competition
> - used with !(flasg & DEQUEUE_SAVE) || flags & DEQUEUE_CLASS to not increase
>   idle_seq during sched_change except when switching to another class
> 
> lag of throttled task are somewhat maintained. I say somewhat because the last
> task to be throttled will have a null lag when it is also the last enqueued
> task and lag of others throttled task are not forzen but computed when 
> dequeued. This mainly means that the 1st task to be dequeued has its *real* lag
> whereas others' lag are computed without the already dequeued tasks

Hm..

Let's say we have TA, TB and TC. That is by order their vruntimes are:
5, 8, 2. And their weights are the same. Now the V equals to 5.
So the lags are again, in order 0, -3, and 3.

Well if we dequeue them by this order TA's lag stays 0, TB's lag stays
-3. But TC's lag is 0. We will take the weight as 1 for all of the
tasks.

So if we look to here and stop this looks like nonsense. But I think
it's not. So we'll not.

So now, because we add the newly added tasks to the front of the list we
have a list like:

  TC<->TB<->TA

Where TC is the first task.

Now tg_unthrottle_up() uses this list (NOTE: Kind of not, but kind of yes too)

Then we start calling enqueue_task_fair() for them.

So TC enters with the lag of 0. So it's vruntime is 0. Then TB comes.
It's first computed lag is -6, but after we put it in place V equals to
3 and lag of TB is -3. Then TA comes, and it's lag just stays 0.

So now the real lags are:

TA = 0, TB = -3 and TC = 3. It is the same as above.

So, am I missing something? Which is a good possibility, I'm writing
this in 1 AM.

BTW, I'll test this all later. I would like to do right now but,
my eyeballs are about to fall off. So I thought I'll just send this part for
now.


Thanks!

Kayra
