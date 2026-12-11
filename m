Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006865;
	b=tqFX3fE+0LU3aCOwOmQpa9gGNbSE3qTH3n/sZ3mSl0duQorqs90UETM8Zg0uz69kvBb3
	 fiPVr1n25bVKfOxJ8OF2/drKz1u9VbVAkgh68OGbn4gU8kEQIJ/3aJEkqPFIL+Pci0TAg
	 dxkRD5041k2BvQP21XCOwPL2kHlOQvQxX8Cu7VCv4Bi2eO7kHHIvq/HMklisTSJrTrIA5
	 LCFJH9fHepa1RyAzQqVT3ag7UbOx7ezhJ7vsTYVUWeikHoiS4FAoLfTm7T61QLS3Oiw+A
	 ZlASAV45ar8Tsi+R7kCmYZAWLmHDipVlWCjCfWvJp4yrp9qqXvmwB+MccCB1BEs7sHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006865;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=G55ull1z0SzmZhelCO1K1+jPTDrT5sWQoiTfyES8yPU=;
	b=aqnPuxyuIkiYA3yrr+lgnZgXstWyoZ7oFu8sKRT2uF9tNfwDKmn+W5i+ZQi8OPtBiWhU
	 YBl5RcLIUSDDEpxoccZ51zL2Fjo98dh1udyNi8cnffBqKUj2n2ZiZ4JtOTORm6Wi2XJLk
	 SdKSExZk0Xf44XdFOcNVpWvwIvkVRiYQ0L+xPaMNxv6neCA6OC66We0bmj3ANCgupnJcf
	 K1uTTJYaG5NeAzOrteWNNv1j1VONBpNhnYk+/vI3FbO3sNy6xziktLwR2Er2AskkrFCwt
	 ogkJbM356+GvevE4dJKJo5Hi+Hk9iFjLR3QsFoNIFP+yVwOstGpVeS4RkJJp2f1wTSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Kv6bCQCd;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357E7606A336
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357E7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Kv6bCQCd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=G55ull1z0SzmZhelCO1K1+jPTDrT5sWQoiTfyES8yPU=; b=Kv6bCQCdg2xRXpi3na59EFmKZv
	5TzUjviHaWZqHvYs2rOLU3q3OzaxS90adetbGJf6JVJgBvol+zCa1DBBqqb5dK1fknoDfmdr37kMM
	g9iBBykR3mvMfuutHBGULyyU340EW3r3sJcet+lE7aXIh9xlTKqMNlIFkrTrAgpXlfvQNsWaykMqM
	icNro9e+K5kxQcNx0tsk+CQBzC0pPKdiIaaRsvbl6VwO54tc7aT5o5w/qmZ+68E4kfg2EluqIdzfu
	3iKOm9P5xZrmdAIL6MffrbbP0pOPLIUp8QcqI7Xjb89TM5j0DCvesc1VWN1iltY8S1UIQaiv6rOWt
	WLsgpzbA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3ZL-00000002q1Q-1LhX;
	Fri, 11 Dec 2026 16:34:03 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id D95EF300756; Fri, 11 Dec 2026 17:34:00 +0100 (CET)
Date: Fri, 11 Dec 2026 17:34:00 +0100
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
Message-ID: <20261211163400.GF2668804@noisy.programming.kicks-ass.net>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-15-jstultz@google.com>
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
In-Reply-To: <20261202035248.1210026-15-jstultz@google.com>

On Wed, Dec 02, 2026 at 03:52:42AM +0000, John Stultz wrote:
> From: Peter Zijlstra <peterz@infradead.org>
> 
> If the blocked_on chain resolves to a sleeping owner, deactivate
> the donor task, and enqueue it on the sleeping owner task.
> Then re-activate it later when the owner is woken up.
> 
> NOTE: This has been particularly challenging to get working
> properly, and some of the locking is particularly awkward. I'd
> very much appreciate review and feedback for ways to simplify
> this.


Right, as you promised this patch hurt my brain ;-)

I think there's a ton of races. Notably by activate_blocked_waiters()
before the task itself is enqueued, you can get into the situation where
those blocked waiters get selected before the runnable task (which is
still stuck on the wake_list) and then they get put on the
blocked_waiters list again.

Then by the time sched_ttwu_pending() comes along, it will enqueue the
'real' task, but not check for blocked waiters again.


Additionally, I think the wrapping in activate_task() is overly broad.
activate_task is used for things like migrations, and those should not
affect any of this.

The only thing that *should* affect this is ttwu_do_activate(), where an
actual blocked task (!on_rq) is put back, at that point do we need to go
drain the stuff (this extends to the woken thing, waking current or
on_rq stuff should not have waiters -- although I might have forgotten
about sched_delayed -- so I cleaned that up too).


activate_blocked_waiters() itself hurts my brain; what should be a
straight forward stack based DFS is not (fixed that).

Anyway, per the previous complaint, I tried moving it to where the
actual task activation lives, that puts it under rq->lock. That has the
obvious advantage that the real task and all its waiters get enqueued in
the same rq->lock section, so no intermediate state is available to
'confuse' things.

The immediate down-side is that well, its under rq->lock and you cannot
use pi->lock to close ttwu() races. So I had a wee ponder there.

Previously I think you had blocked_lock in ttwu(), which is tempting. I
settled on something lockless, which I also don't like, but it might be
the least worst of everything I could come up with.

Anyway, I poked at it for 2 days, it boots, it doesn't insta crash, but
I also didn't do very much with it, so it might be horribly broken.

Whichever way around, I need a break, good thing its Friday :-)

I pushed the stack I ended up with out to queue.git/sched/proxy, also
find below the 'improved' version of this here patch.



---

--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1273,6 +1273,11 @@ struct task_struct {
 
 	struct mutex			*blocked_on;	/* lock we're blocked on */
 	raw_spinlock_t			blocked_lock;
+#ifdef CONFIG_SCHED_PROXY_EXEC
+	struct list_head		blocked_head;  /* tasks blocked on this task */
+	struct list_head		blocked_node;  /* our entry on someone elses blocked_head */
+	struct task_struct		*sleeping_owner; /* task our blocked_node is enqueued on */
+#endif
 
 	/*
 	 * The task that is boosting this task; a back link for the current
--- a/include/linux/sched/task.h
+++ b/include/linux/sched/task.h
@@ -160,6 +160,7 @@ static inline void put_task_struct(struc
 }
 
 DEFINE_FREE(put_task, struct task_struct *, if (_T) put_task_struct(_T))
+DEFINE_GUARD(get_task, struct task_struct *, get_task_struct(_T), put_task_struct(_T))
 
 static inline void put_task_struct_many(struct task_struct *t, int nr)
 {
--- a/init/init_task.c
+++ b/init/init_task.c
@@ -213,6 +213,11 @@ struct task_struct init_task __aligned(L
 						 &init_task.alloc_lock),
 #endif
 	.blocked_donor = NULL,
+#ifdef CONFIG_SCHED_PROXY_EXEC
+	.blocked_head = LIST_HEAD_INIT(init_task.blocked_head),
+	.blocked_node = LIST_HEAD_INIT(init_task.blocked_node),
+	.sleeping_owner = NULL,
+#endif
 #ifdef CONFIG_RT_MUTEXES
 	.pi_waiters	= RB_ROOT_CACHED,
 	.pi_top_task	= NULL,
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2272,6 +2272,11 @@ __latent_entropy struct task_struct *cop
 
 	p->blocked_on = NULL; /* not blocked yet */
 	p->blocked_donor = NULL; /* nobody is boosting p yet */
+#ifdef CONFIG_SCHED_PROXY_EXEC
+	INIT_LIST_HEAD(&p->blocked_head);
+	INIT_LIST_HEAD(&p->blocked_node);
+	p->sleeping_owner = NULL;
+#endif
 
 #ifdef CONFIG_BCACHE
 	p->sequential_io	= 0;
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -591,6 +591,9 @@ int task_llc(const struct task_struct *p
 	return per_cpu(sd_llc_id, task_cpu(p));
 }
 
+DEFINE_GUARD(inv_raw_spinlock, raw_spinlock_t *,
+	     raw_spin_unlock(_T), raw_spin_lock(_T));
+
 /*
  * Serialization rules:
  *
@@ -2268,6 +2271,62 @@ void activate_task(struct rq *rq, struct
 	ASSERT_EXCLUSIVE_WRITER(p->on_rq);
 }
 
+#ifdef CONFIG_SCHED_PROXY_EXEC
+static inline
+void __proxy_remove_from_sleeping_owner(struct task_struct *owner, struct task_struct *p)
+{
+	lockdep_assert_held(&owner->blocked_lock);
+
+	BUG_ON(p->sleeping_owner != owner);
+
+	list_del_init(&p->blocked_node);
+	WRITE_ONCE(p->sleeping_owner, NULL);
+	put_task_struct(owner); // matches get in proxy_enqueue_on_owner()
+	put_task_struct(p);	// matches get in proxy_enqueue_on_owner()
+}
+
+static inline struct task_struct *proxy_sleeping_owner(struct task_struct *p)
+{
+	return data_race(READ_ONCE(p->sleeping_owner));
+}
+
+static inline
+void proxy_remove_from_sleeping_owner(struct task_struct *owner, struct task_struct *p)
+{
+	for (;;) {
+		if (!owner)
+			return;
+
+		/*
+		 * __proxy_remove_from_sleeping_owner() does a put on owner to
+		 * match the get done in proxy_enqueue_on_owner(). If that put
+		 * is the last one and it frees owner, we'd be freeing a lock
+		 * we held. So get/put owner around its usage here to ensure
+		 * that doesn't happen.
+		 */
+		scoped_guard(get_task, owner) {
+			guard(raw_spinlock)(&owner->blocked_lock);
+
+			struct task_struct *tmp = proxy_sleeping_owner(p);
+			if (owner == tmp) {
+				__proxy_remove_from_sleeping_owner(owner, p);
+				return;
+			}
+			owner = tmp;
+		}
+	}
+}
+#else
+static __always_inline struct task_struct *proxy_sleeping_owner(struct task_struct *p)
+{
+	return NULL;
+}
+static __always_inline
+void proxy_remove_from_sleeping_owner(struct task_struct *owner, struct task_struct *p)
+{
+}
+#endif
+
 void deactivate_task(struct rq *rq, struct task_struct *p, int flags)
 {
 	WARN_ON_ONCE(flags & DEQUEUE_SLEEP);
@@ -2284,9 +2343,9 @@ void deactivate_task(struct rq *rq, stru
 }
 
 static bool dequeue_block_task(struct rq *rq, struct task_struct *p,
-			       unsigned long task_state)
+			       unsigned long task_state, int flags)
 {
-	int flags = DEQUEUE_NOCLOCK;
+	flags |= DEQUEUE_NOCLOCK;
 
 	p->sched_contributes_to_load =
 		(task_state & TASK_UNINTERRUPTIBLE) &&
@@ -2311,9 +2370,9 @@ static bool dequeue_block_task(struct rq
 	return dequeue_task(rq, p, DEQUEUE_SLEEP | flags);
 }
 
-static void block_task(struct rq *rq, struct task_struct *p, unsigned long task_state)
+static void block_task(struct rq *rq, struct task_struct *p, unsigned long task_state, int flags)
 {
-	if (dequeue_block_task(rq, p, task_state))
+	if (dequeue_block_task(rq, p, task_state, flags))
 		__block_task(rq, p);
 }
 
@@ -3818,6 +3877,16 @@ static inline void unblock_task(struct t
  */
 static inline void ttwu_do_wakeup(struct task_struct *p)
 {
+#ifdef CONFIG_SCHED_PROXY_EXEC
+	/*
+	 * proxy_enqueue_on_owner() is only called when !owner->on_rq and then
+	 * clears p->on_rq. At this point p->on_rq = 1, so either we don't yet
+	 * have/are sleeping or its already been drained.
+	 */
+	lockdep_assert(list_empty(&p->blocked_head));
+	lockdep_assert(!p->sleeping_owner);
+#endif
+
 	unblock_task(p);
 	WRITE_ONCE(p->__state, TASK_RUNNING);
 	trace_sched_wakeup(p);
@@ -3855,6 +3924,112 @@ static inline void proxy_reset_donor(str
 	resched_curr(rq);
 }
 
+static inline void proxy_set_task_cpu(struct task_struct *p, int cpu);
+
+static void activate_blocked_waiter(struct rq *rq, struct task_struct *p, int en_flags)
+{
+	/*
+	 * Held:
+	 *
+	 *   rq->lock
+	 *     owner->blocked_lock
+	 *
+	 * At this point we have:
+	 *
+	 *  p->sleeping_owner = owner
+	 *  p->on_rq = 0
+	 *
+	 * therefore ttwu() will hit proxy_remove_from_sleeping_owner() and
+	 * serialize on @owner->blocked_lock. If ttwu() preceded us, we'd have
+	 * been removed from the blocked_head and we'd not have gotten here.
+	 *
+	 * The post condition is:
+	 *
+	 *  p->sleeping_owner = NULL
+	 *  p->on_rq = 1
+	 *
+	 * therefore proxy_remove_from_sleeping_owner() will observe
+	 * !p->sleeping_owner once it acquires ->blocked_lock and no-op, it
+	 * will then continue and take ttwu_runnable().
+	 */
+	lockdep_assert_rq_held(rq);
+
+	if (task_cpu(p) != rq->cpu) {
+		en_flags |= ENQUEUE_MIGRATED;
+		psi_ttwu_dequeue(p);
+		proxy_set_task_cpu(p, rq->cpu);
+	}
+
+	/*
+	 * proxy_enqueue_on_owner() called block_task() which
+	 * increments nr_uninterruptible, so we need to reverse
+	 * that when we activate the blocked waiter
+	 */
+	if (p->sched_contributes_to_load)
+		rq->nr_uninterruptible--;
+
+	activate_task(rq, p, en_flags);
+	wakeup_preempt(rq, p, 0);
+}
+
+static void activate_blocked_waiters(struct rq *rq, struct task_struct *owner, int wake_flags)
+{
+	int en_flags = ENQUEUE_WAKEUP | ENQUEUE_NOCLOCK;
+	struct task_struct *p;
+	LIST_HEAD(stack);
+
+	if (!sched_proxy_exec())
+		return;
+
+	lockdep_assert_rq_held(rq);
+	lockdep_assert_held(&owner->blocked_lock);
+
+	if (list_empty(&owner->blocked_head))
+		return;
+
+	list_splice_tail_init(&owner->blocked_head, &stack);
+
+	/*
+	 * Now that owner is on_rq and we've 'stolen' all the waiters, drop
+	 * owner->blocked_lock to recursively wake the whole block graph.
+	 *
+	 * Notably we hold rq->lock over this entire ordeal such that there is
+	 * no concurrent scheduling to see half states and push tasks back on
+	 * the sleep list.
+	 *
+	 * Furthermore, since the primary @owner; the root of the block tree;
+	 * is now @owner->on_rq, no further sleepers will be enqueued. As
+	 * such, it is safe to drop @owner->blocked_lock.
+	 */
+	guard(inv_raw_spinlock)(&owner->blocked_lock);
+
+	owner = NULL;
+	while ((p = list_first_entry_or_null(&stack, struct task_struct, blocked_node))) {
+
+		if (owner != p->sleeping_owner) {
+			if (owner)
+				raw_spin_unlock(&owner->blocked_lock);
+			owner = p->sleeping_owner;
+			raw_spin_lock(&owner->blocked_lock);
+		}
+
+		list_splice_tail_init(&p->blocked_head, &stack);
+		activate_blocked_waiter(rq, p, en_flags);
+		/*
+		 * Now that p->on_rq, clear sleeping_owner and take us off the stack.
+		 *
+		 * See the ordering comment in ttwu() near
+		 * proxy_sleeping_owner().
+		 */
+		smp_wmb();
+		__proxy_remove_from_sleeping_owner(owner, p);
+	}
+	if (owner)
+		raw_spin_unlock(&owner->blocked_lock);
+}
+
+static inline struct task_struct *proxy_resched_idle(struct rq *rq);
+
 /*
  * Checks to see if task p has been proxy-migrated to another rq
  * and needs to be returned. If so, we deactivate the task here
@@ -3903,8 +4078,7 @@ static inline bool proxy_needs_return(st
 		if (task_current(rq, p))
 			return false;
 	}
-
-	dequeued = dequeue_block_task(rq, p, TASK_WAKING);
+	dequeued = dequeue_block_task(rq, p, TASK_WAKING, 0);
 
 	/*
 	 * Dequeue @p from its scheduling class before resetting rq->donor.
@@ -3921,11 +4095,43 @@ static inline bool proxy_needs_return(st
 		__block_task(rq, p);
 	return true;
 }
+
+static inline void ttwu_activate_task(struct rq *rq, struct task_struct *p,
+				      int en_flags, int wake_flags)
+{
+	/*
+	 * Serialize against find_proxy_task(); such that either it will see
+	 * its @owner (== our @p) as p->on_rq per the activate_task(), or we see
+	 * its enqueue for activate_blocked_waiters().
+	 *
+	 * Notably, since our @p (their @owner) is currently !p->on_rq, it
+	 * doesn't have a stable rq association, so holding rq->lock (as we
+	 * do) isn't in fact sufficient, find_proxy_task() could run on
+	 * another CPU, and had it found our @p as p->on_rq would have hit the
+	 * migration case.
+	 */
+	scoped_guard (raw_spinlock, &p->blocked_lock) {
+		activate_task(rq, p, en_flags);
+		wakeup_preempt(rq, p, wake_flags);
+		/*
+		 * Now that @p is activated, drain the blocked_waiters
+		 * and activate them all on this rq as well.
+		 */
+		activate_blocked_waiters(rq, p, wake_flags);
+	}
+}
 #else /* !CONFIG_SCHED_PROXY_EXEC */
 static inline bool proxy_needs_return(struct rq *rq, struct task_struct *p)
 {
 	return false;
 }
+
+static inline void ttwu_activate_task(struct rq *rq, struct task_struct *p,
+				      int en_flags, int wake_flags)
+{
+	activate_task(rq, p, en_flags);
+	wakeup_preempt(rq, p, wake_flags);
+}
 #endif /* CONFIG_SCHED_PROXY_EXEC */
 
 static void
@@ -3944,9 +4150,7 @@ ttwu_do_activate(struct rq *rq, struct t
 	if (wake_flags & WF_MIGRATED)
 		en_flags |= ENQUEUE_MIGRATED;
 
-	activate_task(rq, p, en_flags);
-	wakeup_preempt(rq, p, wake_flags);
-
+	ttwu_activate_task(rq, p, en_flags, wake_flags);
 	ttwu_do_wakeup(p);
 
 	if (p->sched_class->task_woken) {
@@ -4414,12 +4618,44 @@ int try_to_wake_up(struct task_struct *p
 	scoped_guard (raw_spinlock_irqsave, &p->pi_lock) {
 		smp_mb__after_spinlock();
 
+		struct task_struct *owner;
+
 		if (!ttwu_state_match(p, state, &success))
 			break;
 
 		trace_sched_waking(p);
 
 		/*
+		 * XXX not ideal, but this here allows
+		 * activate_blocked_waiter() to work without p->pi_lock, which
+		 * it must because it is under rq->lock.
+		 *
+		 *
+		 * proxy_enqueue_on_owner(q, p)		ttwu()
+		 *   STORE     p->sleeping_owner = q	  LOAD p->on_rq
+		 *   STORE-REL p->on_rq = 0               RMB
+		 *                                        LOAD p->sleeping_owner
+		 *
+		 *   ttwu() must either see sleeping_owner or see on_rq.
+		 *
+		 *
+		 * activate_blocked_waiter(p)		ttwu()
+		 *   STORE     p->cpu = C		  LOAD p->sleeping_owner
+		 *   WMB                                  RMB
+		 *   STORE     p->on_rq = 1		  LOAD p->on_rq
+		 *   WMB                                  RMB
+		 *   STORE     p->sleeping_owner = NULL   LOAD p->cpu
+		 *
+		 *   ttwu() must either see sleeping_owner and hit
+		 *   sleeping_owner->blocked_lock, or see p->on_rq and hit
+		 *   rq->lock.
+		 */
+		smp_rmb();
+		if ((owner = proxy_sleeping_owner(p))) {
+sleeping:		proxy_remove_from_sleeping_owner(owner, p);
+		}
+
+		/*
 		 * Ensure we load p->on_rq _after_ p->state, otherwise it would
 		 * be possible to, falsely, observe p->on_rq == 0 and get stuck
 		 * in smp_cond_load_acquire() below.
@@ -4470,6 +4706,9 @@ int try_to_wake_up(struct task_struct *p
 		 */
 		smp_acquire__after_ctrl_dep();
 
+		if ((owner = proxy_sleeping_owner(p)))
+			goto sleeping;
+
 		/*
 		 * We're doing the wakeup (@success == 1), they did a dequeue (p->on_rq
 		 * == 0), which means we need to do an enqueue, change p->state to
@@ -6921,7 +7160,7 @@ static bool try_to_block_task(struct rq
 	if (!should_block)
 		return false;
 
-	block_task(rq, p, task_state);
+	block_task(rq, p, task_state, 0);
 	return true;
 }
 
@@ -6968,7 +7207,7 @@ static void proxy_deactivate(struct rq *
 	 * need to be changed from next *before* we deactivate.
 	 */
 	proxy_resched_idle(rq);
-	block_task(rq, donor, state);
+	block_task(rq, donor, state, 0);
 }
 
 /*
@@ -6994,7 +7233,7 @@ void sched_proxy_block_task(struct rq *r
 		proxy_reset_donor(rq);
 
 	if (!p->se.sched_delayed)
-		block_task(rq, p, state);
+		block_task(rq, p, state, 0);
 
 	WARN_ON_ONCE(task_on_rq_queued(p) && !p->se.sched_delayed);
 }
@@ -7090,6 +7329,35 @@ static void proxy_migrate_task(struct rq
 	proxy_reacquire_rq_lock(rq, rf);
 }
 
+static void proxy_enqueue_on_owner(struct rq *rq, struct task_struct *owner,
+				   struct task_struct *p)
+{
+	lockdep_assert_rq_held(rq);
+	lockdep_assert_held(&owner->blocked_lock);
+	/*
+	 * activate_blocked_waiter() will pick them up and place them on
+	 * whatever rq @owner will run next.
+	 */
+	WARN_ON(p == owner);
+	WARN_ON(!p->on_rq);
+	WARN_ON(p->sleeping_owner);
+	get_task_struct(owner);
+	get_task_struct(p);
+	WRITE_ONCE(p->sleeping_owner, owner);
+	/*
+	 * ttwu_do_activate() must not have a chance to activate p
+	 * elsewhere before it's fully extricated from its old rq.
+	 */
+	list_add(&p->blocked_node, &owner->blocked_head);
+	proxy_resched_idle(rq);
+	/*
+	 * Explicitly pass DEQUEUE_SPECIAL to avoid tasks being
+	 * set sched_delayed and being unintentionally left on
+	 * the rq when enqueued on a sleeping owner.
+	 */
+	block_task(rq, p, READ_ONCE(p->__state), DEQUEUE_SPECIAL);
+}
+
 /*
  * Find runnable lock owner to proxy for mutex blocked donor
  *
@@ -7168,11 +7436,42 @@ find_proxy_task(struct rq *rq, struct ta
 		}
 
 		if (!READ_ONCE(owner->on_rq) || owner->se.sched_delayed) {
-			/* XXX Don't handle blocked owners/delayed dequeue yet */
+			/*
+			 * rq->curr must not be added to the blocked_head list
+			 * or else ttwu_do_activate could enqueue it elsewhere
+			 * before it switches out here. The approach to avoid
+			 * this is the same as in the migrate_task case.
+			 */
 			if (curr_in_chain)
 				goto resched_idle;
-			__clear_task_blocked_on(p, NULL);
-			goto deactivate;
+
+			WARN_ON(owner == p);
+
+			/*
+			 * If !@owner->on_rq, holding @rq->lock will not pin
+			 * the task, so we cannot drop @mutex->wait_lock until
+			 * we're sure its a blocked task on this rq.
+			 *
+			 * Conversely @p->on_rq is non-zero, otherwise the
+			 * for-loop would have terminated earlier, therefore
+			 * holding @rq->lock does pin @p.
+			 *
+			 * We use @owner->blocked_lock both to serialize
+			 * against ttwu_do_activate() and to protect
+			 * owner->blocked_list. Either we see its new
+			 * owner->on_rq or it will see our list_add().
+			 *
+			 * Before actually adding to the sleeping owner,
+			 * double check we didn't race with an owner wakeup
+			 * before grabbing the owner's blocked_lock.
+			 */
+			scoped_guard (inv_raw_spinlock, &p->blocked_lock) {
+				guard(raw_spinlock)(&owner->blocked_lock);
+				if (!READ_ONCE(owner->on_rq) || owner->se.sched_delayed)
+					proxy_enqueue_on_owner(rq, owner, p);
+			}
+
+			return NULL; /* retry task selection */
 		}
 
 		owner_cpu = task_cpu(owner);
