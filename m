Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807159;
	b=peeDVDJEX0jVbdfEJj8Wf0PmvqqWY+5ceCX4rcFcwlyn+WUlnWYFNHAyV4gP5zBXZeWQ
	 /i1NHhgbC9iF3tTmIRZfYHdMv9IeU8e6nBgjjMYnlXqy6m0Nv1ktlxgaqxH7ePJ96s+cH
	 QMi161vGCjgQS6sdIUbdNeR8Znw46UCWElpXGoeiaS1U0B2PcS3FjovVcFuEH/9P+yMbJ
	 dujpUfWF+tLQUdtT+QFHD3ZAKqQX57E+8UXnoLwMGP/DP43nMXBAaKGWphir3iOGRK8Cx
	 Vwvi56boXv8hP+CZ8Nc7UENuVOIkhKfzwBZzkhZ1Y1KJ+rb6zsUPLqpPB4oQ+ecaQEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0ZK+IlszHrzCauCpwLVrzaBF9XV3IHG/vDI787jpPf4=;
	b=sk9MwrFXUDhxOaWBVc4TSYiETM3M3/C3UuQQiECMSlPlC7zQcOzsS64YiLnL4gKyk2Wj
	 bObRr/jxkq+WSfJlpIhDtsQLVc3HyCXGqooyDJzFzC1aRqWd5zNKv2l49kRGijvs7z15M
	 cCPIObT5a0ew0syGOYtpTZsIt5pgDEF/0yjkNLovfRhu3JYZTRJqg0A99eeq2ihE2+Y3w
	 yWoPM1YEdctDZt4jH3Swj0cyNJqrD1s0HhyfaUpfF/tS2rAAtHPh9BX2LgRIvO+RVDJww
	 yC9v+phQf3GmDLK9TlCngozhjtT3XqEezNrd5eE9aFqDmpwGeCyPVbau2HH1mDIO3vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LGQ3jSFG;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6CB606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 12:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A6CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LGQ3jSFG
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bf39370c4cso4557905e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 04:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798807158; x=1799411958; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0ZK+IlszHrzCauCpwLVrzaBF9XV3IHG/vDI787jpPf4=;
        b=LGQ3jSFGMzJTiKrTWZpJI8/nABpQ9pdriRfjSh/P6PVGnm7ESMUKfdyOqS/5muftw7
         uS9dQG4n9V6YvXoBcmvCOW5HHWzUtyN6E93rckerSRJRdcPdMsIoR1nItthMbFgec+PG
         YvLuSC8FMt4LkMh9f670JX0JiWrMeKYGIIbGSk6k+481aE+El+ugM8jM2ohC/mDsK8BP
         n6GqyDBBUDtlfYioFxi9J8WMS55ogiSvhFwzcFS55JW3OwRAKJLk+XKlx0SPAzETe4Rx
         41BK9oOE1RP5IWEQlpJib5OBajqp25nSN3JnvasvCJgrEcLUaU4ySQ/yE3ke8aUvlYFr
         gCbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798807158; x=1799411958;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ZK+IlszHrzCauCpwLVrzaBF9XV3IHG/vDI787jpPf4=;
        b=lK794Mcz1GTGw3v2lS9HZKejxSXa5c0vj+b/wfgdyW5Wq5id3Edl8x99/bzTxEtPEZ
         0ldm4zMr+Oddb8DUHBWFmKwZ1FcQiJuMFw6cCTFxAi6uYQPlNVI3DZ6p3eqHbnkd3Ba9
         zJrQvivqQ8appYU1KKhQQ4Csi3dfNV7XhLr5ZXFH4EcD6nJZ+51mK4CcHSFoo1hEJZEr
         8omBlwqaaTnqDH9ksQzyZ9FxKhFmSw10jq3jMgxYHW9xkGcl1NJsWyh3ZXnYz2yW4vX2
         i+NPcqqV69BYIMm59Bwp3jVW5dv3OGcETrAsSaSvG4/BvNI9eHUkvZmnvHb0AcFHyirq
         gY0Q==
X-Forwarded-Encrypted: i=1; AL+hErGf5At5vbdhtSqEEtG/RYRbXWW4hGDcuTV9S/4jqluCjzRk62PC60qSutqAkzyGl1JIGJOTyeeFZp5Gpls=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5L0+0BP151XZGsgk/9XK2jMcrSDBtVQzaS/7feS0My24+uBlS
	Za6DUXgdSDMLwUiwEATNuBx6La8dAt0vkLnC+juZXskewDXfnoE5eJcx
X-Gm-Gg: AZFdTZdxucM5Z7EF8bWf1v40IRsL1e4nJAq2ENFeAld33OxGuME6NUArPzPIgp1xJNZ
	zg272Svf3iFxpvXykcDVcgJXZSR9XShMRpxmcxq6CJmylfIw/XbgJJCVchgBdG0xlZpBWv1P4U0
	h4gIl2dU9+GDqjiFEvkkzwX4f/DaU2E9IwjiqnIZ5yTQGpDT71bkv+H9pH6a1sYT+ag6qJP1TFm
	QBI/p58OFAKKxp3WmNkoHu+JV18KDpuj1te0HYhucui46wSCIAAUX1cpnd3ioxkRKhc/K6rfPpB
	LdGc1DaajA7vGIris9Pd9u/iCQ9D1+BsWjWrldaC4y0ylSeLQOsrxXjGlIKlhjUpnLj74SN37Zh
	4eEOqNFWit0vipGBQrLO0BemFQq+PkTgG9Vu1qeAHzgYQhDKlp5GQqyFHPAvdvz6fB2ufynNS7U
	HFQiNC8POd93xvU1CAhv8AEhb4sL8XEKQWCCeTr7oFSIKE5Hwo72oAGAKIIa2JMbedd2zxoPlV8
	a4xxEPO912ubsRr39yZLO0QcNdKC6yk+rYMGTvPBSVpQV0TiU614FLGwionY6+zQmSvZLGs2Tr8
	d0DRkmPceXHbDMUG13YVxo53CHeWjjruNmY1bMJFfFqjlAfcF/GleBiCZ4J/SLAdBWd3XBd6FNI
	=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr370814745e9.1.1798807157646;
        Fri, 01 Jan 2027 04:39:17 -0800 (PST)
Received: from scheduler.schedules ([85.100.64.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb3sm118587545e9.1.2027.01.01.04.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:39:17 -0800 (PST)
Date: Fri, 1 Jan 2027 15:39:13 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, 
	peterz@infradead.org, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, 
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
Message-ID: <azeBqIjZb9N1pz8U@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-12-vincent.guittot@linaro.org>
 <20261228110012.7959bf81@pumpkin>
 <azayLaKWcRtLXs_N@scheduler.schedules>
 <20270101101451.7674fc35@pumpkin>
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
In-Reply-To: <20270101101451.7674fc35@pumpkin>

On Fri, Jan 01, 2027 at 10:14:51AM +0000, David Laight wrote:
> On Fri, 1 Jan 2027 00:33:09 +0300
> Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
> 
> > Hello David,
> > 
> > On Mon, Dec 28, 2026 at 11:00:12AM +0000, David Laight wrote:
> > > On Fri, 11 Dec 2026 15:11:09 +0100
> > > Vincent Guittot <vincent.guittot@linaro.org> wrote:
> > >   
> > > > Add a push task mechanism that enables fair scheduler to push runnable
> > > > tasks on a better CPU instead of waiting for a CPU to periodically check
> > > > the system load balance and pull some tasks. Because the Push mechanism
> > > > applies to the task instead of the CPU, it allows us to account for task
> > > > specificities.
> > > > 
> > > > Also EAS relies on wakeup events to efficiently place tasks on the system,
> > > > but there are cases where a task no longer has wakeup events or at too
> > > > low a pace. In such situations, we can take advantage of the task being
> > > > put back in the enqueued list to check if it should be pushed to another
> > > > CPU.
> > > > 
> > > > EAS will be one user but other features like short slice task migration or
> > > > filling idle CPUs can also take advantage of it.  
> > > ...  
> > > > +#define SCHED_NR_PUSH_BREAK 8
> > > > +
> > > > +static void fair_push_tasks(struct rq *rq)
> > > > +{
> > > > +	struct list_head *tasks = &rq->cfs_tasks;
> > > > +	struct sched_entity *se;
> > > > +	struct task_struct *p;  
> > > 
> > > I'm sure you can think of a better variable name than 'p'.  
> > 
> > Nah, I'd say 'p' is alright :-).
> 
> Hmm p for process?

Probably. Although, I can't read what Vincent wanted to mean with that. Maybe he
wanted to say Professional-Ultra-Mega-Multithreadful-Task or
something. Sadly we can't know. I hope he meant the second one tho.
> 
> > >   
> > > > +	int max_loop = min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BREAK);  
> > > 
> > > Why min_t()? a plain min() should be fine.
> > > But I'm not even sure h_nr_queued is even a relevant bound.
> > > It seems to be related to the number of items in the rb tree from code like:
> > > 		cfs_rq->h_nr_queued--;
> > > 		if (!curr)
> > > 			__dequeue_entity(cfs_rq, se);
> > > which seems unrelated to the cfs_tasks list the code is processing.  
> > 
> > Right, cfs_tasks is the list of the tasks in the cfs_rq and
> > h_nr_queued is the number of tasks in the cfs_rq. So they *are*
> > related. This is all correct if my brain didn't melt while not reading
> > code for 1.5 weeks tho...
> 
> My brain is hurting from reading this code again.
> 

:-(.

> cfs_rq->nr_queued counts items linked on cfs_tasks through group_node
> by account_entity_{en|de}dueue()
> But includes non-tasks so can be high.
> 
> cfs_rq->h_nr_queued counts items added to a rb list by
> __{en|de}dequeue_entity()
> Again the counting doesn't exactly match the number of
> items in the rb tree.

I mixed up __dequeue_task() and __dequeue_entity() while writing this.
Ugh.

Look at __dequeue_task() (Series Applied):

	dequeue_hierarchy(p, flags);
	account_task_dequeue(rq, p);

account_task_dequeue() removes the task from cfs_tasks list. While
dequeue_hierarchy() just goes around p's parents and lets them know
that p is gone by decreasing some really complicated counters one of
them being h_nr_queued.

So h_nr_queued stays equal with the number of tasks in the cfs_tasks list.
The same thing happens on the enqueue side too.

> 
> > > I guess the intent is to avoid processing a task twice.
> > > 
> > >   
> > > > +
> > > > +	while (!list_empty(tasks)) {  
> > > 
> > > This entire function seems to rely on the list being locked.
> > > Since no one else can change the list isn't it enough to only do
> > > this check once outside the loop?  
> > 
> > Hmm. Well look here, fair_push_task():
> > 
> > 	deactivate_task(rq, next_task, 0);
> > 	set_task_cpu(next_task, new_cpu);
> > 	raw_spin_rq_unlock(rq);
> > 
> > 
> > We unlock the lock first before taking the other rq's lock below.
> > So in that period another CPU could get the rq's lock that we just
> > unlocked and could remove another task from the list. It can't remove
> > the task we are looking at tho.
> > 
> > So AFAICT someone else could change the list, no?
> 
> Unlocking way down the call stack is a recipe for disaster :-)
> 

Well IDK about any of that. I don't have a brain big enough...


Cheers,

Kayra
