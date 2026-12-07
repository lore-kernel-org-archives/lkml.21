Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681331;
	b=yJ3D8JjwwqWS4bnJiNmHXkLQiDxa4ZRJa7YWV3SrqWWDbYray71XHfb1ay945V7RH+w7
	 9PjIb6RFQiXjjv/R+JrTd6nAdmbj+4QFmrzlFoCu1dsyS0RVIgEycw2F7rxshpIRbYp0C
	 /7haj3VeSiIgLzP5NVKXK5q/q6IpomKcppXrGIzvsJHWGSd4xHFBcaNRq9Oks7FcL3B70
	 72se6mWQcki+JzCVb8EnFaSYsSKZm3Dvr5ZumEc3+9FCzBXRjmsEMiGUIKfsW5LXk4kPt
	 5HydCnXwBiDqUFB4YHqjQAGbldFhAfj0as4Zou9GU1udJklT8v8U/z3EJVRUe2MbveQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681331;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RYUPaoZpY9Z7CYQPcgAMFN44iCW3ABnCcB/48wc/Qg4=;
	b=ubR7IuVYbUxyBqSoA9nTDrPZHVpt/FVXjgzI1vFlqNXVqb91Zdfrrv7Ut96QqO9nbLCb
	 hEn/jGYE3c0laKf09T9YBLuXd24J7qyW2yhwbEMDi1hH8jbZmbtG7aaSodFooRLFV2yLR
	 VBSArleWKOK2GnCCMLNSQsoBO/WcSLdR2x/EESX3FaKHvxXfdbpxCDJTNxY87CsJeiKim
	 cYPY8kZlUoB+nn5vJ5RmpSI/fL6taECuykkwruR8X6DzBka7nxZ1wgxhelzwnZ0cxeqpd
	 Q6yVbauuFkjraA0NIEhIhtT9BgAwLRmkK7119J6WgBBdFOauvn81itVUaEXrqwfCAFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=rBi9CJCv;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A116F606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A116F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=rBi9CJCv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681324;
	bh=RYUPaoZpY9Z7CYQPcgAMFN44iCW3ABnCcB/48wc/Qg4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rBi9CJCvKWAPtf/gcIE2OdzLcMYutJeu6Lax8EooWUtdzNqxrbrNELKM5wG/bAGCv
	 4GEeFEBnNphU0Lh6pT/nh2FlrPj0fUm7rZemc5Y20zOFdustra1JeSTMT7pbr80a35
	 /O3bHnsSF6Gx7HhqdLsew6NobNUip1vA8hwiLIslfB+tqFC9w0JTyo1PYd28nsXICU
	 sR5ilsAnGELsQpGUAovyS3CG/AZIxuqVLmrcpxYWgdYTmsWAug0srf4DI34Kz3UfCK
	 Mi3GYgNYS8Fms1AAjXszmikLqzf7+Z41MW1Bm5dHNfK5+ZTBhmXExvxr1JADP5SRJb
	 LHIdZPK3xE7kA==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7v6W6szbYL;
	Mon, 07 Dec 2026 17:08:43 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 08/39] sched/deadline: Keep the deadline of a departed constrained task
Date: Mon,  7 Dec 2026 17:08:26 -0500
Message-ID: <20261207220841.513911-3-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248143@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <65864008a1fdbd111bd0612860a4ccad3f4c7a75.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248143@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Can a race between inactive_task_timer() and task_non_contending() call
> dl_release_params() twice and wipe the preserved deadline?

Yes. The handler can start, then wait for the rq lock while the task
leaves the class. task_non_contending() then finds the timer active,
and releases the bandwidth at once. The handler then calls
dl_release_params() a second time. By then dl_deadline is 0, so
dl_is_implicit() is true, and the second call clears the deadline. The
window is short, unless the CPU of the handler stalls there, as a
preempted vCPU can. In v15, dl_release_params() will return when
dl_runtime is 0: the task was released already.

> When a throttled constrained task leaves SCHED_DEADLINE with an overrun,
> does inactive_task_timer() preserve the replenished next-period deadline
> with zero runtime?

Yes. After an overrun, the 0-lag time comes after the next period.
dl_task_timer() refills the departed task at that period, and the
release then keeps the new deadline with no runtime. A task that comes
back before that deadline has no runtime until the period after. The
loss falls on that task only: it cannot run more than its bandwidth.
The first known limit of patch 8 in the cover letter is a loss of the
same kind, from another cause. v15 will leave it as it is.

> Does switched_from_dl() immediately wipe the deadline that
> dl_release_params() just preserved for a queued constrained task?

Yes. That block tests dl_runtime to find a task boosted into the class.
A task that ends its job with sched_yield() stays queued and throttled
until its next period. If it leaves after its 0-lag time and comes back
before that period, it gets a new period at once. The new case
reenter_yielded_in_gap of deadline_bw_test reproduced this in a VM, in
20 of 20 runs.

In v15, switched_from_dl() will test dl_runtime before
task_non_contending().

> Can keeping a future dl_se->deadline with runtime == 0 break priority
> inheritance when the departed task is later boosted while asleep?

Yes, until the task first runs. A task boosted while asleep, that wakes
up before its kept deadline, is queued with that deadline and no
runtime. update_curr_dl_se() then refills it from the donor. Until
then, a task whose deadline comes before the kept one runs first, even
if the deadline of the donor is earlier still. The v12 review asked the
same about a task that never had a deadline policy. This patch adds a
second case: a departed task that kept its deadline. The v15 cover
letter will list it as a known limit of priority inheritance.

> Does retaining dl_se->deadline indefinitely without clearing it on re-entry
> corrupt period calculations when the task returns with a longer dl_period?

Not at the end of the series. At this patch, dl_next_period() still
subtracts the new dl_deadline from a deadline set with the old one.
"sched/deadline: Record the start of the period", later in this series,
adds period_start. "sched/deadline: Keep the debt of a task across a
change of parameters" then counts the next period from it. The task
then waits until period_start plus its new period. A task asleep in the
class waits the same after the same change: dl_setattr_place() spaces
the next period of a constrained task by its dl_period.

A task can come back with implicit parameters, and leave the class
again before it runs. Its bandwidth then stays counted until about that
next period. This errs on the safe side: the root domain counts too
much, never too little. It may refuse a task meanwhile. v15 will leave
it as it is.

> When a departed constrained task re-enters SCHED_DEADLINE before its
> preserved future deadline, does runtime == 0 let it run unbudgeted and
> trigger spurious overruns?

Mostly not. "sched/deadline: Keep the debt of a task across a change of
parameters", later in this series, throttles such a task at the enqueue
until its next period. One case remains. A task can come back with a
shorter period, after period_start plus the new period, but before its
kept deadline. Its next period has then begun, so the replenishment
timer cannot be armed. The task is queued with no runtime and its old
deadline. It runs until the next tick, and the next replenishment takes
the overrun back as a debt. Since its next period has begun, it should
get a new period at once. In v15, enqueue_dl_entity() will start one in
that case.

Thanks,

Mathieu
