Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660601;
	b=yJklwqVuggSo2eM4Iycj+AQGNdx2TxVi8TwJRxycGfLTK8lFdoHioUazniJJus9uf2f1
	 vzTIm4/uFQXcBX2+s52MDS/lJi+5VNiELRhtMZ44N76Sj2TbrrRWprCoWO4TJcyHGCsH7
	 VsRvCP/cfEfG5hnCXJp4bbm3SeULMoW6ewzRwRbztJo33uIJC1jwbWoLqholc/gzcxFKx
	 MeItI1Ye1jgR5llxUyKiRr/XnFza9qU6ZSW/pyFx0qtUBh2Hfv/IF6LOpnXMsQg41ozXZ
	 w+UNr/BMYtZ+QvtdgYWKDgtGDrBXvmuP7MnkEJcdCS1ma1+PXrLL3TZrbqFFN0IGhfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660601;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=/pLUJzEvpAQjzCL1zmwUQVvydfP5w8ZDXc2U5ppVtvc=;
	b=w2lpmtcrBrKoUdYhWDz2IdBMUwK00CAU1XnRLrMXUHc8WiQls7AhB3bNPxKemklzGH/5
	 4oUUsqejQd6i0EA9BjED6JbSfLtdqVq0rj/SvcJa5ItIXrTESNhnoG5Sz8EFAhRUSEOQo
	 6wAZgqMEsylqILhhYC1rNBSC78E278J0m4cXysuzCeaPd1MlLwG6fyeEO+y3dU/JpkJTS
	 ZoYEG8fT3Z7NObyldgdok0/WgPNfBNOwYstdBBGMs+GdAuI6Qj9+dzMSsRHZhnx+eEx6j
	 RVSKz3b4ollvIiiTELGprlMKQNRHpUYMMZhJP6y8ktScEJKxfMg9yD3LcYdVeqE01Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="Ar/PS8N0";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=5An0GHrO;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385AD606A33F;
	Mon,  7 Dec 2026 16:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385AD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Ar/PS8N0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=5An0GHrO
Date: Mon, 07 Dec 2026 16:23:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796660598;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/pLUJzEvpAQjzCL1zmwUQVvydfP5w8ZDXc2U5ppVtvc=;
	b=Ar/PS8N0Ch0ri/6L9YW7flPXgJI8SGIRlPg9K7dVFCqrcH6sZdZVtairmWgY17UrIsJYha
	qRBS70IjFdpO+PGA/crbBRDYL6Rp2Z2Yc76gbxBxI5W8WUHLzF2BAVHeoUCYf60ek3TNhG
	NKrFhdBSHvtTpIx+sDG6MSfQ+6BWRsNafvvJlZnnTcxexdS/TmpxZGwsZEq1PQbrI3aPTc
	oxaAt23QhsOVPMEPLdhSppgsnQL1KA22R/Vbo6Ro/Pck8/Q0wz59FmHrUMLrz1yANuEaGw
	jjD5/NGfJ69v047PKngqIlR2Xz5NkNziVAxKyftWBpCM9nuZ52K9mzwNroTlfQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796660598;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/pLUJzEvpAQjzCL1zmwUQVvydfP5w8ZDXc2U5ppVtvc=;
	b=5An0GHrOIhNMSGBUQGJyhTw5sVFQAYsaVjMdGH3YXYW0LF7v23+7WPxI0eMVIvnvbgYEtm
	MB65ov589WG07ICA==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: core/rseq] selftests/rseq: Test the last user after an affinity
 change during execve
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Thomas Gleixner <tglx@kernel.org>, Karl Mehltretter <kmehltretter@gmail.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C5a475e60a2f8e3d94f91d2d8f3ed27bab66cb6cc=2E1796169?=
 =?utf-8?q?827=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C5a475e60a2f8e3d94f91d2d8f3ed27bab66cb6cc=2E17961698?=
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
Message-ID: <179666059691.2286038.13580805443560683324.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the core/rseq branch of tip:

Commit-ID:     21ea598a018ab9e0f46bf1a92a2ea487ac3d6900
Gitweb:        https://git.kernel.org/tip/21ea598a018ab9e0f46bf1a92a2ea487ac3=
d6900
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Tue, 01 Dec 2026 19:27:59 -05:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 17:18:39 +01:00

selftests/rseq: Test the last user after an affinity change during execve

On tip sched/urgent, a failed execve() makes the task leave the mm and
join it again. If the task leaves as the last user in per CPU mode, the
other CPUs keep their CIDs. The rejoin then leaks a CID.

Per CPU mode lasts down to one thread only when mm_cid_calc_pcpu_thrs()
returns 1. It does with two or three possible CPUs, or when
mm->mm_cid.nr_cpus_allowed is 1. With one allowed CPU, no other CPU
should own a CID.

Another CPU can own one when the mm misses an affinity change, on a
machine of any size. mm_update_cpus_allowed() ignores a change while the
mm has no user. A single-threaded process has no user inside a failed
execve().

Add a case to mm_cid_execve_test which leaks a CID this way. A helper
process changes the affinity of the process under test during its failed
execve() calls. The comment above run_child_widened() has the sequence
as a diagram. The process must read mm_cid 0 on both CPUs at the end.
Each affinity change must land inside an execve(). So the case runs up
to 100 times, each time with another delay. An attempt that cannot set
up the sequence skips, and the next one runs. The case skips only when
every attempt skips.

On tip sched/urgent, the case ran three times on 12 guests with 2 to 64
CPUs. It failed on 7, 10 and 9 guests:

  single thread, mm_cid 1 on CPU 0 after a move from CPU 1 to CPU 0
  not ok 2 mm_cid of a single thread after its affinity was widened during ex=
ecve

It passes on every guest after "sched/mmcid: Move the execve() hooks
into exec_mmap()". A failed execve() then no longer leaves the mm, so
the affinity changes reach it.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://patch.msgid.link/5a475e60a2f8e3d94f91d2d8f3ed27bab66cb6cc.17961=
69827.git.mathieu.desnoyers@efficios.com
---
 tools/testing/selftests/rseq/mm_cid_execve_test.c | 361 +++++++++++--
 1 file changed, 330 insertions(+), 31 deletions(-)

diff --git a/tools/testing/selftests/rseq/mm_cid_execve_test.c b/tools/testin=
g/selftests/rseq/mm_cid_execve_test.c
index 1a27494..74b7ecd 100644
--- a/tools/testing/selftests/rseq/mm_cid_execve_test.c
+++ b/tools/testing/selftests/rseq/mm_cid_execve_test.c
@@ -13,6 +13,13 @@
  * failure. In per CPU mode, it then returned to user space with no CID, and
  * read 0x80000000.
  *
+ * A second case covers the last user of the mm. The kernel keeps per CPU
+ * mode down to one thread when the mm counts one allowed CPU. The case
+ * makes such a thread run on a second CPU, which the mm does not count.
+ * Before "sched/mmcid: Move the execve() hooks into exec_mmap()", this
+ * leaked a CID. The comment above run_child_widened() has the sequence as
+ * a diagram.
+ *
  * Per CPU mode needs more threads than the mm has CIDs. The number of CIDs
  * follows the union of the allowed CPUs of the threads, which only grows.
  * The affinity is therefore narrowed before the fork(2) that creates the
@@ -24,12 +31,15 @@
 #include <limits.h>
 #include <pthread.h>
 #include <sched.h>
+#include <signal.h>
 #include <stdbool.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
+#include <sys/mman.h>
 #include <sys/stat.h>
 #include <sys/wait.h>
+#include <time.h>
 #include <unistd.h>
=20
 #include "rseq.h"
@@ -38,6 +48,8 @@
 #define NARROW_CPUS	2
 #define THREADS		4
 #define ROUNDS		100
+#define ATTEMPTS	50
+#define MOVE_EXECS	300
=20
 /* Exit status of the process under test. */
 #define CHILD_PASS	0
@@ -217,6 +229,245 @@ out:
 	return ret;
 }
=20
+/* Run on @cpu and return the mm_cid read there. */
+static unsigned int cid_on_cpu(int cpu)
+{
+	cpu_set_t one;
+
+	CPU_ZERO(&one);
+	CPU_SET(cpu, &one);
+	if (sched_setaffinity(0, sizeof(one), &one))
+		return UINT_MAX;
+	return rseq_current_mm_cid();
+}
+
+/* What the process under test and its helper share in run_child_widened(). =
*/
+struct widen_shared {
+	int phase;
+	int widened;
+};
+
+static int widen_cpu[NARROW_CPUS];
+
+static uint64_t now_ms(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return (uint64_t)ts.tv_sec * 1000 + ts.tv_nsec / 1000000;
+}
+
+/* Spin until @sh->phase reaches @phase. Return false after two seconds. */
+static bool widen_wait(struct widen_shared *sh, int phase)
+{
+	uint64_t end =3D now_ms() + 2000;
+
+	while (RSEQ_READ_ONCE(sh->phase) < phase) {
+		if (now_ms() > end)
+			return false;
+	}
+	return true;
+}
+
+/*
+ * The helper of run_child_widened(). @pid is the process under test, which
+ * starts on the CPU @a.
+ * - Phase 1: widen the affinity of @pid to @a and @b, @delay_us after the
+ *   start of its first execve(2) loop.
+ * - Phase 2: keep the CPU @a busy, so that the scheduler moves @pid to @b.
+ * - Phase 3: move @pid back to @a, @delay_us after the start of its second
+ *   execve(2) loop.
+ * Return the exit status of the helper.
+ */
+static int widen_helper(struct widen_shared *sh, pid_t pid, int a, int b, in=
t delay_us)
+{
+	cpu_set_t set;
+
+	/* Run beside the process under test, not on its CPU. */
+	CPU_ZERO(&set);
+	CPU_SET(b, &set);
+	if (sched_setaffinity(0, sizeof(set), &set) || !widen_wait(sh, 1))
+		return 1;
+	usleep(delay_us);
+	CPU_SET(a, &set);
+	if (sched_setaffinity(pid, sizeof(set), &set))
+		return 1;
+	RSEQ_WRITE_ONCE(sh->widened, 1);
+
+	if (!widen_wait(sh, 2))
+		return 1;
+	CPU_ZERO(&set);
+	CPU_SET(a, &set);
+	if (sched_setaffinity(0, sizeof(set), &set) || !widen_wait(sh, 3))
+		return 1;
+	usleep(delay_us);
+	return !!sched_setaffinity(pid, sizeof(set), &set);
+}
+
+/*
+ * Fail execve(2) on @path MOVE_EXECS times. Return 0, or -1 after reporting
+ * an error other than ENOEXEC.
+ */
+static int fail_execs(char *path)
+{
+	int i;
+
+	for (i =3D 0; i < MOVE_EXECS; i++) {
+		char *const av[] =3D { path, NULL };
+
+		if (execve(path, av, NULL) =3D=3D -1 && errno !=3D ENOEXEC) {
+			fprintf(stderr, "execve(%s): %s, expected ENOEXEC\n",
+				path, strerror(errno));
+			return -1;
+		}
+	}
+	return 0;
+}
+
+/*
+ * The second process under test, P. The test forks it with one allowed
+ * CPU, A, so its mm counts one allowed CPU. B is a second CPU. P forks a
+ * helper process, H, to make the affinity changes. A change made by P
+ * itself would reach the mm. T is a thread of P. T can run on A or on B,
+ * with the same outcome.
+ *
+ * Before "sched/mmcid: Move the execve() hooks into exec_mmap()", a failed
+ * execve(2) left the mm and rejoined it. P then leaked a CID:
+ *
+ *   CPU A                                CPU B
+ *
+ *                                        H: sched_setaffinity(H, {B})
+ *   P: execve(), fails with ENOEXEC
+ *        sched_mm_cid_before_execve()
+ *          mm_cid.users =3D 0
+ *                                        H: sched_setaffinity(P, {A, B})
+ *                                             mm_update_cpus_allowed()
+ *                                               mm_cid.users is 0: return
+ *                                               nr_cpus_allowed stays 1
+ *                                        H: spins
+ *        sched_mm_cid_after_execve()
+ *          mm_cid.users =3D 1, P gets CID 0
+ *   P: pthread_create(T)
+ *        sched_mm_cid_fork(T)
+ *          users 2 > max_cids 1: per CPU mode
+ *          A owns CID 0
+ *   T: exits
+ *        sched_mm_cid_exit(T)
+ *          users 1, not below pcpu_thrs 1:
+ *          still per CPU mode
+ *                                        H: sched_setaffinity(H, {A})
+ *   H: spins
+ *                                        P: moved to B by the scheduler
+ *                                             mm_cid_schedin(): B owns CID 1
+ *                                        P: execve(), fails with ENOEXEC
+ *                                             sched_mm_cid_before_execve()
+ *                                               mm_cid.users =3D 0
+ *                                               CID 1 freed, A keeps CID 0
+ *   H: sched_setaffinity(P, {A})
+ *   P: moved to A
+ *        sched_mm_cid_after_execve()
+ *          mm_get_cid(): CID 0 taken, so CID 1
+ *          A now owns CID 1: CID 0 leaks
+ *   P: reads mm_cid 1 on A
+ *
+ * Since that change, a failed execve(2) stays in the mm. Both changes of
+ * H then reach it.
+ *
+ * P must read 0 on both CPUs at the end. Each change of H has to land
+ * while P is inside an execve(2). So the case runs many times, each time
+ * with another delay.
+ *
+ * Return a CHILD_* status.
+ */
+static int run_child_widened(int delay_us)
+{
+	int a =3D widen_cpu[0], b =3D widen_cpu[1], i, status, ret =3D CHILD_PASS;
+	struct widen_shared *sh;
+	pid_t helper, self =3D getpid();
+	char path[PATH_MAX];
+	pthread_t thread;
+	uint64_t end;
+
+	sh =3D mmap(NULL, sizeof(*sh), PROT_READ | PROT_WRITE,
+		  MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+	if (sh =3D=3D MAP_FAILED)
+		return CHILD_ERROR;
+	if (make_unknown_format_file(path, sizeof(path))) {
+		fprintf(stderr, "no directory to run an unknown format file from\n");
+		return CHILD_SKIP;
+	}
+	helper =3D fork();
+	if (helper < 0) {
+		remove_file(path);
+		return CHILD_ERROR;
+	}
+	if (!helper)
+		_exit(widen_helper(sh, self, a, b, delay_us));
+
+	RSEQ_WRITE_ONCE(sh->phase, 1);
+	if (fail_execs(path)) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+	end =3D now_ms() + 2000;
+	while (!RSEQ_READ_ONCE(sh->widened) && now_ms() < end)
+		;
+	if (!RSEQ_READ_ONCE(sh->widened)) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+
+	if (pthread_create(&thread, NULL, waiter, NULL)) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+	RSEQ_WRITE_ONCE(stop, 1);
+	if (join_thread(thread)) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+
+	/* No affinity change by this process: it would reach the mm. */
+	RSEQ_WRITE_ONCE(sh->phase, 2);
+	end =3D now_ms() + 2000;
+	while (sched_getcpu() !=3D b && now_ms() < end)
+		;
+	if (sched_getcpu() !=3D b) {
+		fprintf(stderr, "the scheduler did not move the process to CPU %d\n", b);
+		ret =3D CHILD_SKIP;
+		goto out;
+	}
+
+	RSEQ_WRITE_ONCE(sh->phase, 3);
+	if (fail_execs(path)) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+out:
+	if (ret !=3D CHILD_PASS)
+		kill(helper, SIGKILL);
+	if (waitpid(helper, &status, 0) !=3D helper ||
+	    (ret =3D=3D CHILD_PASS && (!WIFEXITED(status) || WEXITSTATUS(status))))
+		ret =3D CHILD_ERROR;
+	if (remove_file(path) && ret =3D=3D CHILD_PASS)
+		ret =3D CHILD_ERROR;
+
+	/* The first visit lets the kernel settle, the second one is judged. */
+	for (i =3D 0; i < 2 * NARROW_CPUS && ret =3D=3D CHILD_PASS; i++) {
+		unsigned int cid =3D cid_on_cpu(widen_cpu[i % NARROW_CPUS]);
+
+		if (cid =3D=3D UINT_MAX) {
+			ret =3D CHILD_ERROR;
+		} else if (i >=3D NARROW_CPUS && cid) {
+			fprintf(stderr,
+				"single thread, mm_cid %u on CPU %d after a move from CPU %d to CPU %d\n=
",
+				cid, widen_cpu[i % NARROW_CPUS], b, a);
+			ret =3D CHILD_FAIL;
+		}
+	}
+	return ret;
+}
+
 static int read_nr_possible(void)
 {
 	int first, last, total =3D 0;
@@ -259,61 +510,109 @@ static int narrow_cpus(cpu_set_t *dst, const cpu_set_t=
 *src, int nr)
 	return taken;
 }
=20
-int main(void)
+/*
+ * Run @fn(@arg) in a new process and return its exit status. The affinity
+ * is @narrow when its mm is created. The union of allowed CPUs of an mm
+ * starts there and only grows.
+ */
+static int run_under_test(int (*fn)(int), int arg, const cpu_set_t *narrow,
+			  const cpu_set_t *allowed)
 {
-	cpu_set_t allowed, narrow;
 	int status =3D 0;
 	pid_t child;
=20
-	ksft_print_header();
-	ksft_set_plan(1);
-
-	if (!rseq_available())
-		ksft_exit_skip("rseq is unavailable\n");
-	/* glibc before 2.35 registers no rseq area. */
-	if (rseq_register_current_thread())
-		ksft_exit_fail_msg("rseq_register_current_thread: %s\n", strerror(errno));
-	if (!rseq_mm_cid_available())
-		ksft_exit_skip("the rseq mm_cid field is unavailable\n");
-	if (sched_getaffinity(0, sizeof(allowed), &allowed))
-		ksft_exit_fail_msg("sched_getaffinity: %s\n", strerror(errno));
-	nr_possible =3D read_nr_possible();
-	if (nr_possible <=3D 0)
-		ksft_exit_skip("cannot read the possible CPUs\n");
-	if (!narrow_cpus(&narrow, &allowed, NARROW_CPUS))
-		ksft_exit_skip("no CPU to run on\n");
-
-	/*
-	 * Narrow before the fork(2). The mm of the child starts with these
-	 * allowed CPUs, and a later narrowing does not shrink them.
-	 */
-	if (sched_setaffinity(0, sizeof(narrow), &narrow))
+	if (sched_setaffinity(0, sizeof(*narrow), narrow))
 		ksft_exit_skip("sched_setaffinity: %s\n", strerror(errno));
 	child =3D fork();
 	if (!child)
-		_exit(run_child());
+		_exit(fn(arg));
 	if (child < 0)
 		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
-	if (sched_setaffinity(0, sizeof(allowed), &allowed))
+	if (sched_setaffinity(0, sizeof(*allowed), allowed))
 		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
 	if (waitpid(child, &status, 0) !=3D child)
 		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
 	if (!WIFEXITED(status))
 		ksft_exit_fail_msg("the process under test was killed by signal %d\n",
 				   WTERMSIG(status));
+	return WEXITSTATUS(status);
+}
=20
-	switch (WEXITSTATUS(status)) {
+static void report(int status, const char *name)
+{
+	switch (status) {
 	case CHILD_PASS:
-		ksft_test_result_pass("mm_cid after a failed execve\n");
+		ksft_test_result_pass("%s\n", name);
 		break;
 	case CHILD_SKIP:
-		ksft_test_result_skip("mm_cid after a failed execve\n");
+		ksft_test_result_skip("%s\n", name);
 		break;
 	case CHILD_FAIL:
-		ksft_test_result_fail("mm_cid after a failed execve\n");
+		ksft_test_result_fail("%s\n", name);
 		break;
 	default:
 		ksft_exit_fail_msg("the process under test failed to run\n");
 	}
+}
+
+static int run_child_threads(int unused)
+{
+	return run_child();
+}
+
+int main(void)
+{
+	static const char widened[] =3D
+		"mm_cid of a single thread after its affinity was widened during execve";
+	cpu_set_t allowed, narrow, one;
+	int status, i, cpu, nr =3D 0, passed =3D 0;
+
+	ksft_print_header();
+	ksft_set_plan(2);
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
+	status =3D run_under_test(run_child_threads, 0, &narrow, &allowed);
+	report(status, "mm_cid after a failed execve");
+
+	for (cpu =3D 0; cpu < CPU_SETSIZE && nr < NARROW_CPUS; cpu++) {
+		if (CPU_ISSET(cpu, &narrow))
+			widen_cpu[nr++] =3D cpu;
+	}
+	if (nr < NARROW_CPUS) {
+		ksft_test_result_skip("%s: fewer than %d CPUs\n", widened, NARROW_CPUS);
+		ksft_finished();
+	}
+	narrow_cpus(&one, &allowed, 1);
+	/*
+	 * Both changes of the helper have to land inside an execve. An attempt
+	 * that skips does not end the case. The case skips only when every
+	 * attempt skips.
+	 */
+	for (i =3D 0; i < 2 * ATTEMPTS; i++) {
+		status =3D run_under_test(run_child_widened, (i * 37) % 1000, &one, &allow=
ed);
+		if (status =3D=3D CHILD_PASS)
+			passed++;
+		else if (status !=3D CHILD_SKIP)
+			break;
+	}
+	if (i =3D=3D 2 * ATTEMPTS && passed < i)
+		ksft_print_msg("%d of %d attempts skipped\n", i - passed, i);
+	if (status =3D=3D CHILD_SKIP && passed)
+		status =3D CHILD_PASS;
+	report(status, widened);
 	ksft_finished();
 }
