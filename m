Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987558;
	b=bm2oVO9rI9WtWRmyYuQ2JsGKWul+H4I/Syw9usWJ1+waeYNGgDd95s1FuBV2AnIjAqv9
	 ErZowF7c415SCub2aRJ/bkYEo1vJqJEiJG6/rJqyQzI8quqleFK1S/KeZul5weJ5d0WK2
	 593PCeyoueA9AojBsNnJIr4mJL0ksOmUoIo+YIDtch2dEKOWO5FgvK33gn8/388VG0Ui6
	 haCenti4IkL7ICgsDcPrnSl8n/LPlgs+mytVB/D9UqIkSXXwkNVB8wWciY9AuSiYql0Qo
	 6NfaVFh2BVHl3bX0NjMzCBjtyenCo7pMCTJwewKGol7V1tcPRSUfJLPqAdykQqBh+ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=P59eCGL326gsxURkrI8vSbRDDUPJ8hNc/zaVmAlW8o4=;
	b=VO25YtcT7c9xERqgM2GQrdCpQB+wN3t3Sa4yK3oz4nO6hDtiVcTJvYqefNn8095moJCt
	 sy9+XSyOICRlHSMyRIZoqKKVAhbJizdtYZMKtiW9I5IN2SJD7ud9+Z7lMDr1Y/gSBfrFw
	 KNPBxYQC2Mm9Z+Un2dbYUko/mMsEeDapH3ViayPZj3aaxE8RHvll2GOx3hHZe/X1bGuRK
	 4Bv+0JufaKC6UK6urUEy39VxQkXq+fOybOSf/ReueqLqzGuF1gA6Ko4pH8CpOiSFowqyh
	 acRsIOpWSV6RbmaPEm1gbrjDLETCkeXzH3kHJx5r5AJ1wikWU2h54o/t/HQIMqPOn1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rientjes.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CtPJkiPr;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B576606A331
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B576606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rientjes.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CtPJkiPr
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f040c6e0ceso88700695ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795987558; x=1796592358; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P59eCGL326gsxURkrI8vSbRDDUPJ8hNc/zaVmAlW8o4=;
        b=CtPJkiPrd75/R/kaR7aNujHTZ+ZDErwu5jMGJblXahL6MF2QoRrX85krWtAfH+7kSx
         g1OY8b2KGHybjCURiG5LkzWaxsRGS92KJvbMAu9A/P0JyNn11vT4fnl07bpH1VSW7/q1
         D6FVuuDjUxJcpI134Z/13QNNf/MzQ1CQTMcYlXtdH3WCFiYmKd+dFsBbeQCBVUhpJTjq
         /F+CRu5zHvCxNF9+JBhSZdHyrohGvNqtFPE7yV9u2vn8iBG056FQhLr2vBxer81YFSWS
         2spz9hjj0m79mkT7PinZ9vs70Ez0EG6/f7jouDCm7ZxFOclTwuJLVsh4qA09pCcsfuGC
         430g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987558; x=1796592358;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P59eCGL326gsxURkrI8vSbRDDUPJ8hNc/zaVmAlW8o4=;
        b=nJEK5pKtEj0o+5g/Da+c+LsA1XEUWdw07yNJwKY4k8AM/BFbW9DCotBocqEz39WA0e
         mWV1Y+fCOFKARV49PH3c0Khlefq6yZxMCGlwqTv1o51SToUQwSRQTXZgWiFUW0hUvh2N
         WFXF27d8ME4JRTkX5atot3M1iSrZJw+xRf7QxdALtlDjomhuqDSFrM7ME9NxRT/giieh
         4FQvSF2S1JGGWw0ujeS6oX6cnt6ObLyenJ3QmT3xL6QkJjiHQVFkpBiOYnBeudaEYFS3
         Lo17qUYQRoC1NinYkqEaM/uFcdb53SaENY3SN+Xa6l+KGrE3sWOsw2XpycYYghYOfblb
         xzNA==
X-Forwarded-Encrypted: i=1; AL+hErEv01JDFZ2SuoVb/3wcbgEt++/Wccc6G+o6gzfR36mhHOIFDJvqDrLBzUFFl76/5p9gAGzDfq5SjheUnuc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8gEc3VUwitq/7+QprdNcguh5Q8HJYBJE+QkznlQr1hvBYwZv7
	uu3g66qfSnw/F8MPMYdSMToJ7g+9z/w31xd32q1c1nKmKyNW8SK/J4KfHqDvQBfgQn94XSXEJQ3
	LxlZaWXfdmJzHvw==
X-Received: from plfn18.prod.google.com ([2002:a17:902:e552:b0:2f0:3b45:e122])
 (user=rientjes job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f54c:b0:2ed:2176:2455 with SMTP id d9443c01a7336-2f03f15f6c6mr290868155ad.38.1795987557376;
 Sun, 29 Nov 2026 13:25:57 -0800 (PST)
Date: Sun, 29 Nov 2026 13:25:51 -0800
In-Reply-To: <20261129212551.1812084-1-rientjes@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261129212551.1812084-1-rientjes@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129212551.1812084-3-rientjes@google.com>
Subject: [patch v2 2/2] mm: slab_kunit: add synthetic benchmark for the slab allocator
From: David Rientjes <rientjes@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Sarthak Sharma <sarthak.sharma@arm.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Christoph Lameter <cl@gentwo.org>

Add a synthetic benchmark that can be used to measure performance of the
slab allocator.  This is used to analyze any improvements or regressions
in kmalloc() and kfree(), which are used throughout the kernel in hot code
paths.

This is the third of three tests that measure the execution times of
critical MM functions anticipated to be used by developers to measure the
impact of any core changes that would end up causing workload performance
issues.  Google has carried these tests internally and kept them updated
since Christoph posted them back in 2009 for this purpose.

This can also be used to detect regressions over time, from kernel
version to kernel version, independent of development use cases.

The benchmark covers, for kmalloc object sizes that are powers of two:

 - allocating a batch of objects and then freeing them, from a single
   thread
 - allocating and immediately freeing an object, from a single thread
 - both of the above concurrently on all online CPUs
 - allocating objects on all CPUs but one and freeing them all from that
   one CPU (remote free)
 - allocating objects on one CPU while all other CPUs concurrently free
   them (1 alloc N free)

Allocations use __GFP_NORETRY | __GFP_NOWARN so that the benchmark does not
invoke the oom killer on small systems; if memory runs out, the results
are reported for the objects that could be allocated.

This is a performance benchmark and is complementary to the functional
tests in lib/tests/slub_kunit.c.

The test is run by KUnit or doing modprobe slab_kunit directly.

Sample output (abbreviated):
 KTAP version 1
 1..1
     KTAP version 1
     # Subtest: slab
     # module: slab_kunit
     1..6
     # slab_test_kmalloc_then_kfree: size 8: 10000 ops: kmalloc -> 996 cycles (248 ns/op), kfree -> 449 cycles (111 ns/op)
     ...
     ok 1 slab_test_kmalloc_then_kfree
     # slab_test_kmalloc_kfree_pair: size 8: 10000 ops: kmalloc/kfree pair -> 832 cycles (206 ns/op)
     ...
     ok 2 slab_test_kmalloc_kfree_pair
     # slab_test_concurrent_kmalloc_then_kfree: size 8: 4 cpus, 40000 ops: kmalloc -> 951 cycles (236 ns/op), kfree -> 530 cycles (131 ns/op)
     ...
     ok 3 slab_test_concurrent_kmalloc_then_kfree
     # slab_test_concurrent_kmalloc_kfree_pair: size 8: 4 cpus, 40000 ops: kmalloc/kfree pair -> 1071 cycles (263 ns/op)
     ...
     ok 4 slab_test_concurrent_kmalloc_kfree_pair
     # slab_test_remote_free: size 8: 4 cpus, 30000 ops: kmalloc -> 1118 cycles (280 ns/op), remote kfree -> 420 cycles (103 ns/op)
     ...
     ok 5 slab_test_remote_free
     # slab_test_alloc_n_free: size 8: 4 cpus, 30000 ops: kmalloc -> 902 cycles (223 ns/op), remote wait+kfree -> 2705 cycles (665 ns/op)
     ...
     ok 6 slab_test_alloc_n_free
 # slab: pass:6 fail:0 skip:0 total:6
 # Totals: pass:6 fail:0 skip:0 total:6
 ok 1 slab

Signed-off-by: Christoph Lameter <cl@gentwo.org>
Signed-off-by: David Rientjes <rientjes@google.com>
---
 MAINTAINERS           |   1 +
 mm/Kconfig            |  14 +
 mm/Makefile           |   1 +
 mm/tests/slab_kunit.c | 614 ++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 630 insertions(+)
 create mode 100644 mm/tests/slab_kunit.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 741354a460fe..8f588b1b09db 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18001,6 +18001,7 @@ F:	mm/mempool.c
 F:	mm/slab.h
 F:	mm/slab_common.c
 F:	mm/slub.c
+F:	mm/tests/slab_kunit.c
 F:	scripts/gdb/linux/slab.py
 F:	tools/cgroup/memcg_slabinfo.py
 F:	tools/include/linux/slab.h
diff --git a/mm/Kconfig b/mm/Kconfig
index 1fa0c824fbe9..0cfdf3dac0f0 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1504,6 +1504,20 @@ config PAGE_ALLOC_KUNIT_TEST
 
 	  If unsure, say N.
 
+config SLAB_KUNIT_TEST
+	tristate "KUnit test for the slab allocator" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	default KUNIT_ALL_TESTS
+	help
+	  Enable this option to test and benchmark the performance of the
+	  slab allocator: allocating and freeing kmalloc objects of various
+	  sizes from a single thread, concurrently on all CPUs, and freeing
+	  objects on a different CPU than the one that allocated them.
+
+	  For functional tests of the slab allocator, see SLUB_KUNIT_TEST.
+
+	  If unsure, say N.
+
 config ARCH_HAS_CHECK_WX
 	bool
 
diff --git a/mm/Makefile b/mm/Makefile
index 9e0c4c6c6cbb..11b695539357 100644
--- a/mm/Makefile
+++ b/mm/Makefile
@@ -151,4 +151,5 @@ obj-$(CONFIG_TMPFS_QUOTA) += shmem_quota.o
 obj-$(CONFIG_LAZY_MMU_MODE_KUNIT_TEST) += tests/lazy_mmu_mode_kunit.o
 obj-$(CONFIG_VMSTAT_KUNIT_TEST) += tests/vmstat_kunit.o
 obj-$(CONFIG_PAGE_ALLOC_KUNIT_TEST) += tests/page_alloc_kunit.o
+obj-$(CONFIG_SLAB_KUNIT_TEST) += tests/slab_kunit.o
 obj-$(CONFIG_MEM_ALLOC_PROFILING) += alloc_tag.o
diff --git a/mm/tests/slab_kunit.c b/mm/tests/slab_kunit.c
new file mode 100644
index 000000000000..e04b3db18fdd
--- /dev/null
+++ b/mm/tests/slab_kunit.c
@@ -0,0 +1,614 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * KUnit synthetic performance benchmark for the slab allocator.
+ *
+ * (C) 2009 Linux Foundation, Christoph Lameter <cl@gentwo.org>
+ * (C) 2026 Google LLC, David Rientjes <rientjes@google.com>
+ */
+#include <kunit/test.h>
+#include <linux/completion.h>
+#include <linux/cpu.h>
+#include <linux/cpumask.h>
+#include <linux/err.h>
+#include <linux/kthread.h>
+#include <linux/ktime.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
+#include <linux/mm.h>
+#include <linux/sched.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/timex.h>
+#include <linux/topology.h>
+
+#define TEST_COUNT 10000
+
+/* Object sizes used by the single threaded tests */
+#define TEST_MIN_SIZE 8
+#define TEST_MAX_SIZE (PAGE_SIZE << 2)
+
+/* Largest object size used by the concurrent tests, which run on every CPU */
+#define CONCURRENT_MAX_SIZE PAGE_SIZE
+
+/*
+ * This is a benchmark, not a stress test: fail the allocation rather than
+ * retry hard or invoke the oom killer if the system is short on memory.
+ */
+#define TEST_GFP (GFP_KERNEL | __GFP_NOWARN | __GFP_NORETRY)
+
+#define BENCH_FMT_LEN 48
+
+struct bench_stat {
+	cycles_t start_cycles;
+	u64 start_ns;
+	u64 cycles;
+	u64 ns;
+	u64 ops;
+};
+
+static void bench_start(struct bench_stat *stat)
+{
+	stat->start_cycles = get_cycles();
+	stat->start_ns = ktime_get_ns();
+}
+
+static void bench_stop(struct bench_stat *stat, u64 ops)
+{
+	u64 stop_ns = ktime_get_ns();
+	cycles_t stop_cycles = get_cycles();
+
+	stat->cycles = (cycles_t)(stop_cycles - stat->start_cycles);
+	stat->ns = stop_ns - stat->start_ns;
+	stat->ops = ops;
+}
+
+static void bench_add(struct bench_stat *sum, const struct bench_stat *stat)
+{
+	sum->cycles += stat->cycles;
+	sum->ns += stat->ns;
+	sum->ops += stat->ops;
+}
+
+/* Format the average cost of an operation; not all arches have get_cycles() */
+static const char *bench_fmt(char *buf, const struct bench_stat *stat)
+{
+	u64 ops = max(stat->ops, 1);
+	u64 cycles = div64_u64(stat->cycles, ops);
+	u64 ns = div64_u64(stat->ns, ops);
+
+	if (cycles)
+		scnprintf(buf, BENCH_FMT_LEN, "%llu cycles (%llu ns/op)", cycles, ns);
+	else
+		scnprintf(buf, BENCH_FMT_LEN, "%llu ns/op", ns);
+	return buf;
+}
+
+/*
+ * Test 1: Allocate TEST_COUNT objects of each size, then free them all.
+ */
+static void slab_test_kmalloc_then_kfree(struct kunit *test)
+{
+	char alloc_buf[BENCH_FMT_LEN], free_buf[BENCH_FMT_LEN];
+	struct bench_stat alloc, free;
+	unsigned int nr, i;
+	size_t size;
+	u8 **objs;
+
+	objs = kunit_kcalloc(test, TEST_COUNT, sizeof(*objs), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, objs);
+
+	for (size = TEST_MIN_SIZE; size <= TEST_MAX_SIZE; size <<= 1) {
+		bench_start(&alloc);
+		for (nr = 0; nr < TEST_COUNT; nr++) {
+			u8 *p = kmalloc(size, TEST_GFP);
+
+			if (!p)
+				break;
+
+			/* Use object */
+			*p = 22;
+			objs[nr] = p;
+		}
+		bench_stop(&alloc, nr);
+
+		bench_start(&free);
+		for (i = 0; i < nr; i++) {
+			u8 *p = objs[i];
+
+			*p = 23;
+			kfree(p);
+		}
+		bench_stop(&free, nr);
+
+		if (!nr) {
+			kunit_info(test, "size %zu: unable to allocate objects\n", size);
+			continue;
+		}
+
+		kunit_info(test, "size %zu: %u ops: kmalloc -> %s, kfree -> %s\n",
+			   size, nr, bench_fmt(alloc_buf, &alloc),
+			   bench_fmt(free_buf, &free));
+	}
+}
+
+/*
+ * Test 2: Allocate an object of each size and immediately free it, TEST_COUNT
+ * times.
+ */
+static void slab_test_kmalloc_kfree_pair(struct kunit *test)
+{
+	char buf[BENCH_FMT_LEN];
+	struct bench_stat pair;
+	unsigned int nr;
+	size_t size;
+
+	for (size = TEST_MIN_SIZE; size <= TEST_MAX_SIZE; size <<= 1) {
+		bench_start(&pair);
+		for (nr = 0; nr < TEST_COUNT; nr++) {
+			u8 *p = kmalloc(size, TEST_GFP);
+
+			if (!p)
+				break;
+			kfree(p);
+		}
+		bench_stop(&pair, nr);
+
+		if (!nr) {
+			kunit_info(test, "size %zu: unable to allocate objects\n", size);
+			continue;
+		}
+
+		kunit_info(test, "size %zu: %u ops: kmalloc/kfree pair -> %s\n",
+			   size, nr, bench_fmt(buf, &pair));
+	}
+}
+
+/*
+ * Concurrent tests: one kthread is bound to each online CPU.  All threads
+ * run phase 1 at the same time and, once every thread has completed it, run
+ * phase 2 at the same time.
+ */
+struct slab_ctx;
+
+struct slab_thread {
+	struct slab_ctx *ctx;
+	struct task_struct *task;
+	unsigned int cpu;
+	u8 **objs;
+	struct bench_stat alloc;
+	struct bench_stat free;
+};
+
+struct slab_ctx {
+	struct slab_thread *threads;	/* indexed by CPU */
+	void (*phase1)(struct slab_thread *t);
+	void (*phase2)(struct slab_thread *t);
+	size_t size;
+	unsigned int single_cpu;	/* CPU with a special role, if any */
+	bool producer_done;		/* 1 alloc N free only */
+	struct completion ready;
+	struct completion start1;
+	struct completion done1;
+	struct completion start2;
+};
+
+/*
+ * Allocate TEST_COUNT objects and later free them all again.
+ */
+static void kmalloc_then_kfree_phase1(struct slab_thread *t)
+{
+	unsigned int nr;
+
+	bench_start(&t->alloc);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		u8 *p = kmalloc(t->ctx->size, TEST_GFP);
+
+		if (!p)
+			break;
+
+		/* Use object */
+		*p = 14;
+		t->objs[nr] = p;
+	}
+	bench_stop(&t->alloc, nr);
+}
+
+static void kmalloc_then_kfree_phase2(struct slab_thread *t)
+{
+	unsigned int nr = t->alloc.ops;
+	unsigned int i;
+
+	bench_start(&t->free);
+	for (i = 0; i < nr; i++) {
+		u8 *p = t->objs[i];
+
+		*p = 13;
+		kfree(p);
+	}
+	bench_stop(&t->free, nr);
+}
+
+/*
+ * Allocate an object and immediately free it, TEST_COUNT times.
+ */
+static void kmalloc_kfree_pair_phase1(struct slab_thread *t)
+{
+	unsigned int nr;
+
+	bench_start(&t->alloc);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		u8 *p = kmalloc(t->ctx->size, TEST_GFP);
+
+		if (!p)
+			break;
+
+		/* Use object */
+		*p = 12;
+		kfree(p);
+	}
+	bench_stop(&t->alloc, nr);
+}
+
+/*
+ * Allocate TEST_COUNT objects on every CPU except one, and then free all of
+ * the objects from that one CPU.
+ */
+static void remote_free_phase1(struct slab_thread *t)
+{
+	/* Perform no allocations on the freeing CPU */
+	if (t->cpu == t->ctx->single_cpu)
+		return;
+
+	kmalloc_then_kfree_phase1(t);
+}
+
+static void remote_free_phase2(struct slab_thread *t)
+{
+	struct slab_ctx *ctx = t->ctx;
+	unsigned int nr = 0;
+	unsigned int cpu, i;
+
+	/* All frees are completed on a single CPU */
+	if (t->cpu != ctx->single_cpu)
+		return;
+
+	bench_start(&t->free);
+	for_each_online_cpu(cpu) {
+		struct slab_thread *remote = &ctx->threads[cpu];
+
+		for (i = 0; i < remote->alloc.ops; i++) {
+			u8 *p = remote->objs[i];
+
+			*p = 16;
+			kfree(p);
+		}
+		nr += remote->alloc.ops;
+	}
+	bench_stop(&t->free, nr);
+}
+
+/*
+ * Allocate TEST_COUNT objects for each of the other CPUs on a single CPU (the
+ * producer) while all of the other CPUs (the consumers) free the objects as
+ * soon as they are handed over.
+ */
+static void alloc_n_free_produce(struct slab_thread *t)
+{
+	struct slab_ctx *ctx = t->ctx;
+	unsigned int nr = 0;
+	unsigned int cpu, i;
+
+	bench_start(&t->alloc);
+	for (i = 0; i < TEST_COUNT; i++) {
+		for_each_online_cpu(cpu) {
+			u8 *p;
+
+			if (cpu == t->cpu)
+				continue;
+
+			p = kmalloc(ctx->size, TEST_GFP);
+			if (!p)
+				goto out;
+
+			/* Use object */
+			*p = 17;
+			/* Pairs with smp_load_acquire() in the consumer */
+			smp_store_release(&ctx->threads[cpu].objs[i], p);
+			nr++;
+		}
+	}
+out:
+	bench_stop(&t->alloc, nr);
+	/* No more objects will be handed over, e.g. if an allocation failed */
+	smp_store_release(&ctx->producer_done, true);
+}
+
+static void alloc_n_free_consume(struct slab_thread *t)
+{
+	struct slab_ctx *ctx = t->ctx;
+	unsigned int nr;
+	u8 *p;
+
+	bench_start(&t->free);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		for (;;) {
+			/*
+			 * Check whether the producer is done before looking
+			 * for the object so that no object is missed.
+			 */
+			bool done = smp_load_acquire(&ctx->producer_done);
+
+			/* Pairs with smp_store_release() in the producer */
+			p = smp_load_acquire(&t->objs[nr]);
+			if (p)
+				break;
+			if (done)
+				goto out;
+			cpu_relax();
+		}
+
+		*p = 18;
+		kfree(p);
+	}
+out:
+	bench_stop(&t->free, nr);
+}
+
+static void alloc_n_free_phase1(struct slab_thread *t)
+{
+	if (t->cpu == t->ctx->single_cpu)
+		alloc_n_free_produce(t);
+	else
+		alloc_n_free_consume(t);
+}
+
+static int slab_thread_fn(void *data)
+{
+	struct slab_thread *t = data;
+	struct slab_ctx *ctx = t->ctx;
+
+	complete(&ctx->ready);
+	wait_for_completion(&ctx->start1);
+	ctx->phase1(t);
+	complete(&ctx->done1);
+	wait_for_completion(&ctx->start2);
+	if (ctx->phase2)
+		ctx->phase2(t);
+
+	set_current_state(TASK_INTERRUPTIBLE);
+	while (!kthread_should_stop()) {
+		schedule();
+		set_current_state(TASK_INTERRUPTIBLE);
+	}
+	__set_current_state(TASK_RUNNING);
+	return 0;
+}
+
+/*
+ * Run @phase1 and then the optional @phase2 concurrently on all online CPUs
+ * and sum up the results.
+ *
+ * Returns the number of CPUs that the test ran on, or -errno if the test
+ * could not be run.
+ */
+static int slab_run_concurrent(void (*phase1)(struct slab_thread *t),
+			       void (*phase2)(struct slab_thread *t),
+			       size_t size,
+			       struct bench_stat *alloc,
+			       struct bench_stat *free)
+{
+	struct slab_ctx ctx = {
+		.phase1 = phase1,
+		.phase2 = phase2,
+		.size = size,
+	};
+	struct slab_thread *t;
+	unsigned int nr_threads = 0;
+	unsigned int cpu, i;
+	int ret = 0;
+
+	memset(alloc, 0, sizeof(*alloc));
+	memset(free, 0, sizeof(*free));
+
+	init_completion(&ctx.ready);
+	init_completion(&ctx.start1);
+	init_completion(&ctx.done1);
+	init_completion(&ctx.start2);
+
+	ctx.threads = kcalloc(nr_cpu_ids, sizeof(*ctx.threads), GFP_KERNEL);
+	if (!ctx.threads)
+		return -ENOMEM;
+
+	/* Keep the set of online CPUs stable while the test is running */
+	cpus_read_lock();
+	ctx.single_cpu = cpumask_first(cpu_online_mask);
+
+	for_each_online_cpu(cpu) {
+		t = &ctx.threads[cpu];
+		t->ctx = &ctx;
+		t->cpu = cpu;
+		t->objs = kvcalloc_node(TEST_COUNT, sizeof(*t->objs),
+					GFP_KERNEL, cpu_to_node(cpu));
+		if (!t->objs) {
+			ret = -ENOMEM;
+			goto out;
+		}
+
+		t->task = kthread_create_on_node(slab_thread_fn, t,
+						 cpu_to_node(cpu),
+						 "slab_kunit/%u", cpu);
+		if (IS_ERR(t->task)) {
+			ret = PTR_ERR(t->task);
+			t->task = NULL;
+			goto out;
+		}
+		kthread_bind(t->task, cpu);
+		nr_threads++;
+	}
+
+	for_each_online_cpu(cpu)
+		wake_up_process(ctx.threads[cpu].task);
+
+	/* Wait until all threads are running */
+	for (i = 0; i < nr_threads; i++)
+		wait_for_completion(&ctx.ready);
+	complete_all(&ctx.start1);
+
+	/* Wait until all threads have completed phase 1 */
+	for (i = 0; i < nr_threads; i++)
+		wait_for_completion(&ctx.done1);
+	complete_all(&ctx.start2);
+
+out:
+	/* Threads exit once they have completed phase 2 */
+	for_each_online_cpu(cpu) {
+		t = &ctx.threads[cpu];
+		if (t->task)
+			kthread_stop(t->task);
+		kvfree(t->objs);
+
+		bench_add(alloc, &t->alloc);
+		bench_add(free, &t->free);
+	}
+	cpus_read_unlock();
+	kfree(ctx.threads);
+
+	return ret ? ret : nr_threads;
+}
+
+/*
+ * Test 3: Concurrently allocate TEST_COUNT objects on all CPUs, then
+ * concurrently free them.
+ */
+static void slab_test_concurrent_kmalloc_then_kfree(struct kunit *test)
+{
+	char alloc_buf[BENCH_FMT_LEN], free_buf[BENCH_FMT_LEN];
+	struct bench_stat alloc, free;
+	size_t size;
+	int cpus;
+
+	for (size = TEST_MIN_SIZE; size <= CONCURRENT_MAX_SIZE; size <<= 1) {
+		cpus = slab_run_concurrent(kmalloc_then_kfree_phase1,
+					   kmalloc_then_kfree_phase2,
+					   size, &alloc, &free);
+		KUNIT_ASSERT_GT(test, cpus, 0);
+
+		if (!alloc.ops) {
+			kunit_info(test, "size %zu: unable to allocate objects\n", size);
+			continue;
+		}
+
+		kunit_info(test, "size %zu: %d cpus, %llu ops: kmalloc -> %s, kfree -> %s\n",
+			   size, cpus, alloc.ops, bench_fmt(alloc_buf, &alloc),
+			   bench_fmt(free_buf, &free));
+	}
+}
+
+/*
+ * Test 4: Concurrently allocate and immediately free objects on all CPUs.
+ */
+static void slab_test_concurrent_kmalloc_kfree_pair(struct kunit *test)
+{
+	struct bench_stat pair, unused;
+	char buf[BENCH_FMT_LEN];
+	size_t size;
+	int cpus;
+
+	for (size = TEST_MIN_SIZE; size <= CONCURRENT_MAX_SIZE; size <<= 1) {
+		cpus = slab_run_concurrent(kmalloc_kfree_pair_phase1, NULL,
+					   size, &pair, &unused);
+		KUNIT_ASSERT_GT(test, cpus, 0);
+
+		if (!pair.ops) {
+			kunit_info(test, "size %zu: unable to allocate objects\n", size);
+			continue;
+		}
+
+		kunit_info(test, "size %zu: %d cpus, %llu ops: kmalloc/kfree pair -> %s\n",
+			   size, cpus, pair.ops, bench_fmt(buf, &pair));
+	}
+}
+
+/*
+ * Test 5: Concurrently allocate TEST_COUNT objects on all CPUs but one, then
+ * free all of the objects from that one CPU.
+ */
+static void slab_test_remote_free(struct kunit *test)
+{
+	char alloc_buf[BENCH_FMT_LEN], free_buf[BENCH_FMT_LEN];
+	struct bench_stat alloc, free;
+	size_t size;
+	int cpus;
+
+	if (num_online_cpus() < 2)
+		kunit_skip(test, "remote free requires at least 2 online CPUs");
+
+	for (size = TEST_MIN_SIZE; size <= CONCURRENT_MAX_SIZE; size <<= 1) {
+		cpus = slab_run_concurrent(remote_free_phase1,
+					   remote_free_phase2,
+					   size, &alloc, &free);
+		KUNIT_ASSERT_GT(test, cpus, 0);
+
+		if (!alloc.ops) {
+			kunit_info(test, "size %zu: unable to allocate objects\n", size);
+			continue;
+		}
+
+		kunit_info(test, "size %zu: %d cpus, %llu ops: kmalloc -> %s, remote kfree -> %s\n",
+			   size, cpus, alloc.ops, bench_fmt(alloc_buf, &alloc),
+			   bench_fmt(free_buf, &free));
+	}
+}
+
+/*
+ * Test 6: Allocate objects on one CPU while all other CPUs concurrently free
+ * them.  The cost of a free includes the time that a consumer spent waiting
+ * for the producer to hand over the object.
+ */
+static void slab_test_alloc_n_free(struct kunit *test)
+{
+	char alloc_buf[BENCH_FMT_LEN], free_buf[BENCH_FMT_LEN];
+	struct bench_stat alloc, free;
+	size_t size;
+	int cpus;
+
+	if (num_online_cpus() < 2)
+		kunit_skip(test, "1 alloc N free requires at least 2 online CPUs");
+
+	for (size = TEST_MIN_SIZE; size <= CONCURRENT_MAX_SIZE; size <<= 1) {
+		cpus = slab_run_concurrent(alloc_n_free_phase1, NULL,
+					   size, &alloc, &free);
+		KUNIT_ASSERT_GT(test, cpus, 0);
+
+		if (!alloc.ops) {
+			kunit_info(test, "size %zu: unable to allocate objects\n", size);
+			continue;
+		}
+
+		kunit_info(test, "size %zu: %d cpus, %llu ops: kmalloc -> %s, remote wait+kfree -> %s\n",
+			   size, cpus, alloc.ops, bench_fmt(alloc_buf, &alloc),
+			   bench_fmt(free_buf, &free));
+	}
+}
+
+static struct kunit_case slab_test_cases[] = {
+	KUNIT_CASE(slab_test_kmalloc_then_kfree),
+	KUNIT_CASE(slab_test_kmalloc_kfree_pair),
+	KUNIT_CASE(slab_test_concurrent_kmalloc_then_kfree),
+	KUNIT_CASE(slab_test_concurrent_kmalloc_kfree_pair),
+	KUNIT_CASE(slab_test_remote_free),
+	KUNIT_CASE(slab_test_alloc_n_free),
+	{}
+};
+
+static struct kunit_suite slab_test_suite = {
+	.name = "slab",
+	.test_cases = slab_test_cases,
+};
+kunit_test_suite(slab_test_suite);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Christoph Lameter <cl@gentwo.org>");
+MODULE_AUTHOR("Mathieu Desnoyers <mathieu.desnoyers@efficios.com>");
+MODULE_AUTHOR("David Rientjes <rientjes@google.com>");
+MODULE_DESCRIPTION("KUnit benchmark test for the slab allocator");
-- 
2.56.1.839.g22a8290db9-goog

