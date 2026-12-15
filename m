Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322134;
	b=bZ3DQa8LywYD/Yv8M2e6atoTdWzxWYZCIxsvi4dK1NUIIf8y0w03KFT1sFjztCxWBPA6
	 4wZTCxC/RVzewqixpxTVmGQwrp4GwUTUgkI96Mp55L6b9BOBpQ5gdtV0cov3UapAbWItL
	 Gv3bZJjqznPOahEihoWguW++1S/dnF2H3GqTF7sZLRs/XCCtzfZRzQYdERqW6RNBftWS6
	 lGtRlwvbRHMxF67O9jSfaGP9He6QxiAEh+x3pk9eVuqFsTycS/m2a8TY1Dt0shLjrFllE
	 VQIJoBg6u+SGxWN4ow/udpwhEgtrnr7Qhg+MqjodBgh6RyrMQ1suIdrnnVonRmruzUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PCqVdpZlX8HiF6zrUhqVIPt7wP37KvwLkxi5es116vM=;
	b=KDHW8mE+l55TSS8jqSvUYPo8AmE5o8+RdHqGv/rfzhiVRTX9rGTwb3gHHPdB5GD649vm
	 u3pHwZnLNl7UNt4YJeOlKqBBwMadvdY5lrzeKDhxJrM2dyRBKkXPHfuQbBJFjj+Fsbu/A
	 BvCgyIGBaPFuQpRZJqr9C2DEeLspjYhiLnmeebFf0hiwcZg0gZcvQmxiQUkghrQZFXXJg
	 7qxi61pYC5Zy1nFPcQ+M9bDraNqcB6wvvcAQI3DMYoDhOykPuXOhUfbOrLm5xWXSmjJiE
	 gjqXV5JxYuVd0O8Wxv5UCeDNC5yX2/92/1VzvK6Ty7lCxTTEAq9hapGbHhpAtDs1RaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iO4kIdZR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B974606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B974606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iO4kIdZR
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso430057a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:08:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322133; cv=none;
        d=google.com; s=arc-20260327;
        b=W2YXIyJgRj7tJInePn60b7yhu8QvUyB+dI5K8uKwbHscUj7Xd40cRZdyHF57BpGOmi
         l1rjMXVo3AyebpJx5sSrYc9bNtexg/RHTURA7yj/0HeZRF7qkqwtrqgWm3GGwMW/IZSJ
         /h7EZ52J+0gnnkCxGv417nZYeqI+gcKHmaotep9rqidclnQqej7v3nRY/MHrSk8BCRFu
         RMRLi2QpCpGe7K0dMaQauGC3ccAQiwlZK+oKyXSKXn0Mi1jYkxyv15YspHw1mMhQeDbY
         rDZLriBFoQsAZlpcmXd/9d89+zFLZ5jraiX7NZj0Gu0qh/PXp08uBvRcrXafOI2iCxHN
         K+ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PCqVdpZlX8HiF6zrUhqVIPt7wP37KvwLkxi5es116vM=;
        fh=GM67FbXYhReKaLOPgLCCwcEKa17ptp3yMTjTk09ZHro=;
        b=Liegy+pffyHouJWUKVyE2UEKVrZY+or06oQdc0roqtcFD4wDFabstkdiqIc60IQHJe
         icBzNla7W2IPLXHbterKGEtlhOZLwYku/6TUGSA3lsLmh8OWe4+4Z0A+yjtPp6P3heRd
         u40KEycxKcRfKD3IydPXSZ0pOi+6z6Q78enCN9uXDDpXaMYUVDrS38XsLkn0jf2fzDhZ
         BZ2lT3qrbego5i3Vp5Ci65D+SEqv1R4R/clHjRVmmN8eaYbSUpbw6DKv7Ru47UZTitJH
         vOtE3WeFEXs8z+P911/vzcTI3vJosCgvcqrelLDkqYcJL5eatBpG2HmmuvzgqgetbOQx
         nOsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797322133; x=1797926933; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PCqVdpZlX8HiF6zrUhqVIPt7wP37KvwLkxi5es116vM=;
        b=iO4kIdZRo66cd0qqjNmo/DxvfWGf4h103i9Cv3OzeeDCGRdFKz56SJCQnrPMytL5Yz
         BMbv/PIrcb4fiu4zFYJCP4IMQh8Laugs8+MC+OyEfXtDS3zHp9IH6EnQ1DnI5btSrnV2
         ebM8GpH4traKBRrcKcNa511X7Hm6iI5I1D7zl84FBsiqUrnpFHMrWGqJnBCIB5ZgPHba
         8KiSNYJk95bevRrvzEq+QU5v9cNO3ysUPwWfiB0cKOeU+25wj1Wm18vyNMjEsdu3G8MX
         PgEVFAZrXgGYy5jJvjIzL1jlNRhn7CoI4Dc/fGoqbWZfkNt5cESxPkI6wAAPDghxmiuX
         PS4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322133; x=1797926933;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PCqVdpZlX8HiF6zrUhqVIPt7wP37KvwLkxi5es116vM=;
        b=ouh+/QCTpAR6BouYqlDid66IKduh+do/aXCiFCLicPL1eTskoDKtHqA+VTxmEReEur
         S+zg4QK0KOT+3XEqPiwjN+AhrbHFv3PJwPnsSEqdosUe3+5iWxJkWNBM7KT8pGJZ2Gpq
         AoJ2T6ZUOnvkMn+0djXl4y1xLa1LCUokx71TAATIqwHv38GOuP9PBNhinHd9WsL+bu/0
         L1FSTrZBW3SQrwFhmYw7sOqgKM2GgxEHY+l7zv7GeaddCAAD20fP30NbKLXFKLGzbc/I
         c2XWNOlwXI7M1fszr58yU3JykAEuvYlNTE578VrokK+mjid5MezdfMffN7kR3N+meEKs
         N1DQ==
X-Forwarded-Encrypted: i=1; AL+hErEv+t1COc3uSF7vZ1csc/1d6hvzKbNrGzoab8f+ZDpma80OG1x65rTl6oFXD3lt1p4/vGwd/Fw554JsGh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxWvgVycOgqMQc8MTQ8WsA+pSozJ8hHuSMA6bNgVuNUSu583cg
	q8lFMZ3l2fjB7AceexNG49bbL89rN51Uu5+Mr6Dlcyq7H416fOG6FSEpp43e2Npn4idE+PfEM1M
	ELpZ3YFkwaRoJ2F0SgIgYQJ3DFPzTgy0DxXrQz1mJhw==
X-Gm-Gg: AZFdTZeCY0xAvcg6PKUXXyy7T7L2l8h7ggUwHXI86N7iIYf3W0gAOljvBKx8K6e7eQo
	oCC5Lp+zqSgr6JTchFQo0lrIx99oszLigXrNEfye1e+oDWZabYU0hPqEo8tWRqamllxq1fqBpp3
	l4fL+29BfbpvvT+m2eejPys15PTwmNJdPplYYO9pU4koV4yaCTgtPkR6fA31PV8Wn8kjyNld0Tc
	Y1u/XqRHfvv8AXCLiaOnJTV9rl137UrAHtSDitW0uw5zoN8PceFIbF2GqVk+0C+/PC8i4HRtvgm
	NIpFbhQ+2G6YoyBvStNuZSNQjLPI6sl2W3vx7I04lOwt4ZtQkyVKoqxM5BsXq/Z8o0p2r+lN1KZ
	ENL6x2gWEQViAUv98eudf6gIpSt3cU1Oz+mGWtaP3Xv1gzuuANMd9v3BAd6DCZNu/+76Wgw7sxb
	ZD9yDhmUDdtH0WUrw=
X-Received: by 2002:a05:6402:c6d3:10b0:6c5:93f7:418 with SMTP id
 4fb4d7f45d1cf-6c7f9ec0c6fmr432464a12.12.1797322132623; Tue, 15 Dec 2026
 00:08:52 -0800 (PST)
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
 <179731929377.1744988.9621805405919453119@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <179731929377.1744988.9621805405919453119@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 09:08:40 +0100
X-Gm-Features: Aa3M54pTKPGM7tATFks_jamC2rk_aTVxLQfAES5ibpkkI69WK8fICGHgIUtL8Xo
Message-ID: <CAKfTPtA_uxpTfm_F8rrhBL-yypKOukyyCU_OMWm0U60MtkvRNw@mail.gmail.com>
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
To: zhidao su <soolaugust@gmail.com>
Cc: Kayra Cizmeci <kayracizmeci@gmail.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Peter Zijlstra <peterz@infradead.org>, mingo@redhat.com, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 08:21, zhidao su <soolaugust@gmail.com> wrote:
>
> > +             /*
> > +              * Do not clear lag in clear_entity_local_lag() for
> > +              * an unthrottled task. It was throttled so it was
> > +              * waiting for CPU even when the CPU was idle.
> > +              */
> > +             p->se.vlag_seq = rq->cfs.idle_seq;
>
> Setting vlag_seq in tg_unthrottle_up() fixes the cross-CPU counter
> comparison, but it misses the rq->curr == rq->idle path added by patch 5.
> clear_entity_local_lag() tests rq->curr == rq->idle before it looks at
> vlag_seq, so if the throttled cfs_rq is the only fair workload on the CPU
> and the CPU reached idle while throttled, the unthrottled task still
> loses its lag. I tried this in a single-vCPU QEMU guest with cpu.max:
> the unthrottled task is enqueued with rq->curr == rq->idle and its vlag
> is still zeroed despite vlag_seq == idle_seq. If unthrottle should
> preserve lag as Prateek suggested, either the idle shortcut has to
> exempt this enqueue path, or clear_entity_local_lag() should know the
> task was throttled rather than sleeping (e.g. pass a flag / check
> p->throttled before tg_unthrottle_up clears it).
>
> For idle_seq itself, Tim's two cases suggest !rq->nr_running in
> __dequeue_task() is an incomplete proxy: it bumps on transient sole-task
> dequeue (sched_setattr/nice) and misses a fair task sleeping while RT/DL
> runs, where the CPU only goes idle when RT/DL leaves. Advancing the
> sequence when the fair class actually fails to pick a task would cover
> both, though the forced-idle case Sashiko pointed out (rq->curr ==
> rq->idle with fair tasks still queued) needs excluding.
>
> One thing I'm not sure about: was idle_seq tied to dequeue rather than
> the idle/pick transition to avoid a specific race, or is it just where
> the counter was easiest to bump?

It was the easiest and also fix the case when there are scx tasks
waiting to run. In this case, it's "idle" from a CFS PoV even though
we don't run idle task. But that's might be acceptable to inc the
idle_seq when setting idle task as the runnign one
