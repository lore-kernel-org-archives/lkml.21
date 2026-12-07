Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660599;
	b=cQlJJVpdSjEoAdpgVL5IYTBoi4OVg41rnQh3+YD1zyCGWYUnpjZ5RGLX0qg19zbhTMko
	 o0fec1oHDrHNM+ujyG4R3TwbDdWgTE4GTt7zW1D7wey6EQ9zQG/J47aLWt+WS9s91qN2E
	 OT7Kc+ouTe7Xa3v8FaDRmCiycdQIlE50JlNpkdrjeBrHLZSdRH3te0XgxUgwnNWt1EHNe
	 6qyXAmy2OkhShFu0pyIY3mDNdRB4bmEkM6Sloj1ix3s/B7YaqX4hb+ePEC+6YFB+lGV0b
	 R1hT4ACuMGLsv4AEWHH+FIN4rS4r2RTTYSODcI0OFC/zAgvq1cnfbS/gt2lJ6SR9XIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660599;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=u1eILKS1sqAH0g7j3WPNXAEBCZ0oqwm2Pyw92rq8cTM=;
	b=tbZOYRVgAJkWNubYM2PxZ2/3FT4tsVXJwcbrILL6/Wbr0bcocJqpgwIH0ZpOz+ARjZgJ
	 Jp8Hp+MA/4DX/2uXzkgAoLGoDDREdK4N/l8S11O4WMZ9pdxON7+qFydJdl2rtbtAsLk+c
	 cdWsEJeXWs7+FDL45qdu4aMeYEya64La6gaL4wzSmokSQ95T/KzRxXebWeCAjML+YQuWm
	 iHMfJjlCFXkOsoz94OKVlfJRp3ftqSiyCKohHMw6uaainwbsTIrvDDoNybUEcmMmcqvWV
	 UUJCe56l8BCoF+xBSwQ9mq0t/wmi8WaHFqZCXqVBJSws7TwuuWvIjCNbUrrGXjjCJIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FkNPxywf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="//BW/ab1";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B62606A322;
	Mon,  7 Dec 2026 16:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B62606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FkNPxywf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=//BW/ab1
Date: Mon, 07 Dec 2026 16:23:15 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796660597;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u1eILKS1sqAH0g7j3WPNXAEBCZ0oqwm2Pyw92rq8cTM=;
	b=FkNPxywfB3HDzPalubnYdqcuI9w5lksPN2MeAUOzlD+aKrdyzRK431UVxJD4BVuX5U/P0p
	a5BqOo5wQA5luTmftwEbMXGBYAlvohhDOdm+ILW19SsTRhrHdKjWViPJ9wlwvfNJEdaGEZ
	9jSrz8u1E+cPrUzykgu7rvo8FVU0iRBpmI80vJpM4m0U6K0PnhP/v50flrQnF/2UTHsDJ/
	XAAND5wDy55Amm3Z/YRUdd47WkswYou7ktYHSEn+USvOcIMsa85/+jnBU0rDxxsoX6W0lM
	rZl+HEN9PHMAaq9luDA8S7PqfysVgnod+T+KdeGXh7tH1NWdLcZl6MgCR6u2Eg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796660597;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u1eILKS1sqAH0g7j3WPNXAEBCZ0oqwm2Pyw92rq8cTM=;
	b=//BW/ab1oMNjN58QQ4M6/sOX/qID0z5OltCskUTflSzgRrx+MJppKaNcr6uwLIde2tUiSw
	iAd9R/oh/rea/ZBw==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: core/rseq] selftests/rseq: Test the concurrency IDs with an
 io_uring SQPOLL thread
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Thomas Gleixner <tglx@kernel.org>, Karl Mehltretter <kmehltretter@gmail.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C32e29cac5aef20170afe774074529c30a973c94d=2E1796169?=
 =?utf-8?q?827=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C32e29cac5aef20170afe774074529c30a973c94d=2E17961698?=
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
Message-ID: <179666059528.2286038.13332323577889247517.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the core/rseq branch of tip:

Commit-ID:     247adb6c05f77c1c8c3426f23b633c8f96727bb4
Gitweb:        https://git.kernel.org/tip/247adb6c05f77c1c8c3426f23b633c8f967=
27bb4
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Tue, 01 Dec 2026 19:28:00 -05:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 17:18:39 +01:00

selftests/rseq: Test the concurrency IDs with an io_uring SQPOLL thread

An io_uring SQPOLL thread is a user worker of the process that creates
the ring. When it starts, it calls set_cpus_allowed_ptr() with all
online CPUs, unless the ring pins it to one CPU with
IORING_SETUP_SQ_AFF. It counts as a user of the CIDs, so these CPUs
widen the allowed CPUs of the mm. A process limited by a cpuset then
gets CIDs for more CPUs than its threads may use.

Add the case "io_uring SQPOLL thread in a cpuset of 2 CPUs" to
mm_cid_bound_test. A process in a cpuset of two CPUs creates a ring with
an SQPOLL thread, then starts two worker threads. The main thread and
the two workers must read an mm_cid below 2. As in the other cases of
this test, that is a target: a miss is printed. The case fails only at
or above the number of possible CPUs.

Two details of the setup matter:
- The process is forked in the cpuset, not moved there. The allowed
  CPUs of an mm only grow, so a moved process keeps those it had.
- The ring is created before the main thread calls sched_setaffinity()
  to visit the CPUs. The SQPOLL thread would otherwise inherit the mask
  which sched_setaffinity() requested. set_cpus_allowed_ptr() keeps a
  task within that mask. So the thread would stay on the two CPUs and
  hide the widening.

The test declares its own copy of struct io_uring_params. The
tools/include of these tests hides the uapi stddef.h which
<linux/io_uring.h> needs. The case needs more than 2 CPUs, root, the
cgroup v2 cpuset controller and io_uring. It skips without them.

The case ran three times on ten guests with 3 to 64 CPUs. On tip
sched/urgent, the target was missed in 27 of the 30 runs. On the 64-CPU
guest:

  #    3 threads on 2 CPUs and SQPOLL: largest mm_cid 3 on CPU 1, above the C=
PU count target

It was met in all 30 runs after "sched/mmcid: Give no concurrency ID
to user workers", with a largest mm_cid of 1.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://patch.msgid.link/32e29cac5aef20170afe774074529c30a973c94d.17961=
69827.git.mathieu.desnoyers@efficios.com
---
 tools/testing/selftests/rseq/mm_cid_bound_test.c | 248 +++++++++++++-
 1 file changed, 247 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/rseq/mm_cid_bound_test.c b/tools/testing=
/selftests/rseq/mm_cid_bound_test.c
index 9795cc0..e39f0aa 100644
--- a/tools/testing/selftests/rseq/mm_cid_bound_test.c
+++ b/tools/testing/selftests/rseq/mm_cid_bound_test.c
@@ -33,16 +33,28 @@
  * IDs. The threads are then allowed on all CPUs. The kernel aims at giving
  * the IDs back to the tasks, so that three threads read an mm_cid below 3.
  * That is a target too: the case prints when it is missed.
+ *
+ * The io_uring case runs three threads and an io_uring SQPOLL thread in a
+ * cpuset of two CPUs. The SQPOLL thread is a user worker (PF_USER_WORKER).
+ * It never returns to user space and reads no mm_cid. It allows itself
+ * all online CPUs, and these must not widen the allowed CPUs of the mm.
+ * The CPUs then keep owning the IDs, and the three threads read an mm_cid
+ * below 2. That is a target as well. The case needs root and the
+ * cgroup v2 cpuset controller.
  */
=20
 #define _GNU_SOURCE
 #include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
 #include <pthread.h>
 #include <sched.h>
 #include <stdbool.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
 #include <sys/wait.h>
 #include <unistd.h>
=20
@@ -54,6 +66,29 @@
 #define WIDEN_THREADS	3
 #define WIDEN_MIN_CPUS	8
 #define WIDEN_SETTLE_US	20000
+#define URING_CPUS	2
+#define CHILD_SKIP	32
+
+/*
+ * struct io_uring_params of <linux/io_uring.h>. The tools/include of
+ * these tests hides the uapi stddef.h that this header needs.
+ */
+#define IORING_SETUP_SQPOLL	(1U << 1)
+struct uring_params {
+	unsigned int	sq_entries;
+	unsigned int	cq_entries;
+	unsigned int	flags;
+	unsigned int	sq_thread_cpu;
+	unsigned int	sq_thread_idle;
+	unsigned int	features;
+	unsigned int	wq_fd;
+	unsigned int	resv[3];
+	unsigned int	sq_off[8];
+	unsigned long long sq_user_addr;
+	unsigned int	cq_off[8];
+	unsigned long long cq_user_addr;
+};
+_Static_assert(sizeof(struct uring_params) =3D=3D 120, "struct io_uring_para=
ms");
=20
 /*
  * Exit status of the process under test: a mask of the bound and of the
@@ -282,6 +317,57 @@ static int run_child_widen(void)
 	return ret;
 }
=20
+/*
+ * The process under test of the io_uring case. It starts on two CPUs.
+ * Return a mask of the OVER_* values, or CHILD_SKIP without io_uring.
+ */
+static int run_child_uring(void)
+{
+	struct uring_params params;
+	int nr_workers =3D 0, ret =3D 0, cpu, fd;
+	unsigned int cid;
+
+	if (sched_getaffinity(0, sizeof(allowed), &allowed))
+		return CHILD_ERROR;
+	nr_allowed =3D CPU_COUNT(&allowed);
+
+	/*
+	 * Create the ring before tour() calls sched_setaffinity(). The SQPOLL
+	 * thread inherits the mask which sched_setaffinity() requested, and
+	 * its set_cpus_allowed_ptr() stays within it. It would then stay on
+	 * the two CPUs and not widen the mm.
+	 */
+	memset(&params, 0, sizeof(params));
+	params.flags =3D IORING_SETUP_SQPOLL;
+	params.sq_thread_idle =3D 1000;
+	fd =3D syscall(__NR_io_uring_setup, 4, &params);
+	if (fd < 0) {
+		ksft_print_msg("io_uring_setup: %s\n", strerror(errno));
+		return CHILD_SKIP;
+	}
+	if (set_workers(&nr_workers, WIDEN_THREADS - 1)) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+	measure(nr_workers, &cpu);
+	/* The kernel changes the owners of the IDs from a work item. */
+	usleep(WIDEN_SETTLE_US);
+	measure(nr_workers, &cpu);
+	cid =3D measure(nr_workers, &cpu);
+	if (cid >=3D (unsigned int)nr_possible)
+		ret |=3D OVER_POSSIBLE;
+	if (cid >=3D URING_CPUS)
+		ret |=3D OVER_STRICT;
+	ksft_print_msg("%4d threads on %d CPUs and SQPOLL: largest mm_cid %u on CPU=
 %d%s\n",
+		       WIDEN_THREADS, nr_allowed, cid, cpu,
+		       ret & OVER_STRICT ? ", above the CPU count target" : "");
+out:
+	if (set_workers(&nr_workers, 0))
+		ret |=3D CHILD_ERROR;
+	close(fd);
+	return ret;
+}
+
 /* Keep the first @nr CPUs of @src in @dst. */
 static int narrow_cpus(cpu_set_t *dst, const cpu_set_t *src, int nr)
 {
@@ -413,13 +499,172 @@ static void test_widen(const cpu_set_t *all)
 	ksft_test_result(!(WEXITSTATUS(status) & OVER_POSSIBLE), "%s\n", name);
 }
=20
+/* Write @val to the file @name of the directory @dir. Return 0 or -1. */
+static int write_file(const char *dir, const char *name, const char *val)
+{
+	char path[PATH_MAX];
+	ssize_t len =3D strlen(val);
+	int fd, ret =3D 0;
+
+	snprintf(path, sizeof(path), "%s/%s", dir, name);
+	fd =3D open(path, O_WRONLY);
+	if (fd < 0)
+		return -1;
+	if (write(fd, val, len) !=3D len)
+		ret =3D -1;
+	close(fd);
+	return ret;
+}
+
+/* Read the file @name of @dir into @buf. Return 0 or -1. */
+static int read_file(const char *dir, const char *name, char *buf, size_t si=
ze)
+{
+	char path[PATH_MAX];
+	ssize_t len;
+	int fd;
+
+	snprintf(path, sizeof(path), "%s/%s", dir, name);
+	fd =3D open(path, O_RDONLY);
+	if (fd < 0)
+		return -1;
+	len =3D read(fd, buf, size - 1);
+	close(fd);
+	if (len < 0)
+		return -1;
+	buf[len] =3D '\0';
+	return 0;
+}
+
+/* Find the mount point of cgroup v2 in @root. Return 0 or -1. */
+static int find_cgroup2(char *root, size_t size)
+{
+	char line[PATH_MAX + 128], dir[PATH_MAX], type[64];
+	FILE *f =3D fopen("/proc/self/mounts", "r");
+	int ret =3D -1;
+
+	while (f && ret && fgets(line, sizeof(line), f)) {
+		if (sscanf(line, "%*s %4095s %63s", dir, type) =3D=3D 2 &&
+		    !strcmp(type, "cgroup2")) {
+			snprintf(root, size, "%s", dir);
+			ret =3D 0;
+		}
+	}
+	if (f)
+		fclose(f);
+	return ret;
+}
+
+/*
+ * Make the cpuset @cg of two CPUs of @all, under the cgroup v2 root
+ * @root. Set *@added if the cpuset controller had to be enabled. Return
+ * 0, or -1 if the system has no such cpuset.
+ */
+static int make_cpuset(const char *root, char *cg, size_t size,
+		       const cpu_set_t *all, bool *added)
+{
+	char buf[256], cpus[32];
+	cpu_set_t two;
+	int cpu, n =3D 0;
+
+	*added =3D false;
+	if (read_file(root, "cgroup.controllers", buf, sizeof(buf)) ||
+	    !strstr(buf, "cpuset"))
+		return -1;
+	if (read_file(root, "cgroup.subtree_control", buf, sizeof(buf)))
+		return -1;
+	if (!strstr(buf, "cpuset")) {
+		if (write_file(root, "cgroup.subtree_control", "+cpuset"))
+			return -1;
+		*added =3D true;
+	}
+	snprintf(cg, size, "%s/mm_cid_bound_test", root);
+	if (mkdir(cg, 0755) && errno !=3D EEXIST)
+		return -1;
+	narrow_cpus(&two, all, URING_CPUS);
+	for (cpu =3D 0; cpu < CPU_SETSIZE; cpu++) {
+		if (CPU_ISSET(cpu, &two))
+			n +=3D snprintf(cpus + n, sizeof(cpus) - n, n ? ",%d" : "%d", cpu);
+	}
+	return write_file(cg, "cpuset.cpus", cpus);
+}
+
+static void remove_cpuset(const char *root, const char *cg, bool added)
+{
+	if (rmdir(cg))
+		ksft_print_msg("rmdir %s: %s\n", cg, strerror(errno));
+	if (added && write_file(root, "cgroup.subtree_control", "-cpuset"))
+		ksft_print_msg("the cpuset controller stays enabled\n");
+}
+
+static void test_uring(const cpu_set_t *all)
+{
+	const char *name =3D "io_uring SQPOLL thread in a cpuset of 2 CPUs: below t=
he possible CPUs";
+	char root[PATH_MAX], cg[PATH_MAX + 32] =3D "";
+	bool added =3D false;
+	int status =3D 0;
+	pid_t child;
+
+	/* No CPU outside the cpuset: the SQPOLL thread cannot widen the mm. */
+	if (CPU_COUNT(all) <=3D URING_CPUS) {
+		ksft_test_result_skip("%s: needs more than %d CPUs\n", name, URING_CPUS);
+		return;
+	}
+	/* A cpuset, not sched_setaffinity(): see run_child_uring(). */
+	if (find_cgroup2(root, sizeof(root))) {
+		ksft_test_result_skip("%s: no cgroup v2\n", name);
+		return;
+	}
+	if (make_cpuset(root, cg, sizeof(cg), all, &added)) {
+		ksft_print_msg("cpuset of 2 CPUs: %s\n", strerror(errno));
+		if (cg[0])
+			rmdir(cg);
+		if (added)
+			write_file(root, "cgroup.subtree_control", "-cpuset");
+		ksft_test_result_skip("%s: no cgroup v2 cpuset\n", name);
+		return;
+	}
+	child =3D fork();
+	if (!child) {
+		pid_t pid;
+
+		if (write_file(cg, "cgroup.procs", "0"))
+			_exit(CHILD_ERROR);
+		/*
+		 * The allowed CPUs of an mm only grow, so this one keeps all
+		 * CPUs. A new mm starts with the two CPUs of the cpuset.
+		 */
+		pid =3D fork();
+		if (!pid)
+			_exit(run_child_uring());
+		if (pid < 0 || waitpid(pid, &status, 0) !=3D pid ||
+		    !WIFEXITED(status))
+			_exit(CHILD_ERROR);
+		_exit(WEXITSTATUS(status));
+	}
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) !=3D child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	remove_cpuset(root, cg, added);
+	if (!WIFEXITED(status) || (WEXITSTATUS(status) & CHILD_ERROR))
+		ksft_exit_fail_msg("the process under test failed to run\n");
+	if (WEXITSTATUS(status) & CHILD_SKIP) {
+		ksft_test_result_skip("%s: no io_uring\n", name);
+		return;
+	}
+	/* The CPU count is a target. Only the bound decides the result. */
+	if (WEXITSTATUS(status) & OVER_STRICT)
+		ksft_print_msg("SQPOLL in a cpuset of 2 CPUs: above the CPU count target\n=
");
+	ksft_test_result(!(WEXITSTATUS(status) & OVER_POSSIBLE), "%s\n", name);
+}
+
 int main(void)
 {
 	cpu_set_t all;
 	int nr_all;
=20
 	ksft_print_header();
-	ksft_set_plan(4);
+	ksft_set_plan(5);
=20
 	if (!rseq_available())
 		ksft_exit_skip("rseq is unavailable\n");
@@ -439,5 +684,6 @@ int main(void)
 	test_ramp(&all, 4, "4 CPUs");
 	test_ramp(&all, nr_all, "all CPUs");
 	test_widen(&all);
+	test_uring(&all);
 	ksft_finished();
 }
