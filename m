Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541214;
	b=GHz/i+KdAKSiYREWcHa6CHVNaXrVF9bCmYMkT5LzapLQr+OGQeS/Adnm/0N8XHzDs2e0
	 fNar//nd5eJH0f82o39BqtuMzyOTwz5sIZRRyjPiZLMd6+7JLjOc45+IyX+cqqU9kV4nK
	 z5gzAufzkmXVZLkGDsq8EBeErd0azckljyHf0qhoTy7cK9FG6exgSsTWRiPiZyw834f2j
	 O4p7wFS7noQ8P7WgjpnV7R62jRJkLSWf1z/cafwsl00DnuTwUy/pwVdXFApHK35+7yrWh
	 E14h65I3LNhVCvHYlHm1Qp9s/M/x1Qw62m87TxzvgBtPyzvXcqlk9CnDTWG2eYYdNow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=upQFE3CKg2KofmWfm0zxFcWs/fH7t/6cpOJAElrbylo=;
	b=kRhvTD2d/QMW+oHGYFmYB+ESrLe/CkdpvrmrMI5F6aZ19BWBlW5/QKwtFg57pqxfqu8L
	 yA5OaPgZfoCvWrF44xhztOF7pZGMCdn0BT1XwI8ydo0mtusK9ZjcA6iUprFq5/Ix9TyMZ
	 xq1jyLlw9ElLiIH8GEpG9PTeToJH5/8WDucxT0v9LoGFfzpTh2Az5q8IwR1TeRD60d+Bg
	 VAwB50+WJDlHRxZUsfU9veEbbjsW4fbZwAW7TKQKcJ1y16A/0qrv12IzYpXPHJp4h4dl6
	 ptddysHk6BZGd7UMv+sLMv8H7nge7FE13d5dmaYMmM9Kmk1P+HUokkPSLkMlhRA2X0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADCZ5q9C;
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F36606A337
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F36606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADCZ5q9C
Received: by mail-yx2-f5.google.com with SMTP id 00721157ae682-8b7d067fa27so2220397b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541213; x=1798146013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=upQFE3CKg2KofmWfm0zxFcWs/fH7t/6cpOJAElrbylo=;
        b=ADCZ5q9C0vjwKV/jditePyyNVW5Ygnvn9zo0i9Vn8fnCWpsU6sHBCtYfx5OsIhuo7A
         EFsJ+WUFCVzdwSs+NLjd1Rf7D8Bj+g/o/P5ByCsIC1Ur3AWuom235/KK/YDSWmFocsB2
         ZGWk19MEIqsmGN6OE9jk/GCQXHe+gZQDQU8+vW8mHZH5nMCuHnvZdFz2lNidm0LkU0mR
         LszXFHq+/kBNLR2jZF5f5iUOOtSHSZYxd/I/SIdjC5JfGXmqVWTt66wwgWSAYHOQOx9G
         GODj6nL5+oSr5VQiy3Q4h3dC21vfjNdmHhDsBOWxhuYurCSYY5NCtuOo/fFXksZdrCyK
         nytA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541213; x=1798146013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=upQFE3CKg2KofmWfm0zxFcWs/fH7t/6cpOJAElrbylo=;
        b=U4KWm0xQmLbPamtiexrJPBMiBXWED914ArJGUe5jGwrQGlzz0H3mG7Kif/AKUcgX04
         SHOxUE3Qd8ACgPjzU3t4ycU5taxr7gBkm9rZssR13Ak+ucV0ThPtMB5aim8g6n1c/CwU
         uVYrYTQ+8ZQTCjNN5FIqdYEwiVSyiqoc0Qje0ntE9/8G/KYSiLvswa+7BLUjm+/dsfrM
         Lpnk1w9mI8d9txPoHrzufCN/5htD3kzaJU8eDupSaEHtbfVWUteUUcSI0U8p/1w1mBvK
         fgEoa4FZwp2/8nBMu6TeMWMSR5aa2QCaW2OHiPOIlvHff4Ji3UE6gZijy8bbhxLu/cRF
         Xgww==
X-Forwarded-Encrypted: i=1; AL+hErH1SN8X5iikxz3YBw825bcHIz/YgU4PyDHBTpPRbVDyqtoSXbxac2VtTXQ4VGuucx2Zph/SldOXz0CqLgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAR/Xb54PPuhg1EUWaGmhiFnMPewiM1lGvlIi8PbD4ZaEuAsiT
	2Fc9B6r1Ns/K4XK0ia0YB3IE1rhJlgIUinA7GknCnArKwGVcQRTXx/I=
X-Gm-Gg: AZFdTZcT4q92FiA6tdjC4waUqiCfEoBiKUNlpseOQGuxUuY8hfwVmzCEjViHzqFXws4
	n9rorDTjpBUUcWZRkwyPCqmXu0yGLbNyvuc8GLzVyHoeITGSeodORd27E03XGL1iCMkSQQC/EV+
	fCeG2RYLXFh+qK2HV/dVRFnjQNbXMY+oqIwHHNAKmll3GlJFMH8PtOowbxgXz5COE+mhSpITo2B
	qBrGvTQED10kEnqbaOQPr5BFwDW5rhn/WUpinoURolfDyvm2Z7mEWYEgKlvjdxWXPVPG0cszHLQ
	tB/YrnELDiLyxWLel5LbqfMjoWIgERB+Sx6oY9HXPEiFpP94ItKtx9jPUL4YMzoBfRrdqxsZy2e
	NIqbNnc864ONE5H6YXqJmr1yOqDE9iBCyKlYI6d8IpmbMMEnDDYb9kvXVZ4qLtqKrRF5mZaIU+b
	s2Bh0gl92tEP94t8mOdorbK1F79DUVNEl5VyduEV2MaVWjx81428UN6Kfc1jjQw50XRWRC9hDTn
	iD0xVT4UU6jIr4TrkVd7i204tdBcUJ3s3KWhoRL7ItB00NZfQClP3RecRruQXT2WgGo48jUAU6f
	vfxGzNS6Jq2e/K0LJUAicFZBfxwzRGOMebIJLJy5OP1ULt1osci6SHhoSI1kSfVDmpNprEnzA0p
	7XMCvmWQ0StPPinzgoWJqFNkn8ZyR0jrAWnQFMRg=
X-Received: by 2002:a05:690c:2613:b0:8b4:e36f:4d55 with SMTP id 00721157ae682-8b7d86a7fb7mr15437997b3.4.1797541212727;
        Thu, 17 Dec 2026 13:00:12 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:12 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	dave@stgolabs.net
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [RFC PATCH v5 3/6] mm/damon: add perf physical address sample producer
Date: Thu, 17 Dec 2026 12:59:59 -0800
Message-ID: <20261217210002.42911-4-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217210002.42911-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Perf can supply physical addresses for sampled memory accesses directly
from hardware (such as AMD IBS) or by translating sampled linear
addresses (such as Intel PEBS).  Add a per-instance perf sample producer
that batches overflow samples in lock-free per-CPU SPSC rings and drains
them into damon_submit_report() tagged with a monotonic producer ID.
Each report carries a page-granular physical range [phys & PAGE_MASK,
phys & PAGE_MASK + PAGE_SIZE) with report.size = 0 to mark the
per-sample access width as unknown; consumers overlap-match on the
range.

Call perf_prepare_sample() in the overflow handler so derived fields
(PERF_SAMPLE_PHYS_ADDR, PERF_SAMPLE_DATA_SRC) are populated while
preserving PMU-supplied values.  Force wakeup_events >= 1 with
watermark = 0 so Intel PEBS does not qualify for default large-PEBS
batch drains that bypass the kernel overflow callback.

Validate physical-address mode, flags, sample_freq, sample_period, and
reject interruptless PMUs (PERF_PMU_CAP_NO_INTERRUPT) with -EOPNOTSUPP
before enabling.  Hold cpus_read_lock() while opening counters, allocate
rings for all possible CPUs in single_instance mode so PMU migration
stays lock-free in NMI context, track unmapped overflows via no_ring,
track live counters via cpus_armed, and roll back all counters if
any CPU open fails.

Co-developed-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 include/linux/damon.h  |  85 +++++++++
 mm/damon/Kconfig       |   9 +
 mm/damon/Makefile      |   1 +
 mm/damon/perf_source.c | 408 +++++++++++++++++++++++++++++++++++++++++
 mm/damon/perf_source.h |  50 +++++
 5 files changed, 553 insertions(+)
 create mode 100644 mm/damon/perf_source.c
 create mode 100644 mm/damon/perf_source.h

diff --git a/include/linux/damon.h b/include/linux/damon.h
index fd439ef2de92..9d51a10c60b2 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -6,6 +6,7 @@
 #ifndef _DAMON_H_
 #define _DAMON_H_
 
+#include <linux/errno.h>
 #include <linux/math64.h>
 #include <linux/memcontrol.h>
 #include <linux/mutex.h>
@@ -500,6 +501,7 @@ struct damos_filter {
 };
 
 struct damon_ctx;
+struct damon_perf_producer;
 struct damos;
 
 /**
@@ -1274,6 +1276,89 @@ static inline unsigned long damon_sz_region(struct damon_region *r)
 
 #ifdef CONFIG_DAMON
 
+/**
+ * struct damon_perf_producer_cfg - perf_event_attr snapshot for a producer.
+ * @type:			perf_event_attr.type.
+ * @config:			perf_event_attr.config.
+ * @config1:			perf_event_attr.config1.
+ * @config2:			perf_event_attr.config2.
+ * @sample_period:		perf_event_attr.sample_period when @freq is 0.
+ * @sample_freq:		perf_event_attr.sample_freq when @freq is 1.
+ * @sample_phys_addr:		Set to 1 to request physical address samples.
+ * @freq:			Select @sample_freq (1) or @sample_period (0).
+ * @precise_ip:			perf_event_attr.precise_ip (0..3).
+ * @wakeup_events:		perf_event_attr.wakeup_events.
+ * @exclude_kernel:		perf_event_attr.exclude_kernel (0 or 1).
+ * @exclude_hv:			perf_event_attr.exclude_hv (0 or 1).
+ * @single_instance:		Open one counter for a system-wide PMU (0 or 1).
+ */
+struct damon_perf_producer_cfg {
+	u32 type;
+	u64 config;
+	u64 config1;
+	u64 config2;
+	u64 sample_period;
+	u64 sample_freq;
+	u32 sample_phys_addr;
+	u32 freq;
+	u32 precise_ip;
+	u32 wakeup_events;
+	u32 exclude_kernel;
+	u32 exclude_hv;
+	u32 single_instance;
+};
+
+/**
+ * struct damon_perf_producer_stats - Runtime counters for a perf producer.
+ * @submit_ok:		Reports accepted by damon_submit_report().
+ * @submit_busy:	Reports rejected with -EBUSY.
+ * @submit_inval:	Reports rejected with other errors.
+ * @no_addr:		Overflow samples without a usable physical address.
+ * @no_ring:		Overflow samples on a CPU without an allocated ring.
+ * @ring_dropped:	Samples dropped because a per-CPU ring was full.
+ * @ring_hwm_max:	Peak per-CPU ring occupancy.
+ * @cpus_armed:		Number of live (non-offlined) armed perf counters.
+ */
+struct damon_perf_producer_stats {
+	long submit_ok;
+	long submit_busy;
+	long submit_inval;
+	long no_addr;
+	long no_ring;
+	unsigned long ring_dropped;
+	unsigned long ring_hwm_max;
+	int cpus_armed;
+};
+
+#ifdef CONFIG_DAMON_PERF_SOURCE
+int damon_perf_producer_arm(struct damon_perf_producer **prod,
+			    const struct damon_perf_producer_cfg *cfg,
+			    u64 producer_id);
+void damon_perf_producer_disarm(struct damon_perf_producer **prod);
+void damon_perf_producer_get_stats(struct damon_perf_producer *prod,
+				   struct damon_perf_producer_stats *stats);
+#else
+static inline int
+damon_perf_producer_arm(struct damon_perf_producer **prod,
+			const struct damon_perf_producer_cfg *cfg,
+			u64 producer_id)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void
+damon_perf_producer_disarm(struct damon_perf_producer **prod)
+{
+}
+
+static inline void
+damon_perf_producer_get_stats(struct damon_perf_producer *prod,
+			      struct damon_perf_producer_stats *stats)
+{
+	memset(stats, 0, sizeof(*stats));
+}
+#endif
+
 struct damon_prep *damon_new_prep(enum damon_prep_action action);
 void damon_add_prep(struct damon_probe *p, struct damon_prep *prep);
 
diff --git a/mm/damon/Kconfig b/mm/damon/Kconfig
index 819cc94accf5..2a9d4c0ede4d 100644
--- a/mm/damon/Kconfig
+++ b/mm/damon/Kconfig
@@ -153,4 +153,13 @@ config DAMON_ACMA
 	  min/max memory for the system and maximum memory pressure stall time
 	  ratio.
 
+config DAMON_PERF_SOURCE
+	bool "Perf hardware sample producer"
+	depends on DAMON && PERF_EVENTS
+	help
+	  This builds the perf-based hardware memory access sample producer
+	  for DAMON.  It collects physical memory access samples from
+	  configured perf events and submits them to the DAMON report queue
+	  for use with physical-address monitoring probes.
+
 endmenu
diff --git a/mm/damon/Makefile b/mm/damon/Makefile
index 22494754f41e..1abf6f2a5133 100644
--- a/mm/damon/Makefile
+++ b/mm/damon/Makefile
@@ -9,3 +9,4 @@ obj-$(CONFIG_DAMON_RECLAIM)	+= modules-common.o reclaim.o
 obj-$(CONFIG_DAMON_LRU_SORT)	+= modules-common.o lru_sort.o
 obj-$(CONFIG_DAMON_STAT)	+= modules-common.o stat.o
 obj-$(CONFIG_DAMON_ACMA)	+= modules-common.o acma.o
+obj-$(CONFIG_DAMON_PERF_SOURCE)	+= perf_source.o
diff --git a/mm/damon/perf_source.c b/mm/damon/perf_source.c
new file mode 100644
index 000000000000..774d642d7525
--- /dev/null
+++ b/mm/damon/perf_source.c
@@ -0,0 +1,408 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Collect physical memory access samples from perf for DAMON. */
+#define pr_fmt(fmt) "damon-perf-source: " fmt
+
+#include <linux/atomic.h>
+#include <linux/cpu.h>
+#include <linux/cpumask.h>
+#include <linux/damon.h>
+#include <linux/err.h>
+#include <linux/kernel.h>
+#include <linux/percpu.h>
+#include <linux/perf_event.h>
+#include <linux/slab.h>
+#include <linux/types.h>
+#include <linux/workqueue.h>
+
+#include "perf_source.h"
+
+static unsigned long dps_sample_addr(const struct perf_sample_data *data)
+{
+	if (!(data->sample_flags & PERF_SAMPLE_PHYS_ADDR) ||
+	    data->phys_addr > ULONG_MAX - PAGE_SIZE)
+		return 0;
+	return data->phys_addr;
+}
+
+static bool dps_sample_is_write(const struct perf_sample_data *data)
+{
+	return (data->sample_flags & PERF_SAMPLE_DATA_SRC) &&
+	       (data->data_src.mem_op & PERF_MEM_OP_STORE);
+}
+
+static void dps_perf_overflow(struct perf_event *event,
+			      struct perf_sample_data *data,
+			      struct pt_regs *regs)
+{
+	struct damon_perf_producer *p = event->overflow_handler_context;
+	struct dps_ring *r;
+	unsigned long phys;
+	unsigned int head, next, tail, used;
+
+	if (!p || !p->rings)
+		return;
+
+	/*
+	 * Populate derived sample fields such as PERF_SAMPLE_PHYS_ADDR (for
+	 * PMUs like Intel PEBS that provide linear addresses) and default
+	 * PERF_SAMPLE_DATA_SRC while preserving PMU-supplied values.
+	 */
+	perf_prepare_sample(data, event, regs);
+
+	phys = dps_sample_addr(data);
+	if (!phys) {
+		atomic_long_inc(&p->no_addr);
+		return;
+	}
+
+	r = p->rings[smp_processor_id()];
+	if (!r) {
+		atomic_long_inc(&p->no_ring);
+		return;
+	}
+	head = r->head;
+	next = (head + 1) % DPS_RING_SIZE;
+	/* Pairs with smp_store_release(&r->tail) in dps_drain_one_cpu(). */
+	tail = smp_load_acquire(&r->tail);
+	if (next == tail) {
+		WRITE_ONCE(r->dropped, r->dropped + 1);
+		return;
+	}
+	r->entries[head].is_write = dps_sample_is_write(data);
+	r->entries[head].phys_addr = phys;
+	r->entries[head].cpu = smp_processor_id();
+	/* Pairs with smp_load_acquire(&r->head) in dps_drain_one_cpu(). */
+	smp_store_release(&r->head, next);
+
+	used = (next - tail) % DPS_RING_SIZE;
+	if (used > r->hwm)
+		WRITE_ONCE(r->hwm, used);
+}
+
+static unsigned long dps_drain_one_cpu(struct damon_perf_producer *p, int cpu)
+{
+	struct dps_ring *r = p->rings[cpu];
+	unsigned int head, tail;
+	unsigned long drained = 0;
+
+	if (!r)
+		return 0;
+
+	/* Pairs with smp_store_release(&r->head) in dps_perf_overflow(). */
+	head = smp_load_acquire(&r->head);
+	tail = r->tail;
+
+	while (tail != head) {
+		unsigned long start = r->entries[tail].phys_addr & PAGE_MASK;
+		struct damon_report report = {
+			.type = DAMON_REPORT_TYPE_HW_SAMPLE,
+			.size = 0,
+			.producer_id = p->producer_id,
+			.addr_range = {
+				.start = start,
+				.end = start + PAGE_SIZE,
+			},
+			.cpu = r->entries[tail].cpu,
+			.is_write = r->entries[tail].is_write,
+		};
+		int rc = damon_submit_report(&report);
+
+		if (rc == 0)
+			atomic_long_inc(&p->submit_ok);
+		else if (rc == -EBUSY)
+			atomic_long_inc(&p->submit_busy);
+		else
+			atomic_long_inc(&p->submit_inval);
+
+		tail = (tail + 1) % DPS_RING_SIZE;
+		drained++;
+	}
+	/* Pairs with smp_load_acquire(&r->tail) in dps_perf_overflow(). */
+	smp_store_release(&r->tail, tail);
+	return drained;
+}
+
+static void dps_drain_work_fn(struct work_struct *work)
+{
+	struct damon_perf_producer *p =
+		container_of(to_delayed_work(work),
+			     struct damon_perf_producer, drain_work);
+	int cpu;
+
+	for_each_possible_cpu(cpu)
+		dps_drain_one_cpu(p, cpu);
+
+	if (READ_ONCE(p->armed))
+		schedule_delayed_work(&p->drain_work,
+				      msecs_to_jiffies(DPS_DRAIN_INTERVAL_MS));
+}
+
+static void dps_free_rings(struct damon_perf_producer *p)
+{
+	int cpu;
+
+	if (!p->rings)
+		return;
+	for_each_possible_cpu(cpu)
+		kfree(p->rings[cpu]);
+	kfree(p->rings);
+	p->rings = NULL;
+}
+
+static int dps_alloc_rings(struct damon_perf_producer *p)
+{
+	int cpu;
+
+	p->rings = kcalloc(nr_cpu_ids, sizeof(*p->rings), GFP_KERNEL);
+	if (!p->rings)
+		return -ENOMEM;
+
+	/*
+	 * For single_instance PMUs, allocate rings for all possible CPUs so
+	 * PMU context migration across CPUs never hits a NULL ring while
+	 * keeping each ring lock-free single-producer (the single event fires
+	 * on one CPU at a time).  For per-CPU mode, counters and rings cover
+	 * CPUs online at arm time; newly onlined CPUs require disarm/re-arm,
+	 * and any overflow on an unmapped CPU increments no_ring.
+	 */
+	for_each_possible_cpu(cpu) {
+		if (!p->single_instance && !p->events[cpu])
+			continue;
+		p->rings[cpu] = kzalloc_node(sizeof(*p->rings[cpu]),
+					     GFP_KERNEL, cpu_to_node(cpu));
+		if (!p->rings[cpu]) {
+			dps_free_rings(p);
+			return -ENOMEM;
+		}
+	}
+	return 0;
+}
+
+static void dps_release_events(struct damon_perf_producer *p)
+{
+	int cpu;
+
+	if (!p->events)
+		return;
+	for_each_possible_cpu(cpu) {
+		struct perf_event *e = p->events[cpu];
+
+		if (!e)
+			continue;
+		perf_event_disable(e);
+		perf_event_release_kernel(e);
+		p->events[cpu] = NULL;
+	}
+	kfree(p->events);
+	p->events = NULL;
+}
+
+static int dps_validate_cfg(const struct damon_perf_producer_cfg *cfg)
+{
+	if (cfg->sample_phys_addr != 1 || cfg->freq > 1 ||
+	    cfg->precise_ip > 3 || cfg->exclude_kernel > 1 ||
+	    cfg->exclude_hv > 1 || cfg->single_instance > 1)
+		return -EINVAL;
+	if (cfg->freq) {
+		if (!cfg->sample_freq ||
+		    cfg->sample_freq > sysctl_perf_event_sample_rate)
+			return -EINVAL;
+	} else {
+		if (cfg->sample_period < DPS_MIN_SAMPLE_PERIOD ||
+		    (cfg->sample_period & (1ULL << 63)))
+			return -EINVAL;
+	}
+	return 0;
+}
+
+static void dps_init_attr(struct perf_event_attr *attr,
+			  const struct damon_perf_producer_cfg *cfg)
+{
+	memset(attr, 0, sizeof(*attr));
+	attr->size = sizeof(*attr);
+	attr->type = cfg->type;
+	attr->config = cfg->config;
+	attr->config1 = cfg->config1;
+	attr->config2 = cfg->config2;
+	if (cfg->freq) {
+		attr->freq = 1;
+		attr->sample_freq = cfg->sample_freq;
+	} else {
+		attr->sample_period = cfg->sample_period;
+	}
+	attr->sample_type = PERF_SAMPLE_PHYS_ADDR | PERF_SAMPLE_DATA_SRC;
+	attr->precise_ip = cfg->precise_ip;
+	/*
+	 * Ensure wakeup_events >= 1 with watermark = 0 so Intel PEBS does not
+	 * enable PERF_X86_EVENT_LARGE_PEBS and bypass dps_perf_overflow() via
+	 * direct perf_event_output().
+	 */
+	attr->watermark = 0;
+	attr->wakeup_events = cfg->wakeup_events ? : 1;
+	attr->exclude_kernel = cfg->exclude_kernel;
+	attr->exclude_hv = cfg->exclude_hv;
+	attr->disabled = 1;
+}
+
+int damon_perf_producer_arm(struct damon_perf_producer **prod,
+			    const struct damon_perf_producer_cfg *cfg,
+			    u64 producer_id)
+{
+	struct perf_event_attr attr;
+	struct damon_perf_producer *p;
+	int cpu, armed = 0, err = 0;
+
+	if (*prod)
+		return -EBUSY;
+
+	err = dps_validate_cfg(cfg);
+	if (err)
+		return err;
+
+	p = kzalloc_obj(*p, GFP_KERNEL);
+	if (!p)
+		return -ENOMEM;
+
+	p->producer_id = producer_id;
+	p->single_instance = !!cfg->single_instance;
+	INIT_DELAYED_WORK(&p->drain_work, dps_drain_work_fn);
+
+	p->events = kcalloc(nr_cpu_ids, sizeof(*p->events), GFP_KERNEL);
+	if (!p->events) {
+		err = -ENOMEM;
+		goto err_free_p;
+	}
+
+	dps_init_attr(&attr, cfg);
+
+	cpus_read_lock();
+	if (p->single_instance) {
+		struct perf_event *e;
+
+		cpu = cpumask_first(cpu_online_mask);
+		if (cpu >= nr_cpu_ids) {
+			err = -ENODEV;
+		} else {
+			e = perf_event_create_kernel_counter(&attr, cpu, NULL,
+							     dps_perf_overflow,
+							     p);
+			if (IS_ERR(e)) {
+				err = PTR_ERR(e);
+			} else if (e->pmu->capabilities &
+				   PERF_PMU_CAP_NO_INTERRUPT) {
+				perf_event_release_kernel(e);
+				err = -EOPNOTSUPP;
+			} else {
+				p->single_cpu = (e->cpu >= 0 &&
+						 e->cpu < nr_cpu_ids) ?
+						e->cpu : cpu;
+				p->events[p->single_cpu] = e;
+				armed = 1;
+			}
+		}
+	} else {
+		for_each_online_cpu(cpu) {
+			struct perf_event *e;
+
+			e = perf_event_create_kernel_counter(&attr, cpu, NULL,
+							     dps_perf_overflow,
+							     p);
+			if (IS_ERR(e)) {
+				err = PTR_ERR(e);
+				break;
+			}
+			if (e->pmu->capabilities & PERF_PMU_CAP_NO_INTERRUPT) {
+				perf_event_release_kernel(e);
+				err = -EOPNOTSUPP;
+				break;
+			}
+			p->events[cpu] = e;
+			armed++;
+		}
+	}
+	if (!err && armed)
+		err = dps_alloc_rings(p);
+	if (!err && armed) {
+		WRITE_ONCE(p->armed, true);
+		for_each_possible_cpu(cpu) {
+			if (p->events[cpu])
+				perf_event_enable(p->events[cpu]);
+		}
+	}
+	cpus_read_unlock();
+
+	if (err || !armed) {
+		dps_release_events(p);
+		dps_free_rings(p);
+		err = err ? err : -ENODEV;
+		goto err_free_p;
+	}
+
+	schedule_delayed_work(&p->drain_work,
+			      msecs_to_jiffies(DPS_DRAIN_INTERVAL_MS));
+
+	*prod = p;
+	pr_debug("producer %llu armed on %d CPUs (type=%u config=0x%llx)\n",
+		 producer_id, armed, cfg->type, cfg->config);
+	return 0;
+
+err_free_p:
+	kfree(p);
+	return err;
+}
+
+void damon_perf_producer_disarm(struct damon_perf_producer **prod)
+{
+	struct damon_perf_producer *p = *prod;
+	int cpu;
+
+	if (!p)
+		return;
+	*prod = NULL;
+	WRITE_ONCE(p->armed, false);
+	dps_release_events(p);
+	cancel_delayed_work_sync(&p->drain_work);
+	if (p->rings) {
+		for_each_possible_cpu(cpu)
+			dps_drain_one_cpu(p, cpu);
+		dps_free_rings(p);
+	}
+	kfree(p);
+}
+
+void damon_perf_producer_get_stats(struct damon_perf_producer *prod,
+				   struct damon_perf_producer_stats *stats)
+{
+	int cpu;
+
+	memset(stats, 0, sizeof(*stats));
+	if (!prod)
+		return;
+	stats->submit_ok = atomic_long_read(&prod->submit_ok);
+	stats->submit_busy = atomic_long_read(&prod->submit_busy);
+	stats->submit_inval = atomic_long_read(&prod->submit_inval);
+	stats->no_addr = atomic_long_read(&prod->no_addr);
+	stats->no_ring = atomic_long_read(&prod->no_ring);
+	if (prod->events) {
+		for_each_possible_cpu(cpu) {
+			struct perf_event *e = prod->events[cpu];
+
+			if (e && READ_ONCE(e->state) >=
+			    PERF_EVENT_STATE_INACTIVE)
+				stats->cpus_armed++;
+		}
+	}
+	if (!prod->rings)
+		return;
+	for_each_possible_cpu(cpu) {
+		struct dps_ring *r = prod->rings[cpu];
+		unsigned int hwm;
+
+		if (!r)
+			continue;
+		hwm = READ_ONCE(r->hwm);
+		stats->ring_dropped += READ_ONCE(r->dropped);
+		if (hwm > stats->ring_hwm_max)
+			stats->ring_hwm_max = hwm;
+	}
+}
diff --git a/mm/damon/perf_source.h b/mm/damon/perf_source.h
new file mode 100644
index 000000000000..31f50508b191
--- /dev/null
+++ b/mm/damon/perf_source.h
@@ -0,0 +1,50 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/* Internal definitions for the DAMON perf sample producer. */
+#ifndef _DAMON_PERF_SOURCE_H
+#define _DAMON_PERF_SOURCE_H
+
+#include <linux/atomic.h>
+#include <linux/cpumask.h>
+#include <linux/damon.h>
+#include <linux/perf_event.h>
+#include <linux/types.h>
+#include <linux/workqueue.h>
+
+#define DPS_RING_SIZE		4096
+#define DPS_DRAIN_INTERVAL_MS	20
+#define DPS_MIN_SAMPLE_PERIOD	1000ULL
+
+struct dps_ring_entry {
+	phys_addr_t phys_addr;
+	unsigned int cpu;
+	bool is_write;
+};
+
+/*
+ * Per-CPU SPSC ring: NMI overflow is the single producer and drain_work is
+ * the single consumer.  head advances on produce and tail on drain.
+ */
+struct dps_ring {
+	struct dps_ring_entry entries[DPS_RING_SIZE];
+	unsigned int head;
+	unsigned int tail;
+	unsigned int hwm;
+	unsigned long dropped;
+};
+
+struct damon_perf_producer {
+	u64 producer_id;
+	struct perf_event **events;
+	struct dps_ring **rings;
+	struct delayed_work drain_work;
+	bool armed;
+	bool single_instance;
+	int single_cpu;
+	atomic_long_t submit_ok;
+	atomic_long_t submit_busy;
+	atomic_long_t submit_inval;
+	atomic_long_t no_addr;
+	atomic_long_t no_ring;
+};
+
+#endif /* _DAMON_PERF_SOURCE_H */
-- 
2.54.0 (Apple Git-157)

