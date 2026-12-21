Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837411;
	b=5tIzJ28KofuQN3c1SbSDcejDe/TVwI42csQAZuJvB/KJzoRAPhng3qUu5C/YAorXRbgK
	 nYvPmARNZIQGe1H9sJb6PTZNEnBaCsqJ1rs/Z3pboVVwwD00GjSH2qBHCKTYKh6XQ3pRB
	 rTQkAWuMwSL/CmJm54gaptyPE5MpKYGsVL3vUazv4oIdsch9OCELR0NwW7gy1GYwID9kD
	 0SycGXX42Nbqzh4MPkpGEbG0TPVVZWy1sEOh7jpM+edq1skuT3+j7sfpMmwT208vBdfS2
	 Pb/roUxdgUcESXHXri76bEJiqM20WLBI5/NufFRRkWEyLjtoMH9nTTYf8y1zmMd/f7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=A7EJUTLN02Xo1D5mv86decttPcZLA8b+zK6PrHFP+gE=;
	b=tuscxkinSD/abg3Se7Bwow2WIcMX2hCxVpxwIMMwjdOK3UctpYLhep8fZk8HgpT89JH0
	 jllyn1qJGLyyucaUlwdg9GPDJsfoSPZuilohtSlbAffLzE9HtyJYFX7RhMVDtGgFPSJj1
	 Q+rRbJu5Up5fMbO0zzOGUaktTmvVVszejq2KB4SdR1266noKm246Z5eqccbEQoJBxpzt9
	 aZBl+kLm/IBocHHLpFqZi+FQfgJQrvfxLEXeCoreab8+ZSo4yib1i6XBvR3nkrUmbSLop
	 QQEXoYS2qnRn/Ur23TAxIzCfzJ8UB6kA85F0QszsQt0/rMjP92eeTBC+TftLbpPefgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BDb61W55;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3740606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3740606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BDb61W55
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso2276763f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1797837409; x=1798442209; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A7EJUTLN02Xo1D5mv86decttPcZLA8b+zK6PrHFP+gE=;
        b=BDb61W55nTJucK4p+JwhBstrLroWusMT6mWevpcEUUVyIT/a+MfaSFCe8aafVHaTQ4
         XZ8OIVplIdjaY4eoiH50eP017EJwH7WtH7nA5KlZ2eM72zzsukvRQ5TuxtP1wh3j9ntR
         hEOLG8oCCITL5LUU8R9xU1WOrjHZyY4QGjOwQNw4DnGzx3AdgepCSzXFU4HjH1oBtxqe
         eDnkaV6v4oJx2ZbaJNx3J3gaue9gir/hvx2URJbkaFe/1OaaDRTy+N2CtzFOJGSj+0LH
         tQiKKa/OqAhR2RkppCxqaky5DEsUgyte3In3duzSO28qUYq+8ai/JKIxVG+n/mR63P1Y
         kKXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797837409; x=1798442209;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A7EJUTLN02Xo1D5mv86decttPcZLA8b+zK6PrHFP+gE=;
        b=hT9e26zHZJYOkBRcTEUng1EgVBwrPnQFmTNZnOyHock9/jfPPyi+AtQbVlzmOP8c0a
         Ng5ysmYsZ0uWIcjv4o8CF2mA8rJKQ1nuDaM3qnNUEhnD+qhBL6t9Ri+tAORWQ0O7T7qI
         QDcdRL24dBRvKTA9hmG1ffKkQ8jbZEvqzvgyGjz2PqP6hmkyKzj0x1uxshDzUnRRZo/y
         EDbBNhUvZXsW+8JOVeD9iw/w+7BbRMMYhTa8kSGNF3waD08Mde9UCoId3+bDBoGfP3Jp
         DFSsqdlH2rFDOX5eRvX5cqQDTeQSuvzfsF2NhdEvzuvNIptRxBDeONcMj6Mmt0mCHxGf
         HsIw==
X-Forwarded-Encrypted: i=1; AL+hErGy0FCadNsniv2TnSRrNhbcs8Oo0XD1u2zzRJPjfhQdnA3HhFncNrPsR9zbcKnUYihh5o5vLEdQbyuUC0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeRh74qiIP+RZ1rawLzNXcjZOBx0r5UkbeWGKqWpABO4m1Ni6T
	GjNanihK5K/SUW6h45YAw6CsdIGgU+1CKPQu8GwpCs2CBlqaM0YXrpmEKeO6h+19u48=
X-Gm-Gg: AZFdTZf4gggYMd31u08AlKVU06XSBfAICPmtVATuUGWzL4udI3FpbEv1aVM/vFCKQLc
	8n67CZeh9VDAVysai1o5t9qxpT/YAn8DXArG2h1jm38PK6Tv/buoRylL1N/XGXeTXdCxl6CkK4o
	gn/vAfJUkZXmn3ki/6j7YYsLDrF2jFyXGOR7lPjn10MNk5+IHiCbeiQZsS3+EmWPvc8ZtmYXAPR
	K9cSzLoDFVC5vjcAoAsZQRG8MlDe/EmM5ImYVNB07qWvinNdY3ps3R+Z+IQAmcDIq52QtumwVsM
	teSCppmzBjlR0eQIj3YN/6SHIUlwNzSORLM9S1F3siXFTGWJ4eBncDLXF2nYByrCTz61AQ/S6Wu
	Lfmv/rmfMyz9iKVvqGU9OaHY5pAD9IAQ0F1MNckLMIV13R0w+WoqQU1UcWAerC5IYyJ/O86MRv6
	JcBifjVPhXoHMvnchncC/+xqT9FNSjYYwon4gDHKx0lQZF46wi+XTu2XTS5F1u8u9XYdmYfJLxs
	w9veOHMyrAYmEuVS5UsCtGbft8T3cY4wfOfbrmO9E53m8rwRzN9UDTlPXJJsYQGw6ScLd3QAgfO
	74syhEZt7YK+ytGg4iwfZEjAsXlU+D8cPTzQaMKyXTthwQ==
X-Received: by 2002:a05:6000:2504:b0:4ef:69d9:46b5 with SMTP id ffacd0b85a97d-4ef69e8893bmr6721654f8f.18.1797837409136;
        Sun, 20 Dec 2026 23:16:49 -0800 (PST)
Received: from aerith ([149.147.90.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd03dasm14149698f8f.55.2026.12.20.23.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:16:48 -0800 (PST)
Date: Mon, 21 Dec 2026 07:16:37 +0000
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
Message-ID: <ayjIQHlB6HMrSlrT@aerith>
References: <cover.1775065312.git.tim.c.chen@linux.intel.com>
 <339bb2636c7306e17540268a9295a8e673b92804.1775065312.git.tim.c.chen@linux.intel.com>
 <20260409124642.GC3126523@noisy.programming.kicks-ass.net>
 <a2d7e7b2-5a4c-48bc-b567-61e3cbd17786@intel.com>
 <20260410092057.GG3126523@noisy.programming.kicks-ass.net>
 <CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com>
 <ayHxcSaHvbidlrj8@aerith>
 <ayTg3TEJpdnHFrcg@chenyu-dev>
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
In-Reply-To: <ayTg3TEJpdnHFrcg@chenyu-dev>

On 12/18/26 15:29, Chen Yu wrote:

> > (focusing on Peter's last reply here)
> > 
> > So I really don't like the heuristic based approach and think that userspace
> > must opt-in if they care; and they can already use perf to figure out what
> > tasks they care about can benefit from tagging to let us know we should keep
> > them within the same LLC (or whatever cache level).
> >
> 
> Yes, user-provided hint is useful to make good decisions, and we are working
> on that[4]. That version aims to provide a generic helpers to allow different
> user space tool(including schedqos) to manipulate the tagging / parameters tuning.  
>  
> > I got some LLM help to get me through the cookie management in schedqos [1].
> > Paired with my proposal on generic schedqos interface [2] it should be possible
> > now to do something like below to write a simple config file to describe what
> > tasks within a process (or across processes) should be grouped together to stay
> > within the same LLC. I just didn't do the kernel part which needs a patch on
> > top of [2]; I gave some ideas in LPC talk on possible methods to describe this
> > [3].
> > 
> > Tim, Chen, interested in doing the kernel plumbing to see how we can delegate
> > the annotation (hopfully fully) to userspace and relief the kernel from
> > heuristics management that will ping-pong and defer to userspace to pick their
> > trade-offs with clear mechanisms? Nothing prevents us from writing a daemon on
> > top of that to auto create configs; 
> 
> Yes, we'd like to provide the choice for user space to decide whether to do aggregation
> and when to stop it, based on real-time statistics, either from the kernel (utilization,
> footprint) or from user space (perf). Meanwhile, the in-kernel strategy is also needed,
> as we gathered feedback during the past half year after cache-aware-scheduling was merged
> that end users might want to deploy cache-aware-scheduling without interfering with user
> space. It would be ideal if everything were transparent to the tenant.

My major concern is not specific to cache-aware. But what I'm seeing is that
scheduler have a lot of embedded policies that ping-pong and without pivoting
to creating mechanism for users to pick their trade-offs, we'll continue to
make our life difficult and encourage more to pivot to weird ways to get things
done.

What I am proposing should allow users to get the current kernel behavior since
it is all userspace policy. All it takes is adding something like this to the
config:

{
	"*": {
		"local_cookie": {
			"qos": "SCHED_QOS_DATA_DEP",
			"name": shared_mm"
		}
		"cookie": {
			"qos": "SCHED_QOS_DATA_DEP",
			"name": "shared_mm"
		}
	}
}

which I think will mimic what you've done, that is tag all tasks for the same
process by default. What they won't get is the heuristics. But this is where
I think things get fragile. And if someone doesn't want to be lazy, they need
to profile and identify what exactly needs to be tagged and use the same infra
to be more intentional. Heuristics in the kernel are embedded policy and end up
tying our hands in the long run since folks who give feedback get what they
want but that doesn't mean they represent the majority - we know the majority
is silent.

I will add support as part of group control in next steps for what it is worth
- so that tasks belonging to same cgroup can be tagged with a cookie by the
userspace daemon.

> 
> > I think it should be a simple run perf; run workload during activity of interest,
> > and figure out which tasks are working on the same data set and can benefit from
> > cache awareness and tag them.
> >
> 
> Yes, as we discussed previously, I was thinking that running perf c2c would be an option
> for finding the tasks that share data. The HITM events indicate writers and readers accessing
> the same cache line, and thus the same data set. So we can tag the writers and readers into
> the same group.
> 
> Besides that, although we can run perf c2c in user space, I also found that there is ongoing
> work to leverage perf events directly in kernel space, without user space involved. DAMON's
> access-aware monitoring [5][6] seems to develop that now. Maybe Cache-Aware-Scheduling could
> also leverage that (I'm trying to study that part).

In my view where this fails is that it assumes every workload running on the
system is important. From my experience in getting this QoS out of tree in
Android I can tell you that majority of the tasks in the system at most given
points of time are random noise and don't contribute to what perceived as
important operation for the user.

I think the PMU data can be useful in kernel to deal with reality that exists
on HMP system for a while where the cache is no longer the same across CPUs and
task placement matter. So I see a role, but not for cache locality. Rather for
scheduler to handle the heterogenous caching that exists on today's systems for
making better task placement as it assumes tasks are CPU bound and ignore
memory boundedness since it grew from UP to SMP; HMP systems were seen as odd
but with chiplets etc this reality is more common in several industries now.

>  
> > The top patch in schedqos has a hacky example using my rampup multiplier
> > proposal for easy testing the cookie is passed correctly. But a realistic one
> > might be something below (note you must define the global cookie iin
> > configs/global_cookies/$file.json)
> > 
> > 	{
> > 		"nginx": {
> > 			"qos": "QOS_USER_INTERACTIVE",
> > 			"local_cookies": [
> > 				{
> > 					"qos": "SCHED_QOS_DATA_DEP",
> > 					"name": "nginx_workers"
> > 				}
> > 			],
> > 			"cookie": {
> > 				"scope": "local",
> > 				"qos": "SCHED_QOS_DATA_DEP",
> > 				"name": "nginx_workers"
> > 			},
> > 			"thread_qos": {
> > 				"nginx-db*": {
> > 					"cookie": {
> > 						"scope": "global",
> > 						"qos": "SCHED_QOS_DATA_DEP",
> > 						"name": "nginx_postgres_cache"
> > 					}
> > 				}
> > 			}
> > 		},
> > 		"postgres": {
> > 			"qos": "QOS_USER_INTERACTIVE",
> > 			"cookie": {
> > 				"scope": "global",
> > 				"qos": "SCHED_QOS_DATA_DEP",
> > 				"name": "nginx_postgres_cache"
> > 			}
> > 		}
> > 	}
> > 
> > Note that after `sudo make install` and `sudo schedqos restart --daemon` the
> > new settings will apply. So you can iterate and test without having to restart
> > any workload. Simply update the configs and restart.
> > 
> > Also note that the description supports doing something similar to what you do
> > now which tag all tasks in a process with a cookie (which is what the example
> > above does by setting cookie in the "process" scope); but the smart way is to
> > use "thread_qos" to tag specific tasks that really benefit from locality and
> > avoid over committing. But the description is flexible so that the policy is
> > left to the users reaping the benefit or the broken pieces if they did it
> > wrong.
> > 
> > Would something like this help give the users what they need to solve their
> > problems? Once I have vetted this better (hopefully with your help to confirm
> > it works well) - I will add group support so that we can mirror cgroup and
> > allow custom policy based on groups which you mentioned in the past might be
> > important.
> > 
> 
> I took a look at your current schedqos version at [1] and [2]. Generally, I
> agree that we can let schedqos group related tasks together. One question
> is about the cookie mechanism. In __setscheduler_sched_qos(), the cookie is
> provided by user space and set per task via:
> WRITE_ONCE(p->sched_qos.rampup_multiplier,
> 	    (unsigned int)attr->sched_qos_value);  
> 
> This raises a question we have discussed for a while: is it mandatory for
> user space to provide a specific cookie value? For a user-provided
> cookie value:
> 
> 1. It might not be universal in the system. Cache-Aware-Scheduling wants to
>    make this grouping mechanism generic. For users who are OK with deploying
>    "binaries that are executed from the shell and directly managed by the admin,"
>    letting the user provide the cookie is good. However, in some production
>    environments, it is hard to force the user to deploy "admin-only binaries."

You mean some production systems will not be able to execute a daemon like
schedqos to manage these cookies? Could you rephrase I don't think I get you.

> 
> 2. Even if the user is OK with deploying "admin-only binaries," the kernel has
>    to figure out which group of tasks share the same cookie. This looks like extra
>    sort/search/bind logic. So the issue is about how we can group tasks, cookie
>    tagging is just one method.

I don't understand you here either. Cookie is generic grouping and we leave the
reason of the grouping to the users. The mechanism is intended to help as many
QoS use cases, which cache dependency is one of them.

> 
>    On the contrary, currently in the kernel we already have a "cookie" for every
>    task: struct sched_cache_group. It is globally allocated dynamically at runtime,
>    and a task can join/leave a sched_cache_group freely. That is to say, the address
>    of a sched_cache_group is naturally a "cookie," just like core scheduling. With
>    this in hand, schedqos can group tasks directly, for example, by prctl() or
>    sched_setattr() [7]:
> 
>    /* task with pid_src joins the group of task with pid_dst */
>    prctl(PR_SCHED_CACHE, PR_SCHED_CACHE_SHARE_FROM, pid_dst, pid_src, PIDTYPE_PID);
>    so we don't need to deal with cookie in user space.
> 
>    Is it donable in scheqos to "tag" two tasks together via their PIDs without "cookie"
>    involved?

I think we differ in our goals here. You're focused on fixing cache aware
problems only, and I am trying to come up with a methodology to address your
problem and other similar problems. Note that I have seen issues where keeping
tasks on the same CPU to share L1/L2 is beneficial - and I'd love to see cache
aware work outside of NUMA systems. I fear there are many assumptions being
made currently on intended users and use cases. I see that it is complex topic
and we need to iterate incrementally on it - but if we don't have these goals
in mind it will not grow correctly IMHO.

We can create a global cookie that is system wide that anyone can join as
I gave the example of a global cookie - which are purely managed by userspace
relieving the kernel from extra complexity. The contract (based on the
discussion so far) is that only a single QoS manager will be allowed to run and
they will own taking care of managing the cookies etc. So it is possible to
create universal cookie for anyone to join (for cache awareness or any other
QoS) and by design all tasks within a process can be made to share the cookie
with the simple description I shared above. The difference is that the kernel
only cares about being told what you want and delegates to the userspace to
know what it is doing (ie: dictate the policy).
