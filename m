Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658202;
	b=Hgoc9aOoxKkS23c9a3O3KOuQKS91cbRXNSIk6W4H51ebQRUbqJA3v1GDT2UuyX4AMHER
	 6TSUSbhU2/b/5DzzwEDu4QkPKPc83LQ+tgTlfCbWejNVblR9KEaeZW/8Ql3VN9CcqvGN7
	 GyfyV46ODXAKePxN/ypat9Nc/+5aWqEzJpRcOjt+9/3jsUjvH2tQdl1ZdcmAUtPZD8aBs
	 B8GsXbDTNAjJJIbw7154DCtMisndipGuWuq1KrXbq7hpzBQwB+TYwtFRSivRmffMS6bPI
	 DHrn+qsFIZ2iR29Ne6HeFYdGY9N2Kw6mP1TCcZBO8oPYbZVRg7TrkMX4aLp7rUJrZ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=rqC2mw2oF1He1AlBe82MYyEtnLEJNYwHemw2B0TRPK0=;
	b=D44y/ye5832kAMw1pFnERacpgVTEpW6tqaFmkK8ERfx+yN2Uwf7jFKu16jWM5032u0SV
	 /mpJgyUXjlsjupqEXtqze5EaZ3mZiSDDYpxCD13w48t8FHo9dUc9c1FzcV7H03dd8SDWH
	 MuAYK2dmiKftu+sTJNny2Bzu7q4ERnLdZi2Uwss1Qg3+mP3a2G9OyGuOn4BuWxJQky59P
	 2O7RR5+iwpmTAlD6xt9zgNbzLaUbkDxoHeCYs8mQX7kOjUQDlaxpByrtH2JGM/5wgjOzF
	 iYWKnbg3+FgnlM6Kuf1eknxZdbv3UgI5qks6ROXQ2D81zRtS00WAT3XH+EPCAciVV9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rientjes.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=akWsiUNH;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC20606A69B
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC20606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rientjes.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=akWsiUNH
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4b37620eb73so8067066b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798658201; x=1799263001; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rqC2mw2oF1He1AlBe82MYyEtnLEJNYwHemw2B0TRPK0=;
        b=akWsiUNH/cxXeC3kUGwT+lDZMd7oO6UuoUc87mZq3FEA2USJao6oP7yOqRFxfZ9mpa
         NuP5ORmDZiZk4IwXrVn9x1DE6exEQZaASwq9wHw41MrpeIzQhQS2xkpXoyWfZm/JsLn7
         2sHZ3IoaQ4W8X6olA6H3/kcggNoARxOYbPYDT9+ETF/piQya2hinN9kliMA8VApea8IO
         znrJ/9DhUgawvwUffZ7cgPFxYtVRS8iNcM8N/Es8Z4q4fzrpktVgLYFM0locRKqSgqD2
         J1+qhCFcpXExjhVix+3XbEBoY6wxYC34RiuFXym/JLGC8Zbqo3jcbkmCg9QvOk2eJLgk
         l85Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658201; x=1799263001;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rqC2mw2oF1He1AlBe82MYyEtnLEJNYwHemw2B0TRPK0=;
        b=LleeKlOp1ONQ2ADtcWcpMUx+hjNSO1ZdQLFDTs8XB0ESXMloASySbmDtOxLV8w02ym
         nO+QO+hZADJr3VIpWA3IUgO8+6mggNkAgKLA6tJHoL3vSR8RKhpbi7bGEsLiylY84Fh1
         W+A6eSBUSFFDGXKzaxmbI11RdgTQ05yGr1EPKN1pjCAeN+pCYWL2ni6KBURIiKpWtL0+
         136bbYW5z7v2gAjBsejbzZb+TWHYYL3vDJFPhgIu54hHHNuNwXgAwm/vflSH4TS6AzkC
         fcWrqXQOH27QVvOsPeXChdk12cb4hpuE1ws+W5kTWvVWbO2jd72vDgpsnk9MBOTp/cPM
         xaUw==
X-Forwarded-Encrypted: i=1; AL+hErEkKiVYqn95YDzHjjIpMXmqzsbrhuaxfd4eJ+mQvQjobAMHjKS9EzAXomtyYSSAz4l5hhffnckA7wD1Vi8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHu5lSVeclFeli7JGJ2qnHab6RKtWuaH9nPWTm+e1a7kDjd4zsT
	M1M7AKYWXlPrXlQocVfpW5EaoXKLFi2cjzuVe2Byb5f5ZUNw2GMBst5b/Sm//nmQVS1UEb7BCJi
	Pa9TnHx/LxBsPlA==
X-Received: from jabay1.prod.google.com ([2002:a05:6638:4101:b0:624:d051:f90c])
 (user=rientjes job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1305:b0:582:e503:915b with SMTP id 5614622812f47-589a3ea2974mr24553121b6e.55.1798658200960;
 Wed, 30 Dec 2026 11:16:40 -0800 (PST)
Date: Wed, 30 Dec 2026 11:16:33 -0800
In-Reply-To: <20261230191633.796421-1-rientjes@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230191633.796421-1-rientjes@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230191633.796421-3-rientjes@google.com>
Subject: [patch v6 2/2] mm: slab_bench: add synthetic benchmark for the slab allocator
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

The memory of the allocated objects is not touched so that only the cost
of the slab allocator itself is measured.

Since this is a benchmark that allocates large amounts of memory on all
CPUs rather than a correctness test, it is opt-in: CONFIG_SLAB_BENCH is
not enabled by KUNIT_ALL_TESTS, and all test cases are marked as slow so
that they can be filtered out by speed.

This is a performance benchmark and is complementary to the functional
tests in lib/tests/slub_kunit.c.

The timing helpers and the concurrent harness are shared with the page
allocator benchmark through mm/tests/bench.h.

The test is run by KUnit or doing modprobe slab_bench directly.

Sample output (abbreviated):
 KTAP version 1
 1..1
     KTAP version 1
     # Subtest: slab
     # module: slab_bench
     1..6
     # slab_test_kmalloc_then_kfree: size 8: 10000 ops: kmalloc -> 469 cycles (116 ns/op), kfree -> 515 cycles (127 ns/op)
     ...
     # slab_test_kmalloc_then_kfree.speed: slow
     ok 1 slab_test_kmalloc_then_kfree
     # slab_test_kmalloc_kfree_pair: size 8: 10000 ops: kmalloc/kfree pair -> 691 cycles (171 ns/op)
     ...
     # slab_test_kmalloc_kfree_pair.speed: slow
     ok 2 slab_test_kmalloc_kfree_pair
     # slab_test_concurrent_kmalloc_then_kfree: size 8: 4 cpus, 40000 ops: kmalloc -> 711 cycles (168 ns/op), kfree -> 582 cycles (143 ns/op)
     ...
     # slab_test_concurrent_kmalloc_then_kfree.speed: slow
     ok 3 slab_test_concurrent_kmalloc_then_kfree
     # slab_test_concurrent_kmalloc_kfree_pair: size 8: 4 cpus, 40000 ops: kmalloc/kfree pair -> 889 cycles (220 ns/op)
     ...
     # slab_test_concurrent_kmalloc_kfree_pair.speed: slow
     ok 4 slab_test_concurrent_kmalloc_kfree_pair
     # slab_test_remote_free: size 8: 4 cpus, 30000 ops: kmalloc -> 802 cycles (200 ns/op), remote kfree -> 555 cycles (137 ns/op)
     ...
     # slab_test_remote_free.speed: slow
     ok 5 slab_test_remote_free
     # slab_test_alloc_n_free: size 8: 4 cpus, 30000 ops: kmalloc -> 794 cycles (197 ns/op), remote wait+kfree -> 2426 cycles (592 ns/op)
     ...
     # slab_test_alloc_n_free.speed: slow
     ok 6 slab_test_alloc_n_free
 # slab: pass:6 fail:0 skip:0 total:6
 # Totals: pass:6 fail:0 skip:0 total:6
 ok 1 slab

Signed-off-by: Christoph Lameter <christoph.lameter@sifive.com>
Co-developed-by: David Rientjes <rientjes@google.com>
Signed-off-by: David Rientjes <rientjes@google.com>
---
 MAINTAINERS           |   2 +
 mm/Kconfig            |  16 ++
 mm/Makefile           |   1 +
 mm/tests/slab_bench.c | 438 ++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 457 insertions(+)
 create mode 100644 mm/tests/slab_bench.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 3ac52559f4a4..2cd0d650c4af 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18247,6 +18247,8 @@ F:	mm/mempool.c
 F:	mm/slab.h
 F:	mm/slab_common.c
 F:	mm/slub.c
+F:	mm/tests/bench.h
+F:	mm/tests/slab_bench.c
 F:	scripts/gdb/linux/slab.py
 F:	tools/cgroup/memcg_slabinfo.py
 F:	tools/include/linux/slab.h
diff --git a/mm/Kconfig b/mm/Kconfig
index 54ea9fc43981..f1778acb456f 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1507,6 +1507,22 @@ config PAGE_ALLOC_BENCH
 
 	  If unsure, say N.
 
+config SLAB_BENCH
+	tristate "KUnit benchmark for the slab allocator"
+	depends on KUNIT
+	help
+	  Enable this option to benchmark the performance of the slab
+	  allocator: allocating and freeing kmalloc objects of various
+	  sizes from a single thread, concurrently on all CPUs, and freeing
+	  objects on a different CPU than the one that allocated them.
+
+	  This is a benchmark rather than a correctness test: it allocates
+	  large amounts of memory on all CPUs and so is not enabled by
+	  KUNIT_ALL_TESTS.  For functional tests of the slab allocator, see
+	  SLUB_KUNIT_TEST.
+
+	  If unsure, say N.
+
 config ARCH_HAS_CHECK_WX
 	bool
 
diff --git a/mm/Makefile b/mm/Makefile
index 16309f362229..155f800eb828 100644
--- a/mm/Makefile
+++ b/mm/Makefile
@@ -152,4 +152,5 @@ obj-$(CONFIG_TMPFS_QUOTA) += shmem_quota.o
 obj-$(CONFIG_LAZY_MMU_MODE_KUNIT_TEST) += tests/lazy_mmu_mode_kunit.o
 obj-$(CONFIG_VMSTAT_KUNIT_TEST) += tests/vmstat_kunit.o
 obj-$(CONFIG_PAGE_ALLOC_BENCH) += tests/page_alloc_bench.o
+obj-$(CONFIG_SLAB_BENCH) += tests/slab_bench.o
 obj-$(CONFIG_MEM_ALLOC_PROFILING) += alloc_tag.o
diff --git a/mm/tests/slab_bench.c b/mm/tests/slab_bench.c
new file mode 100644
index 000000000000..40019d4bf6e3
--- /dev/null
+++ b/mm/tests/slab_bench.c
@@ -0,0 +1,438 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * KUnit synthetic performance benchmark for the slab allocator.
+ *
+ * (C) 2009 Linux Foundation, Christoph Lameter <christoph.lameter@sifive.com>
+ * (C) 2026 Google LLC, David Rientjes <rientjes@google.com>
+ */
+#include <kunit/test.h>
+#include <linux/cpumask.h>
+#include <linux/mm.h>
+#include <linux/sched.h>
+#include <linux/slab.h>
+
+#include "bench.h"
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
+static void slab_test_kvfree(void *arg)
+{
+	kvfree(arg);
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
+	void **objs;
+
+	/* The array is too large to require physically contiguous memory */
+	objs = kvcalloc(TEST_COUNT, sizeof(*objs), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, objs);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, slab_test_kvfree, objs), 0);
+
+	for (size = TEST_MIN_SIZE; size <= TEST_MAX_SIZE; size <<= 1) {
+		bench_start(&alloc);
+		for (nr = 0; nr < TEST_COUNT; nr++) {
+			void *p = kmalloc(size, TEST_GFP);
+
+			if (!p)
+				break;
+			objs[nr] = p;
+		}
+		bench_stop(&alloc, nr);
+
+		bench_start(&free);
+		for (i = 0; i < nr; i++)
+			kfree(objs[i]);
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
+			void *p = kmalloc(size, TEST_GFP);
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
+ * Concurrent tests, see bench_run_concurrent().  bench_ctx.arg is the object
+ * size and bench_thread.objs holds the allocated objects.
+ */
+
+/*
+ * Allocate TEST_COUNT objects and later free them all again.
+ */
+static void kmalloc_then_kfree_phase1(struct bench_thread *t)
+{
+	size_t size = t->ctx->arg;
+	void **objs = t->objs;
+	unsigned int nr;
+
+	bench_start(&t->alloc);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		void *p = kmalloc(size, TEST_GFP);
+
+		if (!p)
+			break;
+		objs[nr] = p;
+	}
+	bench_stop(&t->alloc, nr);
+}
+
+static void kmalloc_then_kfree_phase2(struct bench_thread *t)
+{
+	void **objs = t->objs;
+	unsigned int nr = t->alloc.ops;
+	unsigned int i;
+
+	bench_start(&t->free);
+	for (i = 0; i < nr; i++)
+		kfree(objs[i]);
+	bench_stop(&t->free, nr);
+}
+
+/*
+ * Allocate an object and immediately free it, TEST_COUNT times.
+ */
+static void kmalloc_kfree_pair_phase1(struct bench_thread *t)
+{
+	size_t size = t->ctx->arg;
+	unsigned int nr;
+
+	bench_start(&t->alloc);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		void *p = kmalloc(size, TEST_GFP);
+
+		if (!p)
+			break;
+		kfree(p);
+	}
+	bench_stop(&t->alloc, nr);
+}
+
+/*
+ * Allocate TEST_COUNT objects on every CPU except one, and then free all of
+ * the objects from that one CPU.
+ */
+static void remote_free_phase1(struct bench_thread *t)
+{
+	/* Perform no allocations on the freeing CPU */
+	if (t->cpu == t->ctx->single_cpu)
+		return;
+
+	kmalloc_then_kfree_phase1(t);
+}
+
+static void remote_free_phase2(struct bench_thread *t)
+{
+	struct bench_ctx *ctx = t->ctx;
+	struct bench_thread *threads = ctx->threads;
+	unsigned int nr = 0;
+	unsigned int cpu, i;
+
+	/* All frees are completed on a single CPU */
+	if (t->cpu != ctx->single_cpu)
+		return;
+
+	bench_start(&t->free);
+	for_each_online_cpu(cpu) {
+		void **objs = threads[cpu].objs;
+		unsigned int ops = threads[cpu].alloc.ops;
+
+		for (i = 0; i < ops; i++)
+			kfree(objs[i]);
+		nr += ops;
+	}
+	bench_stop(&t->free, nr);
+}
+
+/*
+ * Allocate TEST_COUNT objects for each of the other CPUs on a single CPU (the
+ * producer) while all of the other CPUs (the consumers) free the objects as
+ * soon as they are handed over.
+ *
+ * The producer sets its bench_thread.data once it will not hand over any more
+ * objects.
+ */
+static void alloc_n_free_produce(struct bench_thread *t)
+{
+	struct bench_thread *threads = t->ctx->threads;
+	size_t size = t->ctx->arg;
+	unsigned int nr = 0;
+	unsigned int cpu, i;
+
+	bench_start(&t->alloc);
+	for (i = 0; i < TEST_COUNT; i++) {
+		for_each_online_cpu(cpu) {
+			void *p;
+
+			if (cpu == t->cpu)
+				continue;
+
+			p = kmalloc(size, TEST_GFP);
+			if (!p)
+				goto out;
+
+			/* Pairs with smp_load_acquire() in the consumer */
+			smp_store_release(&threads[cpu].objs[i], p);
+			nr++;
+		}
+	}
+out:
+	bench_stop(&t->alloc, nr);
+	/* No more objects will be handed over, e.g. if an allocation failed */
+	smp_store_release(&t->data, 1);
+}
+
+static void alloc_n_free_consume(struct bench_thread *t)
+{
+	struct bench_ctx *ctx = t->ctx;
+	unsigned long *producer_done = &ctx->threads[ctx->single_cpu].data;
+	void **objs = t->objs;
+	unsigned int nr;
+	void *p;
+
+	bench_start(&t->free);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		for (;;) {
+			/*
+			 * Check whether the producer is done before looking
+			 * for the object so that no object is missed.
+			 */
+			unsigned long done = smp_load_acquire(producer_done);
+
+			/* Pairs with smp_store_release() in the producer */
+			p = smp_load_acquire(&objs[nr]);
+			if (p)
+				break;
+			if (done)
+				goto out;
+			cpu_relax();
+			/*
+			 * The producer may sleep in the allocator: do not
+			 * hog this CPU on kernels without preemption.
+			 */
+			cond_resched();
+		}
+
+		kfree(p);
+	}
+out:
+	bench_stop(&t->free, nr);
+}
+
+static void alloc_n_free_phase1(struct bench_thread *t)
+{
+	if (t->cpu == t->ctx->single_cpu)
+		alloc_n_free_produce(t);
+	else
+		alloc_n_free_consume(t);
+}
+
+static int slab_run_concurrent(void (*phase1)(struct bench_thread *t),
+			       void (*phase2)(struct bench_thread *t),
+			       size_t size,
+			       struct bench_stat *alloc,
+			       struct bench_stat *free)
+{
+	return bench_run_concurrent("slab_bench", phase1, phase2, size,
+				    TEST_COUNT, alloc, free);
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
+		/* CPUs may have gone offline since the check above */
+		if (cpus < 2)
+			kunit_skip(test, "remote free requires at least 2 online CPUs");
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
+		/* CPUs may have gone offline since the check above */
+		if (cpus < 2)
+			kunit_skip(test, "1 alloc N free requires at least 2 online CPUs");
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
+	KUNIT_CASE_SLOW(slab_test_kmalloc_then_kfree),
+	KUNIT_CASE_SLOW(slab_test_kmalloc_kfree_pair),
+	KUNIT_CASE_SLOW(slab_test_concurrent_kmalloc_then_kfree),
+	KUNIT_CASE_SLOW(slab_test_concurrent_kmalloc_kfree_pair),
+	KUNIT_CASE_SLOW(slab_test_remote_free),
+	KUNIT_CASE_SLOW(slab_test_alloc_n_free),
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
+MODULE_AUTHOR("Christoph Lameter <christoph.lameter@sifive.com>");
+MODULE_AUTHOR("David Rientjes <rientjes@google.com>");
+MODULE_DESCRIPTION("KUnit benchmark test for the slab allocator");
