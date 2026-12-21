Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826668;
	b=v4sszoB+bKaSHDdgHwB4XaQdz7z6SkKNk3HZ/6KGRbireBJP372PoE7o9FbA69WrgCA5
	 fdWA2vz0YNd20gGK7LTLwKK7ERd9xYeEgwkrKAu51bKv2nVCiX1rc8vHq3F9z9Vmkttug
	 JEPMqLu6e8Ab0InKVCkJupZjTkZUPt/YUABokMW/5jNT0j6CJA6p+szT2EI/mKjqokqQo
	 Yh9J+/Hq2MHtIMeysY0k2QwHrDtqtfp27AheFW/sksVIVE0BqMLWrP1l1HWRpLuQu4D+u
	 /XD1F8joOVAK4DXeuvSKyClfqoNMEDKO8a2yGp72ZyciVo+XKOqu9rw8WcmKA9aw9Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826668;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ecJZUfHSQZfnrLhe+VTxfSafff0+kgTEvajyzvpO0fE=;
	b=WPEr/V3sKP1kgUEnY/BEELthDnjnlZdkDs02qZ61psTAllHCYAjWsWL9dVY8s2wkb/dc
	 y5ltMwPK3I1xr/CDCyPd4S/zftz8A2+n6vNvZHn2eFDuK4aiQkIiwe+CP/YOw04DhBgjq
	 NkFHTEA7baTNCN3lUTyt9ltD3Ip4miuOAwHoOY2ugKyHBaZdJr6fDian6z5nZGWOqyqh9
	 1uOOIyCCADnaYTTXo2K2SIDm3D4PlbP5Q4UBEXpzfBJGcIGT+VRTu4IKy0wK507qeCmml
	 J+mIKkxB4uCiG/ZiVr3CZpjEtcYFJhGfIkQGtBktwnb5WsGCMYKPMFOdD2cCCPbSztg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=L5liIEUB;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F64606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=L5liIEUB
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL10Icg2554149;
	Mon, 21 Dec 2026 04:17:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=ecJZUfHSQZfnrLhe+
	VTxfSafff0+kgTEvajyzvpO0fE=; b=L5liIEUB5/nfFRi55s/TsKW4etQtcmbSp
	EflsJXzWiNu6mcV0x2SDIVbnJ24k2WqUhJM9QtP8tTjkd+CHWkVBaME78dRgpi9l
	T7asa9F0IJqUdWD+9dMVC+AusqEKTTpLHV6iOk/XVODAw7ZogDqvTYHsP5/XNdx1
	K/Ndx+mz//RKQE8tR5GjA46vs4tToDyf+uWTT2sHS+UYx3ZGZvJFLYHr+oFxAxsb
	s+grpF3TfuUiZsIEI9Yjxl317QOV2ei/Wm4NMcnEumYnl5zns5VPjIUK1K6+6e51
	1s+uifo8EXAGBCId0scWbv5pQVFZ/LW9BTW1/l8xQ54NoKwZlo0sg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpky23x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 04:17:31 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL14K5F1557687;
	Mon, 21 Dec 2026 04:17:30 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffu6s2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 04:17:30 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL4GZGl61866296
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 04:16:35 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5A12158056;
	Mon, 21 Dec 2026 04:17:29 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4869F5803F;
	Mon, 21 Dec 2026 04:17:22 +0000 (GMT)
Received: from li-fdfde5cc-27d0-11b2-a85c-e224154bf6d4.ibm.com.domain.name (unknown [9.43.43.130])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 04:17:21 +0000 (GMT)
From: Madadi Vineeth Reddy <vineethr@linux.ibm.com>
To: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
        Juri Lelli <juri.lelli@redhat.com>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Dietmar Eggemann <dietmar.eggemann@arm.com>,
        Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
        Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
        K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Chen Yu <yu.c.chen@intel.com>, Shubhang Kaushik <sh@gentwo.org>,
        Zhan Xusheng <zhanxusheng1024@gmail.com>,
        Kayra Cizmeci <kayracizmeci@gmail.com>, linux-kernel@vger.kernel.org,
        vineethr@linux.ibm.com
Subject: [RFC PATCH 3/4] sched/fair: Place a stable wakeup pair on one SMT core
Date: Mon, 21 Dec 2026 09:46:46 +0530
Message-ID: <20261221041647.65688-4-vineethr@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221041647.65688-1-vineethr@linux.ibm.com>
References: <20261221041647.65688-1-vineethr@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX7dKGu1onJJ9T
 NVayhVzf9aaxyYJePx9Mm1MDnRlkGVbNPlrlj44AANDbFd4nf6se4Lxdw4DGOg2BHLED3iMYb5b
 cKloHE4LgzHWs3Jh4MUG6jaHd3bC1WXXc73Ikh9G7hz2so9rhX0oRQqR/3sMdI0Bbka8OpBEUv0
 fR5wpLkNKLuKvLuwbrq5Acm9G5GY1mIGEVPHPEg2a6JdVPdQMgbARPgPb6QjuzNkpw40Z/d6+e9
 OEVEzxC9L8Y248BP9wn+m3YeuLjIEpS6TAJWgjsj2nPOcrhAzs66vgMOEL34kO538020gdWCecH
 eh2riyLaoby/mNY4h4jwXexpAsGbzW9w3spOCLmlhQr1arNkrmsj2QFnA1MRjJCgjzSWk2HLvJt
 F1P0RfEk9m7TB2IFSAayUkGnXxj2zXqmEPoKzWJvCZyr4QIoNP6m9O5yI8gJK9ijh6qsHNRY6t5
 KV3J1DWWjZJzEQWB3VQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX1S2fyXwgfRpQ
 pr65uvDMnYxNQg35VSxYd5Xfyvj+I4UjTJ0QpEj+5BMzAHVbMlqhDZskeRxbRyvfqrFDqHoBern
 ZV+f5GWRhKHjmF0M2FHcbUM6aB3FV98=
X-Proofpoint-GUID: SJZAHLOpc3HC8NwGrFYfEnpDytefUsMm
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b28a85b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=c5b4vtrhf_7-1G5zwP4A:9
X-Proofpoint-ORIG-GUID: qPW77BX6GE0p1TFAQhTxcPC48UeH3YWA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210011

When two tasks hand work back and forth, running the wakee on an idle
SMT sibling of the waker lets it read what the waker just wrote from the
core's own L1/L2 caches. select_idle_sibling() returns prev_cpu when it
shares the LLC and is idle. So, a pair that starts on two cores stay on
those two cores. WF_SYNC cannot be used for such cases as it is
clarified that it's just a hint that waker sleep soon. See commit
627ea30aca3b("sched/wait: Clarify WF_SYNC wakeup semantics").

Sharing a core also has a cost. After each wakeup, until the waker
blocks, both tasks run on the same core slowing each other. It is also
not useful when wakee does little work per wakeup.

Decide from measured behaviour instead. Place the wakee on waker's core
only if:

(1) Waker and wakee form a stable pair by waking each other.
(2) They take turns. util(waker)+util(wakee)<=1.25*SCHED_CAPACITY_SCALE;
(3) the wakee's average CPU time per activation is at least
     wake_pair_ratio (default 4) times the waker's overlap.

Signed-off-by: Madadi Vineeth Reddy <vineethr@linux.ibm.com>
---
 include/linux/sched.h   |   2 +
 kernel/sched/core.c     |   2 +
 kernel/sched/debug.c    |   1 +
 kernel/sched/fair.c     | 106 +++++++++++++++++++++++++++++++++++++++-
 kernel/sched/features.h |   8 +++
 kernel/sched/sched.h    |   1 +
 6 files changed, 118 insertions(+), 2 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 83ec25e09439..07ba7f873deb 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -877,7 +877,9 @@ struct task_struct {
 	unsigned long			wakee_flip_decay_ts;
 	struct task_struct		*last_wakee;
 	u64				pair_last_runtime;
+	u64				pair_wake_ts;
 	u32				pair_avg_run;
+	u32				pair_avg_overlap;
 	u8				pair_nr_runs;
 	u8				pair_repeat;
 
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index b9d9858e6a8d..75b94c8aadeb 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4674,7 +4674,9 @@ static void __sched_fork(u64 clone_flags, struct task_struct *p)
 	p->se.prev_sum_exec_runtime	= 0;
 	p->se.nr_migrations		= 0;
 	p->pair_last_runtime		= 0;
+	p->pair_wake_ts			= 0;
 	p->pair_avg_run			= 0;
+	p->pair_avg_overlap		= 0;
 	p->pair_nr_runs			= 0;
 	p->pair_repeat			= 0;
 	p->se.vruntime			= 0;
diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index ae221bf214e3..073957fba26f 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -762,6 +762,7 @@ static __init int sched_init_debug(void)
 
 	debugfs_create_file("tunable_scaling", 0644, debugfs_sched, NULL, &sched_scaling_fops);
 	debugfs_create_u32("migration_cost_ns", 0644, debugfs_sched, &sysctl_sched_migration_cost);
+	debugfs_create_u32("wake_pair_ratio", 0644, debugfs_sched, &sysctl_sched_wake_pair_ratio);
 	debugfs_create_u32("nr_migrate", 0644, debugfs_sched, &sysctl_sched_nr_migrate);
 
 	sched_domains_mutex_lock();
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 061a8f553a10..dcc6d7624197 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -87,6 +87,8 @@ static unsigned int normalized_sysctl_sched_base_slice	= 700000ULL;
 
 __read_mostly unsigned int sysctl_sched_migration_cost	= 500000UL;
 
+__read_mostly unsigned int sysctl_sched_wake_pair_ratio	= 4;
+
 static int __init setup_sched_thermal_decay_shift(char *str)
 {
 	pr_warn("Ignoring the deprecated sched_thermal_decay_shift= option\n");
@@ -8373,7 +8375,8 @@ static void dequeue_hierarchy(struct task_struct *p, int flags)
 
 static inline bool wake_pair_enabled(void)
 {
-	return sched_smt_active() && !sched_asym_cpucap_active();
+	return sched_feat(WAKE_PAIR_CORE) && sched_smt_active() &&
+		!sched_asym_cpucap_active();
 }
 
 /*
@@ -8408,6 +8411,12 @@ static void wake_pair_sleep(struct task_struct *p)
 			p->pair_nr_runs++;
 	}
 	p->pair_last_runtime = runtime;
+
+	/* If @p timed a wakeup of its partner, that overlap ended too. */
+	if (p->pair_wake_ts) {
+		wake_pair_avg(&p->pair_avg_overlap, local_clock() - p->pair_wake_ts, false);
+		p->pair_wake_ts = 0;
+	}
 }
 
 /*
@@ -10043,6 +10052,90 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
 	return target;
 }
 
+/*
+ * Find an idle SMT sibling of the waker on target, only when the rest of its
+ * core is idle: the waker is alone on its CPU, so once it blocks the whole
+ * core runs only the wakee.
+ */
+static int select_idle_waker_core(struct task_struct *p, int target)
+{
+	struct sched_domain *sd;
+	int cpu, idle_cpu = -1;
+
+	sd = rcu_dereference_all(per_cpu(sd_llc, target));
+	if (!sd)
+		return -1;
+
+	for_each_cpu(cpu, cpu_smt_mask(target)) {
+		if (cpu == target)
+			continue;
+
+		if (!available_idle_cpu(cpu))
+			return -1;
+
+		/* Due to isolcpus, not all siblings need be in the LLC domain. */
+		if (idle_cpu == -1 &&
+		    cpumask_test_cpu(cpu, sched_domain_span(sd)) &&
+		    cpumask_test_cpu(cpu, p->cpus_ptr) &&
+		    sched_cpu_cookie_match(cpu_rq(cpu), p))
+			idle_cpu = cpu;
+	}
+
+	return idle_cpu;
+}
+
+/*
+ * Sharing a core lets the wakee read what the waker just wrote from the
+ * core's own caches, but after every wakeup both run on the core for a
+ * while, each slower. That pays off only when
+ *  (1) the two tasks wake each other, back and forth,
+ *  (2) they take turns rather than run at the same time, and
+ *  (3) once woken, the wakee runs much longer than the waker keeps running.
+ * All three are measured; WF_SYNC is not used.
+ */
+static bool wake_pair_core(struct task_struct *p, int prev_cpu, int new_cpu,
+			   int cpu, bool want_affine)
+{
+	struct rq *rq = cpu_rq(cpu);
+	unsigned int ratio;
+	u64 overlap;
+
+	if (current->sched_class != &fair_sched_class)
+		return false;
+
+	if (current->pair_repeat < WAKE_PAIR_MIN_REPEAT ||
+	    READ_ONCE(p->last_wakee) != current ||
+	    READ_ONCE(p->pair_repeat) < WAKE_PAIR_MIN_REPEAT)
+		return false;
+
+	if (!current->pair_wake_ts && !(current->nvcsw & 7))
+		current->pair_wake_ts = local_clock();
+
+	if (prev_cpu != cpu && cpumask_test_cpu(prev_cpu, cpu_smt_mask(cpu)))
+		return false;
+
+	if (!want_affine ||
+	    (new_cpu != cpu && !cpus_share_cache(prev_cpu, cpu)) ||
+	    (rq->nr_running - cfs_h_nr_delayed(rq)) != 1)
+		return false;
+
+	if (4 * (task_util(current) + task_util(p)) > 5 * SCHED_CAPACITY_SCALE)
+		return false;
+
+	ratio = READ_ONCE(sysctl_sched_wake_pair_ratio);
+	if (!ratio)
+		return true;
+
+	overlap = current->pair_avg_overlap;
+	if (overlap && current->pair_wake_ts)
+		overlap = max_t(u64, overlap,
+				min_t(u64, local_clock() - current->pair_wake_ts,
+				      WAKE_PAIR_MAX_NS));
+
+	return overlap && READ_ONCE(p->pair_nr_runs) >= WAKE_PAIR_MIN_RUNS &&
+	       READ_ONCE(p->pair_avg_run) >= (u64)ratio * overlap;
+}
+
 /*
  * select_task_rq_fair: Select target runqueue for the waking task in domains
  * that have the relevant SD flag set. In practice, this is SD_BALANCE_WAKE,
@@ -10117,8 +10210,17 @@ select_task_rq_fair(struct task_struct *p, int prev_cpu, int wake_flags)
 	}
 
 	/* Fast path */
-	if (wake_flags & WF_TTWU)
+	if (wake_flags & WF_TTWU) {
+		if (wake_pair_enabled() && in_task() &&
+		    wake_pair_core(p, prev_cpu, new_cpu, cpu, want_affine)) {
+			int i = select_idle_waker_core(p, cpu);
+
+			if ((unsigned int)i < nr_cpumask_bits)
+				return select_idle_smt_cpu(p, i);
+		}
+
 		return select_idle_sibling(p, prev_cpu, new_cpu);
+	}
 
 	return new_cpu;
 }
diff --git a/kernel/sched/features.h b/kernel/sched/features.h
index 8f0dee8fc475..ba2ee706e1e7 100644
--- a/kernel/sched/features.h
+++ b/kernel/sched/features.h
@@ -130,6 +130,14 @@ SCHED_FEAT(WA_IDLE, true)
 SCHED_FEAT(WA_WEIGHT, true)
 SCHED_FEAT(WA_BIAS, true)
 
+/*
+ * Place the wakee of a stable waker/wakee pair on an idle SMT sibling of the
+ * waker, when the two take turns and the wakee runs long enough after each
+ * wakeup to pay for sharing a core. Decided from measured behaviour, not
+ * from WF_SYNC.
+ */
+SCHED_FEAT(WAKE_PAIR_CORE, true)
+
 /*
  * UtilEstimation. Use estimated CPU utilization.
  */
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index c6337416d03d..4e68a22e9a05 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -3270,6 +3270,7 @@ static inline void __attach_tasks(struct rq *rq, struct list_head *tasks)
 
 extern __read_mostly unsigned int sysctl_sched_nr_migrate;
 extern __read_mostly unsigned int sysctl_sched_migration_cost;
+extern __read_mostly unsigned int sysctl_sched_wake_pair_ratio;
 
 extern unsigned int sysctl_sched_base_slice;
 
-- 
2.56.1

