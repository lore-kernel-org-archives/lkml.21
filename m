Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869708;
	b=R/v93WkQ1pW3C7aC1jH7St3qssezETOu0NmGGv0a2a8j4otph4tvIItFrHZBUaveOSTb
	 IKabv0uu4W6lyvUrJS5+bvBrmwBXycjsXP2vZwCacbswChyqsQfvQ/Vl3ReSMccYF/SGR
	 szcQZB49Sn1x/Le0rHVdEjmEfDFwZMgOiBVmswDZgIrUPmfLG2SecxJoS8lcLyPFoVeru
	 pNl5yvvsRfGZdHvIZOgN5S6w2lGtd/uH28zC9Rkor7MJp92BclGrhevBMmAW++/wRK7TO
	 S9N3J4jDz+0FbYYtvKLQNXt8Ipv1RSLomG8SyjPpYwrbjc2l/XJ7eGnR2OhpRkwqBuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aTAGkLXEPLmvvnBjt/2VqN9sOF3nia+4e3FiKNyE/sw=;
	b=uIRu86+zRN+ql620wUtg4kx7swyYygEgiYg0ao0imaUGFV3pmHjX2qEgEgWugG2Tgqgg
	 Gsb0Zz5IstLvXS+bgz50tT1tiSWdktOMqDJwu3xcRltW71FqipcTMvBG8RY4XxWPbGi9h
	 IM41qSNqBK8bWElMpy7bMxGlqzVgEElsYqjU5BzPI4FybVvQXcZC6kIe1cY5N05sb95MB
	 A5d4wCqbS/YWZvJeHoXvqyKUHDohs7EgMAuw7/LV7dRn6ffAfvhcImlvEjszGGR8kOCrD
	 VBZgb0AD8PcbP0lgv0K2mVA9dAMAy/UHVw8+WOlXjhJACZy01LVXKe/wFJ2ykONj5bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AdoJslpk;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA3C9606A685
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA3C9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AdoJslpk
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-53664b4860bso1650731cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869707; x=1797474507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTAGkLXEPLmvvnBjt/2VqN9sOF3nia+4e3FiKNyE/sw=;
        b=AdoJslpkp59pdkHesZYFkD60xdOuAMlvGdpqwK1njjpqzHMOD0+nF5ZI0RIDnnk8i9
         W7wBhHmzhRt0/+RzWi6FIUknzU6raCUnXwOVoDOCF+vhqzPNIktmpTmRvczCFoWHxIYi
         nPovRLih1VG0kmLRmlPmMnxx4Eofxq0Q7RQrJuTqhmXrY0Tyzhe/a2oOTVdYLHjoicIS
         T/QehEqCXwnGW1E9PJyxuT3V/A+s6ZsrCJTHmPRsq7tYaIgj2eMq8jpiRKb9qKY28OdC
         6dP170RppvIVyX7drMg9UzQHUDT7lOt4WNYg/Cj3dn11t4ZnASpLuGmzKrwutZntW6pg
         qmRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869707; x=1797474507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aTAGkLXEPLmvvnBjt/2VqN9sOF3nia+4e3FiKNyE/sw=;
        b=Q+cKmKBt9feW0+RepPJZwmphdTKX/gV96l5UMIanyc735TCMR9qRs+AgCI5Pq/NgfY
         8YksTuMTHS+l5G/rSFBabLSb4dUYZM5Euhz7Cqr3eQf7CFe6EkE5jTs3T5gLu8JElpFq
         z3/Rkwz77j8eCcYpj/wwC33VY2XcN4JX8NS7gFaMljK4Jnd2KOG7RAvj/PYRME+wFtpM
         ryp7RSNVNYjvSWEvHlP3KU4qYpmcgE1toRvO/iK+mbQB6scIKibBL43vWplovzTfYQqg
         QOc/XcQeUAo0clm85Gk06Yf9rosDGSbG9A4v+EOrvmsIyiO5hGaqcVkuOJS1G00buPO2
         Z6WQ==
X-Gm-Message-State: APuU4Z8ZrGzejtw8lr9aBvvze0AQUbkntcGgx3YC38qg3hm5BlywaxZH
	Ur7YaMOQRq5p6a4xgriw6F1R6reLmWovby6nUNmIkowiR72A6ZMl4mXu8HWv/33d2sQ=
X-Gm-Gg: AZFdTZexk1r6fxk3XOhid/1Hj2v3s6oi6fAcs67ceUrwvSzXOGTIAjNTN+HmGGp1sBo
	skAJfcLueC6JghVWV1ptdSEdpsAjCdxNHRJl4Bf9mE3dxczJb33S6wskpyK/+aijSbqjdCJnBIr
	0P44Hx658VlQA/g3cre+N3eHrPX0IAY4iu2FvExykY81LUkfgk2/4zyI6Uiu5ucf+MVHTR+EUXk
	aoz4koFgWoy7dB0+11R2RmToaDFNkyVqVgGRA5VX64TkAoutPHH0tDYOe6CFjZLTcDjuRXs1oYJ
	t7aoDc6f/4SUssabpgj8kInvqlTeBEGeHnKRGhczi0+l+Gf1umXNVFuHGJtlCbT4C/OAA0NTnYf
	CDvQ+F9ATmKMExPxYa724XfTIoQ2Tt94rPQ9rvTyG7pbg1gBH70FCY6rluigwxQk8fLJ5bngqrq
	8tifPXy7U95+52CRREW84leiaqVpH1/CzSJ41ROQyGjW5u6kQ0vQtJu7Q+CM+w01oETpQ5GoT7W
	LuZcwCmMt3a7TSTX4Vr17yHj5VQmTcZj7VQQSyKIj45dt07mCmbnR5qp4oTRHIPL0j7NxqtJ5Kl
	SDAy+uRwgGSnwFi8w9PDn6i3S8LK+D+CT9v4iHTMLdyVph4uX37T5R24DeCkkD5JQJKUboH2b5p
	qUXtiQAvx4gH8Y4j0OtJlkLrtWtR+xMQrQYLpbgvdv+Ljzh18l9U=
X-Received: by 2002:a05:622a:580d:b0:55d:330f:e2d5 with SMTP id d75a77b69052e-55e7da59c90mr65969361cf.35.1796869706439;
        Wed, 09 Dec 2026 18:28:26 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:26 -0800 (PST)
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
Subject: [PATCH v6 6/8] sched/numa: scan PID-inactive VMAs for promotion
Date: Wed,  9 Dec 2026 21:28:03 -0500
Message-ID: <20261210022805.3519876-7-gourry@gourry.net>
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

Commit fc137c0ddab2 ("sched/numa: enhance vma scanning logic") skips
VMAs without recent PID activity. Since only NUMA hint faults record
that activity, the filter can suppress the fault needed to promote hot
slow-tier memory.

Let memory tiering bypass the PID scan filter. In combined mode, use the
placement decision to restrict top-tier sampling to VMAs that need it,
while inactive VMAs still receive promotion-only scans.

Make this decision only when a VMA scan starts. placement_due is
evaluated for the current task, and a partially scanned VMA is usually
resumed by a different thread, so re-evaluating it for each chunk would
demote in-progress placement scans and starve large VMAs of placement
sampling in multi-threaded processes.

Track the last completed placement scan separately from scans of any
kind. Promotion-only scans still update prev_scan_seq, but do not
advance the placement-starvation horizon.

On a host with 768 GB of DRAM and 256 GB of CXL memory, one large shmem
VMA consumed most scanning activity, while 2,537 other VMAs covering
84 GB were skipped as inactive. One stand-out result: a hot 20 GB hash
table ended up trapped entirely on CXL and drove CXL bandwidth
utilization beyond sustainable levels - resulting in a large regression.

With this series, the hot hash table ends up split evenly between DRAM
and CXL, tier residency tracks runtime load, and CXL bandwidth
utilization drops from 45GB/s (maxed) to 5-10GB/s, while DRAM bandwidth
utilization increases from ~200GB/s to 250GB/s+, resulting in major
throughput improvements for the database workload.

Fixes: fc137c0ddab2 ("sched/numa: enhance vma scanning logic")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm_types.h |  7 +++++++
 kernel/sched/fair.c      | 31 +++++++++++++++++++++++++------
 2 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index b825645cfe75..14aab309d49b 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -793,6 +793,13 @@ struct vma_numab_state {
 	 */
 	int prev_scan_seq;
 
+	/*
+	 * MM scan sequence ID when the VMA was last scanned for placement.
+	 * The starvation horizon in vma_needs_placement_scan() counts against
+	 * this, so promotion-only scans cannot postpone placement indefinitely.
+	 */
+	int prev_placement_scan_seq;
+
 	/*
 	 * The in-progress scan of this VMA is promotion-only.
 	 * Resumed scans finish with the policy they started with.
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 7cd8a667f194..3e1faacca6c8 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4257,7 +4257,7 @@ static bool vma_needs_placement_scan(struct vm_area_struct *vma)
 	 * threads can help scan this vma, force a vma scan.
 	 */
 	if (READ_ONCE(mm->numa_scan_seq) >
-	   (vma->numab_state->prev_scan_seq + get_nr_threads(current)))
+	   (vma->numab_state->prev_placement_scan_seq + get_nr_threads(current)))
 		return true;
 
 	return false;
@@ -4431,7 +4431,8 @@ static void task_numa_work(struct callback_head *work)
 			 * to prevent VMAs being skipped prematurely on the
 			 * first scan:
 			 */
-			 vma->numab_state->prev_scan_seq = mm->numa_scan_seq - 1;
+			vma->numab_state->prev_scan_seq = mm->numa_scan_seq - 1;
+			vma->numab_state->prev_placement_scan_seq = mm->numa_scan_seq - 1;
 		}
 
 		/*
@@ -4464,10 +4465,13 @@ static void task_numa_work(struct callback_head *work)
 		 * Do not scan the VMA if a task has not accessed it, unless no other
 		 * VMA candidate exists. If a scan is already in-progress, finish it,
 		 * but track continuation separately from starting a new one.
+		 *
+		 * The PID filter must not gate promotion. Allow PID-inactive VMAs
+		 * to proceed when memory tiering is enabled.
 		 */
 		placement_due = vma_needs_placement_scan(vma);
 		scan_started = mm->numa_scan_offset > vma->vm_start;
-		pid_scan_allowed = vma_pids_forced || placement_due;
+		pid_scan_allowed = tiering || vma_pids_forced || placement_due;
 
 		if (!pid_scan_allowed) {
 			if (scan_started) {
@@ -4479,9 +4483,18 @@ static void task_numa_work(struct callback_head *work)
 			}
 		}
 
-		/* Keep scan policy stable while processing a VMA in chunks. */
-		if (scan_started && vma->numab_state->promo_only)
+		/*
+		 * Keep scan policy stable while processing a VMA in chunks.
+		 * placement_due is evaluated for the current task, and a
+		 * different thread will usually resume the scan. Finish an
+		 * in-progress scan with the policy it started with.
+		 */
+		if (scan_started) {
+			if (vma->numab_state->promo_only)
+				placement_scan = false;
+		} else if (tiering && !placement_due) {
 			placement_scan = false;
+		}
 
 		vma->numab_state->promo_only = !placement_scan;
 		cp_flags = MM_CP_PROT_NUMA;
@@ -4518,8 +4531,14 @@ static void task_numa_work(struct callback_head *work)
 		if (end != vma->vm_end)
 			goto out;
 
-		/* VMA scan is complete, do not scan until next sequence. */
+		/*
+		 * VMA scan is complete, do not scan until next sequence.
+		 * A promotion-only scan did not cover top-tier folios, so it
+		 * does not count towards the placement-scan starvation check.
+		 */
 		vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
+		if (placement_scan)
+			vma->numab_state->prev_placement_scan_seq = mm->numa_scan_seq;
 		vma->numab_state->promo_only = false;
 
 		/*
-- 
2.56.1

