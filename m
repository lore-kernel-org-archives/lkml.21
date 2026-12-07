Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660611;
	b=j1DQKEtjJoJZkjFp4f7XNF89lag0yd1iVKgxPjM+n10pLtmLwt/SSdvyxvbPeXcdKv4P
	 6VoDSKIMTIM7HasJfR+NaKtWW/5+hcuokueKzEfkT//bXbNqpniGVxepwDxYhJ0J1kbUI
	 ogp0Fz5N6bGp84/qvjv7FF714I6XY9tQPmfAE6GRI6V5SDLry9DlGijL7rJsGoL6UxgxT
	 4A4RyYrZJhYGr/9R1Zf3pf9amz+ups3siJZJ2vda4IuPEEXFnVyRfLvzyft2pt9kUBDec
	 sx/2IvY36jtpF0ojng4G3Ni2Z7OQsY1YVJTT9PWev3viBK3wQlcENXgX6aU/d7ljADg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660611;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=ceyT5RneTgpKKeFDXoT2JkOL5ORuLX6OI8s/N6dTkfk=;
	b=LApoxZ2sxk8PjXQwpo+9P3/+uGb6n+SsbnQF3jSVN8MyQwpMcCt3OUdBdt69WLlGzRLF
	 KQp++T9aGIc6dkbwbEb12bYz2oeD01EgXALTnTG35o8s/WqT+RVpllrEW8hfllTTRnUK1
	 h7gpsFV/lBQpQXA+CyrH3UeH9WP/konvGF2MXOkXsdRkiRW6TyJq/U2Gku8liD2c6HxDB
	 CZnV1VLQ+TEG6Er/e/4e+RF72FGfoLTyUDOQ/ZJIRXs659HZ4jDvV0PUMbe0WPR4CBjJP
	 OUSAHK20+19oKm7Gf68LT+Spd77Mw/uOaTPZgb3vIKOfRr0fGURcjpI0YPgxFK41bDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gnTSJT8o;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8IOMLgHy;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D4460A2615;
	Mon,  7 Dec 2026 16:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D4460A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gnTSJT8o;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8IOMLgHy
Date: Mon, 07 Dec 2026 16:23:24 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796660606;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ceyT5RneTgpKKeFDXoT2JkOL5ORuLX6OI8s/N6dTkfk=;
	b=gnTSJT8ohtc4v7YxYaX4VsQ+BM8WlTRXYAl3in5z0mXpeC+zyeZUadD5xN2GTHPzdl4aAw
	0vk246ANTLY3xJLVlMz4Dg471ug9zVsPWeHejvAaUsfOJVf04MogTZauULc5FQQlsChsSM
	XISj2T5/EgqDAkn1m2iBNla5cJ6ggn+R0zpcLsuNuJtS7o9ovYe19mm7FjIsS8rj5vt5o9
	WHqzKShMTP4OFQ0T0kQ1TS6pPz7pFgPYx4Si8AA+kxuoDVHJ6/nnmlH2HnzeeIdVEv9m9P
	c0MKgH+bAZ07oQ+xckxTVf618tT7FsgculzVnG/HKlmkfSZyAFxQpzxyMCc7Vw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796660606;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ceyT5RneTgpKKeFDXoT2JkOL5ORuLX6OI8s/N6dTkfk=;
	b=8IOMLgHy+pzEyQrv2eXRAKJcrjFfIgHbsCqQqNCaI81avy2fHbLFZgMS1DojlYlsGxcmb1
	YIyknq7OcZgjy7Ag==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: core/rseq] selftests/rseq: Test the concurrency IDs across
 ownership mode switches
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Thomas Gleixner <tglx@kernel.org>, Karl Mehltretter <kmehltretter@gmail.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C78fe7589108626d422ef63f519997a3c6b06facb=2E1796169?=
 =?utf-8?q?827=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C78fe7589108626d422ef63f519997a3c6b06facb=2E17961698?=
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
Message-ID: <179666060472.2286038.17291698039779062945.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the core/rseq branch of tip:

Commit-ID:     a39970b3eb8a64a1dbdf5cb5380c14513e7f4bf6
Gitweb:        https://git.kernel.org/tip/a39970b3eb8a64a1dbdf5cb5380c14513e7=
f4bf6
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Tue, 01 Dec 2026 19:27:54 -05:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 17:18:38 +01:00

selftests/rseq: Test the concurrency IDs across ownership mode switches

Either the tasks or the CPUs own the concurrency IDs (CIDs) of an mm.
This is its ownership mode. The kernel switches to per CPU mode when
the mm has more users than CIDs. It switches back to per task mode when
the user count drops below a lower threshold. An affinity change that
widens the allowed CPUs of the mm raises that threshold.

No test switches the mode back and forth while threads use their CIDs.

Add mm_cid_transition_test. Its worker threads count in an array
indexed by their mm_cid, with no lock. Two workers that run with the
same mm_cid at the same time can lose counts. One worker also fails
execve() in a loop, and another calls vfork() in a loop. The test has
three cases:
- Case 1 creates and ends 1 to 16 workers per round, on at most four
  CPUs. 16 workers exceed the CIDs on any machine.
- Case 2 does the same on all CPUs.
- Case 3 starts three workers on two CPUs, with no execve() worker. The
  main thread then widens its own affinity to all CPUs. This can switch
  the mm back to per task mode while the workers count.

A case fails when counts are lost, or when an mm_cid is not below the
number of possible CPUs.

On tip sched/urgent, a thread reads an mm_cid of 0x80000000. Case 1
fails on guests with 2 to 64 CPUs:

  thread count changes: mm_cid 2147483648 (0x80000000), 8 possible CPUs
  not ok 1 thread count changes on at most 4 CPUs

Case 2 fails on the same guests, except those with 18 CPUs or more
(here 48 and 64).
There, the mm has at least as many CIDs as users, and stays in per task
mode.

Both pass after "sched/mmcid: Move the execve() hooks into
exec_mmap()". Case 3 passes on tip sched/urgent, and with each of
patches 1 to 4 added in turn.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://patch.msgid.link/78fe7589108626d422ef63f519997a3c6b06facb.17961=
69827.git.mathieu.desnoyers@efficios.com
---
 tools/testing/selftests/rseq/.gitignore               |   1 +-
 tools/testing/selftests/rseq/Makefile                 |   5 +-
 tools/testing/selftests/rseq/mm_cid_transition_test.c | 388 +++++++++-
 3 files changed, 391 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/selftests/rseq/mm_cid_transition_test.c

diff --git a/tools/testing/selftests/rseq/.gitignore b/tools/testing/selftest=
s/rseq/.gitignore
index 1d94aaf..e8afb37 100644
--- a/tools/testing/selftests/rseq/.gitignore
+++ b/tools/testing/selftests/rseq/.gitignore
@@ -10,6 +10,7 @@ param_test_mm_cid
 param_test_mm_cid_benchmark
 param_test_mm_cid_compare_twice
 mm_cid_execve_test
+mm_cid_transition_test
 syscall_errors_test
 slice_test
 legacy_check
diff --git a/tools/testing/selftests/rseq/Makefile b/tools/testing/selftests/=
rseq/Makefile
index afeb917..cad2cc5 100644
--- a/tools/testing/selftests/rseq/Makefile
+++ b/tools/testing/selftests/rseq/Makefile
@@ -31,9 +31,8 @@ TEST_GEN_PROGS_EXTENDED =3D $(if $(filter 1,$(RSEQ_ARCH_SUP=
PORTED)),$(RSEQ_TEST_GE
 TEST_PROGS =3D $(if $(filter 1,$(RSEQ_ARCH_SUPPORTED)),$(RSEQ_TEST_PROGS))
=20
 RSEQ_TEST_GEN_PROGS =3D basic_test basic_percpu_ops_test basic_percpu_ops_mm=
_cid_test \
-		param_test_benchmark param_test_mm_cid_benchmark \
-		mm_cid_execve_test
-
+		 param_test_benchmark param_test_mm_cid_benchmark \
+		 mm_cid_execve_test mm_cid_transition_test
=20
 RSEQ_TEST_GEN_PROGS_EXTENDED =3D librseq.so \
 	param_test \
diff --git a/tools/testing/selftests/rseq/mm_cid_transition_test.c b/tools/te=
sting/selftests/rseq/mm_cid_transition_test.c
new file mode 100644
index 0000000..eef1a09
--- /dev/null
+++ b/tools/testing/selftests/rseq/mm_cid_transition_test.c
@@ -0,0 +1,388 @@
+// SPDX-License-Identifier: LGPL-2.1
+/*
+ * Check the concurrency IDs while the kernel switches their ownership
+ * mode.
+ *
+ * The tasks own the IDs of an mm while there are few threads. The CPUs
+ * own them once there are more threads than IDs. The kernel switches mode
+ * when the thread count crosses a threshold. An affinity change that
+ * widens the allowed CPUs can also switch it back to per task mode.
+ *
+ * The main thread starts worker threads. It stops them after a while and
+ * waits for them to exit. Each worker does this:
+ * - It counts in an array indexed by its mm_cid, in an rseq critical
+ *   section with no lock. Two workers that run with the same mm_cid at
+ *   the same time can lose counts.
+ * - Except in case 3, worker 0 also fails execve(2) in a loop. Before
+ *   "sched/mmcid: Move the execve() hooks into exec_mmap()", each failure
+ *   left the CID management of the mm and joined it again.
+ * - Worker 1 also calls vfork(2) in a loop. The child is a user of the
+ *   CIDs of the mm until it exits.
+ *
+ * Cases 1 and 2 run rounds of 1 to 16 workers, on at most four CPUs and on
+ * all CPUs. Case 3 starts three workers on two CPUs. The main thread then
+ * widens its own affinity while the workers count.
+ *
+ * The test fails when counts are lost, or when an mm_cid is not below the
+ * number of possible CPUs. A kernel that loops in mm_get_cid() shows as a
+ * timeout.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <limits.h>
+#include <pthread.h>
+#include <sched.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include "rseq.h"
+#include "kselftest.h"
+
+#define MAX_CIDS	CPU_SETSIZE
+#define MAX_WORKERS	16
+#define ROUNDS		200
+#define WIDEN_RUNS	100
+#define ROUND_US	500
+#define MAX_TRIES	1000000
+
+#define CHILD_PASS	0
+#define CHILD_FAIL	1
+#define CHILD_ERROR	2
+
+struct worker {
+	pthread_t	thread;
+	intptr_t	counted;
+	unsigned int	bad_cid;
+	bool		execs;
+	bool		vforks;
+};
+
+static intptr_t counts[MAX_CIDS];
+static struct worker workers[MAX_WORKERS];
+static int stop;
+static int nr_possible;
+static cpu_set_t all_cpus;
+static char exec_path[PATH_MAX];
+
+/*
+ * Add one to the count of the current mm_cid. Record an mm_cid not below
+ * the possible CPUs in @w instead.
+ */
+static void count_one(struct worker *w)
+{
+	for (;;) {
+		unsigned int cid =3D rseq_current_mm_cid();
+
+		if (cid >=3D (unsigned int)nr_possible || cid >=3D MAX_CIDS) {
+			w->bad_cid =3D cid;
+			return;
+		}
+		if (!rseq_addv(RSEQ_MO_RELAXED, RSEQ_PERCPU_MM_CID, &counts[cid], 1, cid))=
 {
+			w->counted++;
+			return;
+		}
+	}
+}
+
+static int join_failed;
+
+/* Join @t. Report an error and set join_failed if that fails. */
+static void join_thread(pthread_t t)
+{
+	int err =3D pthread_join(t, NULL);
+
+	if (err) {
+		fprintf(stderr, "pthread_join: %s\n", strerror(err));
+		RSEQ_WRITE_ONCE(join_failed, 1);
+	}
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
+static void *worker_fn(void *arg)
+{
+	struct worker *w =3D arg;
+	char *const av[] =3D { exec_path, NULL };
+	int i;
+
+	if (rseq_register_current_thread())
+		abort();
+	while (!RSEQ_READ_ONCE(stop) && w->bad_cid =3D=3D UINT_MAX) {
+		for (i =3D 0; i < 100; i++)
+			count_one(w);
+		if (w->execs && execve(exec_path, av, NULL) =3D=3D -1 && errno !=3D ENOEXE=
C) {
+			fprintf(stderr, "execve: %s, expected ENOEXEC\n", strerror(errno));
+			abort();
+		}
+		if (w->vforks) {
+			pid_t pid =3D vfork();
+
+			if (!pid)
+				_exit(0);
+			if (pid < 0 || waitpid(pid, NULL, 0) !=3D pid) {
+				fprintf(stderr, "vfork: %s\n", strerror(errno));
+				abort();
+			}
+		}
+	}
+	rseq_unregister_current_thread();
+	return NULL;
+}
+
+/*
+ * Run @nr workers for a while. Unless @widen_us is negative, widen the
+ * affinity of this thread to all CPUs @widen_us after the start. Return 0,
+ * or -1 on an error.
+ */
+static int run_round(int nr, int widen_us)
+{
+	int i, started =3D 0, widened =3D 1;
+
+	RSEQ_WRITE_ONCE(stop, 0);
+	for (i =3D 0; i < nr; i++) {
+		int err, tries =3D 0;
+
+		workers[i].execs =3D i =3D=3D 0 && exec_path[0];
+		workers[i].vforks =3D i =3D=3D 1;
+		/* clone(CLONE_FS) fails with EAGAIN while a thread is in execve. */
+		do {
+			err =3D pthread_create(&workers[i].thread, NULL, worker_fn, &workers[i]);
+			if (err =3D=3D EAGAIN)
+				sched_yield();
+		} while (err =3D=3D EAGAIN && ++tries < MAX_TRIES);
+		if (err)
+			break;
+		started++;
+	}
+	if (widen_us >=3D 0) {
+		usleep(widen_us);
+		/* The union of allowed CPUs of the mm grows. */
+		if (sched_setaffinity(0, sizeof(all_cpus), &all_cpus)) {
+			fprintf(stderr, "sched_setaffinity: %s\n", strerror(errno));
+			widened =3D 0;
+		}
+	}
+	usleep(ROUND_US);
+	RSEQ_WRITE_ONCE(stop, 1);
+	for (i =3D 0; i < started; i++)
+		join_thread(workers[i].thread);
+	return started =3D=3D nr && widened && !RSEQ_READ_ONCE(join_failed) ? 0 : -=
1;
+}
+
+/*
+ * Compare the sum of the array with the counts of the workers, and report
+ * any mm_cid not below the possible CPUs. Return a CHILD_* status.
+ */
+static int check_counts(const char *what)
+{
+	intptr_t counted =3D 0, total =3D 0;
+	int i, ret =3D CHILD_PASS;
+
+	for (i =3D 0; i < MAX_WORKERS; i++) {
+		counted +=3D workers[i].counted;
+		if (workers[i].bad_cid !=3D UINT_MAX) {
+			fprintf(stderr, "%s: mm_cid %u (0x%x), %d possible CPUs\n",
+				what, workers[i].bad_cid, workers[i].bad_cid, nr_possible);
+			ret =3D CHILD_FAIL;
+		}
+	}
+	for (i =3D 0; i < MAX_CIDS; i++)
+		total +=3D counts[i];
+	if (total !=3D counted) {
+		fprintf(stderr, "%s: %ld counts lost out of %ld: two threads ran with one =
mm_cid\n",
+			what, (long)(counted - total), (long)counted);
+		ret =3D CHILD_FAIL;
+	}
+	return ret;
+}
+
+static void init_workers(void)
+{
+	int i;
+
+	for (i =3D 0; i < MAX_WORKERS; i++)
+		workers[i].bad_cid =3D UINT_MAX;
+}
+
+/*
+ * Create a file in @dir that no binfmt handler recognises, and leave its
+ * path in exec_path. execve(2) on it fails with ENOEXEC in bprm_execve(),
+ * before the other threads are killed. Return 0, or -1.
+ */
+static int make_unknown_format_file(const char *dir)
+{
+	static const char junk[] =3D "not a binary of any known format\n";
+	char *const av[] =3D { exec_path, NULL };
+	bool written;
+	int fd;
+
+	snprintf(exec_path, sizeof(exec_path), "%s/mm_cid_transition_test.XXXXXX", =
dir);
+	fd =3D mkstemp(exec_path);
+	if (fd < 0)
+		goto fail;
+	written =3D write(fd, junk, sizeof(junk) - 1) =3D=3D (ssize_t)sizeof(junk) =
- 1 &&
+		  !fchmod(fd, 0755);
+	if (close(fd) || !written)
+		goto unlink;
+	if (execve(exec_path, av, NULL) =3D=3D -1 && errno =3D=3D ENOEXEC)
+		return 0;
+unlink:
+	remove_file(exec_path);
+fail:
+	exec_path[0] =3D '\0';
+	return -1;
+}
+
+/* Rounds of 1 to MAX_WORKERS threads: the count crosses both thresholds. */
+static int run_child_rounds(int unused)
+{
+	int round, ret;
+
+	init_workers();
+	/* Without the file the rounds run with no execve. */
+	if (make_unknown_format_file("/tmp") && make_unknown_format_file("."))
+		fprintf(stderr, "no unknown format file: the rounds run without execve\n");
+	for (round =3D 0; round < ROUNDS; round++) {
+		if (run_round(1 + (round * 7) % MAX_WORKERS, -1)) {
+			ret =3D CHILD_ERROR;
+			goto out;
+		}
+	}
+	ret =3D check_counts("thread count changes");
+out:
+	if (exec_path[0] && remove_file(exec_path) && ret =3D=3D CHILD_PASS)
+		ret =3D CHILD_ERROR;
+	return ret;
+}
+
+/* Run one round that widens the allowed CPUs @delay_us after its start. */
+static int run_child_widen(int delay_us)
+{
+	init_workers();
+	if (run_round(3, delay_us))
+		return CHILD_ERROR;
+	return check_counts("affinity change");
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
+/*
+ * Run @fn(@arg) in a new process and return its exit status. The affinity
+ * is @narrow when its mm is created. The union of allowed CPUs of an mm
+ * starts there and only grows.
+ */
+static int run_under_test(int (*fn)(int), int arg, const cpu_set_t *narrow)
+{
+	int status =3D 0;
+	pid_t child;
+
+	if (sched_setaffinity(0, sizeof(*narrow), narrow))
+		ksft_exit_skip("sched_setaffinity: %s\n", strerror(errno));
+	child =3D fork();
+	if (!child)
+		_exit(fn(arg));
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	if (sched_setaffinity(0, sizeof(all_cpus), &all_cpus))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) !=3D child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	if (!WIFEXITED(status))
+		ksft_exit_fail_msg("the process under test was killed by signal %d\n",
+				   WTERMSIG(status));
+	if (WEXITSTATUS(status) > CHILD_FAIL)
+		ksft_exit_fail_msg("the process under test failed to run\n");
+	return WEXITSTATUS(status);
+}
+
+int main(void)
+{
+	cpu_set_t narrow;
+	int status, i;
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
+	if (sched_getaffinity(0, sizeof(all_cpus), &all_cpus))
+		ksft_exit_fail_msg("sched_getaffinity: %s\n", strerror(errno));
+	nr_possible =3D read_nr_possible();
+	if (nr_possible <=3D 0)
+		ksft_exit_skip("cannot read the possible CPUs\n");
+
+	narrow_cpus(&narrow, &all_cpus, 4);
+	status =3D run_under_test(run_child_rounds, 0, &narrow);
+	ksft_test_result(status =3D=3D CHILD_PASS, "thread count changes on at most=
 4 CPUs\n");
+
+	status =3D run_under_test(run_child_rounds, 0, &all_cpus);
+	ksft_test_result(status =3D=3D CHILD_PASS, "thread count changes on all CPU=
s\n");
+
+	narrow_cpus(&narrow, &all_cpus, 2);
+	for (i =3D 0; i < WIDEN_RUNS; i++) {
+		status =3D run_under_test(run_child_widen, (i * 13) % ROUND_US, &narrow);
+		if (status !=3D CHILD_PASS)
+			break;
+	}
+	ksft_test_result(status =3D=3D CHILD_PASS, "affinity change widens the allo=
wed CPUs\n");
+	ksft_finished();
+}
