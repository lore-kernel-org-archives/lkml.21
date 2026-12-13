Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177944;
	b=yIQKGh1fo+SQC+RJ+dQx9xT3dehW5NimcamA3gXwPSSOGcyT85gnFZ4CrEHYvGxb97jf
	 8+E7PD/uHsOI5yddoI9oTAx4khaPBerXDSnOlavIktkcBv3LRk6TEhXIMmzR1AiaalNYD
	 U1Jo/7dOb3SkKDwnD/ouUaxYKPeB2WeqZs+TI7CXiof5ZSb2ur399ukt+OVi4vY3Riw49
	 5tkZAiWXKfLeaiZcdSjR6aCZkjspUXTmChPtNKhQ6ClyA0KNUH/kGS/+dCwVNAMgKe+BM
	 Cwir30BDuLiWfZc4YrbkuXiihh59d28mEVDuvswIZcRvMQWeCo/H1IWNbNHTAvI2uvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YYwXqmpj84/B8IkFyVLTVe14s4gvg90Ivmuzuu/M40Y=;
	b=z+OvwM3hCJcpT6IS8lj7J4C0k8sWa6CMAI+NQtaWZG5doSbdtZzUuOLlCJ5vFRhNc+oX
	 b0J/FA35SKtiFx2O2DVKrydOif+/YOPyMLcqFZLOsAT4LSa0n5DbJU7T3fZ/lgxEeWv4H
	 lPdIWe9+79VKGW+KbE0va7LPf84vokb8iRSIbnOIIDwwfGtGvidxlzN927MaS1a/6XrRj
	 zau62V2GDxlYFCnSDQa5H7i0v6rpk8Km9y3O2mUmaRETZVBH5pB/3hrwDqmrEIEziHUse
	 fkozHC2TqVnZGGy/0577TzGL2B9gTvFj349jikxImv4uc1zlMim/N47nBDr8WzhzYTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b016N//1";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A636606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A636606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b016N//1
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48df3912dd2so239403f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:05:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177942; x=1797782742; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYwXqmpj84/B8IkFyVLTVe14s4gvg90Ivmuzuu/M40Y=;
        b=b016N//1+ZpgL1kQYBxvVlbZEm5uOIJKoI0elQefLv31wZt1OeFkrWcPdNLSxaQRhT
         4QosZJSH//Z2q/qoszhiK3CkrN34iVfAxRCVsxTg0Trk+kkHAF/em7MY8hxPWKDcuPQ2
         iccSz6paFHOuwRmyKusSv9jwmP5Nc0lUgpVMx+7ytUDAacKI6j2WfJxxPD2DCGbNjOD9
         L2mf1CaDCpNFpqqcIA7+NPfZoj4Fk7Q+6Uu0QCbfJabinQPoybdGMH88tIreUoaL4luG
         CIHbl/GNbgdEouIwEMIhTUy5dxJgLMLkAHLbSlULoT7UmVC5l4Nd+WMzAdvNwVKCsHir
         EQBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177942; x=1797782742;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYwXqmpj84/B8IkFyVLTVe14s4gvg90Ivmuzuu/M40Y=;
        b=XT6PHS2S0IETG6BKZ4PU+DD55KzTEAU+YSys6wiPt3wjDhswOqmqrlrM38skTeo3al
         vlCtMpJ+aUpG3yFhEt4n36Ez/DskW0yklbjVN6LS54JhYJN/xLxyOY8HDDrtz1NB9ns8
         PNWlN7npCVwsKJ/TzsRa0aPzED8S6Z/GV1Z50UssrO6Eblqso8aQOXDb9g5PJaWAYLLJ
         fh6UJX8hIdDmFHizjFFy34wexcDrwDFJ9sxgCuO6N6LfSBu6xyE7g5VacHIjKdtbL1K2
         FO/zysO+heEyvVvaO1jFQmDthkZu1S6Qf45nEu7IM9JUTmX4MGZbSqcBwgT7tqUu45hH
         8OSw==
X-Forwarded-Encrypted: i=1; AL+hErE/3Kdr+2ZHl/TmJHYQlhn+qOdadAD7K6fZobZ28HLdtaq9+mImHTyfWdatiCbcf7Jrw/q4kSh1ET8hu1Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGOIl7o3DpQfaZsh5u3R8javCJp/J428FuqANWaGLMA6f1QMQv
	NsSeoKRoMUwfwk5n4EEQGTxROvyRKaZ/05C6xwION7BRiRMZELZNauUN
X-Gm-Gg: AZFdTZd20VeYm8h/OUDfJkxAnSrwHMqCxletkTio1/lnmqh8F+MPfe2mGodmzj7b3zb
	D/v/UNqqI2TbixlXcIDXFOS9umMwFCFZegNiiMAACDVxX+xidpkmpE1yPP9qLBDVCnTMusR110X
	wr5vmMbcNuuyLpFNH37c0PGRoSaDwCwe7zx3uRYAo6kpn6OZeiedN65ran0MbzFY8wLGBLaOc/3
	foianAoJDTYh21mVDC6xBBZ6iWLASjdeu3WJ7OvIa8m7mZX4qzK4QP1mOdkvlPV0kB7ruod5z8E
	nKiAApybIYYdl4Jq4X0PiV0iKPUXfSPaFQcowuLUNvKUPCIwTd91+hEp84z7+tzvJZlrPDa3Wj/
	sempNrGX/0wgvG2C5FW5rr2MwB4uHwXg0h6tuy59TNcPQaemJQD7NhuGAklp42eWyUmtHjt5XE8
	P3m2VyOjkiCsKsldKTty317n85N1ZmcLP+Wzb0xFxijpzp/T9gdrhA8s7yKZZe506r2A6dKGkNK
	5T5WYPYDVF3lg7osmV8w///UAkXkNki9Zps9vIvREPVbosqLZMOxavxJGkoQjjTsqFZZqm9MduN
	Sx+qsb8ReZXHBZ8EU6btjsIGmdXo88X/S+eBqlmcvu4FCN46ZeCWgoMca/i6npQnWXw4KnCr/4a
	y7A==
X-Received: by 2002:a05:6000:24c8:b0:4e0:37ef:334a with SMTP id ffacd0b85a97d-4e3e30bff91mr14871947f8f.3.1797177941492;
        Sun, 13 Dec 2026 08:05:41 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d64600dsm5119678f8f.56.2026.12.13.08.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:05:41 -0800 (PST)
Date: Sun, 13 Dec 2026 19:05:36 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 01/20 v4] sched/fair: Always clear se->exec_start when
 migrated
Message-ID: <ax66W5CFWDkNcVSA@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-2-vincent.guittot@linaro.org>
 <ax1iOMho4R5xnBeW@scheduler.schedules>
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
In-Reply-To: <ax1iOMho4R5xnBeW@scheduler.schedules>

On Sat, Dec 12, 2026 at 06:22:22PM +0300, Kayra Cizmeci wrote:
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
> >  	account_entity_enqueue(cfs_rq, se);
> >  
> > -	/* Entity has migrated, no longer consider this task hot */
> > -	if (flags & ENQUEUE_MIGRATED)
> > -		se->exec_start = 0;
> > -
> >  	check_schedstat_required();
> >  	update_stats_enqueue_fair(cfs_rq, se, flags);
> >  	se->on_rq = 1;
> > @@ -8248,6 +8244,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >  	unsigned long weight;
> >  	bool curr;
> >  
> > +	/* Always clear exec_start when task migrated even for throttled one */
> > +	if (flags & ENQUEUE_MIGRATED)
> > +		se->exec_start = 0;
> > +
> >  	if (task_is_throttled(p) && enqueue_throttled_task(p))
> >  		return;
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


Yeah well, my fever finally went down today. So
I ran the tests for the above scenario. To make it happen more often,
I changed TB's class to RT after TA moves to its CPU.
So that TA doesn't work. And exec_start stays untouched 
*most* of the time.

I added 2 traces. One of them to the end of task_hot() and the other
one in the early return at enqueue_task_fair().

So. In my base TA's exec_start never got reset or overwritten. To the point
from enqueue_task_fair() to task_hot()'s end. In any of my runs.

While with the patch, well. It got reset.


Tested-by: Kayra Cizmeci <kayracizmeci@gmail.com>


Thanks,

Kayra
