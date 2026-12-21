Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826649;
	b=KfQjgkcyc/rSwoPdFqu3vtEA4MgWtdc2GCKeRn9kP0OHPfmYgpnNW7DcsgBiyyhk6pdp
	 DGYzQmRitWvxdIvi86TuwN7O5vLUodsPxHOKRWZc5YWfjXybfnJacT5O7TockvpQFnCOA
	 aqxryp60EFebVdn4zovMRoXkX7IbrrPmIp/aItBbtH2Gcs39H4hfcEC0ug1x+M9GwxA70
	 C8MD54QiAmuJub1JwZsE2vcRD8/MrxkqMr6AQDpvoOc3XhFaGNGCzws9d09DrroGOxZIU
	 Tn9kvgfCEksDkMtk3b3iFBw205hLRHbnCnVSV06ImxyQia9UEKT1geab0sV7QoBFqzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CWKQET95vMjYT1GysLykLrgPZKnlBNsRBD/dPqCG34Q=;
	b=FSXGWax7suCCc25RWExIcntmz6SP+kx3aAQ81uHzRJgSagGEPbBv7Ju+wjnHEHDKX5xJ
	 v33MRNqjFibyn0jMB/0448h2/R25wUgQyQu+5+QhlzzIJsl5UZfRyhRJTUpZvi8jy1VlD
	 BZfgv3G/tLItLCE5rCNgfngEjlT5og+EL44NrTjID2FSkzFMmd5OkYq2oe4I91IOFo90z
	 hx3vz5B3WEZkmvZPvOOQZJXTRaB9upP/LmSTq4LEYRnm1BTKi4q4NMeXYD3XO28HAgt51
	 Jn7TsIsQkwFAKCwFZ28ygx3STGCIVfvgV48H1blunAgL867weRJflwENZP2oAK3IGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=flF21lhE;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D207D606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D207D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=flF21lhE
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL10at02554438;
	Mon, 21 Dec 2026 04:17:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=CWKQET95vMjYT1Gys
	LykLrgPZKnlBNsRBD/dPqCG34Q=; b=flF21lhEtmhBRhgc3cwYKvMAjOjG0/xZX
	nyUv1jADjEDZCqXVGOMObiYi0EdsWr7x9PJM2gZMZRc6mRHwMZm2up8X9niwEUgT
	Q4cU9hPR/gpuz9gU1T0jP1BqG4Za5Il2rRxWumt5mn4vc7MGZbfd93EBaU5Xn+fz
	bgam8rNhAyC/3lWBQ5wUccfXDPqT/BpgNPZ10akkCOTj5p/NiwGbtD8B9PgzEwDh
	Wi1rPUb9BwhZUtgdrAEEQOM1/lAt29fnyBWKS+idPctuajybxSzoLuvH1zFCM6WF
	oPI/8fUXFhzQeNei/iOEtGXch6wRQEF9AUHrFxKsni5767TmqHXnw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpky22y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 04:17:11 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL14IUJ2548782;
	Mon, 21 Dec 2026 04:17:11 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pugp4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 04:17:11 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL4HAOl15598264
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 04:17:10 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 970BC58063;
	Mon, 21 Dec 2026 04:17:10 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 791905803F;
	Mon, 21 Dec 2026 04:17:03 +0000 (GMT)
Received: from li-fdfde5cc-27d0-11b2-a85c-e224154bf6d4.ibm.com.domain.name (unknown [9.43.43.130])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 04:17:03 +0000 (GMT)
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
Subject: [RFC PATCH 1/4] sched/fair: Count consecutive wakeups of the same task
Date: Mon, 21 Dec 2026 09:46:44 +0530
Message-ID: <20261221041647.65688-2-vineethr@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX6AJfeO226722
 9SKhmtuZpWvr9E2fckGymXF+xwErI229Z2A7J0TRqiSaS6t9onNeu+2Osuz4efO9j5g7mJcGIzN
 UTO5kc1G2U18JrLPTgKvyezlh6W618piJIVUL8LuS3gXt4o5LCfnlJmmfpz2CK1KYri835YYJ3z
 VThoEBsaZ5GK4wE2rTJ/2mT8FibCTg3jZrlOzHOhSaSQFkQXff+II3DjpKuqrdpEJxctqKqqWW0
 S1ZOsX+ScTaARhmTmXXC4EDPsIiwrxZmqqDkgdxr6ez6Uzo+K5yGRNxe5bNdSp+dEoP/csTcYg9
 wxqDbwM3dsnKfSAThTdSu1BfkAtvk/6A6BEMtMaDwUDSHv6Vg7wFMTm3vAlHoTGK3UT0qmzYBhP
 PYrpQeRppQqG80sR14NYRUCQDSpOTo72ITNH9h9QprtocLsb2bOfRPfcpAgbT6dpQ9sTzd1I1Fj
 IwR1NlnGKMIMmc0itIg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfXx6RexCBZ3gFj
 25V+XtH1WrBPE/PV2H3jlefVx0tXwivbSw+ZWo+WQCAHknvZy8bx/cDvl7tsTbAjMt9AjLS7LHf
 3YnMiPGMQM7Ax8NDbqr0DELiFque1YI=
X-Proofpoint-GUID: FzaO_yOSr8HEIXqBbimtlmiFcmVfJTY0
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b28a848 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=umMemEeWYS4Ug_DB05AA:9
X-Proofpoint-ORIG-GUID: _f5kHTHZjtKgA2y3WZXilqBMFzE_fMxh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210011

record_wakee() remembers the last woke task and increments wakee_flips
when it changes. This is useful in wake_wide() to spot a waker that
services many wakees.

The flips won't show whether two tasks have settled into waking only
each other.

Count how many times a task has woken the same task continuously.
record_wakee() keeps the count in a new task_struct field, pair_repeat.
The count stops at WAKE_PAIR_MIN_REPEAT which is set to 8. This
indicates that neither has woken any other task in its last nine
wakeups. A later patch uses this to recognise a stable wakeup pair.

Signed-off-by: Madadi Vineeth Reddy <vineethr@linux.ibm.com>
---
 include/linux/sched.h |  1 +
 kernel/sched/core.c   |  1 +
 kernel/sched/fair.c   | 10 ++++++++++
 3 files changed, 12 insertions(+)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 4b592b2ad58e..84fa8d72565f 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -876,6 +876,7 @@ struct task_struct {
 	unsigned int			wakee_flips;
 	unsigned long			wakee_flip_decay_ts;
 	struct task_struct		*last_wakee;
+	u8				pair_repeat;
 
 	/*
 	 * recent_used_cpu is initially set as the last CPU used by a task
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4d6353082339..ba2f34f70388 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4673,6 +4673,7 @@ static void __sched_fork(u64 clone_flags, struct task_struct *p)
 	p->se.sum_exec_runtime		= 0;
 	p->se.prev_sum_exec_runtime	= 0;
 	p->se.nr_migrations		= 0;
+	p->pair_repeat			= 0;
 	p->se.vruntime			= 0;
 	p->se.vlag			= 0;
 	p->se.rel_deadline		= 0;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index ea90e0c3d0ce..3422879cb573 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8555,6 +8555,13 @@ static unsigned long capacity_of(int cpu)
 	return cpu_rq(cpu)->cpu_capacity;
 }
 
+/*
+ * record_wakee() counts in pair_repeat, up to WAKE_PAIR_MIN_REPEAT, how many
+ * times in a row a task woke its last_wakee again. Two tasks whose counts are
+ * saturated, and each of which last woke the other, are a stable pair.
+ */
+#define WAKE_PAIR_MIN_REPEAT	8
+
 static void record_wakee(struct task_struct *p)
 {
 	/*
@@ -8569,6 +8576,9 @@ static void record_wakee(struct task_struct *p)
 	if (current->last_wakee != p) {
 		current->last_wakee = p;
 		current->wakee_flips++;
+		current->pair_repeat = 0;
+	} else if (current->pair_repeat < WAKE_PAIR_MIN_REPEAT) {
+		current->pair_repeat++;
 	}
 }
 
-- 
2.56.1

