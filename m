Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660604;
	b=WtmQUVMb/Mp2bTXVjCZDen/UT4DfcqB0kF3W9OjLWhBzGLMjXh2IKsfptlJVolEMPpg7
	 HKdM76P0igSmgp1cvbU75fopaecIPmo0R90ofHMU3Y9R4Ai1/7QE85SEr+0C7MsQhyCT5
	 OzvEvu0EEXM5fLA8l6/oHNRf0NWHdjjSsgwxVxH/P/T5yIasMvHKtOgHEC1mWXIk3ZSER
	 QbSButUsJtQlfsu6QrI0dVAMv0kdfM6/kl9R7JN9xjS8zS8uzPyAeqLprMmVs+Du1Si5H
	 1lpoxYv2R+Nxxe2D2YfRv88cz2HJrh/OI7h8/LfahYHbpQdwMiA4XWarxqHgIjgSQHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660604;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=MMTyyJzwNTXE6K9kRzzh44PLnM49CchQ9gu6ty9f4iI=;
	b=0Dp368tg88aErgH/WQ8lTmbERDF632ZFvVVODVcXWBb9tEcA1nck7fzTz4U0RMieTnlD
	 0ld+eziNEYKztObDdrrf3wkZCPPB/SMPfsR3ZUjqj7SpaAbLetdTZfNwPJjMDPwVJFfW6
	 DkLYk0LRvPNstlUmdFfAnpWT9n9e2V4pFzkjJlZuBuxQSjTSN4nt3HHk1lgBgKRa+PnO3
	 0Ro0/7x4qmWNXpQtdkLo6eIteiOz0EHeslsFqgJOaE25aN7u5LfijSgHCZboJKm8yC7e5
	 ltlE8v1/9cGQGXWqjifOSVTQD1VqFGT7cNZri2tRGwq6kmf8ORQZ1s61e/Cmtxd9pXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HcHDFkX5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=r1xk4Smn;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0A8606A6AD;
	Mon,  7 Dec 2026 16:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E0A8606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HcHDFkX5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=r1xk4Smn
Date: Mon, 07 Dec 2026 16:23:20 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796660602;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MMTyyJzwNTXE6K9kRzzh44PLnM49CchQ9gu6ty9f4iI=;
	b=HcHDFkX5IcVyvj47UpmDTHvqf9IB/k9SetNueQIJ/QqiMdKIJqWgIZwRToKGLduT5HsuDW
	ElLRXkURZpBBScEsAcgXyX3lmtZO8TfoOLfEwgj4DQs0W2Q3Z1DSvhAeQ0nK8HoQ+5Tn33
	rxaXXFN7Y9NEoShziYQa2BIObRCBgQ0iATujtSm+SefKSAS1A0b6vfwd3WwmHD3nTz9FpC
	eJtPPW5xv+cEHFiM+lsx+5mv8/XeeppL9bxZNHTVkGJWtxRzUv/aLo18PWLeZ30CM/51pD
	ugXoTTrmM6lIwwmMO2v0tr3V4skINtPq4XQQJJugHANGCikdXmgKQc628z1Ijg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796660602;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MMTyyJzwNTXE6K9kRzzh44PLnM49CchQ9gu6ty9f4iI=;
	b=r1xk4SmnQ6lGDjfiqpNdLSiLHuJjhjHDSM4AjxxTa2Ww1sASifnUBmAg8HPSX+D3NrewlY
	gOqFezUb19ArM4Ag==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: core/rseq] selftests/rseq: Test the concurrency IDs after the
 affinity is widened
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Thomas Gleixner <tglx@kernel.org>, Karl Mehltretter <kmehltretter@gmail.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C9f23cffbe62fe3281bc1bfe44891dccf58d26185=2E1796169?=
 =?utf-8?q?827=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C9f23cffbe62fe3281bc1bfe44891dccf58d26185=2E17961698?=
 =?utf-8?q?27=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179666060022.2286038.483890549198168986.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the core/rseq branch of tip:

Commit-ID:     74765e61d22c9bc77c10b5b8aa560b5c61ffec87
Gitweb:        https://git.kernel.org/tip/74765e61d22c9bc77c10b5b8aa560b5c61f=
fec87
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Tue, 01 Dec 2026 19:27:57 -05:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 17:18:38 +01:00

selftests/rseq: Test the concurrency IDs after the affinity is widened

Either the tasks or the CPUs own the concurrency IDs of an mm. When an
affinity change widens the allowed CPUs of the mm, the IDs go back to
the tasks if the thread count is below pcpu_thrs.

Commit 7dbc307b6c72 ("sched/mmcid: Fix affinity-triggered switch back
to per-task mode") fixed how pcpu_thrs is computed. Before it,
pcpu_thrs was never above the thread count, so the CPUs kept the IDs.
mm_cid_transition_test widens the affinity, but it only checks the
bound. No test checks that the IDs go back to the tasks.

Add a case to mm_cid_bound_test. Three threads start on two CPUs, so
the CPUs own the IDs. Each thread then widens its own affinity to all
CPUs. It visits each CPU and reads its mm_cid there. Once the tasks own
the IDs, the kernel aims at an mm_cid below 3. That is a target, not a
bound. The case prints when the target is missed. It fails only when an
mm_cid reaches the number of possible CPUs.

The case needs 8 possible CPUs, all allowed. With fewer possible CPUs,
pcpu_thrs is at most 3 and the CPUs keep the IDs.

This case is the first to change the allowed CPUs while the workers
run. So the workers now read the epoch with acquire semantics: the
epoch publishes the new allowed CPUs.

The target is met on guests with 8 to 64 CPUs, on tip sched/urgent and
after each kernel patch of this series:

  #    3 threads widened to 64 CPUs: largest mm_cid 2 on CPU 63

A v7.1.8 kernel does not have the commit above. There, the target is
missed on a machine with 384 CPUs. The case still passes there:

  3 threads widened to 384 CPUs: largest mm_cid 383 on CPU 383, above the thr=
ead count target

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://patch.msgid.link/9f23cffbe62fe3281bc1bfe44891dccf58d26185.17961=
69827.git.mathieu.desnoyers@efficios.com
---
 tools/testing/selftests/rseq/mm_cid_bound_test.c | 94 ++++++++++++++-
 1 file changed, 91 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/rseq/mm_cid_bound_test.c b/tools/testing=
/selftests/rseq/mm_cid_bound_test.c
index 4cb011b..9795cc0 100644
--- a/tools/testing/selftests/rseq/mm_cid_bound_test.c
+++ b/tools/testing/selftests/rseq/mm_cid_bound_test.c
@@ -28,6 +28,11 @@
  * The number of IDs follows the union of the allowed CPUs of the threads,
  * which only grows. The affinity is therefore narrowed before the fork(2)
  * that creates the process under test.
+ *
+ * The widening case starts three threads on two CPUs, so the CPUs own the
+ * IDs. The threads are then allowed on all CPUs. The kernel aims at giving
+ * the IDs back to the tasks, so that three threads read an mm_cid below 3.
+ * That is a target too: the case prints when it is missed.
  */
=20
 #define _GNU_SOURCE
@@ -46,6 +51,9 @@
=20
 #define MAX_THREADS	1024
 #define MAX_STEPS	64
+#define WIDEN_THREADS	3
+#define WIDEN_MIN_CPUS	8
+#define WIDEN_SETTLE_US	20000
=20
 /*
  * Exit status of the process under test: a mask of the bound and of the
@@ -67,6 +75,7 @@ struct worker {
 static struct worker workers[MAX_THREADS];
 static unsigned int epoch;
 static cpu_set_t allowed;
+static cpu_set_t all_cpus;
 static int nr_allowed;
 static int nr_possible;
=20
@@ -107,7 +116,8 @@ static void *worker_fn(void *arg)
 	if (rseq_register_current_thread())
 		abort();
 	while (!RSEQ_READ_ONCE(w->stop)) {
-		unsigned int e =3D RSEQ_READ_ONCE(epoch);
+		/* Read allowed after the epoch that publishes it. */
+		unsigned int e =3D rseq_smp_load_acquire(&epoch);
=20
 		if (e =3D=3D seen) {
 			usleep(200);
@@ -130,7 +140,8 @@ static unsigned int measure(int nr_workers, int *cpu)
 	struct worker self;
 	int i;
=20
-	RSEQ_WRITE_ONCE(epoch, e);
+	/* Publish allowed to the workers with the new epoch. */
+	rseq_smp_store_release(&epoch, e);
 	tour(&self);
 	max_cid =3D self.max_cid;
 	*cpu =3D self.max_cpu;
@@ -228,6 +239,49 @@ static int run_child(const int *steps, int nr_steps)
 	return ret;
 }
=20
+/*
+ * The process under test of the widening case. It starts on two CPUs.
+ * Return a mask of the OVER_* values.
+ */
+static int run_child_widen(void)
+{
+	int nr_workers =3D 0, ret =3D 0, cpu, err;
+	unsigned int cid;
+
+	if (sched_getaffinity(0, sizeof(allowed), &allowed))
+		return CHILD_ERROR;
+	nr_allowed =3D CPU_COUNT(&allowed);
+
+	err =3D set_workers(&nr_workers, WIDEN_THREADS - 1);
+	if (err)
+		return CHILD_ERROR;
+	measure(nr_workers, &cpu);
+	cid =3D measure(nr_workers, &cpu);
+	ksft_print_msg("%4d threads on %d CPUs: largest mm_cid %u on CPU %d\n",
+		       WIDEN_THREADS, nr_allowed, cid, cpu);
+
+	/* Each thread widens its own affinity at the end of its next tour. */
+	allowed =3D all_cpus;
+	nr_allowed =3D CPU_COUNT(&allowed);
+	if (sched_setaffinity(0, sizeof(allowed), &allowed))
+		ret |=3D CHILD_ERROR;
+	measure(nr_workers, &cpu);
+	/* The kernel changes the owners of the IDs from a work item. */
+	usleep(WIDEN_SETTLE_US);
+	measure(nr_workers, &cpu);
+	cid =3D measure(nr_workers, &cpu);
+	if (cid >=3D (unsigned int)nr_possible)
+		ret |=3D OVER_POSSIBLE;
+	if (cid >=3D WIDEN_THREADS)
+		ret |=3D OVER_STRICT;
+	ksft_print_msg("%4d threads widened to %d CPUs: largest mm_cid %u on CPU %d=
%s\n",
+		       WIDEN_THREADS, nr_allowed, cid, cpu,
+		       ret & OVER_STRICT ? ", above the thread count target" : "");
+	if (set_workers(&nr_workers, 0))
+		ret |=3D CHILD_ERROR;
+	return ret;
+}
+
 /* Keep the first @nr CPUs of @src in @dst. */
 static int narrow_cpus(cpu_set_t *dst, const cpu_set_t *src, int nr)
 {
@@ -326,13 +380,46 @@ static void test_ramp(const cpu_set_t *all, int cpus, c=
onst char *name)
 			 "%s: below the possible CPUs\n", name);
 }
=20
+static void test_widen(const cpu_set_t *all)
+{
+	const char *name =3D "widened from 2 CPUs: below the possible CPUs";
+	cpu_set_t narrow;
+	int status =3D 0;
+	pid_t child;
+
+	/* With fewer CPUs the kernel keeps the CPUs as owners of the IDs. */
+	if (CPU_COUNT(all) < WIDEN_MIN_CPUS || nr_possible < WIDEN_MIN_CPUS) {
+		ksft_test_result_skip("%s: fewer than %d CPUs\n", name, WIDEN_MIN_CPUS);
+		return;
+	}
+	narrow_cpus(&narrow, all, 2);
+	all_cpus =3D *all;
+	if (sched_setaffinity(0, sizeof(narrow), &narrow))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	child =3D fork();
+	if (!child)
+		_exit(run_child_widen());
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	if (sched_setaffinity(0, sizeof(*all), all))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) !=3D child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	if (!WIFEXITED(status) || (WEXITSTATUS(status) & CHILD_ERROR))
+		ksft_exit_fail_msg("the process under test failed to run\n");
+	/* The thread count is a target. Only the bound decides the result. */
+	if (WEXITSTATUS(status) & OVER_STRICT)
+		ksft_print_msg("widened from 2 CPUs: above the thread count target\n");
+	ksft_test_result(!(WEXITSTATUS(status) & OVER_POSSIBLE), "%s\n", name);
+}
+
 int main(void)
 {
 	cpu_set_t all;
 	int nr_all;
=20
 	ksft_print_header();
-	ksft_set_plan(3);
+	ksft_set_plan(4);
=20
 	if (!rseq_available())
 		ksft_exit_skip("rseq is unavailable\n");
@@ -351,5 +438,6 @@ int main(void)
 	test_ramp(&all, 2, "2 CPUs");
 	test_ramp(&all, 4, "4 CPUs");
 	test_ramp(&all, nr_all, "all CPUs");
+	test_widen(&all);
 	ksft_finished();
 }
