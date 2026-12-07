Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660607;
	b=zVZs3UZ0zDEJUInYoPuJC7bqRWgcSdmw79F8HLZJhe77/yw6J1vphHeFoLZyI3NZ9r0H
	 uWN+500+vyvpwbdLlrr1RGAJQkQxQk+HtTZ8cXXc2CqerhtG1i0LtR1OfcAZe4THVrEF9
	 HNoEFWrYoRoRUlCO4Yk126FEaRATk6r3547AM0Sa8/4R88Z9idkN+VeEsKufP/+hEEFld
	 tUHOBQD0dnnv3VbRtGhxKjKMdFlfH+L18LHtM9uKoW/qpSf2YCL7cMteVehEjxUoIRAq+
	 HS4LX6VKigYrJ0QIr0N5sz/8RZQgjDlj2MlNi5GQMmZ7RT5apXU8YkaWVAFoYy6vzRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660607;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=37fW2bs/jipNklSaj+nz9CmWgb7o8eAV40TOr6X5FYo=;
	b=yodRicRKv+2XY71ByHr1EvavjOV5YYBkw4Q7SaA83kTZYC8f+KCeeDyXPZe27Q8sU7l+
	 RhTSikK3jVQnzW3SfTyjRJorCaZssvR+ShMpJK4WBvIWElCGNGvSbILgSLFnkps9wVJX5
	 aiiej8+PPYjccUPr8xRWj33PLXROygMAsWZY7DTfFGLvgOWrOjCu3w498mJf0HQmJCjOe
	 4xiaiKjfPjcOw2HJ1Q+Vs3QRHfloHkQ+9M33j/x1+ZLXYr/6T7f/Y93Jd2vUVn8M4Hq3i
	 pYPq3MVRd2Lx6U9M6jKot/9CVNL5gEUSFRqeLTT4Rcu1YSiGxlYo6VnuCNavljMiK8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=g70Lq8Hw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KCB0btH9;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F40E60A2604;
	Mon,  7 Dec 2026 16:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F40E60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=g70Lq8Hw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KCB0btH9
Date: Mon, 07 Dec 2026 16:23:23 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796660604;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=37fW2bs/jipNklSaj+nz9CmWgb7o8eAV40TOr6X5FYo=;
	b=g70Lq8Hw9GOhtpLXWrc6uI+YM3HsUgHaJunpupKCuWDW1VMil+HSSqN5b/TmipnRAPFTHz
	+xIOe52Mmyovf42oaSgrHWg45eE4wz7uSdbRRpvGhalj5uXS+PBCHB5hmzfE3mw3aCN704
	lkUAA2BOCAvcTYiEBwEQv6clWCxMB3f/9+/xCxZP0z5xOmzlznidlG/ltHPGmiqUQ6HN8d
	x7kaUIbzjqAXcX6u3tRIagsc5Bwo43aMEhbU5IzXcvkfChTLl0Kb4++zzqvVn55sYtWNHF
	WsyvAiUenAfkQ1A8A1kiv+hP1MIK1d8eZRV8ttjg1ruRl+SFCooZZjaRCCeGlg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796660604;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=37fW2bs/jipNklSaj+nz9CmWgb7o8eAV40TOr6X5FYo=;
	b=KCB0btH9ud4tMb82e9ZVWST96gu73XXBzfpCeK5xi126ObhjZJLbEaLC27m1xAPICgU3/G
	PChwv6inhpJAn/Ag==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: core/rseq] selftests/rseq: Test the upper bound of the concurrency IDs
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Thomas Gleixner <tglx@kernel.org>, Karl Mehltretter <kmehltretter@gmail.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C2af58501b3ea3eae3dc82162d9ecba60debd1984=2E1796169?=
 =?utf-8?q?827=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C2af58501b3ea3eae3dc82162d9ecba60debd1984=2E17961698?=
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
Message-ID: <179666060323.2286038.16714173525700461839.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the core/rseq branch of tip:

Commit-ID:     a77491cefa31a094782f3918140b1eaa19fb3989
Gitweb:        https://git.kernel.org/tip/a77491cefa31a094782f3918140b1eaa19f=
b3989
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Tue, 01 Dec 2026 19:27:55 -05:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 17:18:38 +01:00

selftests/rseq: Test the upper bound of the concurrency IDs

User space sizes its per-CID data by the number of possible CPUs. The
kernel keeps each mm_cid below that number. mm_cid_transition_test
checks this bound with rounds of 1 to 16 threads. On all the CPUs of
a large machine, they never outnumber the CPUs.

The kernel also aims at compact IDs. It tries to keep the IDs below
max_cids:

  opt_cids =3D min(threads, allowed CPUs)
  max_cids =3D min(opt_cids + opt_cids / 4, possible CPUs)

Add mm_cid_bound_test. It runs a process on 2 CPUs, on 4 CPUs and on
all allowed CPUs. The process grows from one thread to twice its
CPUs plus two, then shrinks back to one. After each step, every thread
visits every CPU of the process and reads its mm_cid there. The
largest value must stay below the number of possible CPUs.

The test prints the largest value of each step. It notes the steps
where this value reaches max_cids or min(threads, allowed CPUs). These
notes do not make it fail.

The test passes on guests with 2 to 64 CPUs, on tip sched/urgent and
after each kernel patch of this series. The 4-CPU case is skipped on
smaller guests.

With 64 possible CPUs, some steps get a note while the process
shrinks. Two of them, from a run with the four kernel patches:

  #   35 threads on 64 CPUs: largest mm_cid 63 on CPU 62, max_cids 43, min(th=
reads, CPUs) 35, reaches min(threads, CPUs), reaches max_cids
  #   20 threads on 64 CPUs: largest mm_cid 24 on CPU 63, max_cids 25, min(th=
reads, CPUs) 20, reaches min(threads, CPUs)

Their causes differ:
- At 35 threads, the mm is in per CPU mode. Every CPU ran a thread,
  so every CPU owns an ID. The mm leaves that mode below pcpu_thrs:
  32 threads here.
- At 20 threads, the mm is in per task mode. A thread keeps its ID
  while the ID is below max_cids.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://patch.msgid.link/2af58501b3ea3eae3dc82162d9ecba60debd1984.17961=
69827.git.mathieu.desnoyers@efficios.com
---
 tools/testing/selftests/rseq/.gitignore          |   1 +-
 tools/testing/selftests/rseq/Makefile            |   3 +-
 tools/testing/selftests/rseq/mm_cid_bound_test.c | 355 ++++++++++++++-
 3 files changed, 358 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/rseq/mm_cid_bound_test.c

diff --git a/tools/testing/selftests/rseq/.gitignore b/tools/testing/selftest=
s/rseq/.gitignore
index e8afb37..ff63ada 100644
--- a/tools/testing/selftests/rseq/.gitignore
+++ b/tools/testing/selftests/rseq/.gitignore
@@ -9,6 +9,7 @@ param_test_compare_twice
 param_test_mm_cid
 param_test_mm_cid_benchmark
 param_test_mm_cid_compare_twice
+mm_cid_bound_test
 mm_cid_execve_test
 mm_cid_transition_test
 syscall_errors_test
diff --git a/tools/testing/selftests/rseq/Makefile b/tools/testing/selftests/=
rseq/Makefile
index cad2cc5..7fd02a9 100644
--- a/tools/testing/selftests/rseq/Makefile
+++ b/tools/testing/selftests/rseq/Makefile
@@ -32,7 +32,8 @@ TEST_PROGS =3D $(if $(filter 1,$(RSEQ_ARCH_SUPPORTED)),$(RS=
EQ_TEST_PROGS))
=20
 RSEQ_TEST_GEN_PROGS =3D basic_test basic_percpu_ops_test basic_percpu_ops_mm=
_cid_test \
 		 param_test_benchmark param_test_mm_cid_benchmark \
-		 mm_cid_execve_test mm_cid_transition_test
+		 mm_cid_execve_test mm_cid_transition_test \
+		 mm_cid_bound_test
=20
 RSEQ_TEST_GEN_PROGS_EXTENDED =3D librseq.so \
 	param_test \
diff --git a/tools/testing/selftests/rseq/mm_cid_bound_test.c b/tools/testing=
/selftests/rseq/mm_cid_bound_test.c
new file mode 100644
index 0000000..4cb011b
--- /dev/null
+++ b/tools/testing/selftests/rseq/mm_cid_bound_test.c
@@ -0,0 +1,355 @@
+// SPDX-License-Identifier: LGPL-2.1
+/*
+ * The upper bound of the concurrency IDs while the thread count changes.
+ *
+ * A process grows to more threads than it has CPUs, then shrinks back to
+ * one thread. After each step every thread visits every allowed CPU and
+ * reads its mm_cid there. The largest value must stay below the number of
+ * possible CPUs. That is the upper bound of an mm_cid, and it sizes the
+ * per-CID data of user space.
+ *
+ * The kernel also aims at compact IDs. Its target is max_cids:
+ *
+ *     opt_cids =3D min(threads, allowed CPUs)
+ *     max_cids =3D min(opt_cids + opt_cids / 4, possible CPUs)
+ *
+ * The slack above opt_cids gives the switch between the two ownership
+ * modes some hysteresis. Threads that come and go near the limit then do
+ * not cause a costly mode switch each time.
+ *
+ * The test prints the steps where the largest mm_cid reaches max_cids,
+ * or reaches min(threads, allowed CPUs). These notes do not make it fail.
+ *
+ * The steps cross both ownership modes of the kernel. The tasks own the
+ * IDs at first. The CPUs own them once there are more threads than
+ * max_cids. The tasks own them again once the thread count drops below a
+ * threshold.
+ *
+ * The number of IDs follows the union of the allowed CPUs of the threads,
+ * which only grows. The affinity is therefore narrowed before the fork(2)
+ * that creates the process under test.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <pthread.h>
+#include <sched.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include "rseq.h"
+#include "kselftest.h"
+
+#define MAX_THREADS	1024
+#define MAX_STEPS	64
+
+/*
+ * Exit status of the process under test: a mask of the bound and of the
+ * targets exceeded.
+ */
+#define OVER_POSSIBLE	1
+#define OVER_MAX_CIDS	2
+#define OVER_STRICT	4
+#define CHILD_ERROR	64
+
+struct worker {
+	pthread_t	thread;
+	int		stop;
+	unsigned int	ack;
+	unsigned int	max_cid;
+	int		max_cpu;
+};
+
+static struct worker workers[MAX_THREADS];
+static unsigned int epoch;
+static cpu_set_t allowed;
+static int nr_allowed;
+static int nr_possible;
+
+/* Visit each allowed CPU and record the largest mm_cid read there. */
+static void tour(struct worker *w)
+{
+	cpu_set_t one;
+	int cpu;
+
+	w->max_cid =3D 0;
+	w->max_cpu =3D -1;
+	for (cpu =3D 0; cpu < CPU_SETSIZE; cpu++) {
+		unsigned int cid;
+
+		if (!CPU_ISSET(cpu, &allowed))
+			continue;
+		CPU_ZERO(&one);
+		CPU_SET(cpu, &one);
+		if (sched_setaffinity(0, sizeof(one), &one))
+			continue;
+		cid =3D rseq_current_mm_cid();
+		if (cid >=3D w->max_cid) {
+			w->max_cid =3D cid;
+			w->max_cpu =3D cpu;
+		}
+	}
+	if (sched_setaffinity(0, sizeof(allowed), &allowed)) {
+		fprintf(stderr, "sched_setaffinity: %s\n", strerror(errno));
+		abort();
+	}
+}
+
+static void *worker_fn(void *arg)
+{
+	struct worker *w =3D arg;
+	unsigned int seen =3D RSEQ_READ_ONCE(w->ack);
+
+	if (rseq_register_current_thread())
+		abort();
+	while (!RSEQ_READ_ONCE(w->stop)) {
+		unsigned int e =3D RSEQ_READ_ONCE(epoch);
+
+		if (e =3D=3D seen) {
+			usleep(200);
+			continue;
+		}
+		tour(w);
+		seen =3D e;
+		/* Publish max_cid and max_cpu to measure(). */
+		rseq_smp_store_release(&w->ack, e);
+	}
+	rseq_unregister_current_thread();
+	return NULL;
+}
+
+/* Run one tour on every thread. Return the largest mm_cid, and its CPU. */
+static unsigned int measure(int nr_workers, int *cpu)
+{
+	unsigned int e =3D RSEQ_READ_ONCE(epoch) + 1;
+	unsigned int max_cid;
+	struct worker self;
+	int i;
+
+	RSEQ_WRITE_ONCE(epoch, e);
+	tour(&self);
+	max_cid =3D self.max_cid;
+	*cpu =3D self.max_cpu;
+	for (i =3D 0; i < nr_workers; i++) {
+		while (rseq_smp_load_acquire(&workers[i].ack) !=3D e)
+			usleep(200);
+		if (workers[i].max_cid > max_cid) {
+			max_cid =3D workers[i].max_cid;
+			*cpu =3D workers[i].max_cpu;
+		}
+	}
+	return max_cid;
+}
+
+/*
+ * Create or join threads to reach @target. Return 0, or the error number
+ * after reporting it.
+ */
+static int set_workers(int *nr_workers, int target)
+{
+	int err;
+
+	while (*nr_workers < target) {
+		struct worker *w =3D &workers[*nr_workers];
+
+		w->stop =3D 0;
+		w->ack =3D RSEQ_READ_ONCE(epoch);
+		err =3D pthread_create(&w->thread, NULL, worker_fn, w);
+		if (err) {
+			fprintf(stderr, "pthread_create: %s\n", strerror(err));
+			return err;
+		}
+		(*nr_workers)++;
+	}
+	while (*nr_workers > target) {
+		struct worker *w =3D &workers[*nr_workers - 1];
+
+		RSEQ_WRITE_ONCE(w->stop, 1);
+		err =3D pthread_join(w->thread, NULL);
+		if (err) {
+			fprintf(stderr, "pthread_join: %s\n", strerror(err));
+			return err;
+		}
+		(*nr_workers)--;
+	}
+	return 0;
+}
+
+static unsigned int min_u(unsigned int a, unsigned int b)
+{
+	return a < b ? a : b;
+}
+
+/* The process under test. Return a mask of the OVER_* values. */
+static int run_child(const int *steps, int nr_steps)
+{
+	int nr_workers =3D 0, ret =3D 0, i;
+
+	if (sched_getaffinity(0, sizeof(allowed), &allowed))
+		return CHILD_ERROR;
+	nr_allowed =3D CPU_COUNT(&allowed);
+
+	for (i =3D 0; i < nr_steps; i++) {
+		unsigned int threads =3D steps[i], opt, max_cids, strict, cid;
+		int cpu, over =3D 0, err;
+
+		err =3D set_workers(&nr_workers, threads - 1);
+		if (err) {
+			ret |=3D CHILD_ERROR;
+			break;
+		}
+		/* The first tour lets every thread schedule on every CPU. */
+		measure(nr_workers, &cpu);
+		cid =3D measure(nr_workers, &cpu);
+
+		opt =3D min_u(threads, nr_allowed);
+		strict =3D opt;
+		max_cids =3D min_u(opt + opt / 4, nr_possible);
+		if (cid >=3D (unsigned int)nr_possible)
+			over |=3D OVER_POSSIBLE;
+		if (cid >=3D max_cids)
+			over |=3D OVER_MAX_CIDS;
+		if (cid >=3D strict)
+			over |=3D OVER_STRICT;
+		ksft_print_msg(
+			"%4u threads on %d CPUs: largest mm_cid %u on CPU %d, max_cids %u, min(th=
reads, CPUs) %u%s%s%s\n",
+			       threads, nr_allowed, cid, cpu, max_cids, strict,
+			       over & OVER_STRICT ? ", reaches min(threads, CPUs)" : "",
+			       over & OVER_MAX_CIDS ? ", reaches max_cids" : "",
+			       over & OVER_POSSIBLE ? ", at or above the possible CPUs" : "");
+		ret |=3D over;
+	}
+	if (set_workers(&nr_workers, 0))
+		ret |=3D CHILD_ERROR;
+	return ret;
+}
+
+/* Keep the first @nr CPUs of @src in @dst. */
+static int narrow_cpus(cpu_set_t *dst, const cpu_set_t *src, int nr)
+{
+	int cpu, taken =3D 0;
+
+	CPU_ZERO(dst);
+	for (cpu =3D 0; cpu < CPU_SETSIZE && taken < nr; cpu++) {
+		if (!CPU_ISSET(cpu, src))
+			continue;
+		CPU_SET(cpu, dst);
+		taken++;
+	}
+	return taken;
+}
+
+static int read_nr_possible(void)
+{
+	int first, last, total =3D 0;
+	char sep;
+	FILE *f;
+
+	f =3D fopen("/sys/devices/system/cpu/possible", "r");
+	if (!f)
+		return -1;
+	/* A list of ranges: "0-63" or "0,2-5". */
+	while (fscanf(f, "%d", &first) =3D=3D 1) {
+		last =3D first;
+		sep =3D '\n';
+		if (fscanf(f, "%c", &sep) =3D=3D 1 && sep =3D=3D '-') {
+			if (fscanf(f, "%d", &last) !=3D 1)
+				break;
+			if (fscanf(f, "%c", &sep) !=3D 1)
+				sep =3D '\n';
+		}
+		total +=3D last - first + 1;
+		if (sep !=3D ',')
+			break;
+	}
+	fclose(f);
+	return total;
+}
+
+/* Thread counts from 1 up to twice the CPUs plus two, and back to 1. */
+static int make_steps(int *steps, int cpus)
+{
+	int top =3D 2 * cpus + 2, stride =3D 1, n =3D 0, t;
+
+	if (top > MAX_THREADS)
+		top =3D MAX_THREADS;
+	/* Every count on a small set of CPUs, a fraction on a large one. */
+	while (2 * (top / stride) + 1 > MAX_STEPS)
+		stride++;
+	for (t =3D 1; t < top; t +=3D stride)
+		steps[n++] =3D t;
+	steps[n++] =3D top;
+	for (t =3D top - stride; t > 1; t -=3D stride)
+		steps[n++] =3D t;
+	steps[n++] =3D 1;
+	return n;
+}
+
+static void test_ramp(const cpu_set_t *all, int cpus, const char *name)
+{
+	int steps[MAX_STEPS + 2], nr_steps, status =3D 0;
+	cpu_set_t narrow;
+	pid_t child;
+
+	if (narrow_cpus(&narrow, all, cpus) < cpus) {
+		ksft_test_result_skip("%s: below the possible CPUs\n", name);
+		return;
+	}
+	nr_steps =3D make_steps(steps, cpus);
+
+	/* Narrowed before the fork(2): the union of allowed CPUs only grows. */
+	if (sched_setaffinity(0, sizeof(narrow), &narrow))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	child =3D fork();
+	if (!child)
+		_exit(run_child(steps, nr_steps));
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	if (sched_setaffinity(0, sizeof(*all), all))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) !=3D child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	if (!WIFEXITED(status) || (WEXITSTATUS(status) & CHILD_ERROR))
+		ksft_exit_fail_msg("the process under test failed to run\n");
+
+	status =3D WEXITSTATUS(status);
+	/* The targets are reported. Only the bound decides the result. */
+	if (status & OVER_MAX_CIDS)
+		ksft_print_msg("%s: some steps reach max_cids\n", name);
+	if (status & OVER_STRICT)
+		ksft_print_msg("%s: some steps reach min(threads, CPUs)\n", name);
+	ksft_test_result(!(status & OVER_POSSIBLE),
+			 "%s: below the possible CPUs\n", name);
+}
+
+int main(void)
+{
+	cpu_set_t all;
+	int nr_all;
+
+	ksft_print_header();
+	ksft_set_plan(3);
+
+	if (!rseq_available())
+		ksft_exit_skip("rseq is unavailable\n");
+	if (rseq_register_current_thread())
+		ksft_exit_fail_msg("rseq_register_current_thread: %s\n", strerror(errno));
+	if (!rseq_mm_cid_available())
+		ksft_exit_skip("the rseq mm_cid field is unavailable\n");
+	if (sched_getaffinity(0, sizeof(all), &all))
+		ksft_exit_fail_msg("sched_getaffinity: %s\n", strerror(errno));
+	nr_possible =3D read_nr_possible();
+	if (nr_possible <=3D 0)
+		ksft_exit_skip("cannot read the possible CPUs\n");
+	nr_all =3D CPU_COUNT(&all);
+	ksft_print_msg("%d possible CPUs, %d allowed\n", nr_possible, nr_all);
+
+	test_ramp(&all, 2, "2 CPUs");
+	test_ramp(&all, 4, "4 CPUs");
+	test_ramp(&all, nr_all, "all CPUs");
+	ksft_finished();
+}
