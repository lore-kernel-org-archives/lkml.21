Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614210;
	b=xrrRY2UT+QOwYcfvdUX2prdqNZQK3hnoWlHFvW5dc2Vvtd93AVuHHJUzrIcx8mr1zGCf
	 5qPbwi4OFP0qpDHsaxcF6teWX6KSRVIfFqBZduuooy1jMTOgCk13io5hjtIJ9xs9x12Bd
	 eREXVnEADW6Zd8Ja8GR/rqqx9Zg33XwRcM+iieFFaMGXGkill+c5O4tY+VhD+cSAYILVP
	 ui+vGfUrYb1tYW0JTBNxK95hGAuffeQtcHXo5lQOXeXwwImOmigl5Ln1JqFDJbjKn88J2
	 PhR0AaUaG6BiP91u4vY6r+4Pc2zUdA8ZdCz5Tnq5MjPpksNdw40fIBMD6/e/Q633I0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614210;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CL7CRz9xH5/z7x7/vuw7TI/gXcEK1orIlGJF/7eaSIM=;
	b=SlAihWL0OdqJZTKPs6f66SmmSm/Qf8nhgaHFkwywxyJosl7XdxbPkkRFmpL0w7pqrBUL
	 sLmfd20OmVly1XFVIE4ZX48crZnTKZteWqY6qxlve55ccZxjHgjmvHJdchgqfcNgKvG0n
	 KEJnykL/e6LJlTlKza9T+tAPjAKYFdB0JaEaKpg9kYHCh+YULmkWQ+Fsk+foSLzibifa5
	 sPTDcMUovmhLOQQKCyWUy33coz60pF6ThTbkFabaKIRF8e/dYSCPCadcb2H+5CvP9Bc4x
	 xH5und3FvvJv3jA6FtESjcBqgrrkMO2rXC8kkqvzJ0yt3Un++RakrstXoctVLlsdeqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=GHRLFQRE;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2AF606A6BF
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D2AF606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=GHRLFQRE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614208;
	bh=CL7CRz9xH5/z7x7/vuw7TI/gXcEK1orIlGJF/7eaSIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GHRLFQREP9HenjwHxYf5gWQv3HMy4kXtY3H0BaGXqDuFz1Dw+M+AjqAlNv+Yprper
	 ZRfZW/48n97gXM2vLn0XzhDm/d4HvtLCmULIfATSkyeAuIctxApuu7HEwfA8ZawqS3
	 M99PVys7SDTnqOuPPhAa6taQt8sqAB/u6LqjhsI8M9TsZSlN3Vg6lcDhX9QzCmzP41
	 g39EOlXqOP2M2Jebn0C/Ox7DPiKFagEy7rwxO/x3BMepBiNcduLcgCW8jIirsZvTpS
	 UK6QDr4veffm1CXeGQC9Pn4lYd//j/3Ilf+rn1wEtuTUq88YtPChNNdLrP3pKlUjrW
	 SXn8IwSLV0WzQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ80670Wzhv8;
	Fri, 18 Dec 2026 12:16:48 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 26/51] sched/deadline: Give a task moved off an offline CPU an active mask
Date: Fri, 18 Dec 2026 12:16:18 -0500
Message-ID: <9a61f438fb419d8c215496e04fd766f7823a5590.1797611987.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

When a CPU goes offline, dl_task_offline_migration() moves a throttled
deadline task off it. It picks an active CPU of the mask of the task. If
the mask has none, it warns when admission control is on. It then moves
the task to any active CPU, so that the task runs again, and leaves the
mask as it is. select_fallback_rq() handles the same case for a task
that is not throttled: it gives the task a new mask.

Since commit af449901b84c ("sched: Add migrate_disable()"), a task can
be preempted inside migrate_disable(). Its cpus_ptr then points to the
CPU it runs on. migrate_enable() restores cpus_ptr only if cpus_mask
holds an online CPU. Otherwise it fails, and leaves the task bound to
that CPU. The offline of that CPU then reaches BUG() in
select_fallback_rq().

A reproducer on PREEMPT_RT pins a deadline task to one CPU, in the top
cpuset. A partition then gives CPUs back, and the root domain of the
task grows. So the offline of the pinned CPU passes admission control.
The task is throttled at that offline, and is moved to another CPU. Its
mask keeps only the offline CPU. There it can be throttled inside a
spinlock_t section, which disables migration on PREEMPT_RT. The task
then leaves the deadline class: the offline of the last CPU of a root
domain with deadline bandwidth is refused. The reproducer then takes
the CPU the task runs on offline.

On this tree, the task lands on CPU 0, which x86 cannot take offline.
So the reproducer shows the warning and a mask with no active CPU, in
each of two runs. On top of the rest of this series, the task lands on
another CPU, and its offline crashes in each of two runs. With this
fix, on an earlier version of the whole series, the task also lands on
another CPU. Its mask holds active CPUs after each offline, and
nothing crashes, in each of four runs.

Fix this by giving the task a new mask with an active CPU, as
select_fallback_rq() does. Try the CPUs of its cpuset first, then
task_cpu_fallback_mask(). If the CPU picked is not in the new mask, move
the task to an active CPU of that mask. As in select_fallback_rq(), the
task loses its user affinity.

Fixes: fa9c9d10e97e ("sched/deadline: Support DL task migration during CPU hotplug")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 312103a446d0..f0f26b670df0 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1023,6 +1023,28 @@ static inline void deadline_queue_pull_task(struct rq *rq)
 
 static struct rq *find_lock_later_rq(struct task_struct *task, struct rq *rq);
 
+/*
+ * Give @p a new mask with an active CPU, as select_fallback_rq() does. Try the
+ * CPUs of its cpuset first, then task_cpu_fallback_mask(). The caller found no
+ * active CPU in the mask of @p, and picked @cpu. Return @cpu if the new mask
+ * holds it, else an active CPU of the new mask.
+ *
+ * The new mask drops the affinity the user set. The caller holds the
+ * pi_lock of @p and the lock of its rq.
+ */
+static int dl_task_offline_mask(struct task_struct *p, int cpu)
+{
+	int fb;
+
+	if (!cpuset_cpus_allowed_fallback(p) ||
+	    !cpumask_intersects(&p->cpus_mask, cpu_active_mask))
+		__set_cpus_allowed_force(p, task_cpu_fallback_mask(p));
+	if (cpumask_test_cpu(cpu, &p->cpus_mask))
+		return cpu;
+	fb = cpumask_any_and(cpu_active_mask, &p->cpus_mask);
+	return fb < nr_cpu_ids ? fb : cpu;
+}
+
 static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p)
 {
 	struct rq *later_rq = NULL;
@@ -1051,6 +1073,13 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 			 */
 			cpu = cpumask_any(cpu_active_mask);
 		}
+		/*
+		 * Give @p a mask with an active CPU, as select_fallback_rq()
+		 * does. A later migrate_enable() restores cpus_ptr only if
+		 * cpus_mask holds an online CPU.
+		 */
+		if (!cpumask_intersects(&p->cpus_mask, cpu_active_mask))
+			cpu = dl_task_offline_mask(p, cpu);
 		later_rq = cpu_rq(cpu);
 		double_lock_balance(rq, later_rq);
 	}
-- 
2.47.3

