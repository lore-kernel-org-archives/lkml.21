Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904495;
	b=P+RBWkHG8+k7CYWPtMMiz8eAA4Ma/Jy02ul+lHKUW0vdEDP+VKGYnJKjY3F2KyAVnUYs
	 +cJQUgTjeTCRgek2t8mpKGb8uu3rV2BpgGjH+ns5EKL1PQlHlF8j5BbFETm9Bna9FXYKl
	 iE7qI1619F+1y8X+0JaCc6EWNhQb4XGo1lzgxT0oU6hoh1rs4La12lYwDTANrX0j7eHlf
	 PrQkDqmUujFoyLSa6rMrSezCQnwk9lUbm3fON+TZ9Z/SneusyAZRm+sVa385lZZJRGtb3
	 W+pc3tWVuDFmC/0/Q3U6gVQwaU8nTLuXPJJITjpcN/8EJWlHF+boFVLobed34ZrX/XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904495;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JNWS6uWNrTjxzbV5NwoPHoFT1RX/OmPVwC+ytpSIIzA=;
	b=gLoSgP/fUY16KK7EULNw7axClNkwVMYgMJLhT9vtRgpEHlyoY7S1fdb2FQcI2qoQ6zL9
	 f7AM07zMSK0TDYhZPckkdXxDqydVIpQpZeB/xaStkM1HgMMQ6brMiEcNNOJxnF8hKAZUl
	 gj/wbMJZi9x8pKu2HRZuCIle8JH/yKbhEpCDrEwJjaFbk/gyGPl5qMlR0oO6FPxqSiKUn
	 4Qr8G28RtAgYmkkjVbLLj5paYVlP4KPHKX2DmVFesgFBMN8tloTJM3NUHpflrhqHiushJ
	 KkS8ZYfAXDdUrljWe5l3GWHlBMnXQvs5AnX4oFSCnItvKkpIz2g13W9h+3NNFFXoqbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=uQOHyWQg;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C098D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C098D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=uQOHyWQg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=JNWS6uWNrTjxzbV5NwoPHoFT1RX/OmPVwC+ytpSIIzA=; b=uQOHyWQgtN8RuGYIK1vh7AJbjp
	gCjMY7LJaOwjEAS1gnbcUC2tQIfOrHGUAa4imzCAEkrfzaHoPrryA2b2o5/91TFeZfp7ZCxda42Jw
	Nm37BxGk+FWnjGbCEWUoUppZGfdwpDuSc8kkoMViSGUqLCJ+iFRPyZBSPkUTYzeGiohcEWLNOT07o
	+/Rr+HwS+mi/wImKtERLmL/UnLP+alQJ14r8aJkkvUzyOpYkhQxieNexRqPzb/KCsqogQzDa5W04a
	vyjnQGSLzkIIwoARU12wHIrGwbiiCtfLXqBdHXdrXjKGqMt9tuFp2AWh4a3FjgbCSTVbZJTj2hIgL
	FmLQ6Xyg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcwO-00000005C9s-2pA0;
	Thu, 10 Dec 2026 12:08:04 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 3C89C3004CD; Thu, 10 Dec 2026 13:08:04 +0100 (CET)
Date: Thu, 10 Dec 2026 13:08:04 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: John Stultz <jstultz@google.com>, LKML <linux-kernel@vger.kernel.org>,
	Yu-Che Cheng <giver@google.com>, Ingo Molnar <mingo@redhat.com>,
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
Subject: Re: [PATCH v34 13/14] rcu-tasks: Treat proxy-exec blocked tasks as
 voluntary sleeps
Message-ID: <20261210120804.GK2668564@noisy.programming.kicks-ass.net>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-14-jstultz@google.com>
 <fe8354c7-7076-414d-b45d-ba26f047ce42@amd.com>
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
In-Reply-To: <fe8354c7-7076-414d-b45d-ba26f047ce42@amd.com>

On Wed, Dec 02, 2026 at 01:11:47PM +0530, K Prateek Nayak wrote:
> > @@ -991,8 +992,22 @@ static bool rcu_tasks_is_holdout(struct task_struct *t)
> >  	 * traditional blocked state or get woken up without outside
> >  	 * dependencies), not considering it such should only affect timing.
> >  	 *
> > -	 * Be conservative for now and not include it.
> > +	 * So if proxy execution is not enabled, be conservative for now
> > +	 * and not include it.
> > +	 *
> > +	 * If proxy execution is enabled, lock blocked tasks may remain on
> > +	 * the runqueue, which could confuse this logic, making it seem to
> > +	 * be a holdout. So use is_blocked to detect this case.
> > +	 *
> > +	 * However, is_blocked also is set for DELAY_DEQUEUE, so with proxy
> > +	 * execution we *do* consider sched_delayed tasks to be quiescent
> > +	 *
> > +	 * In both cases, the is_blocked task voluntarily slept and has not
> > +	 * run since, so it cannot be within an RCU-tasks read-side critical
> > +	 * section.
> >  	 */
> > +	if (sched_proxy_exec() && READ_ONCE(t->is_blocked))
> > +		return false;
> 
> I think you can now replace the !p->on_rq check above with p->is_blocked
> directly - tasks going to sleep would have already cleared the holdout
> via:
> 
>   __schedule(SM_NONE)
>     rcu_note_context_switch()
>       rcu_tasks_qs()
>         rcu_tasks_classic_qs()
>           WRITE_ONCE((t)->rcu_tasks_holdout, false);
> 
> for the current GP. The p->on_rq gets set and p->is_blocked is cleared in
> the same IRQ disabled section so it should be equivalent.
> 
> P.S. rcu_note_context_switch() is done outside the rq_lock() so a task
> can clear its holdout and a concurrent ttwu_runnable() can win the rq_lock
> and wake it up before __schedule() grabs the rq_lock and tries to block
> the task.
> 
> I don't know if there is any dependency on rest of the wakeup path for
> se->sched_delayed to be considered special.
> 
> Peter, can you confirm if it is alright to just look at p->is_blocked for
> GP holdouts.

p->is_blocked is valid unconditionally, it is set on try_to_block_task()
and cleared on unblock_task(). This means it is true when the task has
hit schedule(), until the time it does wake_up_process()/ttwu().

This is what !p->on_rq *used* to mean, and seems to indeed be what RCU
wants.

So yes, I think we can simplify this to:

--- a/kernel/rcu/tasks.h
+++ b/kernel/rcu/tasks.h
@@ -982,7 +982,7 @@ static bool rcu_tasks_is_holdout(struct
 	int cpu;
 
 	/* Has the task been seen voluntarily sleeping? */
-	if (!READ_ONCE(t->on_rq))
+	if (READ_ONCE(t->is_blocked))
 		return false;
 
 	/*
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3810,7 +3810,7 @@ static inline void unblock_task(struct t
 		atomic_dec(&cpu_rq(p->iowait_cpu)->nr_iowait);
 	}
 
-	p->is_blocked = 0;
+	WRITE_ONCE(p->is_blocked, 0);
 }
 
 /*
@@ -6896,7 +6896,7 @@ static bool try_to_block_task(struct rq
 		return false;
 	}
 
-	p->is_blocked = 1;
+	WRITE_ONCE(p->is_blocked, 1);
 
 	if (p->in_iowait) {
 		p->iowait_cpu = cpu_of(rq);
