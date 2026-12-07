Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660605;
	b=lnC295kZu56ukmNz8+guc+LUedzK+iuUxNXIUU2UKICol8ri3boYTX5WzK6oVb0G2mCg
	 NbVjaY1/uEyQckpvMPdOiN4rRIZ6e4hLV3llV8VenbWBJ7u6//VW4e/1dCo549YcEpoNm
	 iMBD33ik4+glAuAz0CN2xBCd/8KCbzaQhTAmQYrVmnU+1dC8ousmjk1OgiIF3I9/TXa3W
	 ZA4G6kEav+3mt/xDrZGK30+43fuTVoLMhH3ZZCHWfIQiDysnOzlS0fU2h9g/i3GcqzFCj
	 m257/aKNI2W2X0IuFOoUzSyza1yf5zuVidFIBlldzE+oX6FgMN78RGozkUn7jaf42/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660605;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=jNVxDxjJwaYp+WCfCc6G60Yi63hzy3IJxk6nTzppaS4=;
	b=yO1knCCEfNmRUi8PC6VA/Px6UHIMGtm5Ay4c6AYfhg0WomPVPQkavbXLuRHlUb/3YSsG
	 +U9UzmgLIrvHxlkAJc/mXONuTMNddiDfa523jguayonkHo8orMRpdikOlgFDH7X6TMoSL
	 RTkJvoxU/TtXT4NYsxE4/EPGmk1cG+oUSAIsec26dNB2sOY0yFU+3HbyXwznbwRCZTP6q
	 M95MwHHk50tLZ5daojRrr7f1IgIYEm6fPcKWs8k7YITNmCPQOkGnIsdkqj0lZ5xrPijDh
	 BKhCJ7cE6V3akK6+paBiAcPK1NUqMOLCo58Y7ZYNhoBTuoOd3q1zh7R2DbmCe/hgF8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nPryswgG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bhuMEerv;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF610606A6B5;
	Mon,  7 Dec 2026 16:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF610606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nPryswgG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bhuMEerv
Date: Mon, 07 Dec 2026 16:23:21 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796660603;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jNVxDxjJwaYp+WCfCc6G60Yi63hzy3IJxk6nTzppaS4=;
	b=nPryswgGeCl9Aj7wZ1/T2ML1Q6N611xIRZmWhgKAl6C/Kjvm4nXqnbhldM9F+CliqlWj+N
	qp2JzmLzBhSaW4Wmj3eK5Ub1doaAxlg3iaOFmxzMEos4FGtmKby4p8q7F5pJN+I+Jm8dxl
	S2nZh8uwN7r/UuKTxWZWYsTXV1K6T09aAWHvdcud3+vhH3u/nflTMX15TsEaRhvWsxR3po
	YZj6AuEvvKZ2/SIzE1wSpbwaenh5Rp1UwGf1klvDOy8GRQdKzN2oj6TCdhu9k9nHoLDwgf
	L4Pmz9UAWNUOy3rDsTX/zz5Bo01azJ45jPRz70xGKAVVkAsX08luxppgtTv00Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796660603;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jNVxDxjJwaYp+WCfCc6G60Yi63hzy3IJxk6nTzppaS4=;
	b=bhuMEervDkRR/ZHx9//CVpAMWKV6iQ5yWUgLbbkZxscqNDjh3vGJ53rH7CwrSFCou7LANw
	L6AWLYbU071B+pAw==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: core/rseq] selftests/rseq: Test an affinity change by another
 process during execve
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Thomas Gleixner <tglx@kernel.org>, Karl Mehltretter <kmehltretter@gmail.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C6c24a904f79b1dcc0696488e3c91314de623b6a6=2E1796169?=
 =?utf-8?q?827=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C6c24a904f79b1dcc0696488e3c91314de623b6a6=2E17961698?=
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
Message-ID: <179666060179.2286038.10400111659286276775.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the core/rseq branch of tip:

Commit-ID:     d8d78615702a4a9929cc4804f46b4274903f70d7
Gitweb:        https://git.kernel.org/tip/d8d78615702a4a9929cc4804f46b4274903=
f70d7
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Tue, 01 Dec 2026 19:27:56 -05:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 17:18:38 +01:00

selftests/rseq: Test an affinity change by another process during execve

The number of concurrency IDs of an mm follows the CPUs its threads
are allowed on. Another process can widen the affinity of a task while
the task is in execve(). The new mm must then include the new CPUs, or
its IDs are no longer compact. No test checks this.

On tip sched/urgent, the change is lost when it lands between
mm_init_cid() and the join of the new mm. In this sequence, the parent
is the test process and the child is single-threaded. CPU 0 and CPU 1
stand for the first two CPUs the test may use.

  parent                              child
  ------                              -----
  sched_setaffinity(self, CPU 0)
  fork()
                                      (allowed on CPU 0 only)
  sched_setaffinity(self, CPU 1)
                                      execve()
                                        bprm_execve()
                                          ... exec_mmap()
                                                mm_init_cid(new mm)
                                                  nr_cpus_allowed =3D 1
  sched_setaffinity(child, all CPUs)
    set_cpus_allowed_common()
      mm_update_cpus_allowed(new mm)
        users =3D=3D 0: return
                                          sched_mm_cid_after_execve()
                                            sched_mm_cid_fork()
                                              users =3D 1

The new mm keeps one allowed CPU, so max_cids is 1. Two threads then
switch it to per CPU mode, and it does not switch back. Each CPU keeps
the CID it took.

Add mm_cid_exec_affinity_test. It runs this sequence up to 60 times, with a
different delay before the parent widens the affinity. The new program
runs one thread per CPU, then keeps two. Both must read an mm_cid below
2. The header comment of the test has the details. A first case allows
all CPUs from the start. It passes on tip sched/urgent and with each
kernel patch of this series. Both cases are skipped with fewer than 4
CPUs.

The second case fails on tip sched/urgent, on every guest with 4 to 64
CPUs. On the 64-CPU guest:

  mm_cid 1 and 63 with 2 threads, largest spinner mm_cid 63 with 64 threads
  # attempt 4, 148 us delay before the affinity change
  not ok 2 affinity widened by another process during execve

With "sched/mmcid: Move the execve() hooks into exec_mmap()" alone, the
case still fails at times: on one 16-CPU guest in each of three runs.
That patch moves sched_mm_cid_after_execve() into exec_mmap(), a few
lines after mm_init_cid(). The change can still land in between. The
case passes on every guest after "sched/mmcid: Add the allowed CPUs of
each joining task to the mm".

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://patch.msgid.link/6c24a904f79b1dcc0696488e3c91314de623b6a6.17961=
69827.git.mathieu.desnoyers@efficios.com
---
 tools/testing/selftests/rseq/.gitignore                  |   1 +-
 tools/testing/selftests/rseq/Makefile                    |   2 +-
 tools/testing/selftests/rseq/mm_cid_exec_affinity_test.c | 288 +++++++-
 3 files changed, 290 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/rseq/mm_cid_exec_affinity_test.c

diff --git a/tools/testing/selftests/rseq/.gitignore b/tools/testing/selftest=
s/rseq/.gitignore
index ff63ada..4c02ff8 100644
--- a/tools/testing/selftests/rseq/.gitignore
+++ b/tools/testing/selftests/rseq/.gitignore
@@ -12,6 +12,7 @@ param_test_mm_cid_compare_twice
 mm_cid_bound_test
 mm_cid_execve_test
 mm_cid_transition_test
+mm_cid_exec_affinity_test
 syscall_errors_test
 slice_test
 legacy_check
diff --git a/tools/testing/selftests/rseq/Makefile b/tools/testing/selftests/=
rseq/Makefile
index 7fd02a9..9a3c283 100644
--- a/tools/testing/selftests/rseq/Makefile
+++ b/tools/testing/selftests/rseq/Makefile
@@ -33,7 +33,7 @@ TEST_PROGS =3D $(if $(filter 1,$(RSEQ_ARCH_SUPPORTED)),$(RS=
EQ_TEST_PROGS))
 RSEQ_TEST_GEN_PROGS =3D basic_test basic_percpu_ops_test basic_percpu_ops_mm=
_cid_test \
 		 param_test_benchmark param_test_mm_cid_benchmark \
 		 mm_cid_execve_test mm_cid_transition_test \
-		 mm_cid_bound_test
+		 mm_cid_bound_test mm_cid_exec_affinity_test
=20
 RSEQ_TEST_GEN_PROGS_EXTENDED =3D librseq.so \
 	param_test \
diff --git a/tools/testing/selftests/rseq/mm_cid_exec_affinity_test.c b/tools=
/testing/selftests/rseq/mm_cid_exec_affinity_test.c
new file mode 100644
index 0000000..3aa82f1
--- /dev/null
+++ b/tools/testing/selftests/rseq/mm_cid_exec_affinity_test.c
@@ -0,0 +1,288 @@
+// SPDX-License-Identifier: LGPL-2.1
+/*
+ * The concurrency IDs after another process widens the affinity of a task
+ * during its execve(2).
+ *
+ * The kernel sizes the ID range of an mm from the CPUs which its threads
+ * are allowed on. A task in execve(2) cannot change its own affinity, but
+ * another task can. The new mm must count the CPUs of that change.
+ *
+ * A child allowed on one CPU runs this test again with execve(2). The
+ * parent runs on another CPU. It widens the affinity of the child to all
+ * CPUs after a delay, which starts when the child is about to call
+ * execve(2). The delay differs on each attempt, so that some changes land
+ * during the execve(2).
+ *
+ * The new program waits until it is allowed on all CPUs. It runs one
+ * thread per CPU: the main thread and spinners. It lets them spread. Then
+ * it stops all spinners but the one with the largest mm_cid. A thread
+ * whose mm_cid is not below max_cids takes a free one below it when it is
+ * scheduled in. With two threads, max_cids is 2, so both must read an
+ * mm_cid below 2. If the new mm missed the change, it counts one CPU and
+ * stays in per CPU mode. The kept spinner can then keep its large mm_cid.
+ * A first case runs the same program with all CPUs allowed from the
+ * start.
+ *
+ * The new program does not change its own affinity. Such a change would
+ * add its CPUs to the mm, and hide a lost change.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <pthread.h>
+#include <sched.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/wait.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "rseq.h"
+#include "kselftest.h"
+
+#define MIN_CPUS	4
+#define MAX_SPINNERS	64
+#define ATTEMPTS	60
+#define MAX_DELAY_US	1500
+#define SPREAD_US	50000
+#define SETTLE_US	50000
+#define WIDE_WAIT_US	5000000
+
+#define CHILD_PASS	0
+#define CHILD_FAIL	1
+#define CHILD_ERROR	2
+
+struct spinner {
+	pthread_t	thread;
+	unsigned int	cid;
+	int		stop;
+};
+
+static struct spinner spinners[MAX_SPINNERS];
+static int nap;
+
+static void *spinner_fn(void *arg)
+{
+	struct spinner *s =3D arg;
+
+	if (rseq_register_current_thread())
+		abort();
+	while (!RSEQ_READ_ONCE(s->stop)) {
+		RSEQ_WRITE_ONCE(s->cid, rseq_current_mm_cid());
+		/* Sleep, so that the next read follows a schedule in. */
+		if (RSEQ_READ_ONCE(nap))
+			usleep(1000);
+	}
+	rseq_unregister_current_thread();
+	return NULL;
+}
+
+/* Stop @s and join it. Return 0, or -1 after reporting a join error. */
+static int stop_spinner(struct spinner *s)
+{
+	int err;
+
+	RSEQ_WRITE_ONCE(s->stop, 1);
+	err =3D pthread_join(s->thread, NULL);
+	if (err) {
+		fprintf(stderr, "pthread_join: %s\n", strerror(err));
+		return -1;
+	}
+	return 0;
+}
+
+/*
+ * The program under test, after the execve(2). Wait for @want allowed
+ * CPUs, then check the IDs of two threads. Return a CHILD_* status.
+ */
+static int check_main(int want)
+{
+	unsigned int spread_cid =3D 0, cid, own;
+	int nr =3D want < MAX_SPINNERS ? want : MAX_SPINNERS;
+	int i, err, started =3D 0, keep =3D 0, waited =3D 0, failed =3D 0;
+	cpu_set_t mask;
+
+	for (;;) {
+		if (sched_getaffinity(0, sizeof(mask), &mask))
+			return CHILD_ERROR;
+		if (CPU_COUNT(&mask) =3D=3D want)
+			break;
+		if (waited >=3D WIDE_WAIT_US) {
+			fprintf(stderr, "allowed on %d CPUs, expected %d\n",
+				CPU_COUNT(&mask), want);
+			return CHILD_ERROR;
+		}
+		usleep(100);
+		waited +=3D 100;
+	}
+	if (rseq_register_current_thread())
+		return CHILD_ERROR;
+
+	/* One thread per CPU, this one included. */
+	for (i =3D 0; i < nr - 1; i++) {
+		err =3D pthread_create(&spinners[i].thread, NULL, spinner_fn, &spinners[i]=
);
+		if (err) {
+			fprintf(stderr, "pthread_create: %s\n", strerror(err));
+			break;
+		}
+		started++;
+	}
+	if (started)
+		usleep(SPREAD_US);
+
+	/* Keep the thread with the largest mm_cid. */
+	for (i =3D 0; i < started; i++) {
+		cid =3D RSEQ_READ_ONCE(spinners[i].cid);
+		if (cid >=3D spread_cid) {
+			spread_cid =3D cid;
+			keep =3D i;
+		}
+	}
+	for (i =3D 0; i < started; i++) {
+		if (i !=3D keep && stop_spinner(&spinners[i]))
+			failed =3D 1;
+	}
+	if (failed || started < nr - 1) {
+		if (started)
+			stop_spinner(&spinners[keep]);
+		return CHILD_ERROR;
+	}
+
+	RSEQ_WRITE_ONCE(nap, 1);
+	usleep(SETTLE_US);
+	cid =3D RSEQ_READ_ONCE(spinners[keep].cid);
+	own =3D rseq_current_mm_cid();
+	if (stop_spinner(&spinners[keep]))
+		return CHILD_ERROR;
+
+	if (cid >=3D 2 || own >=3D 2) {
+		fprintf(stderr,
+			"mm_cid %u and %u with 2 threads, largest spinner mm_cid %u with %d threa=
ds\n",
+			own, cid, spread_cid, nr);
+		return CHILD_FAIL;
+	}
+	return CHILD_PASS;
+}
+
+static void busy_wait_us(int us)
+{
+	struct timespec start, now;
+
+	clock_gettime(CLOCK_MONOTONIC, &start);
+	do {
+		clock_gettime(CLOCK_MONOTONIC, &now);
+	} while ((now.tv_sec - start.tv_sec) * 1000000L +
+		 (now.tv_nsec - start.tv_nsec) / 1000 < us);
+}
+
+/*
+ * Run the program under test in a new process that starts on the CPUs in
+ * @start. Widen its affinity to @all after @delay_us, unless @delay_us is
+ * negative. Run on the CPUs in @beside meanwhile. Return a CHILD_* status.
+ */
+static int run_attempt(const cpu_set_t *start, const cpu_set_t *beside,
+		       const cpu_set_t *all, int delay_us)
+{
+	char want[16], arg0[] =3D "mm_cid_exec_affinity_test", arg1[] =3D "check";
+	char *const av[] =3D { arg0, arg1, want, NULL };
+	int go[2], status =3D 0;
+	pid_t child;
+	char c =3D 0;
+
+	snprintf(want, sizeof(want), "%d", CPU_COUNT(all));
+	if (pipe2(go, O_CLOEXEC))
+		ksft_exit_fail_msg("pipe2: %s\n", strerror(errno));
+	if (sched_setaffinity(0, sizeof(*start), start))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	child =3D fork();
+	if (!child) {
+		if (write(go[1], &c, 1) !=3D 1)
+			_exit(CHILD_ERROR);
+		execv("/proc/self/exe", av);
+		_exit(CHILD_ERROR);
+	}
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	/* On the CPU of the child, the change would wait for its execve(2). */
+	if (sched_setaffinity(0, sizeof(*beside), beside))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	close(go[1]);
+	if (read(go[0], &c, 1) =3D=3D 1 && delay_us >=3D 0) {
+		busy_wait_us(delay_us);
+		/* The child is in execve(2), or about to enter or leave it. */
+		if (sched_setaffinity(child, sizeof(*all), all))
+			ksft_print_msg("sched_setaffinity on the child: %s\n", strerror(errno));
+	}
+	close(go[0]);
+	if (sched_setaffinity(0, sizeof(*all), all))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) !=3D child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	if (!WIFEXITED(status))
+		ksft_exit_fail_msg("the process under test was killed by signal %d\n",
+				   WTERMSIG(status));
+	return WEXITSTATUS(status);
+}
+
+int main(int argc, char **argv)
+{
+	cpu_set_t all, one, beside;
+	int status, i, cpu;
+
+	if (argc =3D=3D 3 && !strcmp(argv[1], "check"))
+		return check_main(atoi(argv[2]));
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
+	if (CPU_COUNT(&all) < MIN_CPUS) {
+		ksft_test_result_skip("all CPUs allowed before execve: fewer than %d CPUs\=
n",
+				      MIN_CPUS);
+		ksft_test_result_skip("affinity widened during execve: fewer than %d CPUs\=
n",
+				      MIN_CPUS);
+		ksft_finished();
+	}
+
+	/* The child starts on the first CPU, the parent runs on the second. */
+	CPU_ZERO(&one);
+	CPU_ZERO(&beside);
+	for (cpu =3D 0; cpu < CPU_SETSIZE; cpu++) {
+		if (!CPU_ISSET(cpu, &all))
+			continue;
+		if (!CPU_COUNT(&one)) {
+			CPU_SET(cpu, &one);
+		} else {
+			CPU_SET(cpu, &beside);
+			break;
+		}
+	}
+
+	status =3D run_attempt(&all, &all, &all, -1);
+	if (status =3D=3D CHILD_ERROR)
+		ksft_exit_fail_msg("the process under test failed to run\n");
+	ksft_test_result(status =3D=3D CHILD_PASS, "all CPUs allowed before execve\=
n");
+
+	for (i =3D 0; i < ATTEMPTS; i++) {
+		status =3D run_attempt(&one, &beside, &all, (i * 37) % MAX_DELAY_US);
+		if (status =3D=3D CHILD_ERROR)
+			ksft_exit_fail_msg("the process under test failed to run\n");
+		if (status !=3D CHILD_PASS) {
+			ksft_print_msg("attempt %d, %d us delay before the affinity change\n",
+				       i, (i * 37) % MAX_DELAY_US);
+			break;
+		}
+	}
+	ksft_test_result(status =3D=3D CHILD_PASS,
+			 "affinity widened by another process during execve\n");
+	ksft_finished();
+}
