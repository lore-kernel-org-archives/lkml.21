Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524078;
	b=XVIoSIUf8G4QXZP1BORk+YsMXfhe1DtKiH74X1WCCy3O2REtnpMxUAdaCrICFs8opz4S
	 NkyjdwxzWBv7OOH8mMoImXrk7oeFSS1J/LfA1B8rmvPoyRmIRS4N1ivGaBDXETk09MuKG
	 zQGVQTU07YPCy6bn/K90DQ2XT5y3QgIaraoIQHDIBXNoS+dWJswz7+UrRS0A4/LK8kZvG
	 CM3R8BgwV8cdoCBJKjvCE7gQqVJWQ07dWB1cD1hD6BBRY7m7kYb++HYlVfiQPkIZOXjUI
	 oN4uQrysBIvb2Eelj0K31iAZvV6bMOn0mi6/qd/KFz83cSf8DPCqdmbBBnp31tlOjSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sDKLERvhJuDYvIjzmFkQSnA8gE+9G4zRjh1v1cx6c4k=;
	b=GA+0WPoCCRdvPwJyy5w7zQ562T3G/yq56lPKlSpSgMKK0FO8kz6GV1W8BoGwJ9cZZhLk
	 uolfciVQQCFHMaXnQCD5CJBw2Gssgue7sxIF0HPDoUMC0hmVWczYDe9ziRVC140JgYQ1L
	 Vg872x5Y48ZIo3wVyG0pZA8ad4m+7QQGUKCrzpxGMrkW3fBxS70FyuI58K6LgjrOVjV1r
	 CcFaL5gq7Bya136tSxdGGnIHU5TVKqrExF5255oqm/7WjNSOWJQuiRe3fWRP20JpkkCLt
	 y0faA24hWqFyrpd2gxKnNk6Cg0ZWRHbEJ9r1fnwjAHmS7j9otXE6BEXa4paDZzco3iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rientjes.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E9P0KTXc;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED72606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED72606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rientjes.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E9P0KTXc
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5804343488cso6738380b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798524076; x=1799128876; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sDKLERvhJuDYvIjzmFkQSnA8gE+9G4zRjh1v1cx6c4k=;
        b=E9P0KTXcdUu4UhrbJLq/4XyvBxluIEosX22mSCvwvITy0hZ5vyQkxR+RS5GeibPyKo
         qNUBUIAqn7lGmvS9h5ImLsaa8SadFN1IjxaOf8tPYiycL1rkW26x6+HVGxmiy6UY6Lj5
         lToAVZHWvS590Tt28RSs2gmBKf0/AfMJnPif3InT8BSh+shuvHtna62YipWW3EcqdbHP
         sl/bV+7+cY/UQ/o1SW5MTnV1+PplRR9ZXSKGpL5+qzcCWIRKx9L1qiqlEaFLLnFE768N
         mMH44f6fyKP1ZsMYW1AbISsMhiKrgs6bSdcxPQqIIJzbmjfwg3eDnmA8KNGx9jLjDsmW
         /fnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524076; x=1799128876;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDKLERvhJuDYvIjzmFkQSnA8gE+9G4zRjh1v1cx6c4k=;
        b=dmngkwdMVj9hyCGaEXgbxH3JMQBSwGksCVu7t5JEhxatI61rpIbv8lwMrsJEhuCI0F
         u2XplXe//Of6lw+S0YNOnJhjppcKV/XATAd8uw8OjrUBRPoOOvTOfzLnziIlMAOlzcT7
         cgxVewX6+fxM6t7G/z59+HXHgCrPX2xnvMH5WkJSUg4K7fScplcbMm0xBcf3Qt+9oG/u
         dDJ5wZSi+rzVUD4hNMoiTAOBIAG982qtd1Mw8fgVQ5S35yJ3VJ22oXfIOuRC7O2vEr8T
         NcjoILtpj8vfPN7PQi1MeddQWVycaTcQBjsZfSQGeud16l+TemjJvsMbnOHWrSo2kilj
         iA7Q==
X-Forwarded-Encrypted: i=1; AL+hErGAgof1tc2eEIlMYmZclAkE9zB7dsmugOJxiKw7q8+IojzQkQav7pQmeavNdYc7MpYg4X05yLJ8odNHOog=@vger.kernel.org
X-Gm-Message-State: AB4q+uEL/aFnW5uq7gnSPIUQDQrZlGPsIzhz+bckRK+Y7anheOsuP6uF
	Oxi2zQBVY9FJ2R/0VIik7s3lp7n74nq2KD5s1+EowR6wF73kwuPSBxNsHN8eBavJlXLI+WbyqC4
	iWWPJ98EL6LEZRg==
X-Received: from ilex17.prod.google.com ([2002:a05:6e02:6291:b0:555:96a2:d830])
 (user=rientjes job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:10c4:b0:580:4756:3426 with SMTP id 5614622812f47-5892d1904a6mr13916952b6e.19.1798524076109;
 Mon, 28 Dec 2026 22:01:16 -0800 (PST)
Date: Mon, 28 Dec 2026 22:01:10 -0800
In-Reply-To: <20261229060111.4114083-1-rientjes@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261229060111.4114083-1-rientjes@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229060111.4114083-2-rientjes@google.com>
Subject: [patch v5 1/2] mm: page_alloc_bench: add synthetic benchmark for the
 page allocator
From: David Rientjes <rientjes@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <christoph.lameter@sifive.com>, Sarthak Sharma <sarthak.sharma@arm.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Christoph Lameter <christoph.lameter@sifive.com>

Add a synthetic benchmark that can be used to measure performance of the
page allocator.  This is used to analyze any improvements or regressions
in the allocation and free paths, which are among the hottest paths in MM.

This is the second of three tests that measure the execution times of
critical MM functions anticipated to be used by developers to measure the
impact of any core changes that would end up causing workload performance
issues.  Google has carried these tests internally and kept them updated
since Christoph posted them back in 2009 for this purpose.

This can also be used to detect regressions over time, from kernel
version to kernel version, independent of development use cases.

The benchmark covers, for each page order:

 - allocating a batch of pages and then freeing them, from a single thread
 - allocating and immediately freeing a page, from a single thread
 - both of the above concurrently on all online CPUs
 - allocating pages on all CPUs but one and freeing them all from that
   one CPU (remote free)

Allocations use __GFP_NORETRY | __GFP_NOWARN so that the benchmark does not
invoke the oom killer on small systems; if memory runs out, the results
are reported for the pages that could be allocated.

The memory of the allocated pages is not touched so that only the cost of
the page allocator itself is measured.

Since this is a benchmark that allocates large amounts of memory on all
CPUs rather than a correctness test, it is opt-in: CONFIG_PAGE_ALLOC_BENCH
is not enabled by KUNIT_ALL_TESTS, and all test cases are marked as slow
so that they can be filtered out by speed.

The test is run by KUnit or doing modprobe page_alloc_bench directly.

Sample output (abbreviated):
 KTAP version 1
 1..1
     KTAP version 1
     # Subtest: page_alloc
     # module: page_alloc_bench
     1..5
     # page_alloc_test_alloc_then_free: order 0: 1000 ops: alloc_pages -> 3379 cycles (830 ns/op), __free_pages -> 2245 cycles (547 ns/op)
     ...
     # page_alloc_test_alloc_then_free.speed: slow
     ok 1 page_alloc_test_alloc_then_free
     # page_alloc_test_alloc_free_pair: order 0: 1000 ops: alloc/free pair -> 4683 cycles (1156 ns/op)
     ...
     # page_alloc_test_alloc_free_pair.speed: slow
     ok 2 page_alloc_test_alloc_free_pair
     # page_alloc_test_concurrent_alloc_then_free: order 0: 4 cpus, 4000 ops: alloc_pages -> 3992 cycles (944 ns/op), __free_pages -> 2103 cycles (513 ns/op)
     ...
     # page_alloc_test_concurrent_alloc_then_free.speed: slow
     ok 3 page_alloc_test_concurrent_alloc_then_free
     # page_alloc_test_concurrent_alloc_free_pair: order 0: 4 cpus, 4000 ops: alloc/free pair -> 4428 cycles (1066 ns/op)
     ...
     # page_alloc_test_concurrent_alloc_free_pair.speed: slow
     ok 4 page_alloc_test_concurrent_alloc_free_pair
     # page_alloc_test_remote_free: order 0: 4 cpus, 3000 ops: alloc_pages -> 2774 cycles (693 ns/op), remote __free_pages -> 2884 cycles (709 ns/op)
     ...
     # page_alloc_test_remote_free.speed: slow
     ok 5 page_alloc_test_remote_free
 # page_alloc: pass:5 fail:0 skip:0 total:5
 # Totals: pass:5 fail:0 skip:0 total:5
 ok 1 page_alloc

Signed-off-by: Christoph Lameter <christoph.lameter@sifive.com>
Co-developed-by: David Rientjes <rientjes@google.com>
Signed-off-by: David Rientjes <rientjes@google.com>
---
v5:
 - rebased onto latest linux-next

 MAINTAINERS                 |   1 +
 mm/Kconfig                  |  15 ++
 mm/Makefile                 |   1 +
 mm/tests/page_alloc_bench.c | 503 ++++++++++++++++++++++++++++++++++++
 4 files changed, 520 insertions(+)
 create mode 100644 mm/tests/page_alloc_bench.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..faa432fcd3d5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18158,6 +18158,7 @@ F:	mm/page_reporting.h
 F:	mm/show_mem.c
 F:	mm/shuffle.c
 F:	mm/shuffle.h
+F:	mm/tests/page_alloc_bench.c
 F:	scripts/gdb/linux/page_owner.py
 F:	tools/mm/page_owner_filter.c
 F:	tools/mm/page_owner_sort.c
diff --git a/mm/Kconfig b/mm/Kconfig
index d6131fb7c1e6..54ea9fc43981 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1492,6 +1492,21 @@ config VMSTAT_KUNIT_TEST
 
 	  If unsure, say N.
 
+config PAGE_ALLOC_BENCH
+	tristate "KUnit benchmark for the page allocator"
+	depends on KUNIT
+	help
+	  Enable this option to benchmark the performance of the page
+	  allocator: allocating and freeing pages of each order from a
+	  single thread, concurrently on all CPUs, and freeing pages on a
+	  different CPU than the one that allocated them.
+
+	  This is a benchmark rather than a correctness test: it allocates
+	  large amounts of memory on all CPUs and so is not enabled by
+	  KUNIT_ALL_TESTS.
+
+	  If unsure, say N.
+
 config ARCH_HAS_CHECK_WX
 	bool
 
diff --git a/mm/Makefile b/mm/Makefile
index 149195570b59..16309f362229 100644
--- a/mm/Makefile
+++ b/mm/Makefile
@@ -151,4 +151,5 @@ obj-$(CONFIG_EXECMEM) += execmem.o
 obj-$(CONFIG_TMPFS_QUOTA) += shmem_quota.o
 obj-$(CONFIG_LAZY_MMU_MODE_KUNIT_TEST) += tests/lazy_mmu_mode_kunit.o
 obj-$(CONFIG_VMSTAT_KUNIT_TEST) += tests/vmstat_kunit.o
+obj-$(CONFIG_PAGE_ALLOC_BENCH) += tests/page_alloc_bench.o
 obj-$(CONFIG_MEM_ALLOC_PROFILING) += alloc_tag.o
diff --git a/mm/tests/page_alloc_bench.c b/mm/tests/page_alloc_bench.c
new file mode 100644
index 000000000000..9b727e97f602
--- /dev/null
+++ b/mm/tests/page_alloc_bench.c
@@ -0,0 +1,503 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * KUnit synthetic performance benchmark for the page allocator.
+ *
+ * (C) 2009 Linux Foundation, Christoph Lameter <christoph.lameter@sifive.com>
+ * (C) 2026 Google LLC, David Rientjes <rientjes@google.com>
+ */
+#include <kunit/test.h>
+#include <linux/cache.h>
+#include <linux/completion.h>
+#include <linux/cpu.h>
+#include <linux/cpumask.h>
+#include <linux/err.h>
+#include <linux/gfp.h>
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
+#define TEST_COUNT 1000
+
+/* Highest order used by the concurrent tests, which allocate on every CPU. */
+#define CONCURRENT_MAX_ORDER min(5, MAX_PAGE_ORDER)
+
+/*
+ * This is a benchmark, not a stress test: fail the allocation rather than
+ * retry hard or invoke the oom killer if the system is short on memory.
+ */
+#define TEST_GFP (GFP_KERNEL | __GFP_COMP | __GFP_NOWARN | __GFP_NORETRY)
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
+ * Test 1: Allocate TEST_COUNT pages of each order, then free them all.
+ */
+static void page_alloc_test_alloc_then_free(struct kunit *test)
+{
+	char alloc_buf[BENCH_FMT_LEN], free_buf[BENCH_FMT_LEN];
+	struct bench_stat alloc, free;
+	struct page **pages;
+	unsigned int order;
+	unsigned int nr, i;
+
+	pages = kunit_kcalloc(test, TEST_COUNT, sizeof(*pages), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, pages);
+
+	for (order = 0; order <= MAX_PAGE_ORDER; order++) {
+		bench_start(&alloc);
+		for (nr = 0; nr < TEST_COUNT; nr++) {
+			struct page *page = alloc_pages(TEST_GFP, order);
+
+			if (!page)
+				break;
+			pages[nr] = page;
+		}
+		bench_stop(&alloc, nr);
+
+		bench_start(&free);
+		for (i = 0; i < nr; i++)
+			__free_pages(pages[i], order);
+		bench_stop(&free, nr);
+
+		if (!nr) {
+			kunit_info(test, "order %u: unable to allocate pages\n", order);
+			continue;
+		}
+
+		kunit_info(test, "order %u: %u ops: alloc_pages -> %s, __free_pages -> %s\n",
+			   order, nr, bench_fmt(alloc_buf, &alloc),
+			   bench_fmt(free_buf, &free));
+	}
+}
+
+/*
+ * Test 2: Allocate a page of each order and immediately free it, TEST_COUNT
+ * times.
+ */
+static void page_alloc_test_alloc_free_pair(struct kunit *test)
+{
+	char buf[BENCH_FMT_LEN];
+	struct bench_stat pair;
+	unsigned int order;
+	unsigned int nr;
+
+	for (order = 0; order <= MAX_PAGE_ORDER; order++) {
+		bench_start(&pair);
+		for (nr = 0; nr < TEST_COUNT; nr++) {
+			struct page *page = alloc_pages(TEST_GFP, order);
+
+			if (!page)
+				break;
+			__free_pages(page, order);
+		}
+		bench_stop(&pair, nr);
+
+		if (!nr) {
+			kunit_info(test, "order %u: unable to allocate pages\n", order);
+			continue;
+		}
+
+		kunit_info(test, "order %u: %u ops: alloc/free pair -> %s\n",
+			   order, nr, bench_fmt(buf, &pair));
+	}
+}
+
+/*
+ * Concurrent tests: one kthread is bound to each online CPU.  All threads
+ * run phase 1 at the same time and, once every thread has completed it, run
+ * phase 2 at the same time.
+ */
+struct page_alloc_ctx;
+
+/*
+ * Per-CPU state.  Each thread writes its results here, so keep the threads
+ * from sharing cachelines with each other.
+ */
+struct page_alloc_thread {
+	struct page_alloc_ctx *ctx;
+	struct task_struct *task;
+	unsigned int cpu;
+	struct page **pages;
+	struct bench_stat alloc;
+	struct bench_stat free;
+} ____cacheline_aligned_in_smp;
+
+/*
+ * State shared by all threads.  The completions are written to as threads
+ * start and finish a phase, so nothing here may be accessed while a thread is
+ * being timed: the phases copy what they need before starting the clock.
+ */
+struct page_alloc_ctx {
+	struct page_alloc_thread *threads;	/* indexed by CPU */
+	void (*phase1)(struct page_alloc_thread *t);
+	void (*phase2)(struct page_alloc_thread *t);
+	unsigned int order;
+	unsigned int free_cpu;	/* CPU doing the frees for remote free */
+	struct completion ready;
+	struct completion start1;
+	struct completion done1;
+	struct completion start2;
+};
+
+/*
+ * Allocate TEST_COUNT pages and later free them all again.
+ */
+static void alloc_then_free_phase1(struct page_alloc_thread *t)
+{
+	unsigned int order = t->ctx->order;
+	struct page **pages = t->pages;
+	unsigned int nr;
+
+	bench_start(&t->alloc);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		struct page *page = alloc_pages(TEST_GFP, order);
+
+		if (!page)
+			break;
+		pages[nr] = page;
+	}
+	bench_stop(&t->alloc, nr);
+}
+
+static void alloc_then_free_phase2(struct page_alloc_thread *t)
+{
+	unsigned int order = t->ctx->order;
+	struct page **pages = t->pages;
+	unsigned int nr = t->alloc.ops;
+	unsigned int i;
+
+	bench_start(&t->free);
+	for (i = 0; i < nr; i++)
+		__free_pages(pages[i], order);
+	bench_stop(&t->free, nr);
+}
+
+/*
+ * Allocate a page and immediately free it, TEST_COUNT times.
+ */
+static void alloc_free_pair_phase1(struct page_alloc_thread *t)
+{
+	unsigned int order = t->ctx->order;
+	unsigned int nr;
+
+	bench_start(&t->alloc);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		struct page *page = alloc_pages(TEST_GFP, order);
+
+		if (!page)
+			break;
+		__free_pages(page, order);
+	}
+	bench_stop(&t->alloc, nr);
+}
+
+/*
+ * Allocate TEST_COUNT pages on every CPU except one, and then free all of the
+ * pages from that one CPU.
+ */
+static void remote_free_phase1(struct page_alloc_thread *t)
+{
+	/* Perform no allocations on the freeing CPU */
+	if (t->cpu == t->ctx->free_cpu)
+		return;
+
+	alloc_then_free_phase1(t);
+}
+
+static void remote_free_phase2(struct page_alloc_thread *t)
+{
+	struct page_alloc_ctx *ctx = t->ctx;
+	struct page_alloc_thread *threads = ctx->threads;
+	unsigned int order = ctx->order;
+	unsigned int nr = 0;
+	unsigned int cpu, i;
+
+	/* All frees are completed on a single CPU */
+	if (t->cpu != ctx->free_cpu)
+		return;
+
+	bench_start(&t->free);
+	for_each_online_cpu(cpu) {
+		struct page **pages = threads[cpu].pages;
+		unsigned int ops = threads[cpu].alloc.ops;
+
+		for (i = 0; i < ops; i++)
+			__free_pages(pages[i], order);
+		nr += ops;
+	}
+	bench_stop(&t->free, nr);
+}
+
+static int page_alloc_thread_fn(void *data)
+{
+	struct page_alloc_thread *t = data;
+	struct page_alloc_ctx *ctx = t->ctx;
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
+static int page_alloc_run_concurrent(void (*phase1)(struct page_alloc_thread *t),
+				     void (*phase2)(struct page_alloc_thread *t),
+				     unsigned int order,
+				     struct bench_stat *alloc,
+				     struct bench_stat *free)
+{
+	struct page_alloc_ctx ctx = {
+		.phase1 = phase1,
+		.phase2 = phase2,
+		.order = order,
+	};
+	struct page_alloc_thread *t;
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
+	ctx.threads = kvcalloc(nr_cpu_ids, sizeof(*ctx.threads), GFP_KERNEL);
+	if (!ctx.threads)
+		return -ENOMEM;
+
+	/* Keep the set of online CPUs stable while the test is running */
+	cpus_read_lock();
+	ctx.free_cpu = cpumask_first(cpu_online_mask);
+
+	for_each_online_cpu(cpu) {
+		t = &ctx.threads[cpu];
+		t->ctx = &ctx;
+		t->cpu = cpu;
+		t->pages = kvcalloc_node(TEST_COUNT, sizeof(*t->pages),
+					 GFP_KERNEL, cpu_to_node(cpu));
+		if (!t->pages) {
+			ret = -ENOMEM;
+			goto out;
+		}
+
+		t->task = kthread_create_on_node(page_alloc_thread_fn, t,
+						 cpu_to_node(cpu),
+						 "pa_kunit/%u", cpu);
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
+		kvfree(t->pages);
+
+		bench_add(alloc, &t->alloc);
+		bench_add(free, &t->free);
+	}
+	cpus_read_unlock();
+	kvfree(ctx.threads);
+
+	return ret ? ret : nr_threads;
+}
+
+/*
+ * Test 3: Concurrently allocate TEST_COUNT pages on all CPUs, then
+ * concurrently free them.
+ */
+static void page_alloc_test_concurrent_alloc_then_free(struct kunit *test)
+{
+	char alloc_buf[BENCH_FMT_LEN], free_buf[BENCH_FMT_LEN];
+	struct bench_stat alloc, free;
+	unsigned int order;
+	int cpus;
+
+	for (order = 0; order <= CONCURRENT_MAX_ORDER; order++) {
+		cpus = page_alloc_run_concurrent(alloc_then_free_phase1,
+						 alloc_then_free_phase2,
+						 order, &alloc, &free);
+		KUNIT_ASSERT_GT(test, cpus, 0);
+
+		if (!alloc.ops) {
+			kunit_info(test, "order %u: unable to allocate pages\n", order);
+			continue;
+		}
+
+		kunit_info(test, "order %u: %d cpus, %llu ops: alloc_pages -> %s, __free_pages -> %s\n",
+			   order, cpus, alloc.ops, bench_fmt(alloc_buf, &alloc),
+			   bench_fmt(free_buf, &free));
+	}
+}
+
+/*
+ * Test 4: Concurrently allocate and immediately free pages on all CPUs.
+ */
+static void page_alloc_test_concurrent_alloc_free_pair(struct kunit *test)
+{
+	struct bench_stat pair, unused;
+	char buf[BENCH_FMT_LEN];
+	unsigned int order;
+	int cpus;
+
+	for (order = 0; order <= CONCURRENT_MAX_ORDER; order++) {
+		cpus = page_alloc_run_concurrent(alloc_free_pair_phase1, NULL,
+						 order, &pair, &unused);
+		KUNIT_ASSERT_GT(test, cpus, 0);
+
+		if (!pair.ops) {
+			kunit_info(test, "order %u: unable to allocate pages\n", order);
+			continue;
+		}
+
+		kunit_info(test, "order %u: %d cpus, %llu ops: alloc/free pair -> %s\n",
+			   order, cpus, pair.ops, bench_fmt(buf, &pair));
+	}
+}
+
+/*
+ * Test 5: Concurrently allocate TEST_COUNT pages on all CPUs but one, then
+ * free all of the pages from that one CPU.
+ */
+static void page_alloc_test_remote_free(struct kunit *test)
+{
+	char alloc_buf[BENCH_FMT_LEN], free_buf[BENCH_FMT_LEN];
+	struct bench_stat alloc, free;
+	unsigned int order;
+	int cpus;
+
+	if (num_online_cpus() < 2)
+		kunit_skip(test, "remote free requires at least 2 online CPUs");
+
+	for (order = 0; order <= CONCURRENT_MAX_ORDER; order++) {
+		cpus = page_alloc_run_concurrent(remote_free_phase1,
+						 remote_free_phase2,
+						 order, &alloc, &free);
+		KUNIT_ASSERT_GT(test, cpus, 0);
+
+		/* CPUs may have gone offline since the check above */
+		if (cpus < 2)
+			kunit_skip(test, "remote free requires at least 2 online CPUs");
+
+		if (!alloc.ops) {
+			kunit_info(test, "order %u: unable to allocate pages\n", order);
+			continue;
+		}
+
+		kunit_info(test, "order %u: %d cpus, %llu ops: alloc_pages -> %s, remote __free_pages -> %s\n",
+			   order, cpus, alloc.ops, bench_fmt(alloc_buf, &alloc),
+			   bench_fmt(free_buf, &free));
+	}
+}
+
+static struct kunit_case page_alloc_test_cases[] = {
+	KUNIT_CASE_SLOW(page_alloc_test_alloc_then_free),
+	KUNIT_CASE_SLOW(page_alloc_test_alloc_free_pair),
+	KUNIT_CASE_SLOW(page_alloc_test_concurrent_alloc_then_free),
+	KUNIT_CASE_SLOW(page_alloc_test_concurrent_alloc_free_pair),
+	KUNIT_CASE_SLOW(page_alloc_test_remote_free),
+	{}
+};
+
+static struct kunit_suite page_alloc_test_suite = {
+	.name = "page_alloc",
+	.test_cases = page_alloc_test_cases,
+};
+kunit_test_suite(page_alloc_test_suite);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Christoph Lameter <christoph.lameter@sifive.com>");
+MODULE_AUTHOR("David Rientjes <rientjes@google.com>");
+MODULE_DESCRIPTION("KUnit benchmark test for the page allocator");
