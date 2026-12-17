Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546698;
	b=PI85BzaW9I3zqtX11VvBMfQxzO7uE5cYwdMzY50qMryEcEweM+/uwsUPk8Fc8S0tlSZS
	 /loNdivNi1e1/WhjtuOaJy0IwEpXYDI5yC8typu5HIP7X1e6n/MIa4N+NsRM8PDkaB13u
	 GUFJ4RHSFI57vda/w/h0MTth0DHFWO0R8abHv/6pjceH59oeBBc+43SfRQC+Lbp5Uf+X2
	 orX1pN+vLxBHtPYQ1C+myW2zcScLE8Bx83c22cQjrc4tgR0D9IAOEltswH2S8Wepz+sl8
	 4lHtXEd987O+4tAwrEhbR2CXfW+IHUt8LCe5lloLe7NFpB4DmApU6pk2Oa5lI2sUXcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zbTk6zG0owFV/ky/HuVKI3vkZIjXPFmj6ftI5f13Qno=;
	b=oJWU065w1rvzftGpk4Tsjf3tLqK3xmxREM35SBvblUEYv6XwFICo6NQII1WQ0UKFO/sm
	 Pf75i7GYb/qawjC3jjL+CPMQxW7rLTwsX/o/yLvtxzemCCMUID8yWEuz0HWWZSh7w6JRZ
	 2Ijmxpq3VPKARTyFDpMhzUmjjI/ocw9lFu97z1au4uSDVACHbsqJVMH8jHP44GQvG35nu
	 u9NVktFATSVkzk7pq7UJ31VguZKgc1WUwaL50DTV/7cgj6j/nsjhA2rUSEAeQ+qQt5Fkc
	 RnKQLg5NriXGt6k/CYruIfxiuQVJAWKq9a+N5qWoOB8ZwG4RLBk04jqtMUwmYgSeCqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=aP+F+SOR;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB51606A697
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB51606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=aP+F+SOR
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-91c847584b8so575156d6.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546697; x=1798151497; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zbTk6zG0owFV/ky/HuVKI3vkZIjXPFmj6ftI5f13Qno=;
        b=aP+F+SORa+kL9f5Il3fnPu7S8kfM5pjdLBhqSHcXTSh2lSKNPbcre/xIZ6Nvi/vfCP
         thDWlvdZBvzxnoFGKCykiZkpEFec+zJUAzXHjVt4P43V5ZVD/dWRcFHAFPLihAv+Qc61
         Eb3aYdZGXt1zwNZSlq+Yk1Pqj7M9PpY5MYXR2Yt+AuTOTg8ryAMg0k2JWU8mn6lmpjs5
         3RRcYyEEiKVOOqzIwighh7NTuX4GX5ZPbk6N6HsAym873DIKtUMKdO+9i5JbC8DNMwVB
         N7Sg7cIF5I0t4LjoTCwFS7UXZ7ypB9PBbkM0EWD45lHVtt7r+yiZ6NLI9YIoLsksJiSG
         HM7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546697; x=1798151497;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zbTk6zG0owFV/ky/HuVKI3vkZIjXPFmj6ftI5f13Qno=;
        b=M7LotTBq24Q4IBcYGhFJ7zM7y0698nCnIR6PuZwEpE1w0mVzq+/EDupJcKG30Wvzk3
         ol3f7+rOwVUqmIAtAMVePSbykX5l8RoQLRAaGblL1BtOlSSEekeGt15k1QYg/6Xifi+h
         NKIxgwPlfmQOlrVKMb1nqF/HSJKmF3f0R6qYxf9o/CksTUNfKM4GbAFuRDgHZLmLPmEg
         S7pV5b2Gr52rcrhTEan5rRoT9470QPYpDguGVVPDQH/dqfZoJRMWZH2BIn4odZppEmAn
         BwScLXnCQLhvyh4XltwxbtnIKxBlmUrX1Lz1f6/Kde91+iZSMPEbQqnJciLrbanWT+Ll
         nyNw==
X-Forwarded-Encrypted: i=1; AL+hErGN/9u8uyxHhxiQcM8otCdytxQ+GH+DU6QMM11unsDWvpdPe1deJlNTBW/Vxm9RR/Hii7SOpDXJemCsfUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmDb5W9qMJXd9pewhYHCyHSYoqUSKxqM2ZS3F54Ryjy07pqoF0
	6K8wBTyq4wbpThQhotJUPoCGN7k+vBRhBwMNj01gwav3YQXjd0XPrPF25Ztn23X4AyQ=
X-Gm-Gg: AZFdTZdy+NJXx1NRQcpgb1ZX7QeXvchrxM0o/G0WXzMvCcgzXjFgVPU/ah8Chi4yyoh
	To8xkq2VSkX40ooBbWNswWzJRIYHqv2vIzcQZLrIHOo+8cQMQsR8Vttf3V+EwwwTu3F+MHufxuK
	qo095ZH2m+ABGgwM7bXSkCV1k79FoQfBHEdQJF+6+vRpMlIgHY96fcMQZNHIHH9ufP4/dw5QsEL
	/yKf6jUs2fk5x8QoYZF2aItdPK8ACrqLJKA44lKM8N0qmKMwHpJ6Z6cHwC10ms2uoF+30kRxCS5
	mpwiOmmOLxayet8/VHDozLkvyqlh3jZas892357bV6QxsCiFUQYs/qPbQtL2JXlXSooJhN8Xkvl
	DFtJZG7aDP47gKi0Sl2rQLRyRgT91CsErKhYissBfl2+9CJa7e9UumDupqy+kX8Vhoae5odKV+m
	7AXTJn2UInWI2IShV57YySZHmY2EqFgg6bKk4s7+a30/LCTjgjeAr6E9TiFfEVoO+QawSeBMxT6
	ti4VQd87DdoKfmvvDfWbRUH/DZABBJM9+Kqty0ccQhpqWt2OYHlhYoAu3kjksd6ONb7oZsv3jZD
	3RgZnSJmXR/Dst005aQU7RkhlSCPoAkfnGNbXusar9FPRcgsK4g6k8QLvDqQWcnB1YPeQddfatl
	OPl2Fiq/FbTr/C9YsrULJXisQ0tBJwrJ83yEY4ZABJ+irs48Uhw==
X-Received: by 2002:ad4:4ea9:0:b0:923:b3b7:4b76 with SMTP id 6a1803df08f44-924471cc96emr100075216d6.7.1797546696994;
        Thu, 17 Dec 2026 14:31:36 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:36 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:18 -0500
Subject: [PATCH v7 3/9] sched/numa: scan read-only file mappings in tiering
 mode
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-3-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>
Cc: Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

Commit 4591ce4f2d22 ("sched/numa: Do not trap hinting faults for
shared libraries") excludes file-backed read-only VMAs from NUMA
hint faulting to prevent east-west placement bouncing.

This filter hides hot file folios on slow memory from promotion.

Scan those VMAs when tiering is enabled, but make their scans promotion
only to retain the existing restriction. Keep the historical VMA
predicate unchanged for backport-ability.

Decide the walk type for each VMA from the balancing-mode snapshot
taken in task_numa_work(). A VMA gets a placement scan only when normal
balancing is enabled and it is not a read-only file mapping. Otherwise
the walk is promotion-only, and without tiering the VMA is skipped as
before.

With neither mode bit set, which happens when balancing is disabled
after task_numa_work() was queued, every VMA would take that skip and
report a misleading NUMAB_SKIP_SHARED_RO trace event. Return before
walking the VMAs instead.

On a host with 768 GB of DRAM and 256 GB of CXL memory running two
database services using ~430GB each, 169 MB of their shared 185 MB
main binary accumulated on CXL and was permanently stuck there.

With the change, the binary tier residency tracks its runtime hotness.

Fixes: c574bbe91703 ("NUMA balancing: optimize page placement for memory tiering system")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 47 +++++++++++++++++++++++++++++++++++------------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index e859b4e5a78b..b031361527c1 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4280,22 +4280,21 @@ static bool vma_is_accessed(struct mm_struct *mm, struct vm_area_struct *vma)
 static void task_numa_work(struct callback_head *work)
 {
 	const unsigned int numab_mode = READ_ONCE(sysctl_numa_balancing_mode);
+	const bool tiering = numab_mode & NUMA_BALANCING_MEMORY_TIERING;
 	const bool balancing = numab_mode & NUMA_BALANCING_NORMAL;
 	unsigned long migrate, next_scan, now = jiffies;
 	struct task_struct *p = current;
 	struct mm_struct *mm = p->mm;
 	u64 runtime = p->se.sum_exec_runtime;
 	struct vm_area_struct *vma;
-	unsigned long cp_flags = MM_CP_PROT_NUMA;
+	unsigned long cp_flags;
 	unsigned long start, end;
 	unsigned long nr_pte_updates = 0;
 	long pages, virtpages;
 	struct vma_iterator vmi;
 	bool vma_pids_skipped;
 	bool vma_pids_forced = false;
-
-	if (!balancing)
-		cp_flags |= MM_CP_PROT_NUMA_PROMO_ONLY;
+	bool placement_scan;
 
 	WARN_ON_ONCE(p != container_of(work, struct task_struct, numa_work));
 
@@ -4311,6 +4310,10 @@ static void task_numa_work(struct callback_head *work)
 	if (p->flags & PF_EXITING)
 		return;
 
+	/* NUMA balancing was disabled after this work was queued. */
+	if (!balancing && !tiering)
+		return;
+
 	/*
 	 * Memory is pinned to only one NUMA node via cpuset.mems, naturally
 	 * no page can be migrated.
@@ -4383,13 +4386,22 @@ static void task_numa_work(struct callback_head *work)
 		}
 
 		/*
-		 * Shared library pages mapped by multiple processes are not
-		 * migrated as it is expected they are cache replicated. Avoid
-		 * hinting faults in read-only file-backed mappings or the vDSO
-		 * as migrating the pages will be of marginal benefit.
+		 * Shared library pages mapped by multiple processes are limited
+		 * to south->north migrations as it is expected they are cache
+		 * replicated. The benefit of east-west migration in this case
+		 * is at best marginal and may be harmful due to TLB/cache
+		 * invalidation.
+		 *
+		 * Allow promotion as a cold page incurring many cache-misses
+		 * under cache pressure can drive considerable bandwidth.
 		 */
-		if (!vma->vm_mm ||
-		    (vma->vm_file && (vma->vm_flags & (VM_READ|VM_WRITE)) == (VM_READ))) {
+		placement_scan = balancing;
+		if (placement_scan && vma->vm_file) {
+			if ((vma->vm_flags & (VM_READ | VM_WRITE)) == VM_READ)
+				placement_scan = false;
+		}
+
+		if (!vma->vm_mm || (!placement_scan && !tiering)) {
 			trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_SHARED_RO);
 			continue;
 		}
@@ -4452,9 +4464,16 @@ static void task_numa_work(struct callback_head *work)
 			vma->numab_state->pids_active[1] = 0;
 		}
 
-		/* Do not rescan VMAs twice within the same sequence. */
+		/*
+		 * Do not rescan VMAs twice within the same sequence. With
+		 * tiering, once a VMA was skipped, stop moving the offset the
+		 * forced pass restarts from: read-only file VMAs complete
+		 * promotion-only scans there and would carry it past the
+		 * skipped VMA.
+		 */
 		if (vma->numab_state->prev_scan_seq == mm->numa_scan_seq) {
-			mm->numa_scan_offset = vma->vm_end;
+			if (!tiering || !vma_pids_skipped)
+				mm->numa_scan_offset = vma->vm_end;
 			trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_SEQ_COMPLETED);
 			continue;
 		}
@@ -4469,6 +4488,10 @@ static void task_numa_work(struct callback_head *work)
 			continue;
 		}
 
+		cp_flags = MM_CP_PROT_NUMA;
+		if (!placement_scan)
+			cp_flags |= MM_CP_PROT_NUMA_PROMO_ONLY;
+
 		do {
 			start = max(start, vma->vm_start);
 			end = ALIGN(start + (pages << PAGE_SHIFT), HPAGE_SIZE);

-- 
2.56.1

