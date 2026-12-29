Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564652;
	b=G6iH6gv+zQdh/kQ9xvUTSH+613PUU4HVsAl8l0gRzrTg+FIO3FLJK7e1WtjMl3ez5lcJ
	 Kr4gbX5ci9gS/DRQ6lLdqk18AlA3uXHwf2boRxVcIrCklZNNg3am2ca5W9yAEcJYwTiCf
	 Qd8vTawj9NAjMTCtaWVisRMWE+T24CjRhRYARWLi3CLHcQ0wqpkiidFMNPgIA1PbmxaCg
	 5sn+eFaH1KIvX1tdD2ruso+jn5iOoG6Z0KVfWFJP2H9JDzFKkzj1hsjZ/se9RRaORd6Bc
	 o5FXB3rk1Mbbg3EITZJzHsIe4BU8sy1o1Dk4cgL/RXIADnkBJNteNR98mx+g/lj9Nvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564652;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=6BlRQD+6ul36cJG3iXMPA04n+snJTSM4RbDD8y7jIvk=;
	b=fad98IQSfuHcSkLtg9UW/jOFnE1xAbAGnk8+jWzj2Gsu67Gv96EoxTWhBV7rnsAOXnM5
	 kOIPQPhvT8UVvHhNNr6lZCgw864maJ9h+f+3Ij54oqsHuJhtk89CxwjTywUGVCrPfzkDn
	 bZA9rCnppOcsnSpcNsdPl+StsqKAxWe5Xm2+c8acK3qCu8VDPcS1U0PetBofZ1BE53rDJ
	 JFbKFV4e1wXAciXg8Kx0ITw7mcUhJFvYUyurPC9QBC1LVmGCQzmQunMt+6COqIMY93k+C
	 vpxOXqdV+QWIBSN2p5oBNYDQ+6d0TARlN0K6ZL8fh+DhX7X99Hyvxp8q3mpLhTu50Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+0r+toq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0EC606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+0r+toq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84CC71F000DB;
	Tue, 29 Dec 2026 17:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564652;
	bh=6BlRQD+6ul36cJG3iXMPA04n+snJTSM4RbDD8y7jIvk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T+0r+toqKFPuexJgkiNBrt8iROa3XInC7hY5mbc6Nz+MC/Sriu8FqS9rqfJzeqUkq
	 JocQ9P7C/+8jAjwv9SiAfkkWWAtSJCywHvUqGJXzV6adf8cVDZ6XdE8BvdxarqAtN+
	 Uw1Yn7q7dTws4GqjfNh0m3bmft7i6ns/a6g4MnZFcJFRdlAAELIFBpYMJsSKfkBeJ8
	 xbjD65R+tDbwhqGa9avKyqK3UpIfDKuerMeAbv9XO4IOog4jKbgqe3YdIWhzwOEUr9
	 7MGb5pTeJGnxVdbHPvd78J08LqIwY43Rmvx/QOmovbcGewLhoIfn05I7oYa6Nq8x7A
	 Gu6EoHGnj0X5A==
Date: Tue, 29 Dec 2026 18:17:28 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Kees Cook <kees@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Hildenbrand <david@kernel.org>,
	Rik van Riel <riel@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Ingo Molnar <mingo@kernel.org>,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH v2 4/4] sched/cputime: Include all pending vtime in the
 kcpustat readers
Message-ID: <azPrKOZ7IUWcyHfK@localhost.localdomain>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
 <20261223131830.478701-4-keisuke.nishimura@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261223131830.478701-4-keisuke.nishimura@inria.fr>

Le Wed, Dec 23, 2026 at 02:18:34PM +0100, Keisuke Nishimura a écrit :
> The kcpustat readers only include pending time for the current vtime
> state. For example, pending user time disappears from kcpustat when the
> task enters the kernel, so the reported values can go backwards.
> 
> Add all pending user, system, and guest time of the task running on the
> CPU.
> 
> This does not address the pending time of tasks that have been switched
> out, which is not visible in kcpustat until they run again.
> 
> This is based on the kcpustat part of Frederic's earlier proposal [1].
> 
> This bug was found with the help of verification and testing. I used
> coding agents to help write this patch.

So the problems are:

1) kcpustat can go backward because, depending on the context, subtick
   accumulation is included or not.

2) subtick deltas from tasks that are no longer on the CPU may have been
   included before but are not anymore.

The thing is, subtick deltas should always be ignored by kcpustat readers
because we never know on which CPUs they will eventually be accounted.

Would something like the below work?

Thanks!

diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 17f3cbd5d403..f24cc319c2d7 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -861,6 +861,10 @@ void thread_group_cputime_adjusted(struct task_struct *p, u64 *ut, u64 *st)
 #endif /* !CONFIG_VIRT_CPU_ACCOUNTING_NATIVE */
 
 #ifdef CONFIG_VIRT_CPU_ACCOUNTING_GEN
+
+/* Roughly 1 msecs */
+#define VTIME_FLUSH_THRESH BIT(20)
+
 static u64 vtime_delta(struct vtime *vtime)
 {
 	unsigned long long clock;
@@ -895,7 +899,7 @@ static void vtime_account_system(struct task_struct *tsk,
 				 struct vtime *vtime)
 {
 	vtime->stime += get_vtime_delta(vtime);
-	if (vtime->stime >= TICK_NSEC) {
+	if (vtime->stime >= VTIME_FLUSH_THRESH) {
 		account_system_time(tsk, irq_count(), vtime->stime);
 		vtime->stime = 0;
 	}
@@ -905,7 +909,7 @@ static void vtime_account_guest(struct task_struct *tsk,
 				struct vtime *vtime)
 {
 	vtime->gtime += get_vtime_delta(vtime);
-	if (vtime->gtime >= TICK_NSEC) {
+	if (vtime->gtime >= VTIME_FLUSH_THRESH) {
 		account_guest_time(tsk, vtime->gtime);
 		vtime->gtime = 0;
 	}
@@ -949,7 +953,7 @@ void vtime_user_exit(struct task_struct *tsk)
 
 	write_seqcount_begin(&vtime->seqcount);
 	vtime->utime += get_vtime_delta(vtime);
-	if (vtime->utime >= TICK_NSEC) {
+	if (vtime->utime >= VTIME_FLUSH_THRESH) {
 		account_user_time(tsk, vtime->utime);
 		vtime->utime = 0;
 	}
@@ -1141,6 +1145,7 @@ static int kcpustat_field_vtime(u64 *cpustat,
 {
 	struct vtime *vtime = &tsk->vtime;
 	unsigned int seq;
+	u64 delta = 0;
 
 	do {
 		int state;
@@ -1163,37 +1168,39 @@ static int kcpustat_field_vtime(u64 *cpustat,
 		switch (usage) {
 		case CPUTIME_SYSTEM:
 			if (state == VTIME_SYS)
-				*val += vtime->stime + vtime_delta(vtime);
+				delta = vtime->stime + vtime_delta(vtime);
 			break;
 		case CPUTIME_USER:
 			if (task_nice(tsk) <= 0)
-				*val += kcpustat_user_vtime(vtime);
+				delta = kcpustat_user_vtime(vtime);
 			break;
 		case CPUTIME_NICE:
 			if (task_nice(tsk) > 0)
-				*val += kcpustat_user_vtime(vtime);
+				delta = kcpustat_user_vtime(vtime);
 			break;
 		case CPUTIME_GUEST:
 			if (state == VTIME_GUEST && task_nice(tsk) <= 0)
-				*val += vtime->gtime + vtime_delta(vtime);
+				delta = vtime->gtime + vtime_delta(vtime);
 			break;
 		case CPUTIME_GUEST_NICE:
 			if (state == VTIME_GUEST && task_nice(tsk) > 0)
-				*val += vtime->gtime + vtime_delta(vtime);
+				delta = vtime->gtime + vtime_delta(vtime);
 			break;
 		case CPUTIME_IDLE:
 			if (state == VTIME_IDLE && !cpu_has_iowait(cpu))
-				*val += vtime_delta(vtime);
+				delta = vtime_delta(vtime);
 			break;
 		case CPUTIME_IOWAIT:
 			if (state == VTIME_IDLE && cpu_has_iowait(cpu))
-				*val += vtime_delta(vtime);
+				delta = vtime_delta(vtime);
 			break;
 		default:
 			break;
 		}
 	} while (read_seqcount_retry(&vtime->seqcount, seq));
 
+	*val += delta & ~(VTIME_FLUSH_THRESH - 1);
+
 	return 0;
 }
 


-- 
Frederic Weisbecker
SUSE Labs
