Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.162.73.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741483;
	b=LgWn83ZUBIv5K9p9EEybGPF4VCpPuqmlINcK1WEIzS9wSCd7ILBt9cFcpdU5pY0Rm5ws
	 PD66sXyD578rBkmupqP2w/dqVBwyTseI0EFzD4A33Mu/R1seR8sGJlTIKN4A7iAR5xQIP
	 ibofwNIwVnwYlPHWRHX1GDbLZYSpuRNHbMf1Hkf+OaliwSfkcROoLqOv8K9DYQpX4Pmrk
	 mFX4TpjvQkF/geoaw+75RN/vHT6e3Sb/JumaUEPbhQHP88hYf00qQRUXVNvOuESmf+awc
	 C4ezRoO7Wxc/MlUW8CEAoFj/wsptowuSwX47pBw6pAM4QiKn0YTxKRibqo1XG845Ytw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741483;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=vDQWVOt0Lf9QgPRPD19ZHBpHyKiaqS+6DEBxqGrtV5g=;
	b=vT339RLfLV2Pa9buDh0Pphtz7sliW2ZDkqbjfcGThVpOQuHTYfgT1e9zLtP3TO0NpzGD
	 MMNScPqSpcpZMGSssfZCa4dlxVbXonxrs6QpNhYiaJ8r6gMwSXr6D3Cp0JUmM1WYqXm+N
	 EsD7lHhHKJgMAEaGcjI8S1lJrZGmir54dxJ/RH8lqx+HCYXjA/I/1o2D8BBn0sNujb05u
	 /ukoeAIrW7q3NiaUD9HX3v/VG5sLIBnvXzctR9gFxwNbVmj/7YzQ1DJv6CQnlQsUB8o2A
	 PR3QgJuQ+o5O0nyGMyEWaR/kmE0Ijt2XZ2DHf3rFSCEcDAoeFdeeHqcS/mLsWGALnYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=PYwPWpEO;
	arc=none smtp.remote-ip=35.162.73.231
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127D4606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 127D4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=PYwPWpEO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1796741483; x=1828277483;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=vDQWVOt0Lf9QgPRPD19ZHBpHyKiaqS+6DEBxqGrtV5g=;
  b=PYwPWpEOQif4BGZkM8pxLoZNb/arRJfiPyoqAlY8ogf72Zmx7tzToaYw
   rpACOE8upm9GG/0UWscvbWPcVybcNHejwOyW9N+nl3C5i9us61G1RU7Sl
   EsZeuZvuIwfhhXfIM4Ca2oB6jq4DG+ti3FydrlKtsWBv1QCTuATIoFSrC
   AhYn1JxjRokxlyyUcAFav+yEA2rTZGbBsSBDz+qhu0OQ3QKCI2UcM4bcK
   iqPjZURi5kZpaa302YgjB2esOC1fHz8LCNW0zq/PO1WTgDvGXTVfkTD/n
   2kTUn308XpOdtDQGzZJ2+SE+zAemqRu74eUMr23udcVHUr4OKdSowy+9S
   w==;
X-CSE-ConnectionGUID: 4oGDoddnQZWKbHyUQoE2bA==
X-CSE-MsgGUID: fIH8JqZ3RcKXuXe0NG85Vg==
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="36147478"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 14:51:20 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:17574]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id 105158e3-ddf2-49c2-9c86-4bb696dcbbf3; Tue, 8 Dec 2026 14:51:19 +0000 (UTC)
X-Farcaster-Flow-ID: 105158e3-ddf2-49c2-9c86-4bb696dcbbf3
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 14:51:19 +0000
Received: from dev-dsk-epetron-1c-1d4d9719.eu-west-1.amazon.com
 (10.253.109.105) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Tue, 8 Dec 2026
 14:51:18 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Thomas Gleixner <tglx@kernel.org>
CC: <nh-open-source@amazon.com>, Evangelos Petrongonas <epetron@amazon.de>,
	Radu Rendec <radu@rendec.net>, <linux-kernel@vger.kernel.org>, Kris Pan
	<kris.pan@intel.com>
Subject: [PATCH] genirq/cpuhotplug: Look up each descriptor once in the hotplug walks
Date: Tue, 8 Dec 2026 14:51:05 +0000
Message-ID: <20261208145105.69017-1-epetron@amazon.de>
X-Mailer: git-send-email 2.47.3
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

When a CPU goes online or offline, irq_affinity_online_cpu() and
irq_migrate_all_off_this_cpu() walk all interrupt descriptors with
for_each_active_irq(). That iterator finds each descriptor in the maple
tree but returns only its number, so with SPARSE_IRQ the irq_to_desc()
in the loop body searches the tree a second time.

Add for_each_active_irq_desc(), which hands out the descriptor the
search found, and use it in both walks. Commit 171cc0d9eed1
("genirq/proc: Speed up /proc/interrupts iteration") made a similar
change for /proc/interrupts.

Both walks hold sparse_irq_lock, the offline one through
takedown_cpu(), so a descriptor stays valid after the RCU section of
the search and needs no reference count.

Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
On 193-CPU Neoverse V3 arm64 hosts, onlining 192 CPUs after boot,
irq_affinity_online_cpu() goes from 16.5 us to 9.0 us per CPU (median)
and from 3.3 ms to 1.8 ms per pass of 192 CPUs, based on the cpuhp
tracepoint times.

On tip irq/core  I ran it in QEMU on arm64 virt, 16 and
64 CPUs, offline/online rounds with virtio-blk managed vectors, and ran
the irq_test KUnit suite on x86_64, also with an RT kernel. The suite's
hotplug case offlines and onlines CPU 1 with a managed interrupt.

An LLM coding assistant helped with the analysis, the code and the
prose, and ran the tests described above under my direction. I reviewed
the result.

Kris Pan's RFC 05/10 (20261130033709.2704805-6-kris.pan@intel.com)
adds a walk of the same shape in kernel/irq/isolation.c, which could
use the new iterator.
---
 kernel/irq/cpuhotplug.c | 10 +++-------
 kernel/irq/internals.h  |  6 ++++++
 kernel/irq/irqdesc.c    | 15 +++++++++++++++
 3 files changed, 24 insertions(+), 7 deletions(-)

diff --git a/kernel/irq/cpuhotplug.c b/kernel/irq/cpuhotplug.c
index cd5689e383b0..6669e4547d8b 100644
--- a/kernel/irq/cpuhotplug.c
+++ b/kernel/irq/cpuhotplug.c
@@ -171,12 +171,10 @@ static bool migrate_one_irq(struct irq_desc *desc)
 void irq_migrate_all_off_this_cpu(void)
 {
 	struct irq_desc *desc;
-	unsigned int irq;
 
-	for_each_active_irq(irq) {
+	for_each_active_irq_desc(desc) {
 		bool affinity_broken;
 
-		desc = irq_to_desc(irq);
 		scoped_guard(raw_spinlock, &desc->lock) {
 			affinity_broken = migrate_one_irq(desc);
 			if (affinity_broken && desc->affinity_notify)
@@ -184,7 +182,7 @@ void irq_migrate_all_off_this_cpu(void)
 		}
 		if (affinity_broken) {
 			pr_debug_ratelimited("IRQ %u: no longer affine to CPU%u\n",
-					    irq, smp_processor_id());
+					    irq_desc_get_irq(desc), smp_processor_id());
 		}
 	}
 }
@@ -233,11 +231,9 @@ static void irq_restore_affinity_of_irq(struct irq_desc *desc, unsigned int cpu)
 int irq_affinity_online_cpu(unsigned int cpu)
 {
 	struct irq_desc *desc;
-	unsigned int irq;
 
 	irq_lock_sparse();
-	for_each_active_irq(irq) {
-		desc = irq_to_desc(irq);
+	for_each_active_irq_desc(desc) {
 		scoped_guard(raw_spinlock_irq, &desc->lock)
 			irq_restore_affinity_of_irq(desc, cpu);
 	}
diff --git a/kernel/irq/internals.h b/kernel/irq/internals.h
index 13c247da1894..b6e841b6eb26 100644
--- a/kernel/irq/internals.h
+++ b/kernel/irq/internals.h
@@ -158,6 +158,12 @@ static inline void irq_proc_update_valid(struct irq_desc *desc) { }
 #endif
 
 struct irq_desc *irq_find_desc_at_or_after(unsigned int offset);
+struct irq_desc *irq_get_next_desc(unsigned int offset);
+
+/* sparse_irq_lock must be held across the walk */
+#define for_each_active_irq_desc(desc)					\
+	for (desc = irq_get_next_desc(0); desc;				\
+	     desc = irq_get_next_desc(irq_desc_get_irq(desc) + 1))
 
 extern bool irq_can_set_affinity_usr(unsigned int irq);
 
diff --git a/kernel/irq/irqdesc.c b/kernel/irq/irqdesc.c
index 3f7bfe0adfd7..960dca673468 100644
--- a/kernel/irq/irqdesc.c
+++ b/kernel/irq/irqdesc.c
@@ -946,6 +946,21 @@ unsigned int irq_get_next_irq(unsigned int offset)
 	return desc ? irq_desc_get_irq(desc) : total_nr_irqs;
 }
 
+/**
+ * irq_get_next_desc - get the next allocated interrupt descriptor
+ * @offset:	where to start the search
+ *
+ * The caller has to keep the returned descriptor alive, usually by holding
+ * sparse_irq_lock. RCU only covers the search itself.
+ *
+ * Return: the descriptor at or after @offset, or NULL if there is none.
+ */
+struct irq_desc *irq_get_next_desc(unsigned int offset)
+{
+	guard(rcu)();
+	return irq_find_desc_at_or_after(offset);
+}
+
 struct irq_desc *__irq_get_desc_lock(unsigned int irq, unsigned long *flags, bool bus,
 				     unsigned int check)
 {
-- 
2.53.0

