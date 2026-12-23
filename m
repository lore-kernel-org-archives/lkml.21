Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031999;
	b=J5fZblT2DBpM2AKvyumTo+n73AbH7ih0c+1ouJJLFmaKGOxdXP+p2jNaANYw5NcPlERx
	 FdnnFZ4UoHeUk3IV+PAWjCs7pr6Qtii4+iCH5BafpCrGKhJ0JJF/C4JPOBsj0xSAM0ZpQ
	 3FLtx11hspgiGZYTe1t6Wy6j0ikZ6bqe1LGfulE6j5I5nmeosm/VwCVIuQhLfkeTo40OY
	 V+CPoOamCFaPqlWeZI7K98c2vlSjr6J4CDRY60ThCmQMzJQ18pcaDhEHPhrXbjdUCqCDk
	 dJx3LReKGqVOSkw6IhIYKvoEhsi1IZFrsaQ5RQM/sFOJOxO/Y611y0MZ9wrv1tlOdlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031999;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oaJB8ROss/6hcMD2FZ/wQgql6KzpZvVx5awYidxS5iM=;
	b=vG1PQkVgyQfyMKAeyye3yonZi/p71tufqVYtnSpfmQii+5N7GgrevoyQlDebqFlY0HX5
	 atbMKowwxS2PbZyUxqXOZnOBAxmUZ+6OZjXROjTFE2IuAz6t7olWj4dBOfXpBDp/GKk+m
	 DM+OOoyNopRyqawqwkRaO+lpC1U02oio1DVsHfIIAIuGxrx0CJl0U3rsAf0TgGR/WBuRA
	 DJhgtNujjumfE9VsAVJPBShBikqsVhnPdunLcjLHKzgpzG7/LfVLQX5c74IO0yUXI7V8G
	 gj4dioLJTEHxx1fCTk+FTeOu64NCxC4l70714PIOxplC0EtqSnBLWRmhBKigZDf+8Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=HHM6crR+;
	arc=none smtp.remote-ip=192.134.164.81
Received: from mail2-smtp-roc.national.inria.fr (mail2-smtp-roc.national.inria.fr [192.134.164.81])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0F6606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D0F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=HHM6crR+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=oaJB8ROss/6hcMD2FZ/wQgql6KzpZvVx5awYidxS5iM=;
  b=HHM6crR+87D7i8BvF6ZCbIdpdTgma0OD8OjcVtPU3Nk/cDbdtkUXM31w
   /nMBi5Hh/blaP8+VF06T4KTEUtnAzakBX1ywBU8dINQ9C3amfjTnEIl2M
   KoLHNAy37Arw0a8VZD5iUXyM8JH86iK/SD1bREO8QnACRNOcnf+WCPafh
   Y=;
X-CSE-ConnectionGUID: X7118pBVTuG6en5dQVsqSA==
X-CSE-MsgGUID: aub2jhapRZ6mUZ/mnk8fDQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,122,1794870000"; 
   d="scan'208";a="311753795"
Received: from nr-lil-536.grid5000.fr (HELO gros-76.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 14:19:55 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Frederic Weisbecker <frederic@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Hildenbrand <david@kernel.org>,
	Rik van Riel <riel@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH v2 4/4] sched/cputime: Include all pending vtime in the kcpustat readers
Date: Wed, 23 Dec 2026 14:18:34 +0100
Message-Id: <20261223131830.478701-4-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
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

The kcpustat readers only include pending time for the current vtime
state. For example, pending user time disappears from kcpustat when the
task enters the kernel, so the reported values can go backwards.

Add all pending user, system, and guest time of the task running on the
CPU.

This does not address the pending time of tasks that have been switched
out, which is not visible in kcpustat until they run again.

This is based on the kcpustat part of Frederic's earlier proposal [1].

This bug was found with the help of verification and testing. I used
coding agents to help write this patch.

Fixes: 64eea63c19a2 ("sched/kcpustat: Introduce vtime-aware kcpustat accessor for CPUTIME_SYSTEM")
Fixes: 74722bb223d0 ("sched/vtime: Bring up complete kcpustat accessor")
Link: https://lore.kernel.org/all/20220928121134.GA233658@lothringen/ [1]
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
v2:
- New patch. While looking into this, I found Frederic's read-side fix
  proposed in 2022, which was never merged. This patch uses its kcpustat
  part as a reference:
  https://lore.kernel.org/all/20220928121134.GA233658@lothringen/

Differences from Frederic's version:
- task_cputime() and task_gtime() are not changed. With pending time
  included in task_cputime(), thread_group_cputime() would count it when
  a POSIX CPU timer is started, and the later flush would count it again.
- Read task_nice() once in kcpustat_cpu_fetch_vtime().
- Adapt kcpustat_cpu_fetch_vtime() to handle VTIME_IDLE.

Frederic, please feel free to add any credit tags you see fit.
---
 kernel/sched/cputime.c | 65 +++++++++++++++++++++++++++++-------------
 1 file changed, 45 insertions(+), 20 deletions(-)

diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 8241fb37df0d..591dd1672d05 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -1167,11 +1167,22 @@ static int vtime_state_fetch(struct vtime *vtime, int cpu)
 
 static u64 kcpustat_user_vtime(struct vtime *vtime)
 {
-	if (vtime->state == VTIME_USER)
-		return vtime->utime + vtime_delta(vtime);
-	else if (vtime->state == VTIME_GUEST)
-		return vtime->gtime + vtime_delta(vtime);
-	return 0;
+	u64 utime = vtime->utime + vtime->gtime;
+
+	if (vtime->state == VTIME_USER || vtime->state == VTIME_GUEST)
+		utime += vtime_delta(vtime);
+
+	return utime;
+}
+
+static u64 kcpustat_guest_vtime(struct vtime *vtime)
+{
+	u64 gtime = vtime->gtime;
+
+	if (vtime->state == VTIME_GUEST)
+		gtime += vtime_delta(vtime);
+
+	return gtime;
 }
 
 static int kcpustat_field_vtime(u64 *cpustat,
@@ -1202,8 +1213,9 @@ static int kcpustat_field_vtime(u64 *cpustat,
 		 */
 		switch (usage) {
 		case CPUTIME_SYSTEM:
+			*val += vtime->stime;
 			if (state == VTIME_SYS)
-				*val += vtime->stime + vtime_delta(vtime);
+				*val += vtime_delta(vtime);
 			break;
 		case CPUTIME_USER:
 			if (task_nice(tsk) <= 0)
@@ -1214,12 +1226,12 @@ static int kcpustat_field_vtime(u64 *cpustat,
 				*val += kcpustat_user_vtime(vtime);
 			break;
 		case CPUTIME_GUEST:
-			if (state == VTIME_GUEST && task_nice(tsk) <= 0)
-				*val += vtime->gtime + vtime_delta(vtime);
+			if (task_nice(tsk) <= 0)
+				*val += kcpustat_guest_vtime(vtime);
 			break;
 		case CPUTIME_GUEST_NICE:
-			if (state == VTIME_GUEST && task_nice(tsk) > 0)
-				*val += vtime->gtime + vtime_delta(vtime);
+			if (task_nice(tsk) > 0)
+				*val += kcpustat_guest_vtime(vtime);
 			break;
 		case CPUTIME_IDLE:
 			if (state == VTIME_IDLE && !cpu_has_iowait(cpu))
@@ -1281,6 +1293,7 @@ static int kcpustat_cpu_fetch_vtime(struct kernel_cpustat *dst,
 		u64 *cpustat;
 		u64 delta;
 		int state;
+		bool nice;
 
 		seq = read_seqcount_begin(&vtime->seqcount);
 
@@ -1295,29 +1308,41 @@ static int kcpustat_cpu_fetch_vtime(struct kernel_cpustat *dst,
 		if (state < VTIME_IDLE)
 			continue;
 
+		nice = task_nice(tsk) > 0;
+
+		/* Add the pending time of all states, not only the current one */
+		cpustat[CPUTIME_SYSTEM] += vtime->stime;
+		if (nice) {
+			cpustat[CPUTIME_NICE] += vtime->utime + vtime->gtime;
+			cpustat[CPUTIME_GUEST_NICE] += vtime->gtime;
+		} else {
+			cpustat[CPUTIME_USER] += vtime->utime + vtime->gtime;
+			cpustat[CPUTIME_GUEST] += vtime->gtime;
+		}
+
 		delta = vtime_delta(vtime);
 
 		/*
 		 * Task runs either in user (including guest) or kernel space,
-		 * add pending nohz time to the right place.
+		 * add the time since the last vtime update to the right place.
 		 */
 		switch (state) {
 		case VTIME_SYS:
-			cpustat[CPUTIME_SYSTEM] += vtime->stime + delta;
+			cpustat[CPUTIME_SYSTEM] += delta;
 			break;
 		case VTIME_USER:
-			if (task_nice(tsk) > 0)
-				cpustat[CPUTIME_NICE] += vtime->utime + delta;
+			if (nice)
+				cpustat[CPUTIME_NICE] += delta;
 			else
-				cpustat[CPUTIME_USER] += vtime->utime + delta;
+				cpustat[CPUTIME_USER] += delta;
 			break;
 		case VTIME_GUEST:
-			if (task_nice(tsk) > 0) {
-				cpustat[CPUTIME_GUEST_NICE] += vtime->gtime + delta;
-				cpustat[CPUTIME_NICE] += vtime->gtime + delta;
+			if (nice) {
+				cpustat[CPUTIME_GUEST_NICE] += delta;
+				cpustat[CPUTIME_NICE] += delta;
 			} else {
-				cpustat[CPUTIME_GUEST] += vtime->gtime + delta;
-				cpustat[CPUTIME_USER] += vtime->gtime + delta;
+				cpustat[CPUTIME_GUEST] += delta;
+				cpustat[CPUTIME_USER] += delta;
 			}
 			break;
 		case VTIME_IDLE:
-- 
2.34.1

