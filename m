Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798416893;
	b=qC3fMWetWZacEhRcHugDnMErOOuslXJi1ip0kD/n9orwHIk1c+zteV76m1BpaQjGg8GD
	 u3gvAp7ES7zzf3BjRLMLFGdXkj/XxM/RrP8B48RHr8wCIX9O4VCyiPRIl+zcwvtTFKTb9
	 ONQeNIxf5OHPeAZtNsRSRQBDezxLrLv6LpY7AjyPT8sUbFO4jlCDKkyu36Mi54ZPUTqfW
	 IaBz7oXlgwl4iD7haiM1TeHA4aBS3JZTrDDWBFIxP3Xf2IvKbw0DpoqJg6QqiPOyvCXu+
	 XNXqLQJzNgTUJbPQ+aBwQa5OdoDgH5hiAgXbdrtuevlA06TCV9RxdyD39DXEuNXBbOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798416893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ie+z193Jq+PpEhKH1K7niVZotjK2PpN3U/VXSR2y6vY=;
	b=MSbbOiw91/RearT/z4ATvi1dXyiNhtxoKB+GHlmfSNTsVxCdii1rm1xt3Qo39TRrWPno
	 UtUZzPxD5sYyQCKFp/wcqAgJEq2UexL6b10D1jR0SIbAnixWmOchwhLSFfVfT6nIy1AM9
	 4opdGAK3ajVNRzPxBdjO2QzZ9TNKdWbu2a3hToDEskteA9jsPvtb0mUxb9UvO0mw7+pUE
	 Tq9zxkXuZYEJxP4BTDee59DRXcLPLb7VI1bq5CyD7MmHpohGjv8BawMjF0jy+8TzudigG
	 Haeky2FF9xny0VA9i9b1Kvl58LE9hthiaaldqZSqnwB8mbmsilD/puKB5c8DueV4U2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=A6DYKH+D;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CD1606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CD1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=A6DYKH+D
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-49d05d51553so33207435e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1798416891; x=1799021691; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ie+z193Jq+PpEhKH1K7niVZotjK2PpN3U/VXSR2y6vY=;
        b=A6DYKH+DO/pdBN+XB5V0IU15gZJnOLjZraCA56b/O6FgGkIroQSnIPDw48M+eigjc0
         LVslvL2Ov2+vgF5JhNXPH+O7MveYmeoR1NV6cUU3ZfZ6I1ytv7kKEnPms8dBKUCFvKp1
         oIWPkXauU2BpiY8sVhtbCEfFhKe3SzMGCznuCWKrrIuAfr82fgNN8H8MT7mQo5Ou48bf
         j7DiwzvVbZ/4JdKa8v7/NfEfomezlzMcC5WfQBk9b2ThTUjK9UOhp+k0a1ZM4DIDi1Gl
         jCcyP2wROh2/Tda3146/Bx4JybnwkQStzpTYmMpv285FCLQR6uwSOkb2MgcehvrKQo8Y
         VpFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798416891; x=1799021691;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ie+z193Jq+PpEhKH1K7niVZotjK2PpN3U/VXSR2y6vY=;
        b=jnTrK9UzW+uV2IF5r0DAFsbjPZmlF7fdqH3P1rbw05kOazhswaGF/VvU6tMrZ6fU1q
         UObLk+KKdii/32+Qy8idok5/Iorha8qa+JpsF0jmunLaubbeMPuMfkEyoDsseCojE//j
         fDk8Jbv4SLlA9fSibHj7HxMLgU+4qwJvn+YKZtuzAGO4NYdIt3xFIXONkscusGCDeuUm
         btV77YZqOYU+eNYVQPONeIMBvYvnns4ZiAUjWOs8AeVtpJ6BsMAiz3a7z8mRY2IIo2gP
         teaC2jAyS5jysVFNSTMMmlVWC+M63gkWKyFJ5J+pZHW62lHVvhUVJWhy4DiJ3iQwcFg3
         63sA==
X-Forwarded-Encrypted: i=1; AL+hErGM05rjXcvBdEc30jp4vw6L03LFQnfjd2f6Kc7gPiX+yREn90SCHNT5AqhiOQCr7LkrmRdF/YNJ71A7sxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHmAB68CsW8bZWhwo7jK3Z7MFtXCkXfguqQLdmoc0mtSN8BFpj
	j2y2zG7mWsmcsd8Jbz/ozL8ZSXPlWzbBB6PMQ71BkTrFCLci7jjJswULI5XSbLUQz2mUer3dRFM
	NVYm5ZLWk86Xcz6U=
X-Gm-Gg: AZFdTZdq/Q867/rXcwMphg2zqc0NMoYKrHBxEuDBIXZ0Qp+ajmdaZ67Rfs4/9uQr8zs
	KZMe03VG+XAT2Kp/V2GhuK7Est7pWhXdAfMWD+d38j+rukwtQybKGcAd7uRMX+Csc1TU3Q4YUy9
	4NSpZ75rr7qkWBgH2yzYusqnUpc0n/+xPpfhnWOxjt+AqdIArgxtNQQASpOAST0ucV7BqG8zD04
	OzYY8UgX0VDL6IodimsouJGDvZz/m6gXOIdoKW+kzsiVNEVYf7PeCgFJ5IPqA9LFKjSGyioQ7Da
	mEgvXOM24d//kfAxPGPuA43KKy0zml5btBlZL35LznKTv46ivtXI5vep5ONl2pDa8qrS57sKJMz
	j6Noal8oy2M7KbT5/d3jo+CsFQvooZZrVuTXHO2328wQuPwsfP1+sHQ9dRNYiKrl0i6UspKU5RA
	X3RzQnRTUE52C1dZtb3YDpA60bW/B5xONOMZ/B7DF0PmKc2p85YYrth40hjfMDHCOX0P6S/jaK1
	tdRIQJSkbzU2/UlmdLe0/XbaCqswig8jGS63r/omSG39llTy0M5x6YXzfVEgClpEwOA3QxlwvAY
	tY2N2nA70nYSh7upNfMeZE3OUaR5WMDsx3ptVwLRL2jRxmBEv4zUd7AIq0tDxKl2
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdcf8e81ecmr294401385e9.33.1798416890980;
        Sun, 27 Dec 2026 16:14:50 -0800 (PST)
Received: from aerith ([37.38.24.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm593283375e9.8.2026.12.27.16.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:14:50 -0800 (PST)
Date: Mon, 28 Dec 2026 03:14:41 +0300
From: Qais Yousef <qyousef@layalina.io>
To: Chen Yu <yu.c.chen@intel.com>
Cc: Jirka Hladky <jhladky@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Tim Chen <tim.c.chen@linux.intel.com>, 
	Ingo Molnar <mingo@redhat.com>, Steven Rostedt <rostedt@goodmis.org>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Madadi Vineeth Reddy <vineethr@linux.ibm.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Hillf Danton <hdanton@sina.com>, Joe Mario <jmario@redhat.com>, 
	Jianyong Wu <jianyong.wu@outlook.com>, Yangyu Chen <cyy@cyyself.name>, 
	Tingyin Duan <tingyin.duan@gmail.com>, Vern Hao <vernhao@tencent.com>, Vern Hao <haoxing990@gmail.com>, 
	Adam Li <adamli@os.amperecomputing.com>, Aaron Lu <ziqianlu@bytedance.com>, Josh Don <joshdon@google.com>, 
	Gavin Guo <gavinguo@igalia.com>, Libo Chen <libchen@purestorage.com>, 
	linux-kernel@vger.kernel.org, Philip Auld <pauld@redhat.com>
Subject: Re: [Patch v4 17/22] sched/cache: Avoid cache-aware scheduling for
 memory-heavy processes
Message-ID: <azGiwrZiWZJ_LAvc@aerith>
References: <cover.1775065312.git.tim.c.chen@linux.intel.com>
 <339bb2636c7306e17540268a9295a8e673b92804.1775065312.git.tim.c.chen@linux.intel.com>
 <20260409124642.GC3126523@noisy.programming.kicks-ass.net>
 <a2d7e7b2-5a4c-48bc-b567-61e3cbd17786@intel.com>
 <20260410092057.GG3126523@noisy.programming.kicks-ass.net>
 <CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com>
 <ayHxcSaHvbidlrj8@aerith>
 <ayTg3TEJpdnHFrcg@chenyu-dev>
 <ayjIQHlB6HMrSlrT@aerith>
 <ayqMFdU6z9C8uAvB@chenyu-dev>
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
In-Reply-To: <ayqMFdU6z9C8uAvB@chenyu-dev>

On 12/22/26 22:41, Chen Yu wrote:
> Hi Qais,
> 
> On Mon, Dec 21, 2026 at 07:16:37AM +0000, Qais Yousef wrote:
> > On 12/18/26 15:29, Chen Yu wrote:
> > 
> > > > (focusing on Peter's last reply here)
> > > > 
> > > > So I really don't like the heuristic based approach and think that userspace
> > > > must opt-in if they care; and they can already use perf to figure out what
> > > > tasks they care about can benefit from tagging to let us know we should keep
> > > > them within the same LLC (or whatever cache level).
> > > >
> > > 
> > > Yes, user-provided hint is useful to make good decisions, and we are working
> > > on that[4]. That version aims to provide a generic helpers to allow different
> > > user space tool(including schedqos) to manipulate the tagging / parameters tuning.  
> > >  
> > > > I got some LLM help to get me through the cookie management in schedqos [1].
> > > > Paired with my proposal on generic schedqos interface [2] it should be possible
> > > > now to do something like below to write a simple config file to describe what
> > > > tasks within a process (or across processes) should be grouped together to stay
> > > > within the same LLC. I just didn't do the kernel part which needs a patch on
> > > > top of [2]; I gave some ideas in LPC talk on possible methods to describe this
> > > > [3].
> > > > 
> > > > Tim, Chen, interested in doing the kernel plumbing to see how we can delegate
> > > > the annotation (hopfully fully) to userspace and relief the kernel from
> > > > heuristics management that will ping-pong and defer to userspace to pick their
> > > > trade-offs with clear mechanisms? Nothing prevents us from writing a daemon on
> > > > top of that to auto create configs; 
> > > 
> > > Yes, we'd like to provide the choice for user space to decide whether to do aggregation
> > > and when to stop it, based on real-time statistics, either from the kernel (utilization,
> > > footprint) or from user space (perf). Meanwhile, the in-kernel strategy is also needed,
> > > as we gathered feedback during the past half year after cache-aware-scheduling was merged
> > > that end users might want to deploy cache-aware-scheduling without interfering with user
> > > space. It would be ideal if everything were transparent to the tenant.
> > 
> > My major concern is not specific to cache-aware. But what I'm seeing is that
> > scheduler have a lot of embedded policies that ping-pong and without pivoting
> > to creating mechanism for users to pick their trade-offs, we'll continue to
> > make our life difficult and encourage more to pivot to weird ways to get things
> > done.
> > 
> > What I am proposing should allow users to get the current kernel behavior since
> > it is all userspace policy. All it takes is adding something like this to the
> > config:
> > 
> > {
> > 	"*": {
> > 		"local_cookie": {
> > 			"qos": "SCHED_QOS_DATA_DEP",
> > 			"name": shared_mm"
> > 		}
> > 		"cookie": {
> > 			"qos": "SCHED_QOS_DATA_DEP",
> > 			"name": "shared_mm"
> > 		}
> > 	}
> > }
> > 
> > which I think will mimic what you've done, that is tag all tasks for the same
> > process by default. What they won't get is the heuristics. But this is where
> > I think things get fragile. And if someone doesn't want to be lazy, they need
> > to profile and identify what exactly needs to be tagged and use the same infra
> > to be more intentional. Heuristics in the kernel are embedded policy and end up
> > tying our hands in the long run since folks who give feedback get what they
> > want but that doesn't mean they represent the majority - we know the majority
> > is silent.
> >
> 
> Regarding the heuristics, and for Cache Aware Scheduling, there are:
> 
> H1. heuristics to choose which LLC or LLCs should be aggregated into
> H2. heuristics to avoid over-aggregation, via NUMA balancing statistics,
>     number of active threads, and average utilization.
>     H2.1 parameters to control how aggressively tasks should be aggregated.
> H3. heuristics to decide which tasks should be aggregated together, by default,
>     this is per process.
> 
> I assume you are talking about H3? H3 can be enhanced by tagging from user space, e.g., scheqos. Besides, H2.1 can also be set by user space per task.

The way I see QoS works in general as part of the multimodal wake up path we
tried to explain in last LPC, is that we need a hierarchy of decisions. Now
I know NUMA poses extra constraints but the essential idea is that we still
distribute based on load first then take QoS into account. Energy Aware
Scheduliing works like this and the new wake up based on latency that Vincent
is posting does the same. We search for the least loaded cpu that satisfies the
perf requirement then try to find the best one that suits this need.

With this regard, I don't see any of H1, H2 or H3 is needed. But NUMA is
special; I think if we make this opt-in we can afford to search harder at wake
up to match the recipe already used in other places. Part of the complexity you
have with the current approach is that you can't afford to make everything
slower. But if we make it opt-in; I think we can afford to make those tasks
spend more time at wake up without impacting the other tasks that don't care
about having best effort QoS guarantees like co-locating with a number of other
tasks.

I admit my knowledge on some NUMA internals is limited, that's why I am not
pushing too hard. But keen on finding an path to get the recipe to scale for
single or multi LLC systems. I had some discussions with Vincent about this, it
is not an easy problem, but should be doable.

> [ ... ]
>  
> > > I took a look at your current schedqos version at [1] and [2]. Generally, I
> > > agree that we can let schedqos group related tasks together. One question
> > > is about the cookie mechanism. In __setscheduler_sched_qos(), the cookie is
> > > provided by user space and set per task via:
> > > WRITE_ONCE(p->sched_qos.rampup_multiplier,
> > > 	    (unsigned int)attr->sched_qos_value);  
> > > 
> > > This raises a question we have discussed for a while: is it mandatory for
> > > user space to provide a specific cookie value? For a user-provided
> > > cookie value:
> > > 
> > > 1. It might not be universal in the system. Cache-Aware-Scheduling wants to
> > >    make this grouping mechanism generic. For users who are OK with deploying
> > >    "binaries that are executed from the shell and directly managed by the admin,"
> > >    letting the user provide the cookie is good. However, in some production
> > >    environments, it is hard to force the user to deploy "admin-only binaries."
> > 
> > You mean some production systems will not be able to execute a daemon like
> > schedqos to manage these cookies? Could you rephrase I don't think I get you.
> >
> 
> IMO technically there is nothing that prevents running a daemon. For some cloud
> users it needs some effort, because the host and the orchestration layer are
> usually managed by the cloud provider or a separate platform team. The users(BUs)
> who know which tasks share data only control their own containers, and don't have
> the privilege to deploy a daemon or set the cookies.

Hmm I need more help to fully understand this. I'll reach out offline to
understand more.

> 
> > > 
> > > 2. Even if the user is OK with deploying "admin-only binaries," the kernel has
> > >    to figure out which group of tasks share the same cookie. This looks like extra
> > >    sort/search/bind logic. So the issue is about how we can group tasks, cookie
> > >    tagging is just one method.
> > 
> > I don't understand you here either. Cookie is generic grouping and we leave the
> > reason of the grouping to the users. The mechanism is intended to help as many
> > QoS use cases, which cache dependency is one of them.
> > 
> > > 
> > >    On the contrary, currently in the kernel we already have a "cookie" for every
> > >    task: struct sched_cache_group. It is globally allocated dynamically at runtime,
> > >    and a task can join/leave a sched_cache_group freely. That is to say, the address
> > >    of a sched_cache_group is naturally a "cookie," just like core scheduling. With
> > >    this in hand, schedqos can group tasks directly, for example, by prctl() or
> > >    sched_setattr() [7]:
> > > 
> > >    /* task with pid_src joins the group of task with pid_dst */
> > >    prctl(PR_SCHED_CACHE, PR_SCHED_CACHE_SHARE_FROM, pid_dst, pid_src, PIDTYPE_PID);
> > >    so we don't need to deal with cookie in user space.
> > > 
> > >    Is it donable in scheqos to "tag" two tasks together via their PIDs without "cookie"
> > >    involved?
> > 
> > I think we differ in our goals here. You're focused on fixing cache aware
> > problems only, and I am trying to come up with a methodology to address your
> > problem and other similar problems. Note that I have seen issues where keeping
> > tasks on the same CPU to share L1/L2 is beneficial - and I'd love to see cache
> > aware work outside of NUMA systems. I fear there are many assumptions being
> > made currently on intended users and use cases. I see that it is complex topic
> > and we need to iterate incrementally on it - but if we don't have these goals
> > in mind it will not grow correctly IMHO.
> > 
> > We can create a global cookie that is system wide that anyone can join as
> > I gave the example of a global cookie - which are purely managed by userspace
> > relieving the kernel from extra complexity. The contract (based on the
> > discussion so far) is that only a single QoS manager will be allowed to run and
> > they will own taking care of managing the cookies etc. So it is possible to
> > create universal cookie for anyone to join (for cache awareness or any other
> > QoS) and by design all tasks within a process can be made to share the cookie
> > with the simple description I shared above. The difference is that the kernel
> > only cares about being told what you want and delegates to the userspace to
> > know what it is doing (ie: dictate the policy).
> 
> We are open to user-space tagging, but I was trying to figure out why a user-provided
> cookie is better than a user-provided PID. May I ask if the cookie is set on the task,
> how do you expect the kernel to deal with p->cookie? Is a group structure that shares
> the same cookie needed? I can imagine that an rhashtable might be needed - the kernel
> would need to find the corresponding group based on the hashed cookie, then:
>   struct sched_cache_group {
>       ...
>       struct sched_cache_key key;
>       struct rhash_head node;
>   };
> 
> That is to say, we can provide both PID-based tagging and user-provided cookie tagging,
> if the user wants to set the cookie by their own.

I wanted the infra of how cookie is passed to be generic for all QoS. But if
you find that the cookie passed to you instead of being the simple counter I've
done to pass a PID, we can work on this. I prefer to keep these implementation
details hidden in kernel space though if it is not imposing a big constraint.

I expected a simple LUT where cookie is used to index the group to be accessed.
Each process would have its own LUT. And for global groups that span processes,
you'd need a single global LUT. Each entry can be dynamically created. If
I missed something, yes a way to lookup is required in general.
