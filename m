Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660602;
	b=BGv0PNJhmlHdB0vrhWy0cZEAp+EgyzbRDR/jlGw9jWyl08k1TvyiY8Wwe0CXFgwp2BlE
	 Nzo+Z2hfIt+nAdEHUgWFQoYOBoZnfFSEHbee7H4xelmsjkkUkC8YpYNNnhMcSMIycna/y
	 kU16TwEN9c87ygjW9zo04QqqO/jkGyNmf/rMztiJkAjsZ1aiD+/cl5wkZLzzw99HeYkyG
	 E3/PLd2k7RiXOPw6Saxh2A2Wkb+41Ci336nri92ubfNEMGEpNE+txqZ8mK40nKxEIwRMq
	 xdxG0SpLEyhcJwYzwTRgP+BZ5oXA3KEhifUkjrIpkSZOPSrthlMJkWwuDugIPEjQnbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660602;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=1bZiKtrRNh1KhuNwqptQPCKxr1lHAPg32/05lUDI0YU=;
	b=ZUGxkdzH2EYM89Z/iBDmx2K6Fr98gMgjaMjACnJN0jDSB/duIJFYdXXfT6Z4FrVAm4ui
	 n4YsfAqmm+rXeKKD7E+t/Ta1SwdhOAqv5XD8j/557X/RoJUk355EvwUmkWMmIWVWFZ83H
	 o2iSWNWHNpxtoYwRJBzIJ9s2iI8plI3jr+Yj+fcN/JfnkFJkxX5hYkUwhYIZiYEcLpUmV
	 eg23l2Pnr40eb4rdyB6TYUqmr+cvf5ee2oLsHBefisDrl2+3iEAA4j6d4srQeSn/L4xVn
	 6n9eLh5afBvrs2TvkcyKsH+BIJ4RDQ8+OcITixufdQiiHH7M6JKTDcAdP9usvGzJJnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BvIDybh9;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Eh+5ug+E;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33A5606A698;
	Mon,  7 Dec 2026 16:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33A5606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BvIDybh9;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Eh+5ug+E
Date: Mon, 07 Dec 2026 16:23:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796660600;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1bZiKtrRNh1KhuNwqptQPCKxr1lHAPg32/05lUDI0YU=;
	b=BvIDybh9GM47kxriJBMJoyNMrRHqGbZ85iHeSia6cPavOPzTd7aLj6kAb18nqTpfjvOSLi
	AgPBPnW/cydpdG+uA5txozU0gjaB7WkAc93RgS9UJfGc8p22A1Y5JcrrOxj1ekhGvt6gVT
	CpXrcPLxOn1duAprD6dhbg7t8idlJA2kLQLzLdKa/cO+Xeh0QsdjtY3NqX65qHm8KK3Wml
	UHQP+X0aZFok2/1QIIIDyp27tCSwib6MVeuktyEw62tlVhkxor/zaVO7cme4lkyGAcJAr7
	SvbbEZuHBp+7Jd9t+qN33ohw5WA2jaNK8yPcBC2oXgqBy+Q0pG7nSRHx9pJL7g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796660600;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1bZiKtrRNh1KhuNwqptQPCKxr1lHAPg32/05lUDI0YU=;
	b=Eh+5ug+Ez00W5P7xk32cmYDHFUfrheKql/YyY9vyBfkclIb9rSb5W2Dd+FehAMwCSi863k
	7CO6VNl4U3uhVVCQ==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: core/rseq] selftests/rseq: Test two race windows of the
 concurrency ID mode switches
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Thomas Gleixner <tglx@kernel.org>, Karl Mehltretter <kmehltretter@gmail.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C212cdc1e4b36069d1fb0129e8179b5350df329d8=2E1796169?=
 =?utf-8?q?827=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C212cdc1e4b36069d1fb0129e8179b5350df329d8=2E17961698?=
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
Message-ID: <179666059858.2286038.6007980086841739680.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the core/rseq branch of tip:

Commit-ID:     60db111900405b82b4b432ab48b0723e3668082e
Gitweb:        https://git.kernel.org/tip/60db111900405b82b4b432ab48b0723e366=
8082e
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Tue, 01 Dec 2026 19:27:58 -05:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 17:18:39 +01:00

selftests/rseq: Test two race windows of the concurrency ID mode switches

Two bugs of the concurrency ID mode switches show only when a task is
scheduled inside a narrow window. The header comment of the new test
draws each sequence as a diagram:

- Case 1: a failed execve() rejoins the mm and switches it to per CPU
  mode. This needs a kernel where a failed execve() leaves the mm.
- Case 2: a thread migrates while the mm switches to per CPU mode. This
  is the sequence of commit 4327fb13fa47 ("sched/mmcid: Prevent live
  lock on task to CPU mode transition").

Without a delay in the kernel, a test reaches these windows only by
chance. Add mm_cid_window_test, with one case for each window. Each case
makes 40 attempts, each with another delay. Case 1 runs on 2 CPUs. It
fails on an mm_cid at or above the number of possible CPUs, or when the
failed execve() takes more than 100ms. An mm_cid of 2 or more only gets
a note, as in mm_cid_execve_test. Case 2 needs 3 to 256 CPUs, all
possible CPUs allowed. It fails when the moving thread has not moved
after 2s.

On tip sched/urgent, case 1 fails on guests with 2 to 64 CPUs. It fails
on another bug of the same rejoin, which mm_cid_execve_test also finds.
Unless the task is scheduled out in the window, it returns to user space
with no ID. Its mm_cid is 0x80000000, printed in decimal:

  mm_cid 2147483648 after a failed execve, 2 possible CPUs
  not ok 1 failed execve switches to per CPU mode

Case 1 passes after "sched/mmcid: Move the execve() hooks into
exec_mmap()". A failed execve() then no longer leaves the mm. Case 1
stays as a guard: if the rejoin comes back, it fails on 0x80000000
again. Case 2 passes on tip sched/urgent and after each of patches 1
to 4.

A kernel that makes a thread sleep in the window hits it on every
attempt. The test header names the places. Case 2 was checked this way,
on a kernel with patches 1 to 4 and two changes:

- The switch to per CPU mode skipped its transit phase. This undoes
  the fix of the commit above.
- sched_mm_cid_fork() slept 3ms in fsleep(), after the mode change and
  before mm_cid_fixup_tasks_to_cpus().

Case 2 then hung eight guests with 3 to 16 CPUs. RCU stall reports
showed a test thread looping in __schedule(). With the fsleep() alone,
case 2 passed on the same eight guests.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://patch.msgid.link/212cdc1e4b36069d1fb0129e8179b5350df329d8.17961=
69827.git.mathieu.desnoyers@efficios.com
---
 tools/testing/selftests/rseq/.gitignore           |   1 +-
 tools/testing/selftests/rseq/Makefile             |   3 +-
 tools/testing/selftests/rseq/mm_cid_window_test.c | 525 +++++++++++++-
 3 files changed, 528 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/rseq/mm_cid_window_test.c

diff --git a/tools/testing/selftests/rseq/.gitignore b/tools/testing/selftest=
s/rseq/.gitignore
index 4c02ff8..0065f51 100644
--- a/tools/testing/selftests/rseq/.gitignore
+++ b/tools/testing/selftests/rseq/.gitignore
@@ -13,6 +13,7 @@ mm_cid_bound_test
 mm_cid_execve_test
 mm_cid_transition_test
 mm_cid_exec_affinity_test
+mm_cid_window_test
 syscall_errors_test
 slice_test
 legacy_check
diff --git a/tools/testing/selftests/rseq/Makefile b/tools/testing/selftests/=
rseq/Makefile
index 9a3c283..0c83844 100644
--- a/tools/testing/selftests/rseq/Makefile
+++ b/tools/testing/selftests/rseq/Makefile
@@ -33,7 +33,8 @@ TEST_PROGS =3D $(if $(filter 1,$(RSEQ_ARCH_SUPPORTED)),$(RS=
EQ_TEST_PROGS))
 RSEQ_TEST_GEN_PROGS =3D basic_test basic_percpu_ops_test basic_percpu_ops_mm=
_cid_test \
 		 param_test_benchmark param_test_mm_cid_benchmark \
 		 mm_cid_execve_test mm_cid_transition_test \
-		 mm_cid_bound_test mm_cid_exec_affinity_test
+		 mm_cid_bound_test mm_cid_exec_affinity_test \
+		 mm_cid_window_test
=20
 RSEQ_TEST_GEN_PROGS_EXTENDED =3D librseq.so \
 	param_test \
diff --git a/tools/testing/selftests/rseq/mm_cid_window_test.c b/tools/testin=
g/selftests/rseq/mm_cid_window_test.c
new file mode 100644
index 0000000..32527fd
--- /dev/null
+++ b/tools/testing/selftests/rseq/mm_cid_window_test.c
@@ -0,0 +1,525 @@
+// SPDX-License-Identifier: LGPL-2.1
+/*
+ * Two race windows of the concurrency ID mode switches.
+ *
+ * Each case drives its threads through one sequence in which the kernel
+ * used to loop in mm_get_cid(), looking for a free ID. The window is
+ * narrow, so an attempt rarely lands in it. Each attempt uses another
+ * delay. On a kernel with the bug, an attempt that misses the window
+ * passes. A kernel that loops shows as a timeout.
+ *
+ * Case 1 needs a kernel where a failed execve(2) leaves the mm and
+ * rejoins it, as before "sched/mmcid: Move the execve() hooks into
+ * exec_mmap()". The process runs on two CPUs, in per task mode. A and B
+ * are its two threads, on CPU 0 and CPU 1. C is the vfork(2) child of B,
+ * so it shares the mm. The mm uses two IDs, 0 and 1. On a machine with
+ * two possible CPUs, these are the only IDs.
+ *
+ *   CPU 0                                  CPU 1
+ *
+ *   A: execve(2)
+ *      sched_mm_cid_before_execve()
+ *        drops the ID of A
+ *                                          B: vfork(2)
+ *                                             sched_mm_cid_fork(C)
+ *                                               C takes the free ID
+ *                                          B: waits for C
+ *                                          C: spins, never schedules
+ *   A: execve(2) fails with ELOOP
+ *      sched_mm_cid_after_execve()
+ *        sched_mm_cid_fork(A): 3 users,
+ *        sets MM_CID_ONCPU | MM_CID_TRANSIT
+ *   A: is scheduled out, and in again
+ *      mm_cid_schedin()
+ *        mm_get_cid() loops: B and C
+ *        hold both IDs
+ *   A: mm_cid_fixup_tasks_to_cpus()
+ *      is never reached
+ *
+ * Only that fixup could free an ID, and it runs in A. With more possible
+ * CPUs, mm_get_cid() does not loop. It takes an ID of 2 or more. That ID is
+ * below the number of possible CPUs, the only bound, so the case prints a
+ * note and passes.
+ *
+ * Before that change, sched_mm_cid_fork() gives A no ID in per CPU mode.
+ * Unless A is scheduled out in the window, it returns to user space with
+ * no ID and reads an mm_cid of 0x80000000. Case 1 then fails on that
+ * value. Since that change, a failed execve(2) stays in the mm and the
+ * sequence cannot happen. Case 1 stays as a guard against a return of the
+ * rejoin.
+ *
+ * Case 2 is the sequence of commit 4327fb13fa47 ("sched/mmcid: Prevent
+ * live lock on task to CPU mode transition"). The diagram shows a kernel
+ * without the transit phase which that commit added. The process is
+ * allowed on all possible CPUs, so the mm has one ID per CPU. M is its
+ * main thread, on CPU 0. T1 and T2 are two of the threads which M starts,
+ * one on each other CPU.
+ *
+ *   CPU 0                     CPU 1                     CPU 2
+ *
+ *   M: starts one spinning
+ *      thread on each other
+ *      CPU: every ID is taken
+ *                             T1: spins                 T2: spins
+ *   M: pthread_create()
+ *      sched_mm_cid_fork():
+ *        one user too many,
+ *        switches to per CPU
+ *        mode
+ *                             T1: usleep(), then
+ *                                 mm_cid_schedin():
+ *                                 CPU 1 takes the
+ *                                 ID of T1
+ *                             T1: sched_setaffinity()
+ *                                 to CPU 2
+ *                                                       T2: preempted,
+ *                                                           keeps its ID
+ *                                                       T1: mm_cid_schedin()
+ *                                                           mm_get_cid()
+ *                                                           loops, with the
+ *                                                           rq lock held
+ *   M: mm_cid_fixup_tasks_to_cpus()
+ *      waits for the rq lock
+ *      of CPU 2
+ *
+ * With that commit, T1 drops its ID when it leaves CPU 1. mm_get_cid() on
+ * CPU 2 then takes it.
+ *
+ * A kernel with an added sleep inside the window hits it on every
+ * attempt. The thread which switches the mode, A in case 1 and M in case
+ * 2, would sleep in these places:
+ * - in sched_mm_cid_fork(), after the mode change and before
+ *   mm_cid_fixup_tasks_to_cpus() (both cases);
+ * - in sched_mm_cid_after_execve(), before sched_mm_cid_fork(), on a
+ *   kernel where a failed execve(2) rejoins the mm (case 1).
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <limits.h>
+#include <pthread.h>
+#include <sched.h>
+#include <signal.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/prctl.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "rseq.h"
+#include "kselftest.h"
+
+#define ATTEMPTS	40
+#define MAX_DELAY_US	400
+#define SPIN_MS		300
+#define SLOW_MS		100
+#define MAX_SPINNERS	256
+#define MOVE_WAIT_MS	2000
+
+#define CHILD_PASS	0
+#define CHILD_FAIL	1
+#define CHILD_SKIP	2
+#define CHILD_ERROR	3
+
+static int go, done, moved, ready, stop;
+static int pin_failed;
+static int delay_us;
+static int nr_possible;
+static int cpus[MAX_SPINNERS], nr_cpus;
+static char exec_path[PATH_MAX];
+
+static long long now_us(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return ts.tv_sec * 1000000LL + ts.tv_nsec / 1000;
+}
+
+static void busy_wait_us(int us)
+{
+	long long end =3D now_us() + us;
+
+	while (now_us() < end)
+		;
+}
+
+/* Join @t. Return 0, or the error number after reporting it. */
+static int join_thread(pthread_t t)
+{
+	int err =3D pthread_join(t, NULL);
+
+	if (err)
+		fprintf(stderr, "pthread_join: %s\n", strerror(err));
+	return err;
+}
+
+/* Remove @path. Return 0, or -1 after reporting the error. */
+static int remove_file(const char *path)
+{
+	if (unlink(path)) {
+		fprintf(stderr, "unlink %s: %s\n", path, strerror(errno));
+		return -1;
+	}
+	return 0;
+}
+
+static int pin(int cpu)
+{
+	cpu_set_t set;
+
+	CPU_ZERO(&set);
+	CPU_SET(cpu, &set);
+	return sched_setaffinity(0, sizeof(set), &set);
+}
+
+/* Fill @cpus with the allowed CPUs. Return their number. */
+static int read_allowed_cpus(void)
+{
+	cpu_set_t set;
+	int cpu;
+
+	if (sched_getaffinity(0, sizeof(set), &set))
+		return -1;
+	nr_cpus =3D 0;
+	for (cpu =3D 0; cpu < CPU_SETSIZE && nr_cpus < MAX_SPINNERS; cpu++) {
+		if (CPU_ISSET(cpu, &set))
+			cpus[nr_cpus++] =3D cpu;
+	}
+	return CPU_COUNT(&set);
+}
+
+/*
+ * Create a script that names itself as its interpreter. execve(2) on it
+ * follows the interpreter a few times and fails with ELOOP. On a kernel
+ * where a failed execve(2) rejoins the mm, that keeps the task out of its
+ * mm longer than a file of unknown format. Return 0, or -1 if execve(2) on
+ * it does not fail with ELOOP.
+ */
+static int make_loop_script(void)
+{
+	char *const av[] =3D { exec_path, NULL };
+	FILE *f;
+
+	snprintf(exec_path, sizeof(exec_path), "/tmp/mm_cid_window_test.%d", getpid=
());
+	f =3D fopen(exec_path, "w");
+	if (!f)
+		return -1;
+	fprintf(f, "#!%s\n", exec_path);
+	if (fclose(f) || chmod(exec_path, 0755))
+		goto unlink;
+	if (execve(exec_path, av, NULL) =3D=3D -1 && errno =3D=3D ELOOP)
+		return 0;
+unlink:
+	remove_file(exec_path);
+	return -1;
+}
+
+/* Run thread B of case 1: call vfork(2) after a delay and wait for C. */
+static void *vfork_thread(void *arg)
+{
+	pid_t pid;
+
+	if (pin(cpus[1])) {
+		RSEQ_WRITE_ONCE(pin_failed, 1);
+		return NULL;
+	}
+	while (!RSEQ_READ_ONCE(go))
+		;
+	busy_wait_us(delay_us);
+	pid =3D vfork();
+	if (!pid) {
+		long long end =3D now_us() + SPIN_MS * 1000;
+
+		/* Hold an ID on this CPU without scheduling. */
+		while (!RSEQ_READ_ONCE(done) && now_us() < end)
+			;
+		_exit(0);
+	}
+	if (pid < 0 || waitpid(pid, NULL, 0) !=3D pid) {
+		fprintf(stderr, "vfork: %s\n", strerror(errno));
+		abort();
+	}
+	return NULL;
+}
+
+/*
+ * Run one attempt of case 1 in a new mm on two CPUs. Return a CHILD_*
+ * status.
+ */
+static int run_child_join(int us)
+{
+	char *const av[] =3D { exec_path, NULL };
+	long long start, end;
+	unsigned int cid;
+	pthread_t b;
+	int err, exec_errno;
+
+	delay_us =3D us;
+	if (read_allowed_cpus() !=3D 2 || pin(cpus[0]))
+		return CHILD_ERROR;
+	if (make_loop_script()) {
+		fprintf(stderr, "cannot run a script from /tmp\n");
+		return CHILD_SKIP;
+	}
+	if (pthread_create(&b, NULL, vfork_thread, NULL)) {
+		remove_file(exec_path);
+		return CHILD_ERROR;
+	}
+	usleep(200);
+	start =3D now_us();
+	RSEQ_WRITE_ONCE(go, 1);
+	execve(exec_path, av, NULL);
+	exec_errno =3D errno;
+	end =3D now_us();
+	cid =3D rseq_current_mm_cid();
+	RSEQ_WRITE_ONCE(done, 1);
+	err =3D join_thread(b);
+	if (remove_file(exec_path) || err)
+		return CHILD_ERROR;
+	if (exec_errno !=3D ELOOP) {
+		fprintf(stderr, "execve(%s): %s, expected ELOOP\n",
+			exec_path, strerror(exec_errno));
+		return CHILD_ERROR;
+	}
+
+	/* B did not run its part if it could not pin itself. */
+	if (pin_failed) {
+		fprintf(stderr, "a thread could not pin itself\n");
+		return CHILD_ERROR;
+	}
+	/* The number of possible CPUs is the only bound. Two is a target. */
+	if (cid >=3D (unsigned int)nr_possible) {
+		fprintf(stderr, "mm_cid %u after a failed execve, %d possible CPUs\n",
+			cid, nr_possible);
+		return CHILD_FAIL;
+	}
+	if (cid >=3D 2)
+		fprintf(stderr,
+			"mm_cid %u after a failed execve, reaches the 2 allowed CPUs\n",
+			cid);
+	if (end - start > SLOW_MS * 1000) {
+		fprintf(stderr, "the failed execve took %lld ms\n", (end - start) / 1000);
+		return CHILD_FAIL;
+	}
+	return CHILD_PASS;
+}
+
+/* Spin on the CPU cpus[@arg], as a thread of case 2. Thread 1 also moves. */
+static void *spinner(void *arg)
+{
+	int nr =3D (long)arg;
+
+	if (pin(cpus[nr])) {
+		RSEQ_WRITE_ONCE(pin_failed, 1);
+		return NULL;
+	}
+	__atomic_add_fetch(&ready, 1, __ATOMIC_RELAXED);
+	while (!RSEQ_READ_ONCE(stop)) {
+		if (nr !=3D 1 || !RSEQ_READ_ONCE(go) || RSEQ_READ_ONCE(moved))
+			continue;
+		busy_wait_us(delay_us);
+		/* Schedule out and in on this CPU, with the new mode set. */
+		usleep(1000);
+		/* Move to the CPU of thread 2, which still holds its own ID. */
+		if (pin(cpus[2]))
+			RSEQ_WRITE_ONCE(pin_failed, 1);
+		RSEQ_WRITE_ONCE(moved, 1);
+	}
+	return NULL;
+}
+
+static void *idler(void *arg)
+{
+	while (!RSEQ_READ_ONCE(stop))
+		usleep(1000);
+	return NULL;
+}
+
+/*
+ * Run one attempt of case 2 in a new mm on all CPUs. Return a CHILD_*
+ * status.
+ */
+static int run_child_migrate(int us)
+{
+	static pthread_t threads[MAX_SPINNERS];
+	int i, started =3D 0, waited =3D 0, ret =3D CHILD_PASS;
+	pthread_t extra;
+
+	delay_us =3D us;
+	if (read_allowed_cpus() < 3 || pin(cpus[0]))
+		return CHILD_ERROR;
+	for (i =3D 1; i < nr_cpus; i++) {
+		if (pthread_create(&threads[i], NULL, spinner, (void *)(long)i))
+			break;
+		started++;
+	}
+	if (started < nr_cpus - 1) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+	/*
+	 * Wait until every thread runs on its CPU and holds an ID. A thread
+	 * whose pin failed sets pin_failed and never gets ready.
+	 */
+	while (RSEQ_READ_ONCE(ready) < started && !RSEQ_READ_ONCE(pin_failed))
+		usleep(100);
+	if (RSEQ_READ_ONCE(pin_failed))
+		goto out;
+	usleep(1000);
+	RSEQ_WRITE_ONCE(go, 1);
+	if (pthread_create(&extra, NULL, idler, NULL)) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+	while (!RSEQ_READ_ONCE(moved) && waited++ < MOVE_WAIT_MS)
+		usleep(1000);
+	if (!RSEQ_READ_ONCE(moved)) {
+		fprintf(stderr, "the moving thread did not move\n");
+		ret =3D CHILD_FAIL;
+	}
+	RSEQ_WRITE_ONCE(stop, 1);
+	if (join_thread(extra) && ret =3D=3D CHILD_PASS)
+		ret =3D CHILD_ERROR;
+out:
+	RSEQ_WRITE_ONCE(stop, 1);
+	for (i =3D 1; i <=3D started; i++) {
+		if (join_thread(threads[i]) && ret =3D=3D CHILD_PASS)
+			ret =3D CHILD_ERROR;
+	}
+	/* The sequence did not run as written if a thread could not pin itself. */
+	if (pin_failed) {
+		fprintf(stderr, "a thread could not pin itself\n");
+		ret =3D CHILD_ERROR;
+	}
+	return ret;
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
+/*
+ * Run @fn(@arg) in a new process that starts on the CPUs in @start, and
+ * return its exit status. The new process dies with this one.
+ */
+static int run_under_test(int (*fn)(int), int arg, const cpu_set_t *start,
+			  const cpu_set_t *all)
+{
+	int status =3D 0;
+	pid_t child;
+
+	if (sched_setaffinity(0, sizeof(*start), start))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	child =3D fork();
+	if (!child) {
+		if (prctl(PR_SET_PDEATHSIG, SIGKILL, 0, 0, 0)) {
+			fprintf(stderr, "prctl(PR_SET_PDEATHSIG): %s\n", strerror(errno));
+			_exit(CHILD_ERROR);
+		}
+		_exit(fn(arg));
+	}
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	if (sched_setaffinity(0, sizeof(*all), all))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) !=3D child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	if (!WIFEXITED(status))
+		ksft_exit_fail_msg("the process under test was killed by signal %d\n",
+				   WTERMSIG(status));
+	if (WEXITSTATUS(status) =3D=3D CHILD_ERROR)
+		ksft_exit_fail_msg("the process under test failed to run\n");
+	return WEXITSTATUS(status);
+}
+
+static void report(int status, const char *name)
+{
+	if (status =3D=3D CHILD_SKIP)
+		ksft_test_result_skip("%s\n", name);
+	else
+		ksft_test_result(status =3D=3D CHILD_PASS, "%s\n", name);
+}
+
+int main(void)
+{
+	const char *join =3D "failed execve switches to per CPU mode";
+	const char *migrate =3D "thread migrates during the switch to per CPU mode";
+	cpu_set_t all, two;
+	int status, i, cpu, nr_all;
+
+	ksft_print_header();
+	ksft_set_plan(2);
+
+	if (!rseq_available())
+		ksft_exit_skip("rseq is unavailable\n");
+	if (rseq_register_current_thread())
+		ksft_exit_fail_msg("rseq_register_current_thread: %s\n", strerror(errno));
+	if (!rseq_mm_cid_available())
+		ksft_exit_skip("the rseq mm_cid field is unavailable\n");
+	if (sched_getaffinity(0, sizeof(all), &all))
+		ksft_exit_fail_msg("sched_getaffinity: %s\n", strerror(errno));
+	nr_all =3D CPU_COUNT(&all);
+	nr_possible =3D read_nr_possible();
+	if (nr_possible <=3D 0)
+		ksft_exit_skip("cannot read the possible CPUs\n");
+
+	if (nr_all < 2) {
+		ksft_test_result_skip("%s: fewer than 2 CPUs\n", join);
+	} else {
+		CPU_ZERO(&two);
+		for (cpu =3D 0; cpu < CPU_SETSIZE && CPU_COUNT(&two) < 2; cpu++) {
+			if (CPU_ISSET(cpu, &all))
+				CPU_SET(cpu, &two);
+		}
+		for (i =3D 0; i < ATTEMPTS; i++) {
+			status =3D run_under_test(run_child_join, (i * 37) % MAX_DELAY_US,
+						&two, &all);
+			if (status !=3D CHILD_PASS)
+				break;
+		}
+		report(status, join);
+	}
+
+	/* Every ID is taken only when one thread spins on each possible CPU. */
+	if (nr_all < 3 || nr_all > MAX_SPINNERS || nr_all !=3D nr_possible) {
+		ksft_test_result_skip("%s: needs 3 to %d CPUs, all of them allowed\n",
+				      migrate, MAX_SPINNERS);
+	} else {
+		for (i =3D 0; i < ATTEMPTS; i++) {
+			status =3D run_under_test(run_child_migrate, (i * 37) % MAX_DELAY_US,
+						&all, &all);
+			if (status !=3D CHILD_PASS)
+				break;
+		}
+		report(status, migrate);
+	}
+	ksft_finished();
+}
