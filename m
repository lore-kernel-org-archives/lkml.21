Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546703;
	b=XmfJpx/dqgB4AjI8YW8u5ayNSn9kfuA41NiBzeORqPFSO0J0Q1XvGA/03CA9txtJE0be
	 AfBNfIJFmviItH1EK9HApUCxm7MyNpGusWHPoePg6GgyyM7urmvE4jbzW4fjfL1zpu/5Z
	 UBuqLcZXlQ/CaXm/8fHib3SjTN7Gh41nr1xP+yyeB2ktFcdgR2NWN/rk+T9t+4632Dmky
	 0qERcUH+e8naLqDw4MdfEZqAsgcwazxmjfaFIbpRHu1wohs/Km194ywrAvwyY/OvZZDEA
	 /4DAzmwXrqwc4tOS8wIFdJTviufQnjUCtKoL8mfrkq8uyh01Q6EbIKavndf4aNry6BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bGH6vgULTVPA8AhPSN70r7g9JDLYJN6kl/5ovcxW0Zw=;
	b=G4zn5u10p6PVT/k8gYSyY+i3fIUXBfIHzN05jG089I4DuUoW1sSEK182fPTgE0FUDWqw
	 NFpBiBRmnV7xHfYGPg1rN8KJ+G/usbi82xJ7fGQSu1pK4nYuOP90sLASgP6qFVw2o6Y2g
	 /rY8RqzV0ek5bJCHvkxNQxB8OVYDfEf3DF3pHtQPvwgO7PE3c3paq/XxPLv0LfRQy6TMw
	 VrGM/e5HJCk0ECbFgXS9rylCdCdJOA6YkwL4odrVimg0iKIpi/Oz5QcpT4YDuCUJ6eiG0
	 jhfXBuFyZShref2UVGfLC1VKo1vg2dStvDRwEfNQWG1ZLGgwTMcIoscILj9gxU8StaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rv0lPQ0a;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB00606A6A9
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB00606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rv0lPQ0a
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94960131b30so120997485a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546701; x=1798151501; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bGH6vgULTVPA8AhPSN70r7g9JDLYJN6kl/5ovcxW0Zw=;
        b=rv0lPQ0aeLDwRbBbnOiLhljsahq/Gk93vmOk12ltRgTIzpejQc/KIpUTa04K032FFD
         QvI4NRe7ebucxhSumHhnHFnZYwb8KgNMYpD5JODhcddQfa/98IrfQFsR0Hotp9ZpGG8x
         6YEbDxzdJRzpE8JL8yT6ddgOgTiSGbUJrtUCx4PsuKTxLwg0Yw5lqr3CxLz3XpWavBzc
         8xp/yeG9O4LSee+lvFQGPhZ34QkLf8gtpIHYPuZvFuWD8gQr01Fj/Gi83/q6i5YfonkX
         kxD2LeshQoyAc5ksJtbc1f4b9NBp7BZum5jLed3LKTiGg+fLqt8EprOg4ejy8gbFXq5F
         iVgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546701; x=1798151501;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bGH6vgULTVPA8AhPSN70r7g9JDLYJN6kl/5ovcxW0Zw=;
        b=DiM2YF2xkui7ztkNCOu/fhLtW9RCTsaIT9CvZ4EzSuz1twNFP5hcUZg9IDu1qXiukX
         AiHnRNLB35TxEC2WZ2IK4QHLe57NaXtKkBjw4k4v69hjxHfwzj9d9j0Eu+fQBavV+UbO
         agLOwynFhKYLdTCl9+7g3wY7t/prRutc/2duhipvmxTwiD9V1vyRYEJgiQnX5DDFnNiP
         l+f9LvwaWgVyWtS+6rptDFiLvTkXg7yykGhMwTn/o1oa1drCPQWh25nYAjhUyjrYSiGR
         +gHExJhldkz/DpAvi6Q0u8PG73gxfmitDIMKOBAcRIvFJobGucDoE1Oz7xq/J8yo0bKH
         LFQA==
X-Forwarded-Encrypted: i=1; AL+hErEm47fi//44jblXJYS/YD5dX5uz4pSYWmEnHkiRXi6n5cYmVuQFpOdd1FMkUSJMXGV2c71i41JxzvcBGhk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUas4X1NOp4G/tWBxL2M2VMP66SrZCEAxhLO25dRy7xZIb5oAt
	zYauOVaSmoA3V8eYO4CiHdF4yDeRpxxotQ1hLQMJ/iYHZNM/H6/NnxqP3hDvdc/QojI=
X-Gm-Gg: AZFdTZdpx+cO5lt9WMshcNu2a6JAgOPyOk1xAFUdkb7yCEELsBf/yesFNgO8woVNNSl
	sq1q/dYX0ynj3nIfnTAx3b8h39Qk/dOziLytdZHFHDXDRIto1Ttg1MG+50hRyijGB8djeRRP5BY
	X4hXNANmSLCT7lwFiTCgDioS892rtRIrEmLRUYerxeQ6oAC0TWZMLQRtRTXffjY/Xgjbkx3JRTb
	BC+61fPq2+Z09b7v7Mz+ojcu5ZbVLVQrQasmDmdpJzGgBONxF64IM5Xab3yetXyRxUbbwFtcxyB
	Y5HnVFBf4Mgz+kAqK6/yLFb244wWvGK5s8mejXVntivFuCjbBIcKPlkOwgeE6LmZ4uWn8RWRnAs
	nf76DGg/d/C7/dfRtKeNzLoxS/KHS0siMsjR0mKBe4NfghHV5dWKh7lUJYSjU/+k2LWso50riHJ
	EyuQYXE7dvP2LTkSYqidZyzeSnL3oCVEFVnjFWsWoJdG766txqTHo6Z7q0+RCWoGlYf6Pfji+zE
	tTU3Sm2qUA8DKUoSdlvkF0EarcldUzR16CL1q4pjCX6NH4vuY2nVolFSSlACwIZKxTlf+jkKQq4
	Z7UnVKMwSdGjGUFeiuwwhgdUUvQz//wypohJ7/aPEibCv94W/T30QIJ3jyXAcfevF+hw4LmDtQA
	7GZy+SjUtPTfvn6f8niOTTANwcKU=
X-Received: by 2002:a05:620a:400c:b0:949:615d:c79e with SMTP id af79cd13be357-94f120f32ddmr614423585a.53.1797546701386;
        Thu, 17 Dec 2026 14:31:41 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:41 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:22 -0500
Subject: [PATCH v7 7/9] sched/numa: scan PID-inactive VMAs for promotion in
 combined mode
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
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-7-73f0f321026d@gourry.net>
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

In combined mode the PID filter of commit fc137c0ddab2 ("sched/numa:
enhance vma scanning logic") still skips PID-inactive VMAs.

Hot slow-tier memory in them waits for a forced pass to pick
up every VMA that hasn't been scanned in a while.

In combined mode, we can't just bypass the filter - a top-tier VMA
that takes no hint faults waits a long time for placement scans.

Keep the filter and the forced pass, but give a skipped VMA one
promotion-only scan per sequence. Record that in prev_promo_scan_seq,
not prev_scan_seq, so the VMA still counts as skipped.

Normal (placement only) mode is unchanged.

A 64-thread process in a 4-CPU VM read 32 MB from node 0 after
populating it on node 1 without hint faults. Seconds until 90% of it
was on node 0 in combined mode, in 3-4 runs:

  before this series        3.3-3.6
  PID filter bypassed      24.3-28.9
  this patch                0.2-5.1

Slow-tier memory behind a ton of these VMAs also improved.
With 40-such VMAs with a bunch of low-tier memory:

  before series combined mode:  21-25 seconds
  after series combined mode :  10-22 seconds
  after series tiering mode  :  <0.7 seconds

Basically this fixes both combined and tiering mode from causing
starvation issues due to these PID-inactive filters.

Fixes: fc137c0ddab2 ("sched/numa: enhance vma scanning logic")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm_types.h |  6 ++++++
 kernel/sched/fair.c      | 34 ++++++++++++++++++++++++++--------
 2 files changed, 32 insertions(+), 8 deletions(-)

diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index f57e3c383c09..8e5d001a0087 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -792,6 +792,12 @@ struct vma_numab_state {
 	 */
 	int prev_scan_seq;
 
+	/*
+	 * MM scan sequence ID when the VMA was last scanned for promotion
+	 * only, after the PID filter deferred its placement scan.
+	 */
+	int prev_promo_scan_seq;
+
 	/*
 	 * The in-progress scan of this VMA is promotion-only.
 	 * Resumed scans finish with the policy they started with.
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index b097772ab679..de2de79003f0 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4287,7 +4287,7 @@ static void task_numa_work(struct callback_head *work)
 	struct vma_iterator vmi;
 	bool vma_pids_skipped;
 	bool vma_pids_forced = false;
-	bool placement_scan;
+	bool placement_scan, deferred;
 
 	WARN_ON_ONCE(p != container_of(work, struct task_struct, numa_work));
 
@@ -4435,7 +4435,8 @@ static void task_numa_work(struct callback_head *work)
 			 * to prevent VMAs being skipped prematurely on the
 			 * first scan:
 			 */
-			 vma->numab_state->prev_scan_seq = mm->numa_scan_seq - 1;
+			vma->numab_state->prev_scan_seq = mm->numa_scan_seq - 1;
+			vma->numab_state->prev_promo_scan_seq = mm->numa_scan_seq - 1;
 		}
 
 		/*
@@ -4484,25 +4485,35 @@ static void task_numa_work(struct callback_head *work)
 		 * but track continuation separately from starting a new one.
 		 *
 		 * The PID filter must not gate promotion. Tiering-only scans are
-		 * promotion-only, so do not apply it to them.
+		 * promotion-only, so do not apply it to them. In combined mode a
+		 * skipped VMA still gets one promotion-only scan per sequence,
+		 * and its placement scan is deferred to the forced pass.
 		 */
 		placement_due = vma_needs_placement_scan(vma);
 		pid_scan_allowed = (tiering && !balancing) || vma_pids_forced ||
 				   placement_due;
+		deferred = false;
 
 		if (!pid_scan_allowed) {
 			if (scan_started) {
 				trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_IGNORE_PID);
 			} else {
 				vma_pids_skipped = true;
-				trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_PID_INACTIVE);
-				continue;
+				if (!tiering || vma->numab_state->prev_promo_scan_seq ==
+						mm->numa_scan_seq) {
+					trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_PID_INACTIVE);
+					continue;
+				}
+				deferred = placement_scan;
+				placement_scan = false;
 			}
 		}
 
 		/* Keep scan policy stable while processing a VMA in chunks. */
-		if (scan_started && READ_ONCE(vma->numab_state->promo_only))
+		if (scan_started && READ_ONCE(vma->numab_state->promo_only)) {
+			deferred = placement_scan;
 			placement_scan = false;
+		}
 
 		WRITE_ONCE(vma->numab_state->promo_only, !placement_scan);
 		cp_flags = MM_CP_PROT_NUMA;
@@ -4539,8 +4550,15 @@ static void task_numa_work(struct callback_head *work)
 		if (end != vma->vm_end)
 			goto out;
 
-		/* VMA scan is complete, do not scan until next sequence. */
-		vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
+		/*
+		 * VMA scan is complete, do not scan until next sequence. A
+		 * deferred VMA has only been scanned for promotion and stays
+		 * eligible for the forced pass.
+		 */
+		if (deferred)
+			vma->numab_state->prev_promo_scan_seq = mm->numa_scan_seq;
+		else
+			vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
 		WRITE_ONCE(vma->numab_state->promo_only, false);
 
 		/*

-- 
2.56.1

