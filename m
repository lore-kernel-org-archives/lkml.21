Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006930;
	b=5lsOVP4hQWsBta6bNH9CSnrcm8TV1jqXfdVFoiqgr+spNRuYaHC4O1rGetfqOFrpxHW8
	 pem5i9FE6qINYvIxrKqBHX3wUJfxGWrRCP2Vi0gWXHCt46J4O/27xq0WCSClrs91v5ZdR
	 RKwUp4Q3VYEqJolYF3IRvICixtgetBdO0wJveMy9S918bmmvCNRJunkgPEkS95zLO8qcN
	 OIE3KKl6tEYCNWGTK/iVkqRfDvqUuE1kvj/qzOrsuXJ5qgLhMhzoo1v3cpgUEr+swQ/2i
	 t1ibkJeC01XNZk6oJ5gZR3rdSLcxF8I2nDCtnMxYID2iplgkyHyZfXbe+TOddEmEovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006930;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=80VRPZYVJUpqTUxBoVzElBJnfSZkv/4trE+5NjEwOvI=;
	b=RLpZ2fCKM4Sk0w9ZkGt15/+dNc+MIAGIB4B7JjnLoZRSXSbG5/sBo5M0JGzgxmvUzdNB
	 5j/eBL/1CgMbjjPiZDv8WgWwvZSFIKd3CJzbBxecMlb/sV3jKod+OCuj0KWCr8pZSTwqV
	 rvuM5nXFttOchpcGuMo3js7A5jvLzoOuE+qrt/zn3Z90m9dzlENF6rKaamxNXFLwZMxZE
	 6REA5/vMK9DgT8bh+e4+/ppZ250YyOVhZTa+MV0MU4xtQcJyAowjh1Y4tM3K70/jNhaBv
	 i7KxL28Eh3g5jzOnKkvWRYDYzew1Q+z6mcqTdw7RuePZMsl2OgVUfsr0URX+mCIFXjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ED9ep6sO;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B71F606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B71F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ED9ep6sO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=80VRPZYVJUpqTUxBoVzElBJnfSZkv/4trE+5NjEwOvI=; b=ED9ep6sOxnLgzKoGlqhpfZJJ1H
	w3Jd9sy9ZVBJHTrOqCEfoXvS+Sx9wfRTqWXFWu7hnU/tVHa2qBVfFgIKKrKmW9CdRBYGMFpHRDr4x
	wCh8NQggnIr2Go6PlA2gT3Gt1hCkMQ568hsWSFc0Yb29xp3EXgOXTPqdv7qjWMrSC/KJqZqbfEzyE
	SMdCyXFVu0QxjLcM9laO7xoiHEBYijG0w+O4sww7eUb1XFCJctUj1b2paiPghMKk0eGdHBXhyMFQ4
	2gSk6e6QYOcPKlPiRHKr767me1bO++VaOYiaqFP0hz2sqKFdjvc8xIgL1qVNVltLS2/Eg08y+BWu1
	O4O29Pyw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3aZ-00000002qDY-2eTm;
	Fri, 11 Dec 2026 16:35:21 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 1C39E300A9A; Fri, 11 Dec 2026 17:35:18 +0100 (CET)
Date: Fri, 11 Dec 2026 17:35:18 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: John Stultz <jstultz@google.com>
Cc: LKML <linux-kernel@vger.kernel.org>, Juri Lelli <juri.lelli@redhat.com>,
	Valentin Schneider <valentin.schneider@arm.com>,
	Connor O'Brien <connoro@google.com>, Ingo Molnar <mingo@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Thomas Gleixner <tglx@linutronix.de>,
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
Subject: Re: [PATCH v34 14/14] sched/proxy: Add deactivated (sleeping) owner
 handling to find_proxy_task()
Message-ID: <20261211163518.GT2669272@noisy.programming.kicks-ass.net>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-15-jstultz@google.com>
 <20261211163400.GF2668804@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261211163400.GF2668804@noisy.programming.kicks-ass.net>

On Fri, Dec 11, 2026 at 05:34:00PM +0100, Peter Zijlstra wrote:
> +static void activate_blocked_waiters(struct rq *rq, struct task_struct *owner, int wake_flags)
> +{
> +	int en_flags = ENQUEUE_WAKEUP | ENQUEUE_NOCLOCK;
> +	struct task_struct *p;
> +	LIST_HEAD(stack);
> +
> +	if (!sched_proxy_exec())
> +		return;
> +
> +	lockdep_assert_rq_held(rq);
> +	lockdep_assert_held(&owner->blocked_lock);
> +
> +	if (list_empty(&owner->blocked_head))
> +		return;
> +
> +	list_splice_tail_init(&owner->blocked_head, &stack);
> +
> +	/*
> +	 * Now that owner is on_rq and we've 'stolen' all the waiters, drop
> +	 * owner->blocked_lock to recursively wake the whole block graph.
> +	 *
> +	 * Notably we hold rq->lock over this entire ordeal such that there is
> +	 * no concurrent scheduling to see half states and push tasks back on
> +	 * the sleep list.
> +	 *
> +	 * Furthermore, since the primary @owner; the root of the block tree;
> +	 * is now @owner->on_rq, no further sleepers will be enqueued. As
> +	 * such, it is safe to drop @owner->blocked_lock.
> +	 */
> +	guard(inv_raw_spinlock)(&owner->blocked_lock);
> +
> +	owner = NULL;
> +	while ((p = list_first_entry_or_null(&stack, struct task_struct, blocked_node))) {
> +
> +		if (owner != p->sleeping_owner) {
> +			if (owner)
> +				raw_spin_unlock(&owner->blocked_lock);
> +			owner = p->sleeping_owner;
> +			raw_spin_lock(&owner->blocked_lock);

Ofc, right while sending it, I realize this might need to re-validate
p->sleeping_owner(). The task could have been stolen out from under us
or something.

> +		}
> +
> +		list_splice_tail_init(&p->blocked_head, &stack);
> +		activate_blocked_waiter(rq, p, en_flags);
> +		/*
> +		 * Now that p->on_rq, clear sleeping_owner and take us off the stack.
> +		 *
> +		 * See the ordering comment in ttwu() near
> +		 * proxy_sleeping_owner().
> +		 */
> +		smp_wmb();
> +		__proxy_remove_from_sleeping_owner(owner, p);
> +	}
> +	if (owner)
> +		raw_spin_unlock(&owner->blocked_lock);
> +}
