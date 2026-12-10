Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895596;
	b=KHDT47Qg6NJVGCh9KAZyeSUEMYA+byGke0Fx0tVHvUGX0vtZHTfsZi6t9wwPsMSzTJu1
	 tFqx6QGBDAUDg9Q9FsblJYDo0FfM0DAxW1YOHLA13SPpPetmUWT96XyjZYJGUAYUViss/
	 vC6MLq4stBqHAs3Cp3094Hx2WOIiupl7XNAJN1h4moPQTWg094nBaM+E6CbKKIlsF00io
	 dM3EuyGiyMHg+SjBSFn719HOEtcmHTGnBkG02Vty01B4KMKlTPdTwtLch8nRPREP8y5Ts
	 +1Ql31wNZF30OB1zaDg5taxjzK8JqcNoG/e/TD0PilXGVVC6wgS2BVdikYbY63gqjzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895596;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=X4BcsDmS7l32ZAjUc5p/QSH5AtIP9WhgzmTR8xINeVk=;
	b=hLiU3vyfV7gclP5QBUbL56cESjyiLne7HiFiAvSsrJXH40URT5ORJwGgC7jJHBLS+zQr
	 LGnkw6FUYspLhHepXsWUVWQtB9anTYp32IJc2kkTFUTQjn7Ach1MAhPJ9o6qOsC5RA723
	 2R4Nl2inkibgxyXqzyjqgmlMysWCcUDLti7cqjC8P6i2ualH7iDP+9CnMJyzZgZmppxrw
	 H+g9f6I0AWJuW92RMbQ97wCYmoO8b0mD/hXF6v64seswdLH3z1+zaWvSWhZreMIjgRTeQ
	 8KNwSe8+U6xH/A8ygJvmvlyQLeg6cgUw86d5acSfo+NTpasNY0F/heA35OQqUbWwsmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=q5aX9uo0;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFE8606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CFE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=q5aX9uo0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=X4BcsDmS7l32ZAjUc5p/QSH5AtIP9WhgzmTR8xINeVk=; b=q5aX9uo0SdJo+hHam+kqLooSqi
	NnmSSJL7KBA33ilqQqkNyFTti9XxrmuBkf+PH1lF+tqBOdDVNjEmp1rpbCab5MJk5ZC74rg++7rIr
	rtJsJVcSj61Zia0pgkOQE2tvxBKk6Pu3/lL+yWenekHxAOySGP6Ae4zEM5Lc5utxMF4G+MbIbC7UZ
	OQHHbCqzd/41/W1Vm/2P+tJbVpvVf/VGWlo/kp0Frjhu6M3u3ZSm6RUzbzsrHwfaKPq52DFW0CFj3
	CygNoLHhPh8tNpDYIW0iDC8e5SJHnGV9O5/2GpxJK+W0jrmi8tgz08bdoASvfGf1mLQe6a77icgzX
	Azt+Ek1w==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbacn-00000001Ub2-3SEp;
	Thu, 10 Dec 2026 09:39:42 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id BCB7C3004CD; Thu, 10 Dec 2026 10:39:39 +0100 (CET)
Date: Thu, 10 Dec 2026 10:39:39 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: John Stultz <jstultz@google.com>, LKML <linux-kernel@vger.kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Thomas Gleixner <tglx@linutronix.de>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Suleiman Souhlal <suleiman@google.com>,
	Andrea Righi <arighi@nvidia.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Metin Kaya <Metin.Kaya@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Zimuzo Ezeozue <zezeozue@google.com>,
	Waiman Long <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Qais Yousef <qyousef@layalina.io>,
	Xuewen Yan <xuewen.yan94@gmail.com>,
	kuyo chang <kuyo.chang@mediatek.com>, hupu <hupu.gm@gmail.com>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>,
	Hui Su <sh_def@163.com>,
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>,
	kernel-team@android.com
Subject: Re: [PATCH v34 05/14] sched/proxy: Clear blocked_donor when the
 donor stops donating
Message-ID: <20261210093939.GC2668804@noisy.programming.kicks-ass.net>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-6-jstultz@google.com>
 <20261209131253.GA2668804@noisy.programming.kicks-ass.net>
 <c738f803-ba97-413c-8e2c-3a80bb8c6ca8@efficios.com>
 <20261209143311.GU2883950@noisy.programming.kicks-ass.net>
 <20261209153922.GG83911@noisy.programming.kicks-ass.net>
 <64b7c757-8e76-412a-abda-9caacbdcb994@efficios.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <64b7c757-8e76-412a-abda-9caacbdcb994@efficios.com>

On Wed, Dec 09, 2026 at 11:15:16AM -0500, Mathieu Desnoyers wrote:
> On 2026-12-09 10:39, Peter Zijlstra wrote:
> > Something like so?
> >
> > --- a/kernel/sched/core.c
> > +++ b/kernel/sched/core.c
> > @@ -3030,7 +3030,7 @@ static int affine_move_task(struct rq *r
> >  	 * current or previous affinity mask)
> >  	 */
> >  	if (cpumask_test_cpu(task_cpu(p), &p->cpus_mask) ||
> > -	    (task_current_donor(rq, p) && !task_current(rq, p))) {
> > +	    task_in_donor_chain(rq, p)) {
> 
> I tested it on v34 without patch 5, on a PREEMPT_LAZY kernel. I
> applied your wake-up hunk in ttwu_runnable(), where v34 has it. A

Ah, yeah, I moved it per discussion.

> debug check in __mutex_unlock_slowpath() counts each hand-off to a
> task which is not queued on this CPU. The test:

<snip test>

> Without your patch, the check fires in 27 of 30 rounds. D stays alive
> in this test, so the stale pointer does no harm here. With your patch,
> D stays on CPU 0, and the check never fires.

\o/

> With O and D SCHED_OTHER, your patch lets D run outside its mask. The
> unlock hands B to D and wakes it. D then runs on CPU 0 in 26 of 30
> rounds. Your patch leaves the move to the wake-up. But
> proxy_needs_return() keeps a SCHED_OTHER task in place when
> task_cpu(p) == p->wake_cpu, without a look at the mask. A FIFO D
> takes the full wake-up path and runs on CPU 1. From reading, v34
> already lets a SCHED_OTHER rq->donor run outside its mask.
> affine_move_task() leaves the donor in place too.
> 
> With this on top of your patch, D runs on CPU 1 in 30 of 30 rounds
> with both policies:
> 
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -4145,7 +4145,8 @@ static inline bool proxy_needs_return(struct rq *rq, struct task_struct *p)
>  	 * in-place wake-up skips all of that. So their tasks take the full
>  	 * wake-up path too.
>  	 */
> -	if (task_cpu(p) == p->wake_cpu && !rt_or_dl_task(p))
> +	if (task_cpu(p) == p->wake_cpu && !rt_or_dl_task(p) &&
> +	    cpumask_test_cpu(task_cpu(p), p->cpus_ptr))
>  		return false;
> 
>  	scoped_guard(raw_spinlock, &p->blocked_lock) {

Ah indeed, thanks!

> Your patch does not cover the class change. A move into sched_ext

Correct; I had not looked at that yet. I was looking at the affinity
stuff. Let me go grab Andrea's patches and see what all that ends up
looking like.

(Andrea; you were going to respin those, right?)

> takes the middle task of a chain off the runqueue with no reschedule.
> I ran the same test with scx_simple loaded, where T calls
> sched_setscheduler(D, SCHED_EXT) in place of sched_setaffinity(). With
> your patch and the hunk above, the check fires in 27 of 30 rounds.
> 
> With this on top, it never fires:
> 
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -7206,8 +7206,14 @@ void sched_proxy_block_task(struct rq *rq, struct task_struct *p)
>  	if (WARN_ON_ONCE(state == TASK_RUNNING))
>  		return;
> 
> +	/*
> +	 * A task in the middle of the donor chain leaves the runqueue too.
> +	 * Reschedule, so that the next pick walks the chain again.
> +	 */
>  	if (task_current_donor(rq, p))
>  		proxy_reset_donor(rq);
> +	else if (task_in_donor_chain(rq, p))
> +		resched_curr(rq);
> 
>  	if (!p->se.sched_delayed)
>  		block_task(rq, p, state, 0);
> 
> Andrea's series moves this code to sched_change_block_task(). The
> same reschedule would go there.

I are confused *again*; when I apply Andrea patches (and stomp on them
to make them fit); my sched_proxy_block_task() doesn't look like that.

> An alternative is one reschedule in dequeue_task(), when a blocked
> task is dequeued from a runqueue that runs a proxy. It would cover
> every path which takes a blocked task off the runqueue. I tested it
> for the affinity case only, before I had your patch.

sched_change_block_task() doesn't call dequeue. The task is dequeued in
sched_change_begin(), and we don't know until sched_change_end() whether
or not the target class will accept is_blocked. If not, then
switching_to() will return false and we fix up the state to a full
block.

I ended up with something like so:

--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -11445,6 +11445,13 @@ static void sched_change_block_task(stru
 	__block_task(rq, p);
 
 	ctx->queued = false;
+
+	/*
+	 * If the task is part of the current donor chain; reschedule now that
+	 * it is no longer eligible.
+	 */
+	if (task_in_donor_chain(rq, p))
+		resched_curr(rq);
 }
 
 void sched_change_end(struct sched_change_ctx *ctx)
