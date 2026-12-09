Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830780;
	b=dXDkd3kRSiRd/Y8/PRKXnfnEJTjUBYj5Ka3ppT4eY4uxT4qq0OlVBsJoWu2nBXBqK0/p
	 +u/oPGycWUlW3e9S8oc+FwwMGcvpA0qM93pFMe1CRIeMCvH+WiNmrL27qg87qqFbjfRX5
	 S55mu2+3zf+ahxgfLXGr16oRx3hcOuSZdomL13OE2O+bzYtd5Cn1OrSoRjAi5x2GRN38V
	 kkiiAmb9HDV8zvGgaIPevJKoB5p4y01qqC0HiMg9YOt7AghigRfuYsLuXe0bst0n5dlBV
	 JfAty9aXtgaqUdZ0nZZ1qlgdt3afWfJ21IBfqaKCQzzAr5fkLH+4ZvUqTXJBlh2/t1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830780;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ojoI25mnZLbtKndPUkOJNMjb5WHbTrnttgwfB4fFdqc=;
	b=nhCUz8Y/l7u0/2RX4KJDjFIoUGEGB/2OA/mV+pAADIIHqIgi/o/oOMbIeU35RiQFOCu8
	 7OMpF6zNMjR8bmWvdvvFTIyxwO/szVFbsFckKE3bRTwHTX5J/S4VwfozfH5d1ZHRUe6+f
	 qk0RtIxfjWXpbrtVIBUWn0bZUVKgeSxSl937d+qbDRU101Lh7bBUCYjIlH6m1AOzL+jyt
	 kJCiUmGoivm5jsW3gmO8Fiyhgo8gxm2jKvsguZbaMXONI+YPe4n/ICr3VO0TX7+TcZ25p
	 8FFilZgm/tcBKLDnkSEjBezY31Q8iic+S4NZjHD7sD+DzISYndljoIkjiEV0XXznwAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=icMNwlfu;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09B2606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C09B2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=icMNwlfu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=ojoI25mnZLbtKndPUkOJNMjb5WHbTrnttgwfB4fFdqc=; b=icMNwlfu69zOyC2ry//GfITM+i
	IV44do5cEwSHE8vfB/7FE0beIa12LztY5EIqpw76Ffzkhi/Mmz+d629IBHC+54LldW4cqRd3Y19xd
	l3z/np8eNESurC/IUrvNPUjvGF5IAibdbk8G2Ihbu2XB7R8ua/XIaoewZZbaa19fB0b8LjNtgiT1f
	51wmc2oStLLoNiBXuUJO2Va41+QEd8FwGwl6ACy/rFp4hWyP9Pbjmicjuun5hE/aMUxwl+0Wjy0Ss
	wf43WEtIQdvRlflPEYhck80dndaaM+Q/KN04esHqYK0ap6kukl7yL6Q7S43htnS5X0FFH468KNnV5
	owd/+hxw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJlM-00000000qTA-2Znm;
	Wed, 09 Dec 2026 15:39:25 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 8DEF53003F4; Wed, 09 Dec 2026 16:39:22 +0100 (CET)
Date: Wed, 9 Dec 2026 16:39:22 +0100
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
Message-ID: <20261209153922.GG83911@noisy.programming.kicks-ass.net>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-6-jstultz@google.com>
 <20261209131253.GA2668804@noisy.programming.kicks-ass.net>
 <c738f803-ba97-413c-8e2c-3a80bb8c6ca8@efficios.com>
 <20261209143311.GU2883950@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261209143311.GU2883950@noisy.programming.kicks-ass.net>

On Wed, Dec 09, 2026 at 03:33:11PM +0100, Peter Zijlstra wrote:

> > > Changing the affinity of a blocked task like this should not affect
> > > anything as long as it is on the blocked chain. Such changes should only
> > > take effect once it wakes up again.
> > 
> > Agreed that it should not. Today it does. affine_move_task() skips
> > rq->donor, but it moves any other queued task that is not running. The
> > middle task of a chain is such a task.

> I'll dig through the affinity code. Mostly you appear to fight symptoms
> not address root cause.

Something like so?

--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3030,7 +3030,7 @@ static int affine_move_task(struct rq *r
 	 * current or previous affinity mask)
 	 */
 	if (cpumask_test_cpu(task_cpu(p), &p->cpus_mask) ||
-	    (task_current_donor(rq, p) && !task_current(rq, p))) {
+	    task_in_donor_chain(rq, p)) {
 		struct task_struct *push_task = NULL;
 
 		if ((flags & SCA_MIGRATE_ENABLE) &&
@@ -3871,7 +3871,7 @@ static inline bool proxy_needs_return(st
 	 * currently proxying, force a resched in case
 	 * the woken task p is in the current donor chain
 	 */
-	if (rq->donor != rq->curr)
+	if (task_in_donor_chain(rq, p))
 		resched_curr(rq);
 
 	/*
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index c6337416d03d..93bb98cff752 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2588,6 +2588,23 @@ static inline int task_current_donor(struct rq *rq, struct task_struct *p)
 	return rq->donor == p;
 }
 
+static inline bool task_in_donor_chain(struct rq *rq, struct task_struct *p)
+{
+	lockdep_assert_rq_held(rq);
+
+#ifdef CONFIG_SCHED_PROXY_EXEC
+	if (!sched_proxy_exec())
+		return false;
+
+	for (struct task_struct *d = rq->curr->blocked_donor;
+	     d; d = d->blocked_donor) {
+		if (d == p)
+			return true;
+	}
+#endif
+	return false;
+}
+
 static inline bool task_is_blocked(struct task_struct *p)
 {
 	if (!sched_proxy_exec())
