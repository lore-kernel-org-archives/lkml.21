Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614210;
	b=NO9DpD7WJkQnAIfQCqs52iPYyuOyeA6tmEWE913W1RF0cs4qzIuNoXRptctcoBTTnV2e
	 QXnJ4MXEkOYVwLKc2UAt0g8x9pEAdXYo84yPZSY09oB7Aw4ximhQrINtPLJkwEegIDfLw
	 yD28DF4S4XA8aaRhtMtjzs0qWn3cGY/iTcR7fZWP+Zt/rz4bO2zEfiPdbKVi2AC9xKjUV
	 IaWb3n7CNDrgKzwn/e3GdxH54z8xkhWFOWR6aJFV1a+ZLX5L2UThueB4dSas3o4Fxg4Kq
	 3Klflq9ycqExDERByk/S9v5MZSR6tCL86vF++UjAElb4VfRFIKowO5fitEYe2MtVBZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614210;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c/fjbQYtMZc5/frB7DeJdYaBgtIzbL+Oa5uC4GzafRs=;
	b=gzpAsDfIa7R3iyFlbfnQplzXkDUr/TndSxVroDqCo6kOt2U6A49QH5P7m13IphOqgR/o
	 ZBAHwhwxUtmWuVzCUsFCD9gAPwsxV8yBiKdorJupZHoddJjhx1bHjM133894bgsRWVEwa
	 c9LSvAmUV9S3zHJttRivZbSo47d52nzd+M6/sSZ/S9v//21FqtaMEo09lzzOfqKpSQ7K6
	 lMcNYILAs6jnvIQ1vb0ZrgtZzra+0pB2AxF/7OdNYY2x4PbvloRFcLAEnaLFQ/mNgPV67
	 IKfCG+MPw8LqTjS8ND27SL1nHR0JhSI/oTwDg/jqeKXXMBXEeGMYwoG411hlENq28FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="Il/RjBdu";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9336606A6AC
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9336606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Il/RjBdu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614207;
	bh=c/fjbQYtMZc5/frB7DeJdYaBgtIzbL+Oa5uC4GzafRs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Il/RjBduzGxVibWgO7elZcopZufh6ErswsCeus5fwQm4FiO5x+dsApyI3Xj4/+zaR
	 6CkVcIGNxJH+8nWrbT99WbPyL2c/h9h53fafzqUh/8264vgld3YP0fmzeQdGcy/ReC
	 YcI0EZqJxp6O1h/bz5X0WGrBhX3x3J7C1/obth5WuLcg+CTTdoFkvG/UOLztkefjAe
	 MF39OWY2qqBLN7ZrGKSWB5+SQDFkzkJ7ryZ//XIqFg9HycdTxdiItKXeYvo3/gEMGI
	 wmO4qf3TYXiy439wErNtzJ/zI9IeLJbqkvl6L46ZEXjfGr/2yots14GKBQXkyzCm2E
	 zmJPDMCS50pTQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ7z5Wbqzh8L;
	Fri, 18 Dec 2026 12:16:47 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 17/51] sched/deadline: Add dl_task_bw_reserve_cpu()
Date: Fri, 18 Dec 2026 12:16:09 -0500
Message-ID: <51694c8b4544bef06ec43d4553846edb35139961.1797611986.git.mathieu.desnoyers@efficios.com>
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

A cpuset attach reserves the bandwidth of a moving deadline task in the
root domain of the first active CPU of the destination cpuset. With
isolcpus=domain, the root cpuset holds CPUs of two root domains. The
task can then run in the other one. "cgroup/cpuset: Reserve the
bandwidth in the root domain a task moves to" makes cpuset_can_attach()
choose the CPU from each task's new mask. Add the functions it needs
first. Nothing calls them yet: no functional change.

dl_task_bw_reserve_cpu() returns the CPU that the move should record in
dl_bw_cpu, the CPU whose root domain counts the task's bandwidth. It
saves that CPU with the task. Like the move, it keeps the new mask
within the task's user affinity, if they intersect. It takes the first
of these that applies:
 - No CPU for a special entity, or for a task boosted into the class
   with no bandwidth of its own. No root domain counts their bandwidth.
 - No CPU, if the new mask holds an active CPU of the root domain that
   counts it. This test replaces dl_task_needs_bw_move(), which that
   patch removes.
 - The CPU the task is on, if the new mask holds it. The move leaves
   the task there.
 - The first active housekeeping CPU of the new mask. The task then
   stays off the CPUs of isolcpus=domain.
 - The first active CPU of the new mask.

The tests look at active CPUs only. The default root domain spans the
CPUs of an isolated partition, and the offline CPUs. The mask of a move
to the root cpuset also holds the offline CPUs. With all CPUs tested, a
task that leaves an isolated partition for the root cpuset would stay
counted in the default root domain. It no longer runs there.

With isolcpus=domain, the task still stays counted in the default root
domain. The active CPUs of isolcpus=domain are in that root domain and
in the mask of the move. So the second test returns no CPU.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h          |  6 +++
 include/linux/sched/deadline.h | 12 +++++
 kernel/sched/deadline.c        | 83 ++++++++++++++++++++++++++++++++++
 3 files changed, 101 insertions(+)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index e49975eca0d3..7c272135176a 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -755,10 +755,16 @@ struct sched_dl_entity {
 	 * @dl_bw_gen is the value of the global rebuild counter, dl_bw_gen,
 	 * when the bandwidth was last counted or released. If a rebuild
 	 * dropped the bandwidth since, there is nothing to remove.
+	 *
+	 * @dl_bw_resv_cpu is a CPU of the root domain where a cpuset attach
+	 * in progress reserved room for the bandwidth, or -1.
+	 * cpuset_can_attach() sets it, and cpuset_attach_task() moves the
+	 * bandwidth there.
 	 */
 	struct list_head		dl_departed_node;
 	int				dl_bw_cpu;
 	unsigned int			dl_bw_gen;
+	int				dl_bw_resv_cpu;
 
 	/*
 	 * Bits for DL-server functionality. Also see the comment near
diff --git a/include/linux/sched/deadline.h b/include/linux/sched/deadline.h
index fb0f51b29f9f..3eb496c50398 100644
--- a/include/linux/sched/deadline.h
+++ b/include/linux/sched/deadline.h
@@ -56,6 +56,18 @@ extern void lockdep_assert_dl_accounting_held(void);
  */
 extern bool dl_task_needs_bw_move(struct task_struct *p,
 				  const struct cpumask *new_mask);
+/*
+ * Choose the CPU in whose root domain cpuset_can_attach() reserves room
+ * for the bandwidth of DL task @p, which moves to @new_mask. Like the
+ * move, keep within the user affinity of @p. The move should store that
+ * CPU in p->dl.dl_bw_cpu, and cpuset_attach_task() moves the bandwidth
+ * there. Save the CPU in p->dl.dl_bw_resv_cpu and return it. Return -1
+ * if no bandwidth moves.
+ */
+extern int dl_task_bw_reserve_cpu(struct task_struct *p,
+				  const struct cpumask *new_mask);
+extern int dl_task_bw_reserved_cpu(struct task_struct *p);
+extern void dl_task_bw_unreserve(struct task_struct *p);
 
 extern bool dl_task_clear_overrun(struct task_struct *p);
 
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index d8f8fc4b6783..d93f5c424b38 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3854,6 +3854,88 @@ bool dl_task_needs_bw_move(struct task_struct *p,
 	return !cpumask_intersects(rcu_dereference_root_domain(cpu_rq(cpu)->rd)->span, new_mask);
 }
 
+/*
+ * Return the CPU that a move of @p to the CPUs of @new_mask should record
+ * with its bandwidth. That is the CPU @p is on, if @p can stay there. Else
+ * it is the first active CPU of @new_mask, a housekeeping one if there is
+ * one. Return -1 if no bandwidth moves. The caller holds the rq lock of
+ * @p.
+ */
+static int __dl_task_bw_move_cpu(struct task_struct *p,
+				 const struct cpumask *new_mask)
+{
+	unsigned int cpu;
+
+	/*
+	 * No root domain counts the bandwidth of a special entity:
+	 * sched_dl_overflow() and dl_add_task_root_domain() leave it out.
+	 * A task boosted into the class with no bandwidth of its own has
+	 * nothing to move.
+	 */
+	if (!dl_task(p) || dl_entity_is_special(&p->dl) || !p->dl.dl_bw)
+		return -1;
+
+	/*
+	 * Test the active CPUs only. The default root domain and the mask
+	 * of a move to the top cpuset both hold the offline CPUs. For a
+	 * task counted in the default root domain, they would intersect
+	 * whenever a CPU is offline.
+	 */
+	cpu = dl_task_root_domain_cpu(p);
+	if (cpumask_intersects_and(rcu_dereference_root_domain(cpu_rq(cpu)->rd)->span, new_mask,
+				   cpu_active_mask))
+		return -1;
+	/*
+	 * Prefer the CPU @p is on, if the new mask holds it: the move leaves
+	 * @p there. A task moved while asleep is still on its old CPU. So that
+	 * CPU can be outside the root domain that counts @p.
+	 */
+	cpu = task_cpu(p);
+	if (cpu_active(cpu) && cpumask_test_cpu(cpu, new_mask))
+		return cpu;
+	cpu = cpumask_first_and_and(new_mask, cpu_active_mask,
+				    housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT));
+	if (cpu >= nr_cpu_ids)
+		cpu = cpumask_any_and(new_mask, cpu_active_mask);
+	return cpu < nr_cpu_ids ? (int)cpu : -1;
+}
+
+int dl_task_bw_reserve_cpu(struct task_struct *p, const struct cpumask *new_mask)
+{
+	struct rq_flags rf;
+	struct rq *rq;
+	int cpu;
+
+	/* Like __set_cpus_allowed_ptr(), keep within the user affinity. */
+	rq = task_rq_lock(p, &rf);
+	if (p->user_cpus_ptr &&
+	    cpumask_and(rq->scratch_mask, new_mask, p->user_cpus_ptr))
+		new_mask = rq->scratch_mask;
+	cpu = __dl_task_bw_move_cpu(p, new_mask);
+	WRITE_ONCE(p->dl.dl_bw_resv_cpu, cpu);
+	task_rq_unlock(rq, p, &rf);
+	return cpu;
+}
+
+/* Return the CPU that dl_task_bw_reserve_cpu() saved with @p, or -1. */
+int dl_task_bw_reserved_cpu(struct task_struct *p)
+{
+	return READ_ONCE(p->dl.dl_bw_resv_cpu);
+}
+
+/* Forget the CPU that dl_task_bw_reserve_cpu() saved with @p. */
+void dl_task_bw_unreserve(struct task_struct *p)
+{
+	struct rq_flags rf;
+	struct rq *rq;
+
+	if (READ_ONCE(p->dl.dl_bw_resv_cpu) < 0)
+		return;
+	rq = task_rq_lock(p, &rf);
+	WRITE_ONCE(p->dl.dl_bw_resv_cpu, -1);
+	task_rq_unlock(rq, p, &rf);
+}
+
 /* Assumes rq->lock is held */
 static void rq_online_dl(struct rq *rq)
 {
@@ -4811,6 +4893,7 @@ void init_dl_entity(struct sched_dl_entity *dl_se)
 	dl_se->pi_se = dl_se;
 #endif
 	WRITE_ONCE(dl_se->dl_bw_cpu, -1);
+	WRITE_ONCE(dl_se->dl_bw_resv_cpu, -1);
 	INIT_LIST_HEAD(&dl_se->dl_departed_node);
 }
 
-- 
2.47.3

