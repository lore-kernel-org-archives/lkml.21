Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796557183;
	b=UerEafCFDVlrVvzbWTnq5WSeA7OrjSqQKzPhVE1KGWQIO14nQ/WmOaKN2Nhq01PR0I8X
	 JtoRJkIkDy9MOChO2iqU+dKjC1oYUhB6LLuslYnk7fZxWcbumVqeH+HRh3N7kq4MIWOlx
	 S9t+pmjQxQHasrgHslZPpj99olsP3yrEYmbcdMFTdW0rEzfXaIEy/2SguiYcTb1zChNNU
	 WnDZJ0bJ+B8lKI3+CzRJLZiVVuZ1p3pBXALRUTE9ISeTBzSb5kf08M9ebgkktGqdxeZUd
	 UUspZkq3HlGh5Ah2ZDgO86WBEIUa/3g8bsqDY90ZkDG9HMno1AVLZu23QLjiUdtbuxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796557183;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=hBD2VlH0vFjv3asU3WBJ3tsX9c6HPT/bQJD7B48TGPE=;
	b=186iv5pFq/PoPndWhuZKBngj+Qt0v7995o6CmL/UdxMVsjdSW9msvd/jiyc6WirCkwVT
	 9eeBSkZ95nULvytgbtX1DgIpomAj7UrGqxZp95+rsBtR8mzDMuTUwqbsFPUctUveF3Wwy
	 DXt7AHhTuJFCt0VRWQvBPvPEde/GGczEx6Se3q1sfCC9wpIMFYnZdAdzK3oH4+/366tW0
	 k6yeyaBB2QT0QCXXwGKb4vpjreqQC5Xg844RszwZJsIDPPu/e6OIUVYx5orUVt/joB9bL
	 LFGq1P6hzoO7LkKAPpAjyP4kHRfKNNgP+SuOJ2lw58H2qyGSrX6LaUHFzxyi7N6Sc8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="i/uqiAA1";
	arc=none smtp.remote-ip=91.218.175.222
Received: from mta0.migadu.com (out-222.mta0.migadu.com [91.218.175.222])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C741E606A680
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C741E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i/uqiAA1
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VIOvRJXVdfObyzBHwmT35YcrdujSf1D/ZiS81Qcq9Ns=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796557180; v=1; x=1797161980;
 b=i/uqiAA12bFEUxtzxVIgyUKXLLbhwYlncu2v3/Y6x8qRJoIY9N0xJgz3KD45sq3e/NdK3ArX
 GwQVsnXZUI84trg6C5rHyJ684r8515XxiFeX0U2V1AV5GTyf+ml1sm9KE/CMDPHbNebrec2G6z4
 VKxLMT1nwHhPjWDLqXhioMv4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7932e063c097981d;
	Sun, 06 Dec 2026 11:39:40 +0000
X-Mizu-Trace-ID: 7932e063c097981d
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sun, 06 Dec 2026 06:38:42 -0500
Subject: [PATCH 5/8] sched/numa: Track whether the memory of a task can
 follow it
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
Message-Id: <20261206-feat-numab-series-v1-5-2af21ad24718@linux.dev>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
In-Reply-To: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, Mel Gorman <mgorman@suse.de>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Valentin Schneider <vschneid@redhat.com>, Zi Yan <ziy@nvidia.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

Placement and load balancing for NUMA assume that memory follows a task:
moving a task off its preferred node costs locality only until hinting
faults migrate its pages over.

Memory that is pinned, hugetlb or DAX backed, and memory whose migration
failed, stays where it is, so moving its user away keeps every access
remote. Nothing tells placement and load balancing which tasks are in
that situation.

Record that: sampled accesses are now accounted with a new
TNF_UNMOVABLE flag, and faults with TNF_UNMOVABLE or TNF_MIGRATE_FAIL
add to numa_faults_stuck. At the end of each scan period, when
update_task_scan_period() resets the fault locality counters, fold the
period into sums of such faults and of all faults that are halved every
period like numa_faults, and set numa_mem_stuck while the former are the
majority. The counters of one period are not enough: they are reset
right before placement reads them, and samples arrive with the scans,
so some periods see none and would flip the verdict. Nothing uses
numa_mem_stuck yet.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 include/linux/sched.h                |  7 +++++++
 include/linux/sched/numa_balancing.h |  1 +
 kernel/sched/fair.c                  | 17 +++++++++++++++--
 3 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index e4f6323d78555..6b10159dc34de 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1434,6 +1434,13 @@ struct task_struct {
 	 * weights depending on whether they were shared or private faults
 	 */
 	unsigned long			numa_faults_locality[3];
+	/* Faults on memory that cannot migrate, reset with numa_faults_locality */
+	unsigned long			numa_faults_stuck;
+	/* Decayed counts of unmovable and of all faults over scan periods */
+	unsigned long			numa_stuck_avg;
+	unsigned long			numa_total_avg;
+	/* Most faults of the last scan period hit memory that cannot move */
+	bool				numa_mem_stuck;
 
 	unsigned long			numa_pages_migrated;
 #endif /* CONFIG_NUMA_BALANCING */
diff --git a/include/linux/sched/numa_balancing.h b/include/linux/sched/numa_balancing.h
index 52b22c5c396db..35cdb3db98276 100644
--- a/include/linux/sched/numa_balancing.h
+++ b/include/linux/sched/numa_balancing.h
@@ -14,6 +14,7 @@
 #define TNF_SHARED	0x04
 #define TNF_FAULT_LOCAL	0x08
 #define TNF_MIGRATE_FAIL 0x10
+#define TNF_UNMOVABLE	0x20
 
 enum numa_vmaskip_reason {
 	NUMAB_SKIP_UNSUITABLE,
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 520728ada00fb..ea483c8dabcf9 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -3710,8 +3710,15 @@ static void update_task_scan_period(struct task_struct *p,
 			task_scan_min(p), task_scan_max(p));
 
 out:
+	/* Decay like numa_faults so that one quiet period cannot flip it */
+	p->numa_stuck_avg = p->numa_stuck_avg / 2 + p->numa_faults_stuck;
+	p->numa_total_avg = p->numa_total_avg / 2 +
+			    p->numa_faults_locality[0] +
+			    p->numa_faults_locality[1];
+	p->numa_mem_stuck = p->numa_stuck_avg * 2 > p->numa_total_avg;
 	memset(p->numa_faults_locality, 0,
 	       sizeof(p->numa_faults_locality));
+	p->numa_faults_stuck = 0;
 }
 
 /*
@@ -4175,6 +4182,10 @@ void task_numa_fault(int last_cpupid, int mem_node, int pages, int flags)
 
 		p->total_numa_faults = 0;
 		memset(p->numa_faults_locality, 0, sizeof(p->numa_faults_locality));
+		p->numa_faults_stuck = 0;
+		p->numa_stuck_avg = 0;
+		p->numa_total_avg = 0;
+		p->numa_mem_stuck = false;
 	}
 
 	/*
@@ -4214,6 +4225,8 @@ void task_numa_fault(int last_cpupid, int mem_node, int pages, int flags)
 		p->numa_pages_migrated += pages;
 	if (flags & TNF_MIGRATE_FAIL)
 		p->numa_faults_locality[2] += pages;
+	if (flags & (TNF_MIGRATE_FAIL | TNF_UNMOVABLE))
+		p->numa_faults_stuck += pages;
 
 	p->numa_faults[task_faults_idx(NUMA_MEMBUF, mem_node, priv)] += pages;
 	p->numa_faults[task_faults_idx(NUMA_CPUBUF, cpu_node, priv)] += pages;
@@ -4553,8 +4566,8 @@ static void task_numa_work(struct callback_head *work)
 			if (!node_pages[nid])
 				continue;
 			task_numa_fault(-1 & LAST_CPUPID_MASK, nid,
-					node_pages[nid],
-					nid == task_node(p) ? TNF_FAULT_LOCAL : 0);
+					node_pages[nid], TNF_UNMOVABLE |
+					(nid == task_node(p) ? TNF_FAULT_LOCAL : 0));
 		}
 		kfree(node_pages);
 	}

-- 
2.43.0

