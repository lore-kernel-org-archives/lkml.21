Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869699;
	b=PWWXYsdpXeC+5sn3GuATM6wxh+DL/E/INT+LlhTtsMTpzr8g0apQ4eFVQWg5heb3iE4i
	 JTwgLyuOTI2Zl6f8ZcoM5MpGnw8gWTapcaoo4xNgesAXi6GvpvZ2hFzM5oUAW7z2zZibk
	 eC81rgZ9fsep+uHrLdYFhPhZ8pLGc7oe2zIySf7gPm/8DOY6m8gzy0P7iwfqogBdD2vzH
	 zkk8qOyL8olTal+fs/smi0A6B3tj09cC+2MtmDsuXR1A1s5ZN639GMdvWaEc4lI1yts3+
	 VFko/uDGTF9Ihg3mVdx7/HeG3qruTikC6KmsU4BN6lgNyq/SRzG8ym1UOhwYJpUPDbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A8cXUPbUklAOb5piWolhBBSZCzsieZOw3THmISCtsnI=;
	b=ltzQweYcAtVutS3McRxblLKQaOU4WlPc/+VenQMoK5UdEXeUD4fXUl1ffsEHCGdJgFJr
	 L7OGTR9mt3oK8p7Ma/Jaw/JwRz8npv7u6zZBfQoD8dDzJyuff2IIO+9VQFkFJ8ULXJymg
	 px15bht36L0V2OEpC2X/3g9VqUM5NIPXz0MMx1SESqLawvLyfBfnZGYBenixquHh0l7ej
	 //bnfQ09dMhqym92xYUoLsKbXDjCAC7iWgQwIstYhde9ZAE2KAi5hAfINU7JsLbu09MrA
	 Ow2Q3mMt7qNQc/U5TXCydCqQ0I6DICLTOUVVtS63XqjLMjz3jnZxTHvULrakCtGtQDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=vCvuJc4b;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BD7606A699
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BD7606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=vCvuJc4b
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so16562746d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:28:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869698; x=1797474498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A8cXUPbUklAOb5piWolhBBSZCzsieZOw3THmISCtsnI=;
        b=vCvuJc4b+J+3Vzmtn446/Y7UZG84JnsSEjj9cT2vREF8GxeGczqjb+sx3CQyD+iP1V
         WxdamRxiSuFkoM0LK/hbnQ/rkue7phQ3ZDGMr2hGWg6mU3hTYTpxxQCJN+46UA/EaTqJ
         hAVJMYulqn5f6Zqd66DCSKHp3YPkFhVcbs5x23m5yk3GSUr83ysNW3mr2dhcRfTsFBr9
         YZiVaHTJUZPHYjKT2sQen3gKL5LcdNHV0Zs2mVhIhUj8AMhChRvNGjaDi+GW/9VU4MpP
         cWdqjWps5WJtlop0A/A9XKu01mI+8p2blg60FKYeo0Z/ER3GFomBXJBxu3nyX1Joscv6
         AtYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869698; x=1797474498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A8cXUPbUklAOb5piWolhBBSZCzsieZOw3THmISCtsnI=;
        b=f1wmsSbn5RrAL6wfeUZEvaQc0YZ4jFEiqyEnnqoCPhx1ThbdjRCbcVCkKutxgf5X62
         huBYWvQ+LEuIQEVJ0A7307cc3P4SnxvskjFJfHR2lOuAV8jeHg3d17FVofwCOZ8yVytY
         dVdt6SPzGnRX/uZFrcBe1fDUujkZvxhcrASDERdadL+JomO22m1Z2RORueMGYN7qm2oi
         ScLb7TD0zgSbJRwc76erliHfoH3DCCB0GjgIftIHvkEZTIqQh41eF5gG2Pg0RgR6opDa
         Wi2sI1gseHoj4f1aG4RMqrrEk01PaZbfP5cxzFYl4CLKI9iNXA+nGW9oFZPLZfuGAUnq
         qpFQ==
X-Gm-Message-State: AB4q+uFNVbmsqAjyzlJDKWpiQtQvHZgFSbW3D0ZFmLMxHKQfkkrzijiq
	Kk9pfuHNrZiIvVyKXsqhO0VwxApsjl0NtdaEDoeUpvExTxUqk0YV5r7zFoh7cI2qzSk=
X-Gm-Gg: AZFdTZebFF5gZ76g4dhA5KnzpJjiaP/ZHaNrLB0gbwZTck9epgnMBdLPqUmFV09/PjW
	uETbF0/qkn+tUDt3uPF/x/nnmAx/efK56zyKrpKmi9Af426sOCAlAnRkXIy80sXvrnX8fttK+FS
	WQIkVFgBHBK6TjFxRwRnd1QRjySxp1emtz8h8aeoSmXPqvIjc49rLj8cHzavKKyfW+MX4dWilfv
	0xA1rbQh+Ta3b+iVPyeihOnCzdELhMGIdn6q6FnoU3mnTd/0ImqYqoKLQBe5cVHudgmeBtra9Nf
	8wP7BmOoE3Znfbv08kSyOis0RfRgCLnsi74IJslu//+Oauho9Q8i8fV1tZQA1reYdIB4+HkOhIs
	QCl+uQqMBkEN2T5pSDXjSaSz7NWZbViDdW2nBYWatsGyDLQ2rQVR/koc545u/uNVLYM/RrabfI5
	ubjjAoXAnOGc55223NBljIg8liytJLr5v5YQImpwmEv9DBl1AofgAPGS7iHKQIjCUXo7G6EvwAO
	B7yI5ULHeq8yKEnJYUf9abmqa+4Mm3cF3M7y997GTMLFRBpIW/X3Y+M5tTdhsIf1PU6Jt1/cWsb
	m7VHHUznPo1eaEBc9MOB+6Uu2vPhWCoeBKrGB8YHHQiq6ERV0kDfQEoaRvO1ioHWfMA6Yl3WPsk
	+cFwgkdnX3ugGBYqJMZygYswJy5/w
X-Received: by 2002:a05:6214:4115:b0:921:d850:34cf with SMTP id 6a1803df08f44-923c36c849bmr72167506d6.44.1796869697497;
        Wed, 09 Dec 2026 18:28:17 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:17 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	ljs@kernel.org,
	surenb@google.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	shy828301@gmail.com,
	hannes@cmpxchg.org,
	yu.c.chen@intel.com,
	yujie.liu@intel.com,
	raghavendra.kt@amd.com,
	stable@vger.kernel.org
Subject: [PATCH v6 3/8] sched/numa: scan read-only file mappings in tiering mode
Date: Wed,  9 Dec 2026 21:28:00 -0500
Message-ID: <20261210022805.3519876-4-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210022805.3519876-1-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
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

On a host with 768 GB of DRAM and 256 GB of CXL memory running two
database services using ~430GB each, 169 MB of their shared 185 MB
main binary accumulated on CXL and was permanently stuck there.

With the change, the binary tier residency tracks its runtime hotness.

Fixes: c574bbe91703 ("NUMA balancing: optimize page placement for memory tiering system")
Cc: stable@vger.kernel.org
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 32 ++++++++++++++++++++++----------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index e859b4e5a78b..18b77a31c1be 100644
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
 
@@ -4383,13 +4382,22 @@ static void task_numa_work(struct callback_head *work)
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
@@ -4469,6 +4477,10 @@ static void task_numa_work(struct callback_head *work)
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

