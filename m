Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=gtPrgzwIfR71M9bYpYtZUj0yvNRTai1Mzky0QBDgBXpFgkMH6NwnheTxEisA7PACV2XR
	 nH/bbEGgCy1zBlz1tThtwfx6+wbXwb40YDJjm0Q3yTwcV+ZuA4BY8DZ4sVtfZbLxqYgki
	 N0Pc4npvWQRcq9RGWe3yEikBr34962bJvjJa2+MzMRibReRwENL/YJ3BEwPjB/4TNJ1tQ
	 pZUb+m34KGbae1k4AE0LMJkic+46yXZcbb9BiKv8wy8jo2n/rUlKDy4BaCn5jfapX9XLm
	 aQfJ0qDyVLoDNKB1UVd6dV+DQ9qBdiPhBMfeVpdjuDHByA80i6aXUMwqeyMluCDwnIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OPfMz1Jum0Iz+SwHnADP7cBDw/ZaGTsLKqMsJepFKi0=;
	b=ELrwU/jDNejMW97EG1L5FAp1wSf6ySEYYk69pT10MsdyYGfyhAOLKeiB45HRX7tWeu+h
	 yuDzC0/Dp3nEWfCK7a7HpExKKPuMs9+rQ8oJu3vYtzn2pf8wf54At223DTJF0TohwKSeC
	 vF2oynJ/yYKgeB6M3481myW0VdzhiCo5p1lUCbcebdD7/cI5mrosnePKZ/IVLv23DI8WQ
	 EzqcJLhW5pUUToCTe4j0IJTZCH2f8pbNkfabmuGL46/9pRZveZmXGVMFC1werD1Ve1syU
	 m2JvBIBDnHk3jGG9Caui2dMljxj3j04fLAahv1kx+iLGUXPfLConjcvzAGow2+qSiww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=AXUFNBC1;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBF0606A69E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEBF0606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=AXUFNBC1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459996;
	bh=OPfMz1Jum0Iz+SwHnADP7cBDw/ZaGTsLKqMsJepFKi0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AXUFNBC1RC0l+EiMuR5MvlZrROkQGd9VQj5w4zErGBXuSUWg9qjS/HBbKQSDC/sxV
	 N14302/ZeQrarNXG+QOgTNssAXI1IwawWz5AQH9I8wTsLZIuE0s+U7CrxJetRmTXcG
	 Z/TyxEBQZgjYU/sWb1Gb+rJHq5dhAF/WR2JHIk6f16fzUFJXc8Fe+DPxw6sNb/TmOA
	 LXYQCsV5+78DXPrs3T26klp6qgV0H6Ve0iclYheNeIHCJkJd88Q1NYtnOAMyVNvma/
	 0LNKrjZH3yzGBdJ9sGnEuCDcluxgAdOdfyp23NO5hrqCULmMz9S2YtRCemPJJpSQH3
	 G/tuf/KcA0C+A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6N4ltWzhMX;
	Wed, 16 Dec 2026 17:26:36 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 48/58] sched/deadline: Keep the debt of a task across a change of parameters
Date: Wed, 16 Dec 2026 17:26:21 -0500
Message-ID: <20261216222630.904622-27-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269145@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <bcc94406dc077164822c100a4d806e5d95c39dbc.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269145@kernel.org>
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

> Can this, together with dl_task_timer() and dl_release_params(),
> throttle a departed constrained task for an extra unused period when
> it re-enters SCHED_DEADLINE?

The reply to this question on v15 still holds. dl_task_timer() refills
the departed throttled task, and moves its period to the next one. The
release keeps that deadline. A task that comes back before it waits
until the end of a period it never ran in. Only the task itself is
affected. The cover letter lists this cause under Known limits.

> Is deriving release from *deadline - old_deadline valid after a PI
> boost and deboost?

No, it is not. After a deboost, the deadline can come from the relative
deadline of the donor. The release is then off by the difference of the
two relative deadlines. Only the task, and tasks that wait on its locks,
are affected. *start is not the release either: after a change that lets
the job go on, the next period and the job differ by design.

The next version will record the release in the task, when a period
starts. dl_setattr_place() will use that record. A boosted task refills
from its donor, so its own job keeps its release.

> Can adding up to DL_SETATTR_WAIT_MAX (2^62) to zerolag wrap past now +
> 2^63 and drop the task's debt?

The reply to this question on v15 still holds. The start of the period
stays within about DL_SETATTR_WAIT_MAX of now, and the term of an
overrun is capped at DL_SETATTR_WAIT_MAX too. A wrap needs both near
their caps. The period start gets near its cap only after about 10^9
changes of a constrained dl_deadline, at the default period limit. The
next version does not change this.

> Should this release + dl_period floor be guarded by (keep || used ||
> debt) like the constrained-job check right below it?

Yes, by reading. The comment states "Two releases are at least dl_period
apart" for every job. But a job that never ran put no demand in any
window, so the floor protects no other task. A sleeping task with a full
unused runtime then waits until release + dl_period at its wakeup. It
loses up to one dl_period of service. Only the task, and tasks that wait
on its locks, are affected. The next version will state it in the
message of this patch.

The rt_mutex part does not happen. A blocked task counts as awake. With
its runtime unused, it keeps no runtime only if its deadline under the
new parameters has passed. A blocked task with a passed deadline exists
on tip sched/core too.

> Can capping next at DL_SETATTR_WAIT_MAX (1ULL << 62, ~146 years)
> permanently pin struct task_struct and root-domain bandwidth after the
> task leaves SCHED_DEADLINE or exits?

Yes, by reading. The message of this patch states both parts. A task in
debt that leaves the class stays counted until the debt is repaid.
Repeated changes of a constrained dl_deadline delay the next period, and
only the cap bounds the delay. Together, the bandwidth and the
task_struct stay held as long as the delay. That needs CAP_SYS_NICE, and
about 10^9 pairs of changes at the default period limit. In the next
version, the message will also state that the bandwidth stays counted
during the delay.

> Can setting *deadline far in the future here overflow
> dl_entity_overflow() and update_dl_revised_wakeup(), breaking CBS
> throttling?

Yes. A debt counted at a tiny dl_runtime puts the deadline days ahead.
At the deboost, dl_entity_overflow() multiplies that time by dl_runtime.
The product sets the sign bit, and gives a false overflow. A constrained
task then gets its density times that time as runtime, up to about 4.9
hours.

The next version will fix it in two places. dl_entity_overflow() will
report no overflow when the deadline is at least dl_deadline ahead and
the product does not fit in an s64. And sched_setattr() on a boosted
task will record the parameters of the period it keeps. The first
enqueue after the deboost will fit that period to the new parameters, as
sched_setattr() does for a task that is not boosted. In the example, the
next period then comes 1.27s after the deboost, not 43 days.

> Can zeroing *runtime and pushing *deadline ahead for a sleeping task
> leave it unreplenished with its debt-delayed deadline if it is
> PI-boosted before waking up?

The reply to this question on v15 still holds. A boost that starts while
the task sleeps leaves its own deadline in place, and the debt moved
that deadline later. The task then waits longer behind tasks with an
earlier deadline. The cover letter lists it under Known limits.

> When dl_setattr_period() unthrottles a queued, non-running task, is
> push balancing or rescheduling missing?

The reply to this question on v15 still holds. The new period starts at
now, so the new deadline equals the old one only by chance. With a new
deadline, prio_changed_dl() reschedules the CPU when the task should
preempt. Nothing pushes the task to another CPU. A replenishment in
rt_mutex_setprio() has the same gap on tip sched/core. The next version
keeps it.

> Does reusing dl_new_params here misfit the period or leave a stale
> dl_new_params set across multi-step sched_setattr() calls?

The boosted part is fixed in the next version. sched_setattr() on a
boosted task will record the parameters of the period it keeps. A later
sched_setattr() fits the period with those, and so does the first
enqueue after the deboost.

The other parts hold as in the reply on v15, but for the release case
only at the first sched_setattr() after the release. That call sees an
old dl_runtime of 0, and leaves dl_new_params set. A second
sched_setattr() while the task still sleeps then fits the kept deadline
and period start as if they came from the parameters of the first call.
Only the task itself is affected. The next version does not change this.

Thanks,

Mathieu
