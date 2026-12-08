Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739961;
	b=bN94JXeyxtDwj+oeLwv43xrzn5r8MKtIhbKegue7JpNcgdfu5jJmmI+STMLtcZsPGgcV
	 JFw4sa0ewrWstwJRuVXeyv/JpUe2XJ0q9d2c3NcLvxmoenOzmwzwgQdaBWOxKotavV5gM
	 Kix2GjY16TglDw6pFM48utdq41OZzOHGsxPv8mpXdB0BvJ49/TarTCLKEgAF0lYhie56N
	 fGvrtMpbZB+1xacsCbMVLWVhZqYtbFxi1dki7LShD5v7NinJw39gYVFlKjKFrzqw44HCI
	 ouuKCp29CtsO884YMSAiTT4bxb7MFxRYpMptDugo1XnmG+mTw8+gUEcb/Jd8/9glVLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739961;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=TK8KMcXUMASbFP9QI1bSEncE4tXE9KaG6FOirsUYfCs=;
	b=qjHip7SmkmHZiWl09cc+fIKXy1TvSsWgMy/OoJRQ7KD4tU0EnL0mX9sC/fVK6XVedPvK
	 ID+bJ1t4gTy6X8ZF97/FvjMC61OTQu7ptP/XV53ExLSjxyEsqRYD5dKo6UBJ/iqInMJS7
	 yRdokgR9rWfAmu9n/PPFNbUk8DgVMlI6KHDHWkz745Ulsf5UeBpavkoICDSh2isqy3/5k
	 MWN1hsobrt7J6TfXdPitlT/PceNH367Ani4bScYj3u9udXjrZsjSVxv3+N7Lk4B8qPX/d
	 OGPbWMPJXoA2kRC8YJ6qaaxt7Kic0yfIPoFjEa4nGms0JZqxp5mNEihe62P/CuHPEwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vM3F8dHp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=RgSntrVA;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196EE606A31D;
	Tue,  8 Dec 2026 14:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vM3F8dHp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=RgSntrVA
Date: Tue, 08 Dec 2026 14:25:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796739958;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TK8KMcXUMASbFP9QI1bSEncE4tXE9KaG6FOirsUYfCs=;
	b=vM3F8dHpoRR02q6MCg4LLJKZBbMkySK3S1+YJJOZ9FpcGHztPQlyOe3Mdp7wFVXJTSN1uG
	CgI4j9YMr/7W/uRHgo+VwZ0yNW0HQmiflK7E0Hc+3lXKj+0FtVfJL1DvydtE3G2cS0KwTV
	NUt7CmF+trebOr8Zn8EsfaW8xIvEWN0JyZYLUaUAHrxTc2tRu2XWzBPJ4kTxN+RnsQHbfV
	qUmP8wrfbBVM/tW2EzIMuvzJHZeGY9WnMashy80HKokqmlCg8SClghO/5wpoQPVAIi+lZ+
	2bF+rjs38ncd4j4wY+BKvxS2Fw1noIr1WeOUv3eSYsUqFThEZZZBDh0Ck6Y9RA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796739958;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TK8KMcXUMASbFP9QI1bSEncE4tXE9KaG6FOirsUYfCs=;
	b=RgSntrVAvr1cfW5RMBHfE34r5IUbasDi75VOkBPSOZVY00uxQI39ykGWE1s/PJwqSBwjtG
	iOcKrELB+G0+6cCA==
From: "tip-bot2 for Ian Rogers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf test: Add filtered event enabled time tests to
 event-times
Cc: Ian Rogers <irogers@google.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To:
 <ce06968fea9828aac7292481a82bb0d5f51573f4.1796365469.git.irogers@google.com>
References:
 <ce06968fea9828aac7292481a82bb0d5f51573f4.1796365469.git.irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179673995634.2286038.8177873496639847764.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     9ab83cacdf4ce4e00c2240dd2e748166f6132b89
Gitweb:        https://git.kernel.org/tip/9ab83cacdf4ce4e00c2240dd2e748166f61=
32b89
Author:        Ian Rogers <irogers@google.com>
AuthorDate:    Thu, 03 Dec 2026 22:27:47 -08:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 15:15:13 +01:00

perf test: Add filtered event enabled time tests to event-times

Extend the "Event times" test suite (tools/perf/tests/event-times.c)
with subtests verifying that filtered-out events stay in
PERF_EVENT_STATE_ON and do not accrue bogus total_time_enabled:

- Task and CPU filtered event times: open a cpu-clock event targeting
  both the current thread and one CPU, verifying zero enabled/running
  time when enabled on a non-matching CPU (including the mmap userpage),
  matching enabled and running times on the target CPU, zero time
  accrued after migrating away, and matching times across fork()
  inheritance.
- Hybrid PMU filtered event times: on systems with multiple core PMUs
  (including >2 core types), iterate all core PMUs and verify per-task
  core PMU events accrue zero enabled time while running on CPUs
  belonging to any other core PMU.
- Multiplexed and group filtered event times: iterate core PMUs and
  verify flexible events and groups in PERF_EVENT_STATE_INACTIVE
  (including siblings promoted to group leader on leader close)
  transition back to PERF_EVENT_STATE_ON on context switch and accrue
  zero enabled time after migrating to a filtered-out CPU.
- Pinned-blocked and group rollback event times: iterate core PMUs and
  verify that enabling a disabled sibling while a pinned exclusive
  event keeps its group leader INACTIVE makes the sibling accrue
  enabled (but not running) time with the group, and that
  group_sched_in() rollback of a pinned group (sized to pass the PMU's
  group validation, then blocked by earlier pinned events) leaves the
  rolled-back siblings ON and a disabled tail sibling OFF, including
  after re-enabling the leader on a filtered-out CPU and detaching it.

Reuse struct affinity from tools/perf/util/affinity.{c,h}, hardening
affinity__setup() to retry on EINVAL for large kernel cpumasks, adding
affinity__has_cpu(), and returning an error status from affinity__set().

Signed-off-by: Ian Rogers <irogers@google.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Namhyung Kim <namhyung@kernel.org>
Link: https://patch.msgid.link/ce06968fea9828aac7292481a82bb0d5f51573f4.17963=
65469.git.irogers@google.com
---
 tools/perf/tests/event-times.c | 855 +++++++++++++++++++++++++++++++-
 tools/perf/util/affinity.c     | 102 ++--
 tools/perf/util/affinity.h     |   5 +-
 3 files changed, 927 insertions(+), 35 deletions(-)

diff --git a/tools/perf/tests/event-times.c b/tools/perf/tests/event-times.c
index 56dd37c..bb61d3c 100644
--- a/tools/perf/tests/event-times.c
+++ b/tools/perf/tests/event-times.c
@@ -1,18 +1,31 @@
 // SPDX-License-Identifier: GPL-2.0
+#include <linux/bitmap.h>
 #include <linux/compiler.h>
+#include <linux/perf_event.h>
 #include <linux/string.h>
 #include <errno.h>
 #include <inttypes.h>
+#include <stdlib.h>
 #include <string.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
 #include <sys/wait.h>
+#include <time.h>
+#include <unistd.h>
+#include <internal/lib.h>
 #include <perf/cpumap.h>
+#include "cloexec.h"
 #include "tests.h"
 #include "evlist.h"
 #include "evsel.h"
 #include "debug.h"
 #include "parse-events.h"
+#include "pmu.h"
+#include "pmus.h"
 #include "thread_map.h"
 #include "target.h"
+#include "util/affinity.h"
+#include "../perf-sys.h"
=20
 static int attach__enable_on_exec(struct evlist *evlist)
 {
@@ -239,4 +252,844 @@ static int test__event_times(struct test_suite *test __=
maybe_unused, int subtest
 	return ret;
 }
=20
-DEFINE_SUITE("Event times", event_times);
+static int find_two_allowed_cpus(const struct affinity *aff, int *cpu0, int =
*cpu1)
+{
+	unsigned long c0, c1;
+
+	c0 =3D find_first_bit(aff->orig_cpus, aff->cpu_set_bits);
+	if (c0 >=3D aff->cpu_set_bits)
+		return -1;
+
+	c1 =3D find_next_bit(aff->orig_cpus, aff->cpu_set_bits, c0 + 1);
+	if (c1 >=3D aff->cpu_set_bits)
+		return -1;
+
+	*cpu0 =3D (int)c0;
+	*cpu1 =3D (int)c1;
+	return 0;
+}
+
+static int first_allowed_pmu_cpu(const struct affinity *aff,
+				 const struct perf_pmu *pmu)
+{
+	struct perf_cpu cpu;
+	unsigned int idx;
+
+	if (!pmu || !pmu->cpus || perf_cpu_map__is_empty(pmu->cpus)) {
+		unsigned long c =3D find_first_bit(aff->orig_cpus, aff->cpu_set_bits);
+
+		return c < aff->cpu_set_bits ? (int)c : -1;
+	}
+
+	perf_cpu_map__for_each_cpu(cpu, idx, pmu->cpus) {
+		if (affinity__has_cpu(aff, cpu.cpu))
+			return cpu.cpu;
+	}
+	return -1;
+}
+
+static uint64_t mono_ns(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return (uint64_t)ts.tv_sec * 1000000000ULL + (uint64_t)ts.tv_nsec;
+}
+
+static void burn_user_ms(unsigned int ms)
+{
+	uint64_t end =3D mono_ns() + (uint64_t)ms * 1000000ULL;
+
+	while (mono_ns() < end) {
+		for (int i =3D 0; i < 10000; i++)
+			asm volatile("" : "+r"(i) :: "memory");
+	}
+}
+
+struct read_times {
+	uint64_t val;
+	uint64_t ena;
+	uint64_t run;
+};
+
+static int read_times(int fd, struct read_times *rt)
+{
+	return read(fd, rt, sizeof(*rt)) =3D=3D (ssize_t)sizeof(*rt) ? 0 : -1;
+}
+
+static int open_core_pmu_event_opts(const struct perf_pmu *pmu, pid_t pid,
+				    int cpu, int group_fd, bool disabled,
+				    bool pinned, bool exclusive)
+{
+	struct {
+		__u32 type;
+		__u64 config;
+	} candidates[3];
+	unsigned long flags =3D perf_event_open_cloexec_flag();
+	int nr_candidates =3D 0;
+
+	if (perf_pmus__num_core_pmus() <=3D 1) {
+		candidates[nr_candidates].type =3D PERF_TYPE_HARDWARE;
+		candidates[nr_candidates].config =3D PERF_COUNT_HW_CPU_CYCLES;
+		nr_candidates++;
+	} else if (perf_pmus__supports_extended_type()) {
+		candidates[nr_candidates].type =3D PERF_TYPE_HARDWARE;
+		candidates[nr_candidates].config =3D
+			((__u64)pmu->type << PERF_PMU_TYPE_SHIFT) |
+			PERF_COUNT_HW_CPU_CYCLES;
+		nr_candidates++;
+	}
+	candidates[nr_candidates].type =3D pmu->type;
+	candidates[nr_candidates].config =3D 0x3c;
+	nr_candidates++;
+	candidates[nr_candidates].type =3D pmu->type;
+	candidates[nr_candidates].config =3D 0;
+	nr_candidates++;
+
+	for (int i =3D 0; i < nr_candidates; i++) {
+		struct perf_event_attr attr =3D {
+			.type =3D candidates[i].type,
+			.size =3D sizeof(attr),
+			.config =3D candidates[i].config,
+			.read_format =3D PERF_FORMAT_TOTAL_TIME_ENABLED |
+				       PERF_FORMAT_TOTAL_TIME_RUNNING,
+			.disabled =3D disabled ? 1 : 0,
+			.pinned =3D pinned ? 1 : 0,
+			.exclusive =3D exclusive ? 1 : 0,
+			.exclude_kernel =3D 1,
+			.exclude_hv =3D 1,
+		};
+		int fd =3D sys_perf_event_open(&attr, pid, cpu, group_fd, flags);
+
+		if (fd >=3D 0)
+			return fd;
+	}
+	return -1;
+}
+
+static int open_core_pmu_event(const struct perf_pmu *pmu, pid_t pid, int cp=
u,
+			       int group_fd, bool disabled)
+{
+	return open_core_pmu_event_opts(pmu, pid, cpu, group_fd, disabled,
+					false, false);
+}
+
+/*
+ * Verify that an event opened on both a task and a specific CPU remains in
+ * PERF_EVENT_STATE_ON (accruing neither enabled nor running time) when enab=
led
+ * or scheduled on other CPUs, including across fork() inheritance.
+ */
+static int test__event_times_task_and_cpu(struct test_suite *test __maybe_un=
used,
+					  int subtest __maybe_unused)
+{
+	struct perf_event_attr attr =3D {
+		.type =3D PERF_TYPE_SOFTWARE,
+		.size =3D sizeof(attr),
+		.config =3D PERF_COUNT_SW_CPU_CLOCK,
+		.read_format =3D PERF_FORMAT_TOTAL_TIME_ENABLED |
+			       PERF_FORMAT_TOTAL_TIME_RUNNING,
+		.disabled =3D 1,
+		.inherit =3D 1,
+		.exclude_kernel =3D 1,
+		.exclude_hv =3D 1,
+	};
+	struct perf_event_mmap_page *up =3D MAP_FAILED;
+	struct read_times rt0, rt_before, rt_after, rt_child;
+	struct affinity aff =3D {};
+	int cpu0, cpu1, fd =3D -1, status =3D 0;
+	int ret =3D TEST_FAIL;
+	pid_t pid;
+
+	if (affinity__setup(&aff) < 0)
+		return TEST_SKIP;
+
+	if (find_two_allowed_cpus(&aff, &cpu0, &cpu1) < 0 ||
+	    affinity__set(&aff, cpu1) < 0) {
+		ret =3D TEST_SKIP;
+		goto out;
+	}
+
+	fd =3D sys_perf_event_open(&attr, 0, cpu0, -1, perf_event_open_cloexec_flag=
());
+	if (fd < 0) {
+		ret =3D (errno =3D=3D EACCES || errno =3D=3D EPERM) ? TEST_SKIP : TEST_FAI=
L;
+		goto out;
+	}
+
+	up =3D mmap(NULL, page_size, PROT_READ, MAP_SHARED, fd, 0);
+
+	/* Enable while running on non-matching cpu1: must stay in ON state. */
+	if (ioctl(fd, PERF_EVENT_IOC_ENABLE, 0) < 0)
+		goto out;
+
+	burn_user_ms(25);
+	if (read_times(fd, &rt0) < 0)
+		goto out;
+	if (rt0.ena !=3D 0 || rt0.run !=3D 0) {
+		pr_debug("FAILED: filtered CPU %d: ena=3D%" PRIu64 " run=3D%" PRIu64 "\n",
+			 cpu1, rt0.ena, rt0.run);
+		goto out;
+	}
+	if (up !=3D MAP_FAILED && (up->time_enabled !=3D 0 || up->time_running !=3D=
 0)) {
+		pr_debug("FAILED: userpage accrued time while ON: ena=3D%llu run=3D%llu\n",
+			 (unsigned long long)up->time_enabled,
+			 (unsigned long long)up->time_running);
+		goto out;
+	}
+
+	/* Run on matching cpu0: enabled and running time must match. */
+	if (affinity__set(&aff, cpu0) < 0)
+		goto out;
+	burn_user_ms(25);
+	if (read_times(fd, &rt0) < 0 || rt0.run =3D=3D 0 || rt0.ena !=3D rt0.run) {
+		pr_debug("FAILED: mismatch on matching CPU %d: ena=3D%" PRIu64 " run=3D%" =
PRIu64 "\n",
+			 cpu0, rt0.ena, rt0.run);
+		goto out;
+	}
+
+	/* Migrate back to cpu1: neither enabled nor running time may advance. */
+	if (affinity__set(&aff, cpu1) < 0 || read_times(fd, &rt_before) < 0)
+		goto out;
+	burn_user_ms(25);
+	if (read_times(fd, &rt_after) < 0)
+		goto out;
+	if (rt_after.ena !=3D rt_before.ena || rt_after.run !=3D rt_before.run ||
+	    rt_after.ena !=3D rt_after.run) {
+		pr_debug("FAILED: CPU %d: %" PRIu64 "/%" PRIu64 " -> %" PRIu64 "/%" PRIu64=
 "\n",
+			 cpu1, rt_before.ena, rt_before.run, rt_after.ena, rt_after.run);
+		goto out;
+	}
+
+	/* Verify inherited child event also stays in ON state on cpu1. */
+	pid =3D fork();
+	if (pid < 0)
+		goto out;
+	if (pid =3D=3D 0) {
+		if (affinity__set(&aff, cpu0) < 0)
+			_exit(1);
+		burn_user_ms(20);
+		if (affinity__set(&aff, cpu1) < 0)
+			_exit(1);
+		burn_user_ms(20);
+		_exit(0);
+	}
+	if (waitpid(pid, &status, 0) !=3D pid || !WIFEXITED(status) || WEXITSTATUS(=
status) !=3D 0)
+		goto out;
+
+	if (read_times(fd, &rt_child) < 0)
+		goto out;
+	if (rt_child.run <=3D rt_after.run || rt_child.ena !=3D rt_child.run) {
+		pr_debug("FAILED: inherited task+CPU mismatch: ena=3D%" PRIu64 " run=3D%" =
PRIu64 "\n",
+			 rt_child.ena, rt_child.run);
+		goto out;
+	}
+
+	ret =3D TEST_OK;
+out:
+	if (up !=3D MAP_FAILED)
+		munmap(up, page_size);
+	if (fd >=3D 0)
+		close(fd);
+	affinity__cleanup(&aff);
+	return ret;
+}
+
+/*
+ * On hybrid / heterogeneous systems (>1 core PMU, including >2 CPU types),
+ * iterate all core PMUs and verify per-task events on each core PMU do not
+ * accrue enabled time while the task executes on CPUs belonging to any other
+ * core PMU.
+ */
+static int test__event_times_hybrid(struct test_suite *test __maybe_unused,
+				    int subtest __maybe_unused)
+{
+	struct hybrid_pmu_entry {
+		const struct perf_pmu *pmu;
+		int cpu;
+		int fd;
+	} *entries =3D NULL;
+	struct read_times *before =3D NULL, *after =3D NULL;
+	struct perf_pmu *pmu =3D NULL;
+	struct affinity aff =3D {};
+	int max_pmus =3D perf_pmus__num_core_pmus();
+	int nr_pmus =3D 0, checked_pairs =3D 0;
+	int ret =3D TEST_FAIL;
+
+	if (max_pmus <=3D 1)
+		return TEST_SKIP;
+
+	if (affinity__setup(&aff) < 0)
+		return TEST_SKIP;
+
+	entries =3D calloc(max_pmus, sizeof(*entries));
+	if (entries) {
+		for (int i =3D 0; i < max_pmus; i++)
+			entries[i].fd =3D -1;
+	}
+	before =3D calloc(max_pmus, sizeof(*before));
+	after =3D calloc(max_pmus, sizeof(*after));
+	if (!entries || !before || !after)
+		goto out;
+
+	while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL && nr_pmus < max_pmus)=
 {
+		int c;
+
+		if (!pmu->cpus || perf_cpu_map__is_empty(pmu->cpus))
+			continue;
+		c =3D first_allowed_pmu_cpu(&aff, pmu);
+		if (c < 0)
+			continue;
+		entries[nr_pmus].pmu =3D pmu;
+		entries[nr_pmus].cpu =3D c;
+		nr_pmus++;
+	}
+
+	if (nr_pmus < 2 || affinity__set(&aff, entries[0].cpu) < 0) {
+		ret =3D TEST_SKIP;
+		goto out;
+	}
+
+	for (int i =3D 0; i < nr_pmus; i++) {
+		entries[i].fd =3D open_core_pmu_event(entries[i].pmu, 0, -1, -1, true);
+		if (entries[i].fd < 0) {
+			ret =3D TEST_SKIP;
+			goto out;
+		}
+	}
+
+	for (int i =3D 0; i < nr_pmus; i++) {
+		if (ioctl(entries[i].fd, PERF_EVENT_IOC_ENABLE, 0) < 0)
+			goto out;
+	}
+
+	for (int i =3D 0; i < nr_pmus; i++) {
+		struct perf_cpu pc =3D { .cpu =3D entries[i].cpu };
+
+		if (affinity__set(&aff, entries[i].cpu) < 0)
+			goto out;
+
+		for (int j =3D 0; j < nr_pmus; j++) {
+			if (read_times(entries[j].fd, &before[j]) < 0)
+				goto out;
+		}
+
+		if (i =3D=3D 0) {
+			for (int j =3D 1; j < nr_pmus; j++) {
+				if (!perf_cpu_map__has(entries[j].pmu->cpus, pc) &&
+				    (before[j].ena !=3D 0 || before[j].run !=3D 0)) {
+					pr_debug("FAILED: %s accrued time before running\n",
+						 entries[j].pmu->name);
+					goto out;
+				}
+			}
+		}
+
+		burn_user_ms(25);
+
+		for (int j =3D 0; j < nr_pmus; j++) {
+			if (read_times(entries[j].fd, &after[j]) < 0)
+				goto out;
+		}
+
+		if (after[i].ena <=3D before[i].ena) {
+			pr_debug("FAILED: %s accrued 0 time on CPU %d\n",
+				 entries[i].pmu->name, entries[i].cpu);
+			goto out;
+		}
+
+		for (int j =3D 0; j < nr_pmus; j++) {
+			if (j =3D=3D i || perf_cpu_map__has(entries[j].pmu->cpus, pc))
+				continue;
+			checked_pairs++;
+			if (after[j].ena !=3D before[j].ena ||
+			    after[j].run !=3D before[j].run) {
+				pr_debug("FAILED: on %s CPU %d, %s ena %" PRIu64 "->%" PRIu64 "\n",
+					 entries[i].pmu->name, entries[i].cpu,
+					 entries[j].pmu->name, before[j].ena, after[j].ena);
+				goto out;
+			}
+		}
+	}
+
+	ret =3D checked_pairs > 0 ? TEST_OK : TEST_SKIP;
+out:
+	if (entries) {
+		for (int i =3D 0; i < nr_pmus; i++) {
+			if (entries[i].fd >=3D 0)
+				close(entries[i].fd);
+		}
+		free(entries);
+	}
+	free(before);
+	free(after);
+	affinity__cleanup(&aff);
+	return ret;
+}
+
+static int pick_pmu_and_other_cpu(const struct perf_pmu *pmu,
+				  const struct affinity *aff,
+				  int *cpu0, int *cpu1, int *ev_cpu)
+{
+	unsigned long c;
+
+	*cpu0 =3D first_allowed_pmu_cpu(aff, pmu);
+	*cpu1 =3D -1;
+	if (*cpu0 < 0)
+		return -1;
+
+	if (perf_pmus__num_core_pmus() > 1 && pmu->cpus &&
+	    !perf_cpu_map__is_empty(pmu->cpus)) {
+		for_each_set_bit(c, aff->orig_cpus, aff->cpu_set_bits) {
+			struct perf_cpu pc =3D { .cpu =3D (int)c };
+
+			if (!perf_cpu_map__has(pmu->cpus, pc)) {
+				*cpu1 =3D (int)c;
+				break;
+			}
+		}
+		*ev_cpu =3D -1;
+	} else {
+		for_each_set_bit(c, aff->orig_cpus, aff->cpu_set_bits) {
+			if ((int)c !=3D *cpu0) {
+				*cpu1 =3D (int)c;
+				break;
+			}
+		}
+		*ev_cpu =3D *cpu0;
+	}
+
+	return *cpu1 >=3D 0 ? 0 : -1;
+}
+
+static int test_one_pmu_mux_migration(const struct perf_pmu *pmu,
+				      struct affinity *aff)
+{
+	enum { NR_FLEX =3D 12, NR_CHECK =3D 14 };
+	struct read_times before[NR_CHECK], after[NR_CHECK];
+	int flex_fds[NR_FLEX];
+	int leader_fd =3D -1, sib_fd =3D -1, dis_sib_fd =3D -1;
+	int cpu0 =3D -1, cpu1 =3D -1, ev_cpu =3D -1;
+	int ret =3D TEST_FAIL;
+
+	for (int i =3D 0; i < NR_FLEX; i++)
+		flex_fds[i] =3D -1;
+
+	if (pick_pmu_and_other_cpu(pmu, aff, &cpu0, &cpu1, &ev_cpu) < 0 ||
+	    affinity__set(aff, cpu0) < 0)
+		return TEST_SKIP;
+
+	for (int i =3D 0; i < NR_FLEX; i++) {
+		flex_fds[i] =3D open_core_pmu_event(pmu, 0, ev_cpu, -1, false);
+		if (flex_fds[i] < 0) {
+			ret =3D TEST_SKIP;
+			goto out;
+		}
+	}
+
+	leader_fd =3D open_core_pmu_event(pmu, 0, ev_cpu, -1, false);
+	if (leader_fd < 0) {
+		ret =3D TEST_SKIP;
+		goto out;
+	}
+	sib_fd =3D open_core_pmu_event(pmu, 0, ev_cpu, leader_fd, false);
+	dis_sib_fd =3D open_core_pmu_event(pmu, 0, ev_cpu, leader_fd, true);
+	if (sib_fd < 0 || dis_sib_fd < 0) {
+		ret =3D TEST_SKIP;
+		goto out;
+	}
+
+	if (ioctl(dis_sib_fd, PERF_EVENT_IOC_ENABLE, 0) < 0)
+		goto out;
+
+	burn_user_ms(30);
+
+	/* Detach leader while group may be INACTIVE to exercise sibling promotion.=
 */
+	close(leader_fd);
+	leader_fd =3D -1;
+	burn_user_ms(10);
+
+	if (affinity__set(aff, cpu1) < 0)
+		goto out;
+
+	for (int i =3D 0; i < NR_FLEX; i++) {
+		if (read_times(flex_fds[i], &before[i]) < 0)
+			goto out;
+	}
+	if (read_times(sib_fd, &before[NR_FLEX]) < 0 ||
+	    read_times(dis_sib_fd, &before[NR_FLEX + 1]) < 0)
+		goto out;
+
+	burn_user_ms(20);
+
+	for (int i =3D 0; i < NR_FLEX; i++) {
+		if (read_times(flex_fds[i], &after[i]) < 0)
+			goto out;
+	}
+	if (read_times(sib_fd, &after[NR_FLEX]) < 0 ||
+	    read_times(dis_sib_fd, &after[NR_FLEX + 1]) < 0)
+		goto out;
+
+	for (int i =3D 0; i < NR_CHECK; i++) {
+		if (before[i].ena =3D=3D 0) {
+			pr_debug("FAILED: %s event %d accrued 0 enabled time on CPU %d\n",
+				 pmu->name, i, cpu0);
+			goto out;
+		}
+		if (after[i].ena !=3D before[i].ena || after[i].run !=3D before[i].run) {
+			pr_debug("FAILED: %s event %d CPU %d: %" PRIu64 " -> %" PRIu64 "\n",
+				 pmu->name, i, cpu1, before[i].ena, after[i].ena);
+			goto out;
+		}
+	}
+
+	ret =3D TEST_OK;
+out:
+	for (int i =3D 0; i < NR_FLEX; i++) {
+		if (flex_fds[i] >=3D 0)
+			close(flex_fds[i]);
+	}
+	if (leader_fd >=3D 0)
+		close(leader_fd);
+	if (sib_fd >=3D 0)
+		close(sib_fd);
+	if (dis_sib_fd >=3D 0)
+		close(dis_sib_fd);
+	return ret;
+}
+
+/*
+ * Verify that flexible events and groups in PERF_EVENT_STATE_INACTIVE (on
+ * epc->flexible_active), including promoted group siblings after leader
+ * close, transition back to PERF_EVENT_STATE_ON on sched_out and do not acc=
rue
+ * enabled time after migrating to a filtered-out CPU across all core PMUs.
+ */
+static int test__event_times_mux_migration(struct test_suite *test __maybe_u=
nused,
+					   int subtest __maybe_unused)
+{
+	struct perf_pmu *pmu =3D NULL;
+	struct affinity aff =3D {};
+	int tested =3D 0;
+	int ret =3D TEST_SKIP;
+
+	if (affinity__setup(&aff) < 0)
+		return TEST_SKIP;
+
+	while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL) {
+		int err =3D test_one_pmu_mux_migration(pmu, &aff);
+
+		if (err =3D=3D TEST_FAIL) {
+			ret =3D TEST_FAIL;
+			goto out;
+		}
+		if (err =3D=3D TEST_OK)
+			tested++;
+	}
+
+	if (tested > 0)
+		ret =3D TEST_OK;
+out:
+	affinity__cleanup(&aff);
+	return ret;
+}
+
+static int test_one_pmu_pinned_blocked_and_rollback(const struct perf_pmu *p=
mu,
+						    struct affinity *aff)
+{
+	enum { NR_PIN_SIBS =3D 20, NR_BLOCKERS =3D 2 };
+	struct read_times rt, before_l, after_l, before_s, after_s;
+	int pin_fd =3D -1, flex_leader =3D -1, flex_dis_sib =3D -1;
+	int pin_leader =3D -1, pin_dis_sib =3D -1;
+	int pin_sibs[NR_PIN_SIBS], blockers[NR_BLOCKERS];
+	int cpu0 =3D -1, cpu1 =3D -1, ev_cpu =3D -1, nr_sibs =3D 0;
+	bool leader_error =3D false, rollback_checked =3D false;
+	int ret =3D TEST_FAIL;
+	ssize_t n;
+
+	for (int i =3D 0; i < NR_PIN_SIBS; i++)
+		pin_sibs[i] =3D -1;
+	for (int i =3D 0; i < NR_BLOCKERS; i++)
+		blockers[i] =3D -1;
+
+	if (pick_pmu_and_other_cpu(pmu, aff, &cpu0, &cpu1, &ev_cpu) < 0 ||
+	    affinity__set(aff, cpu0) < 0)
+		return TEST_SKIP;
+
+	/*
+	 * Part 1: Hold the PMU with a pinned exclusive event so a flexible
+	 * group stays in PERF_EVENT_STATE_INACTIVE, then enable a disabled
+	 * sibling and verify it matches the INACTIVE leader and stops accruing
+	 * enabled time after migrating to a filtered-out CPU.
+	 */
+	pin_fd =3D open_core_pmu_event_opts(pmu, 0, ev_cpu, -1, false, true, true);
+	if (pin_fd < 0) {
+		ret =3D TEST_SKIP;
+		goto out;
+	}
+	burn_user_ms(10);
+	if (read_times(pin_fd, &rt) < 0 || rt.run =3D=3D 0) {
+		ret =3D TEST_SKIP;
+		goto out;
+	}
+
+	flex_leader =3D open_core_pmu_event(pmu, 0, ev_cpu, -1, false);
+	if (flex_leader < 0) {
+		ret =3D TEST_SKIP;
+		goto out;
+	}
+	flex_dis_sib =3D open_core_pmu_event(pmu, 0, ev_cpu, flex_leader, true);
+	if (flex_dis_sib < 0) {
+		ret =3D TEST_SKIP;
+		goto out;
+	}
+
+	burn_user_ms(15);
+	if (read_times(flex_leader, &before_l) < 0 ||
+	    read_times(flex_dis_sib, &before_s) < 0)
+		goto out;
+	if (before_l.ena =3D=3D 0 || before_l.run !=3D 0 ||
+	    before_s.ena !=3D 0 || before_s.run !=3D 0) {
+		pr_debug("FAILED: %s pre-enable: %" PRIu64 "/%" PRIu64 " %" PRIu64 "/%" PR=
Iu64 "\n",
+			 pmu->name, before_l.ena, before_l.run,
+			 before_s.ena, before_s.run);
+		goto out;
+	}
+
+	if (ioctl(flex_dis_sib, PERF_EVENT_IOC_ENABLE, 0) < 0)
+		goto out;
+	burn_user_ms(20);
+	if (read_times(flex_dis_sib, &after_s) < 0)
+		goto out;
+	if (after_s.ena =3D=3D 0 || after_s.run !=3D 0) {
+		pr_debug("FAILED: %s INACTIVE sibling enable: ena=3D%" PRIu64 " run=3D%" P=
RIu64 "\n",
+			 pmu->name, after_s.ena, after_s.run);
+		goto out;
+	}
+
+	if (affinity__set(aff, cpu1) < 0 ||
+	    read_times(flex_leader, &before_l) < 0 ||
+	    read_times(flex_dis_sib, &before_s) < 0)
+		goto out;
+	burn_user_ms(20);
+	if (read_times(flex_leader, &after_l) < 0 ||
+	    read_times(flex_dis_sib, &after_s) < 0)
+		goto out;
+	if (after_l.ena !=3D before_l.ena || after_l.run !=3D before_l.run ||
+	    after_s.ena !=3D before_s.ena || after_s.run !=3D before_s.run) {
+		pr_debug("FAILED: %s pinned-blocked filtered CPU %d advanced\n",
+			 pmu->name, cpu1);
+		goto out;
+	}
+
+	close(flex_dis_sib);
+	flex_dis_sib =3D -1;
+	close(flex_leader);
+	flex_leader =3D -1;
+	close(pin_fd);
+	pin_fd =3D -1;
+
+	/*
+	 * Part 2: Trigger group_sched_in() rollback of a pinned group
+	 * (including a disabled tail sibling). Verify rolled-back siblings stay
+	 * ON (not INACTIVE) and the disabled sibling stays OFF after
+	 * re-enabling the leader on a filtered CPU and after detaching the
+	 * leader.
+	 *
+	 * PMUs validate group size at perf_event_open() time, so grow the
+	 * group until another sibling is rejected (or a cap is hit), keeping
+	 * room for the disabled tail sibling. Earlier pinned blocker events
+	 * hold counters so the group passes validation but cannot be
+	 * scheduled. Part 2 is optional: if it can't be set up, the Part 1
+	 * result stands.
+	 */
+	if (affinity__set(aff, cpu0) < 0)
+		goto out;
+
+	for (int i =3D 0; i < NR_BLOCKERS; i++) {
+		blockers[i] =3D open_core_pmu_event_opts(pmu, 0, ev_cpu, -1, false, true, =
false);
+		if (blockers[i] < 0)
+			goto done;
+	}
+	pin_leader =3D open_core_pmu_event_opts(pmu, 0, ev_cpu, -1, true, true, fal=
se);
+	if (pin_leader < 0)
+		goto done;
+	for (; nr_sibs < NR_PIN_SIBS; nr_sibs++) {
+		int fd =3D open_core_pmu_event(pmu, 0, ev_cpu, pin_leader, false);
+
+		if (fd < 0)
+			break;
+		pin_sibs[nr_sibs] =3D fd;
+	}
+	if (nr_sibs < NR_PIN_SIBS && nr_sibs > 0) {
+		/* Make room for the disabled tail sibling. */
+		nr_sibs--;
+		close(pin_sibs[nr_sibs]);
+		pin_sibs[nr_sibs] =3D -1;
+	}
+	if (nr_sibs =3D=3D 0)
+		goto done;
+	pin_dis_sib =3D open_core_pmu_event(pmu, 0, ev_cpu, pin_leader, true);
+	if (pin_dis_sib < 0)
+		goto done;
+
+	if (ioctl(pin_leader, PERF_EVENT_IOC_ENABLE, 0) < 0)
+		goto out;
+	burn_user_ms(15);
+
+	/* read() returns 0 (EOF) for an event in PERF_EVENT_STATE_ERROR. */
+	n =3D read(pin_leader, &rt, sizeof(rt));
+	if (n =3D=3D 0) {
+		leader_error =3D true;
+		rt.ena =3D rt.run =3D 0;
+	} else if (n !=3D (ssize_t)sizeof(rt)) {
+		goto out;
+	}
+	if (leader_error || rt.run =3D=3D 0) {
+		if (rt.ena !=3D 0) {
+			pr_debug("FAILED: %s pinned ERROR leader accrued ena=3D%" PRIu64 "\n",
+				 pmu->name, rt.ena);
+			goto out;
+		}
+		for (int i =3D 0; i < nr_sibs; i++) {
+			if (read_times(pin_sibs[i], &rt) < 0)
+				goto out;
+			if (rt.ena !=3D 0 || rt.run !=3D 0) {
+				pr_debug("FAILED: %s rollback sib %d: %" PRIu64 "/%" PRIu64 "\n",
+					 pmu->name, i, rt.ena, rt.run);
+				goto out;
+			}
+		}
+		if (read_times(pin_dis_sib, &rt) < 0 || rt.ena !=3D 0 || rt.run !=3D 0) {
+			pr_debug("FAILED: %s rollback dis sib: ena=3D%" PRIu64 " run=3D%" PRIu64 =
"\n",
+				 pmu->name, rt.ena, rt.run);
+			goto out;
+		}
+
+		/*
+		 * Re-enable leader while filtered out on cpu1: moves leader
+		 * ERROR -> ON; siblings must remain ON/OFF and accrue 0 time.
+		 */
+		if (affinity__set(aff, cpu1) < 0 ||
+		    ioctl(pin_leader, PERF_EVENT_IOC_ENABLE, 0) < 0)
+			goto out;
+		burn_user_ms(20);
+
+		for (int i =3D 0; i < nr_sibs; i++) {
+			if (read_times(pin_sibs[i], &rt) < 0)
+				goto out;
+			if (rt.ena !=3D 0 || rt.run !=3D 0) {
+				pr_debug("FAILED: %s filtered CPU %d sib %d: ena=3D%" PRIu64 "\n",
+					 pmu->name, cpu1, i, rt.ena);
+				goto out;
+			}
+		}
+		if (read_times(pin_dis_sib, &rt) < 0 || rt.ena !=3D 0 || rt.run !=3D 0) {
+			pr_debug("FAILED: %s filtered CPU %d dis sib: ena=3D%" PRIu64 "\n",
+				 pmu->name, cpu1, rt.ena);
+			goto out;
+		}
+
+		/*
+		 * Detach leader on cpu1, then return to cpu0: disabled tail
+		 * sibling must still be OFF and accrue 0 enabled/running time.
+		 */
+		close(pin_leader);
+		pin_leader =3D -1;
+		burn_user_ms(15);
+		if (read_times(pin_sibs[0], &rt) < 0 || rt.ena !=3D 0 || rt.run !=3D 0) {
+			pr_debug("FAILED: %s promoted sib CPU %d: ena=3D%" PRIu64 "\n",
+				 pmu->name, cpu1, rt.ena);
+			goto out;
+		}
+
+		if (affinity__set(aff, cpu0) < 0)
+			goto out;
+		burn_user_ms(15);
+		if (read_times(pin_dis_sib, &rt) < 0 || rt.ena !=3D 0 || rt.run !=3D 0) {
+			pr_debug("FAILED: %s tail sib enabled: ena=3D%" PRIu64 " run=3D%" PRIu64 =
"\n",
+				 pmu->name, rt.ena, rt.run);
+			goto out;
+		}
+		rollback_checked =3D true;
+	}
+
+done:
+	if (!rollback_checked)
+		pr_debug("%s: pinned group rollback not triggered, checks skipped\n", pmu-=
>name);
+	ret =3D TEST_OK;
+out:
+	if (flex_dis_sib >=3D 0)
+		close(flex_dis_sib);
+	if (flex_leader >=3D 0)
+		close(flex_leader);
+	if (pin_fd >=3D 0)
+		close(pin_fd);
+	if (pin_dis_sib >=3D 0)
+		close(pin_dis_sib);
+	for (int i =3D 0; i < NR_PIN_SIBS; i++) {
+		if (pin_sibs[i] >=3D 0)
+			close(pin_sibs[i]);
+	}
+	if (pin_leader >=3D 0)
+		close(pin_leader);
+	for (int i =3D 0; i < NR_BLOCKERS; i++) {
+		if (blockers[i] >=3D 0)
+			close(blockers[i]);
+	}
+	return ret;
+}
+
+/*
+ * Verify enabling a disabled sibling while its group leader is INACTIVE
+ * (blocked by a pinned exclusive event) and partial group_sched_in() rollba=
ck
+ * of an oversized pinned group across all core PMUs.
+ */
+static int test__event_times_pinned_rollback(struct test_suite *test __maybe=
_unused,
+					     int subtest __maybe_unused)
+{
+	struct perf_pmu *pmu =3D NULL;
+	struct affinity aff =3D {};
+	int tested =3D 0;
+	int ret =3D TEST_SKIP;
+
+	if (affinity__setup(&aff) < 0)
+		return TEST_SKIP;
+
+	while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL) {
+		int err =3D test_one_pmu_pinned_blocked_and_rollback(pmu, &aff);
+
+		if (err =3D=3D TEST_FAIL) {
+			ret =3D TEST_FAIL;
+			goto out;
+		}
+		if (err =3D=3D TEST_OK)
+			tested++;
+	}
+
+	if (tested > 0)
+		ret =3D TEST_OK;
+out:
+	affinity__cleanup(&aff);
+	return ret;
+}
+
+static struct test_case tests__event_times[] =3D {
+	TEST_CASE("Basic event times", event_times),
+	TEST_CASE_REASON("Task and CPU filtered event times",
+			 event_times_task_and_cpu,
+			 "permissions or <2 allowed CPUs"),
+	TEST_CASE_REASON("Hybrid PMU filtered event times",
+			 event_times_hybrid,
+			 "not hybrid or permissions"),
+	TEST_CASE_REASON_EXCLUSIVE("Multiplexed and group filtered event times",
+				   event_times_mux_migration,
+				   "no hardware PMU or <2 allowed CPUs"),
+	TEST_CASE_REASON_EXCLUSIVE("Pinned-blocked and group rollback event times",
+				   event_times_pinned_rollback,
+				   "no hardware PMU or <2 allowed CPUs"),
+	{	.name =3D NULL, }
+};
+
+struct test_suite suite__event_times =3D {
+	.desc =3D "Event times",
+	.test_cases =3D tests__event_times,
+	.needs_mlock =3D true,
+};
diff --git a/tools/perf/util/affinity.c b/tools/perf/util/affinity.c
index 6c64b5f..86f6721 100644
--- a/tools/perf/util/affinity.c
+++ b/tools/perf/util/affinity.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 /* Manage affinity to optimize IPIs inside the kernel perf API. */
 #define _GNU_SOURCE 1
+#include <errno.h>
 #include <sched.h>
 #include <stdlib.h>
 #include <linux/bitmap.h>
@@ -10,73 +11,100 @@
 #include "cpumap.h"
 #include "affinity.h"
=20
-static int get_cpu_set_size(void)
+static size_t get_cpu_set_bits(void)
 {
-	int sz =3D cpu__max_cpu().cpu + 8 - 1;
+	int max_cpu =3D cpu__max_cpu().cpu;
+	size_t bits =3D max_cpu > 0 ? (size_t)max_cpu : 0;
+
 	/*
 	 * sched_getaffinity doesn't like masks smaller than the kernel.
-	 * Hopefully that's big enough.
+	 * Start at >=3D 4096 bits, aligned to BITS_PER_LONG so bitmap_zalloc()
+	 * matches the exact byte size passed to sched_{get,set}affinity().
 	 */
-	if (sz < 4096)
-		sz =3D 4096;
-	return sz / 8;
+	if (bits < 4096)
+		bits =3D 4096;
+	return BITS_TO_LONGS(bits) * BITS_PER_LONG;
 }
=20
 int affinity__setup(struct affinity *a)
 {
-	int cpu_set_size =3D get_cpu_set_size();
+	size_t bits =3D get_cpu_set_bits();
=20
-	a->orig_cpus =3D bitmap_zalloc(cpu_set_size * 8);
-	if (!a->orig_cpus)
-		return -1;
-	sched_getaffinity(0, cpu_set_size, (cpu_set_t *)a->orig_cpus);
-	a->sched_cpus =3D bitmap_zalloc(cpu_set_size * 8);
+	*a =3D (struct affinity){};
+	for (;;) {
+		unsigned long *orig =3D bitmap_zalloc(bits);
+		int err;
+
+		if (!orig)
+			return -1;
+		if (sched_getaffinity(0, bits / 8, (cpu_set_t *)orig) =3D=3D 0) {
+			a->orig_cpus =3D orig;
+			break;
+		}
+		err =3D errno;
+		zfree(&orig);
+		if (err !=3D EINVAL || bits >=3D (1U << 20))
+			return -1;
+		bits <<=3D 1;
+	}
+
+	a->sched_cpus =3D bitmap_zalloc(bits);
 	if (!a->sched_cpus) {
 		zfree(&a->orig_cpus);
 		return -1;
 	}
-	bitmap_zero((unsigned long *)a->sched_cpus, cpu_set_size);
-	a->changed =3D false;
+	a->cpu_set_bits =3D bits;
 	return 0;
 }
=20
+bool affinity__has_cpu(const struct affinity *a, int cpu)
+{
+	return a && a->orig_cpus && cpu >=3D 0 &&
+	       (size_t)cpu < a->cpu_set_bits && test_bit(cpu, a->orig_cpus);
+}
+
 /*
  * perf_event_open does an IPI internally to the target CPU.
  * It is more efficient to change perf's affinity to the target
  * CPU and then set up all events on that CPU, so we amortize
  * CPU communication.
  */
-void affinity__set(struct affinity *a, int cpu)
+int affinity__set(struct affinity *a, int cpu)
 {
-	int cpu_set_size =3D get_cpu_set_size();
+	int err;
=20
 	/*
 	 * Return:
-	 * - if cpu is -1
+	 * - if cpu is < 0 (e.g. -1)
 	 * - restrict out of bound access to sched_cpus
 	 */
-	if (cpu =3D=3D -1 || ((cpu >=3D (cpu_set_size * 8))))
-		return;
+	if (!a || !a->sched_cpus || cpu < 0 || (size_t)cpu >=3D a->cpu_set_bits)
+		return -1;
=20
-	a->changed =3D true;
 	__set_bit(cpu, a->sched_cpus);
 	/*
-	 * We ignore errors because affinity is just an optimization.
-	 * This could happen for example with isolated CPUs or cpusets.
-	 * In this case the IPIs inside the kernel's perf API still work.
+	 * Callers such as evlist ignore errors because affinity is just an
+	 * optimization (for example with isolated CPUs or cpusets, where IPIs
+	 * inside the kernel's perf API still work), while tests may check the
+	 * return value.
 	 */
-	sched_setaffinity(0, cpu_set_size, (cpu_set_t *)a->sched_cpus);
+	err =3D sched_setaffinity(0, a->cpu_set_bits / 8, (cpu_set_t *)a->sched_cpu=
s);
 	__clear_bit(cpu, a->sched_cpus);
+	if (err)
+		return -1;
+
+	a->changed =3D true;
+	return 0;
 }
=20
 static void __affinity__cleanup(struct affinity *a)
 {
-	int cpu_set_size =3D get_cpu_set_size();
-
-	if (a->changed)
-		sched_setaffinity(0, cpu_set_size, (cpu_set_t *)a->orig_cpus);
+	if (a->changed && a->orig_cpus)
+		sched_setaffinity(0, a->cpu_set_bits / 8, (cpu_set_t *)a->orig_cpus);
 	zfree(&a->sched_cpus);
 	zfree(&a->orig_cpus);
+	a->cpu_set_bits =3D 0;
+	a->changed =3D false;
 }
=20
 void affinity__cleanup(struct affinity *a)
@@ -87,17 +115,25 @@ void affinity__cleanup(struct affinity *a)
=20
 void cpu_map__set_affinity(const struct perf_cpu_map *cpumap)
 {
-	int cpu_set_size =3D get_cpu_set_size();
-	unsigned long *cpuset =3D bitmap_zalloc(cpu_set_size * 8);
+	size_t bits =3D get_cpu_set_bits();
+	unsigned long *cpuset;
 	struct perf_cpu cpu;
 	unsigned int idx;
=20
+	perf_cpu_map__for_each_cpu_skip_any(cpu, idx, cpumap) {
+		if (cpu.cpu >=3D 0 && (size_t)cpu.cpu >=3D bits)
+			bits =3D BITS_TO_LONGS((size_t)cpu.cpu + 1) * BITS_PER_LONG;
+	}
+
+	cpuset =3D bitmap_zalloc(bits);
 	if (!cpuset)
 		return;
=20
-	perf_cpu_map__for_each_cpu_skip_any(cpu, idx, cpumap)
-		__set_bit(cpu.cpu, cpuset);
+	perf_cpu_map__for_each_cpu_skip_any(cpu, idx, cpumap) {
+		if (cpu.cpu >=3D 0)
+			__set_bit(cpu.cpu, cpuset);
+	}
=20
-	sched_setaffinity(0, cpu_set_size, (cpu_set_t *)cpuset);
+	sched_setaffinity(0, bits / 8, (cpu_set_t *)cpuset);
 	zfree(&cpuset);
 }
diff --git a/tools/perf/util/affinity.h b/tools/perf/util/affinity.h
index 7341194..d21028e 100644
--- a/tools/perf/util/affinity.h
+++ b/tools/perf/util/affinity.h
@@ -3,16 +3,19 @@
 #define PERF_AFFINITY_H 1
=20
 #include <stdbool.h>
+#include <stddef.h>
=20
 struct perf_cpu_map;
 struct affinity {
 	unsigned long *orig_cpus;
 	unsigned long *sched_cpus;
+	size_t cpu_set_bits;
 	bool changed;
 };
=20
 void affinity__cleanup(struct affinity *a);
-void affinity__set(struct affinity *a, int cpu);
+bool affinity__has_cpu(const struct affinity *a, int cpu);
+int affinity__set(struct affinity *a, int cpu);
 int affinity__setup(struct affinity *a);
 void cpu_map__set_affinity(const struct perf_cpu_map *cpumap);
=20
