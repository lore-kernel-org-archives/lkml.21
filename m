Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660610;
	b=hvWZ6WxIQgng6JP++5v5EsD8KqExoBTW7yHn42QSWHv9BHDaD8CYiO0W2lsv5VQ1nLAq
	 3WHh8yhxrjt4IUYXhHFoeVMpb7W0OlulyBMYDRX1REF5938bXhCKNK6xWtaeElN854X/K
	 IGgLTJkK/CZLoQsmCRiI/rnZ25byGBujmeH7t/SFoBnFsWALZ1uxJlDsQNQAMZ19Tan+3
	 xyL6xtvzWikYX78dbw7RgCERnumxPWRQ04pp1ENI8cQqMESz6u9nh9ncqJRFcBUnoK3ze
	 dV2LMBnQA1i1rrDapeHnhRGkj5rrJt5KPFqcHE0Q4E1JJ01P9oCFGR4h5Q3vlLGVMcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660610;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=aU8DQUwwVbLC1nO3rtHEZ/1o0UJLDIc9FMhkY68US+0=;
	b=qj/7G+DvHm++qk0ldtWbccqemYHDvTHpDTV8gMPg2PH5TKUK9TQ2WaaXEgEu2fdQxdCv
	 zc9DEET8xnJpm5Ky71G9NlzJZPzwvTi9q66KO4zHO7ZUFlxUMLmaCa8I538vozvbu1X1z
	 qiPRrVWgSr+dp8R9vUWqcoAJMhoquRH+JdTSnbWzb3f38Ca9BXJfZxjns1t/Yite+NR+K
	 5ssAFV8IyaoSzT+djedJRy4zdFRIisKvifiDTyFWPiGW73Ux4NSrIOwvAYR9d07tTGo4U
	 J2sg+/SWU2Gy3AePAyr2S84IPlc/KruSIEDzoiLMBTd+fF2VnQAiFBgVjvOAgRx/IMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xi5l4pTY;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=igHzLk1f;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D5D60A2616;
	Mon,  7 Dec 2026 16:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D5D60A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xi5l4pTY;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=igHzLk1f
Date: Mon, 07 Dec 2026 16:23:26 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796660607;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aU8DQUwwVbLC1nO3rtHEZ/1o0UJLDIc9FMhkY68US+0=;
	b=xi5l4pTYafBmMcPkSJdUQiuEejjPt0ApiREUk1ThHs2Huv7xFgdFax0xCZgPdY/AD+PtQK
	XxLDL9gE3qTPoiStI8UCzwKQXqPF4xCRQ32ja6KmTFG6xOiD3WAYNcxwX9QB8jJNRfrlTE
	Q4scYm06DUa1X/WZb+pzD2Q9sZorGvF+NqbhBtnKaIbgkti7cN4gbVaqxFIRgdQL658GhC
	VnyOsBWgNLnub7E6V+nhEAJwqUVfPOOM4RQM1XxoAdbM7vSvPEWOr2ZrqBl9BHz9zawfcu
	nsfNiNlNeVbs3IF2ls4spAAvNF51EDFqxcTqv7JvX/Do8DtbmLbin0UoLg3Acg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796660607;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aU8DQUwwVbLC1nO3rtHEZ/1o0UJLDIc9FMhkY68US+0=;
	b=igHzLk1f1pWv/fbjBSS7pTzpxk77k6OTmfjgIBlc8HFdgPXzn3+8C7/IAB8XTBfWlSxYlp
	y/MneoN2Up2/z7CA==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: core/rseq] selftests/rseq: Test the concurrency ID after a
 failed execve
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Thomas Gleixner <tglx@kernel.org>, Karl Mehltretter <kmehltretter@gmail.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C3b7636559d5a0bd76d360bc635a7d9c6af8c084a=2E1796169?=
 =?utf-8?q?827=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C3b7636559d5a0bd76d360bc635a7d9c6af8c084a=2E17961698?=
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
Message-ID: <179666060619.2286038.12616716217771828927.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the core/rseq branch of tip:

Commit-ID:     9bc8d43eb582d49344d200611cf0bba6a0d578aa
Gitweb:        https://git.kernel.org/tip/9bc8d43eb582d49344d200611cf0bba6a0d=
578aa
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Tue, 01 Dec 2026 19:27:53 -05:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 17:18:38 +01:00

selftests/rseq: Test the concurrency ID after a failed execve

A failed execve() returns to user space in the same mm. The mm_cid that
the task reads there must be a valid ID. No test checks this.

In per CPU mode, the CPUs own the CIDs of the mm, not the tasks. A task
that joins the CID management of the mm then gets no CID. It takes the
CID of its CPU when it is scheduled in. On tip sched/urgent, a failed
execve() makes the task leave the CID management of its mm and join it
again. The task then returns to user space before it is scheduled in
again, and reads an mm_cid of 0x80000000.

Add mm_cid_execve_test. Its main thread calls execve() on a file that no
binfmt handler recognises, while four other threads run. The call fails
with ENOEXEC before de_thread() kills the other threads. The main thread
reads its mm_cid after each call. The value must stay below the number
of possible CPUs, the only bound. The kernel also aims at a value below
the number of allowed CPUs. That is a target: the test prints a note
when it misses it, and does not fail.

Per CPU mode needs more threads than the mm has CIDs. The allowed CPUs
of an mm only grow. So the test narrows its affinity to two CPUs before
it forks the process under test. Five threads are then enough on any
machine.

On tip sched/urgent, the test fails on guests with 2 to 64 CPUs:

  mm_cid 2147483648 (0x80000000) after a failed execve, round 0 of 100
  not ok 1 mm_cid after a failed execve

It passes after "sched/mmcid: Move the execve() hooks into exec_mmap()".

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://patch.msgid.link/3b7636559d5a0bd76d360bc635a7d9c6af8c084a.17961=
69827.git.mathieu.desnoyers@efficios.com
---
 tools/testing/selftests/rseq/.gitignore           |   1 +-
 tools/testing/selftests/rseq/Makefile             |   4 +-
 tools/testing/selftests/rseq/mm_cid_execve_test.c | 319 +++++++++++++-
 3 files changed, 323 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/rseq/mm_cid_execve_test.c

diff --git a/tools/testing/selftests/rseq/.gitignore b/tools/testing/selftest=
s/rseq/.gitignore
index 9b6eb6c..1d94aaf 100644
--- a/tools/testing/selftests/rseq/.gitignore
+++ b/tools/testing/selftests/rseq/.gitignore
@@ -9,6 +9,7 @@ param_test_compare_twice
 param_test_mm_cid
 param_test_mm_cid_benchmark
 param_test_mm_cid_compare_twice
+mm_cid_execve_test
 syscall_errors_test
 slice_test
 legacy_check
diff --git a/tools/testing/selftests/rseq/Makefile b/tools/testing/selftests/=
rseq/Makefile
index ce8721e..afeb917 100644
--- a/tools/testing/selftests/rseq/Makefile
+++ b/tools/testing/selftests/rseq/Makefile
@@ -31,7 +31,9 @@ TEST_GEN_PROGS_EXTENDED =3D $(if $(filter 1,$(RSEQ_ARCH_SUP=
PORTED)),$(RSEQ_TEST_GE
 TEST_PROGS =3D $(if $(filter 1,$(RSEQ_ARCH_SUPPORTED)),$(RSEQ_TEST_PROGS))
=20
 RSEQ_TEST_GEN_PROGS =3D basic_test basic_percpu_ops_test basic_percpu_ops_mm=
_cid_test \
-		 param_test_benchmark param_test_mm_cid_benchmark
+		param_test_benchmark param_test_mm_cid_benchmark \
+		mm_cid_execve_test
+
=20
 RSEQ_TEST_GEN_PROGS_EXTENDED =3D librseq.so \
 	param_test \
diff --git a/tools/testing/selftests/rseq/mm_cid_execve_test.c b/tools/testin=
g/selftests/rseq/mm_cid_execve_test.c
new file mode 100644
index 0000000..1a27494
--- /dev/null
+++ b/tools/testing/selftests/rseq/mm_cid_execve_test.c
@@ -0,0 +1,319 @@
+// SPDX-License-Identifier: LGPL-2.1
+/*
+ * Check the concurrency ID that a thread reads after a failed execve(2).
+ *
+ * A failed execve(2) returns to user space in the same mm. The other
+ * threads still use CIDs of that mm. The mm_cid that the task reads must
+ * be a valid ID: below the number of possible CPUs. The kernel also aims
+ * at an ID below the number of allowed CPUs. That is a target: the test
+ * prints a note when it is missed.
+ *
+ * Before "sched/mmcid: Move the execve() hooks into exec_mmap()", the task
+ * left the CID management of the mm in execve(2) and joined it again on
+ * failure. In per CPU mode, it then returned to user space with no CID, and
+ * read 0x80000000.
+ *
+ * Per CPU mode needs more threads than the mm has CIDs. The number of CIDs
+ * follows the union of the allowed CPUs of the threads, which only grows.
+ * The affinity is therefore narrowed before the fork(2) that creates the
+ * process under test. A few threads are then enough on any machine.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <limits.h>
+#include <pthread.h>
+#include <sched.h>
+#include <stdbool.h>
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
+#define NARROW_CPUS	2
+#define THREADS		4
+#define ROUNDS		100
+
+/* Exit status of the process under test. */
+#define CHILD_PASS	0
+#define CHILD_FAIL	1
+#define CHILD_SKIP	2
+#define CHILD_ERROR	3
+
+static int stop;
+static int nr_possible;
+
+/*
+ * Stay alive as a user of the CIDs of the mm until stop is set. A thread
+ * needs no rseq area for that.
+ */
+static void *waiter(void *arg)
+{
+	while (!RSEQ_READ_ONCE(stop))
+		(void)sched_yield();
+	return NULL;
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
+/*
+ * Return the directory of the test's executable, stored in @buf. Return "."
+ * if it cannot be read.
+ */
+static const char *test_dir(char *buf, size_t len)
+{
+	ssize_t n =3D readlink("/proc/self/exe", buf, len - 1);
+	char *slash;
+
+	if (n <=3D 0)
+		return ".";
+	buf[n] =3D '\0';
+	slash =3D strrchr(buf, '/');
+	if (!slash)
+		return ".";
+	*slash =3D '\0';
+	return slash =3D=3D buf ? "/" : buf;
+}
+
+/*
+ * Create a file that no binfmt handler recognises, and leave its path in
+ * @path. execve(2) on it fails with ENOEXEC in bprm_execve(), before
+ * begin_new_exec() kills the other threads. A path that does not exist
+ * would fail before bprm_execve(). Before "sched/mmcid: Move the execve()
+ * hooks into exec_mmap()", bprm_execve() called the CID hooks.
+ *
+ * The directory must allow execution, so try the directory of the test
+ * first, then /tmp. Run execve(2) once to check for ENOEXEC. Return 0 on
+ * success, or -1.
+ */
+static int make_unknown_format_file(char *path, size_t len)
+{
+	char self[PATH_MAX];
+	const char *const dirs[] =3D { test_dir(self, sizeof(self)), "/tmp" };
+	static const char junk[] =3D "not a binary of any known format\n";
+	unsigned int i;
+
+	for (i =3D 0; i < ARRAY_SIZE(dirs); i++) {
+		char *const av[] =3D { path, NULL };
+		bool written;
+		int fd;
+
+		snprintf(path, len, "%s/mm_cid_execve_test.XXXXXX", dirs[i]);
+		fd =3D mkstemp(path);
+		if (fd < 0)
+			continue;
+		written =3D write(fd, junk, sizeof(junk) - 1) =3D=3D (ssize_t)sizeof(junk)=
 - 1 &&
+			  !fchmod(fd, 0755);
+		/* An open file would make execve(2) fail with ETXTBSY. */
+		if (close(fd) || !written) {
+			remove_file(path);
+			continue;
+		}
+		if (execve(path, av, NULL) =3D=3D -1 && errno =3D=3D ENOEXEC)
+			return 0;
+		remove_file(path);
+	}
+	return -1;
+}
+
+/*
+ * The process under test. Start THREADS threads on a narrow set of CPUs.
+ * Then fail execve(2) in a loop and read the mm_cid after each call.
+ * Return a CHILD_* status.
+ */
+static int run_child(void)
+{
+	pthread_t thread[THREADS];
+	char path[PATH_MAX];
+	unsigned int nr_allowed, worst =3D 0;
+	cpu_set_t mask;
+	int i, err =3D 0, started =3D 0, ret =3D CHILD_PASS;
+
+	/* The kernel aims at IDs below the allowed CPUs: a target. */
+	if (sched_getaffinity(0, sizeof(mask), &mask)) {
+		fprintf(stderr, "sched_getaffinity: %s\n", strerror(errno));
+		return CHILD_ERROR;
+	}
+	nr_allowed =3D CPU_COUNT(&mask);
+
+	if (make_unknown_format_file(path, sizeof(path))) {
+		fprintf(stderr, "no directory to run an unknown format file from: %s\n",
+			strerror(errno));
+		return CHILD_SKIP;
+	}
+
+	for (i =3D 0; i < THREADS; i++) {
+		err =3D pthread_create(&thread[i], NULL, waiter, NULL);
+		if (err)
+			break;
+		started++;
+	}
+	if (started < THREADS) {
+		fprintf(stderr, "pthread_create: %s\n", strerror(err));
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+
+	for (i =3D 0; i < ROUNDS; i++) {
+		char *const av[] =3D { path, NULL };
+		unsigned int cid;
+
+		if (!execve(path, av, NULL)) {
+			fprintf(stderr, "execve(%s) succeeded, expected ENOEXEC\n", path);
+			ret =3D CHILD_ERROR;
+			goto out;
+		}
+		if (errno !=3D ENOEXEC) {
+			fprintf(stderr, "execve(%s): %s, expected ENOEXEC\n",
+				path, strerror(errno));
+			ret =3D CHILD_ERROR;
+			goto out;
+		}
+		cid =3D rseq_current_mm_cid();
+		if (cid > worst)
+			worst =3D cid;
+		/* The number of possible CPUs is the only bound. */
+		if (cid >=3D (unsigned int)nr_possible) {
+			fprintf(stderr, "mm_cid %u (0x%x) after a failed execve, round %d of %d\n=
",
+				cid, cid, i, ROUNDS);
+			ret =3D CHILD_FAIL;
+			goto out;
+		}
+	}
+	fprintf(stderr, "%d threads, %d failed execve, largest mm_cid %u, %d possib=
le CPUs%s\n",
+		started + 1, ROUNDS, worst, nr_possible,
+		worst >=3D nr_allowed ? ", reaches the number of allowed CPUs" : "");
+out:
+	RSEQ_WRITE_ONCE(stop, 1);
+	for (i =3D 0; i < started; i++) {
+		if (join_thread(thread[i]) && ret =3D=3D CHILD_PASS)
+			ret =3D CHILD_ERROR;
+	}
+	if (remove_file(path) && ret =3D=3D CHILD_PASS)
+		ret =3D CHILD_ERROR;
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
+int main(void)
+{
+	cpu_set_t allowed, narrow;
+	int status =3D 0;
+	pid_t child;
+
+	ksft_print_header();
+	ksft_set_plan(1);
+
+	if (!rseq_available())
+		ksft_exit_skip("rseq is unavailable\n");
+	/* glibc before 2.35 registers no rseq area. */
+	if (rseq_register_current_thread())
+		ksft_exit_fail_msg("rseq_register_current_thread: %s\n", strerror(errno));
+	if (!rseq_mm_cid_available())
+		ksft_exit_skip("the rseq mm_cid field is unavailable\n");
+	if (sched_getaffinity(0, sizeof(allowed), &allowed))
+		ksft_exit_fail_msg("sched_getaffinity: %s\n", strerror(errno));
+	nr_possible =3D read_nr_possible();
+	if (nr_possible <=3D 0)
+		ksft_exit_skip("cannot read the possible CPUs\n");
+	if (!narrow_cpus(&narrow, &allowed, NARROW_CPUS))
+		ksft_exit_skip("no CPU to run on\n");
+
+	/*
+	 * Narrow before the fork(2). The mm of the child starts with these
+	 * allowed CPUs, and a later narrowing does not shrink them.
+	 */
+	if (sched_setaffinity(0, sizeof(narrow), &narrow))
+		ksft_exit_skip("sched_setaffinity: %s\n", strerror(errno));
+	child =3D fork();
+	if (!child)
+		_exit(run_child());
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	if (sched_setaffinity(0, sizeof(allowed), &allowed))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) !=3D child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	if (!WIFEXITED(status))
+		ksft_exit_fail_msg("the process under test was killed by signal %d\n",
+				   WTERMSIG(status));
+
+	switch (WEXITSTATUS(status)) {
+	case CHILD_PASS:
+		ksft_test_result_pass("mm_cid after a failed execve\n");
+		break;
+	case CHILD_SKIP:
+		ksft_test_result_skip("mm_cid after a failed execve\n");
+		break;
+	case CHILD_FAIL:
+		ksft_test_result_fail("mm_cid after a failed execve\n");
+		break;
+	default:
+		ksft_exit_fail_msg("the process under test failed to run\n");
+	}
+	ksft_finished();
+}
