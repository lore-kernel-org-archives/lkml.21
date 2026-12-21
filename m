Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826658;
	b=jP29el+NnsmrIrZs5HVhpJJy1qMkeJmAVdsRiVKuEx0HUn5q76TA0o5nBpmI7q5qWLFF
	 LRRFgTMPs8Paf3nFefMO9k3iMa/0pqCoZmj6/e82iXt3bKbZabu0lTta9LcZV4SZWvJjx
	 BE1RRvu9V6ZeM9f1RqPR6Dph4bSddLf5RhvK0qV/c7lnwtqOroBE5V4lIle6uQ5tWNhsI
	 4tKjSMxJizakFcZGSDBgDe9r4h94vxi8iJvfCPlnCzcSJyBh7pao190yL/pi7u/9Ei5jC
	 0xTmykv8jA4jXwtEg9TZ0qnpZxEQ/kY/b7lGpQf9OQ2xklYv0wwgPxMu5BkcP3u3FmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=do4r1V31gC6QBQDgEvXQWsP1tHLotdU3aQjJLW04nv4=;
	b=SFJbgIcS6laEZeUGOZnx0vQehbwEvNeacBg9uiYBt850dDcJuMMqU6jfNWNPBZvV03QP
	 n5y4Q6cT4xq43jeoA0E6GpQRoTun85TM7q54UgzCXfEJM4FuuuP4twrP+0RJgOP6QoN5a
	 IO85z/s30Cg+RjWNub90vDA4X5VUZBJeO9AyoT+WwlF5aUOGI4cizRb9aRqNGURvy03O6
	 VBzWGsi+lWagkGwGbSodvMBbevrBh3Srl4wgeObzUivbAArEgyF9e2MBwlcHIqrak5ri7
	 y6bdZiBSy0hnr4oHxTDaZt+PyPjbku35I4cN/T1nuIMf4wAHYUcepPgUUv+Hk9QUBiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OPLZtnFq;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF207606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF207606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OPLZtnFq
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL10BuA112998;
	Mon, 21 Dec 2026 04:17:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=do4r1V31gC6QBQDgE
	vXQWsP1tHLotdU3aQjJLW04nv4=; b=OPLZtnFqUuKm/pmiH6e8NNrsE0oTYXuG2
	oWTDWdW6cI6KTVDq4OyfcztNXFoGLoDprprQV3zd+XDPlN+gl+ws9TO3Khjco+sr
	4e4nDNU01Ms5jHcfeHWAiWudCrvYpjElJ5z8cT7a+5cNRVNCual1krEbzeaVld54
	9Dcu18WZDD+6VYTyfZElC3Qa1eyT3jZHawCoTsvOnpUiz3j72hgOlNR9fMolxTKh
	DN6f/SypVK1ef6NOJmbnKK2ohjT28oFTk8sVsmpY2KpsLdTjqJ3+G+IJhqg1DU9R
	8E60imwg+gzw/hi6DNnnyTrUvZm1xb/j8T8EjjY+H1xex/8d36yqw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp4y1ky-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 04:17:21 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL14KlH1943471;
	Mon, 21 Dec 2026 04:17:20 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvbfa8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 04:17:20 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL4HKY819202730
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 04:17:20 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DF1C65805A;
	Mon, 21 Dec 2026 04:17:19 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C85B15803F;
	Mon, 21 Dec 2026 04:17:12 +0000 (GMT)
Received: from li-fdfde5cc-27d0-11b2-a85c-e224154bf6d4.ibm.com.domain.name (unknown [9.43.43.130])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 04:17:12 +0000 (GMT)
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
Subject: [RFC PATCH 2/4] sched/fair: Track the CPU time a task runs per activation
Date: Mon, 21 Dec 2026 09:46:45 +0530
Message-ID: <20261221041647.65688-3-vineethr@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX/qy+BCIieVnZ
 aOeBlVFPFFW5qd1TeZV9CBuh2BL2R7FwrnyI2vK23Iz+xFYX2i81PB2rba2w0m7ZHgo/zc9w+I8
 yO4wrESHBnON2jAQq/0rFkSp63tdPxk=
X-Proofpoint-GUID: RT7K0FERsxaJ40CNgchVpy0mVEApXtTc
X-Proofpoint-ORIG-GUID: 7O59yllfdNwKhe1kmO6DjM9VFLjOdgFL
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b28a852 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=BrRVPuqsSlQgxLYcShsA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX9N0fYbnN1cSG
 /KAhy4C2m7Hj30WBx79fC30wDk2KjkTM+0KYVDoqxbZdh++7BZIyyjU/6idudHpjMx+gQjQESKE
 yLHT77LMHtaBAzfhtwHnwvAftrJm4EjwXPfLlUJikgiJeS5Bru8A16Radmx0sYJ3X1Oh85XtkTc
 ysWpxDhX0tXubbkAA0iWS/APij3BpdlYWL1g873cHQaxEclg9m/BIVGDwT9H7RElIoAZOb+HEEa
 w4tMAwaz5UKGOTqau1bPg/wNsopl14w/7EGQKpAHu/LDFLEYDXd8vSg5ODo8IkE1qTcrOFMa+Jf
 MhYW+fm355F410CDPQmJtVE0Y9GntqFhKPJdhzKtY7Bl+1VRBAaRP5ojU7XDi35pOuTZqkMe2QX
 K67Rnafz8D+pfofFwhFXyPoZxZqd4ird3ROKyd0feif5uS9ShDcxfzMTrryOcBhbtbiM/qQYV3V
 5HkyeuiLYoNYbbuo17g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210011

The decison of whether a wakee should run on the waker's core depends on
how much work the wakee does once woken.

keep track of per-task average of the CPU time a task uses per
activation, from being woken to blocking. The first activation of task
after fork is skipped as it contains thread's setup.

Samples are capped at 500us and the average leans low. A single long
activation hence cannot make a short-running task look long running.

The average is kept only on SMT machines with symmetric CPU capacities.

Signed-off-by: Madadi Vineeth Reddy <vineethr@linux.ibm.com>
---
 include/linux/sched.h |  3 +++
 kernel/sched/core.c   |  3 +++
 kernel/sched/fair.c   | 47 ++++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 52 insertions(+), 1 deletion(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 84fa8d72565f..83ec25e09439 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -876,6 +876,9 @@ struct task_struct {
 	unsigned int			wakee_flips;
 	unsigned long			wakee_flip_decay_ts;
 	struct task_struct		*last_wakee;
+	u64				pair_last_runtime;
+	u32				pair_avg_run;
+	u8				pair_nr_runs;
 	u8				pair_repeat;
 
 	/*
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index ba2f34f70388..b9d9858e6a8d 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4673,6 +4673,9 @@ static void __sched_fork(u64 clone_flags, struct task_struct *p)
 	p->se.sum_exec_runtime		= 0;
 	p->se.prev_sum_exec_runtime	= 0;
 	p->se.nr_migrations		= 0;
+	p->pair_last_runtime		= 0;
+	p->pair_avg_run			= 0;
+	p->pair_nr_runs			= 0;
 	p->pair_repeat			= 0;
 	p->se.vruntime			= 0;
 	p->se.vlag			= 0;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 3422879cb573..061a8f553a10 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8368,6 +8368,48 @@ static void dequeue_hierarchy(struct task_struct *p, int flags)
 		update_cfs_rq_h_load(group_cfs_rq(se), se, cfs_rq);
 }
 
+#define WAKE_PAIR_MAX_NS	(500 * NSEC_PER_USEC)
+#define WAKE_PAIR_MIN_RUNS	16
+
+static inline bool wake_pair_enabled(void)
+{
+	return sched_smt_active() && !sched_asym_cpucap_active();
+}
+
+/*
+ * With low, the average follows the samples down quickly and up by at most
+ * 1/8 per sample; without it, up quickly and down by at most 1/16.
+ */
+static inline void wake_pair_avg(u32 *avg, u64 sample, bool low)
+{
+	s32 diff;
+
+	sample = min_t(u64, sample, WAKE_PAIR_MAX_NS);
+	if (!*avg) {
+		*avg = sample;
+		return;
+	}
+	diff = (s32)sample - (s32)*avg;
+	if (low ? diff < 0 : diff > 0)
+		*avg += diff / 2;
+	else
+		*avg += clamp_t(s32, diff, -(s32)*avg / 2, (s32)*avg) / 8;
+}
+
+/* @p blocks: account for the activation that just ended. */
+static void wake_pair_sleep(struct task_struct *p)
+{
+	u64 runtime = p->se.sum_exec_runtime;
+
+	/* The first activation after fork includes its setup: skip it. */
+	if (p->pair_last_runtime) {
+		wake_pair_avg(&p->pair_avg_run, runtime - p->pair_last_runtime, true);
+		if (p->pair_nr_runs < WAKE_PAIR_MIN_RUNS)
+			p->pair_nr_runs++;
+	}
+	p->pair_last_runtime = runtime;
+}
+
 /*
  * The part of dequeue_task_fair() that is needed to dequeue delayed tasks.
  *
@@ -8388,7 +8430,10 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
 	update_curr_eevdf(cfs_rq);
 	update_entity_lag(cfs_rq, se);
 
-	if (task_delayed) {
+    if (task_sleep && !task_delayed && wake_pair_enabled())
+        wake_pair_sleep(p);
+
+    if (task_delayed) {
 		WARN_ON_ONCE(!se->sched_delayed);
 	} else {
 		bool delay = task_sleep;
-- 
2.56.1

