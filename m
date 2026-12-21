Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826681;
	b=0tUI8yXV0NgUwKt+Ewsr9XYOPHWUhgjifq7jcdfqSaP/oho0tG3JFs8KcrALASMgXzdo
	 Fc0vqYzEraGLg4dES9xiR4OXepa1CvsQ0LwJg0cULmNf1juI3HE4osC7vwEUsNki6GDA8
	 TCZqB+jJKcWj2eciqcprX2ksdJKJDWVlDf4HgjxGm5wpGtVfdPLJIAy2DgUcybxIuxHqC
	 Jf+N2Zwg1N3Z6ngG+oPzQ1DaVTfCm40zR5wlAvtZtD2xSYQC4fr7VQT8Nw2zEoKdvrMPw
	 c4GyLTytLCLI0i1DoCxb2fXMfjUxN3gfJDTKhx2aaSaMGSMRwjV0LpYYRq7erFHBr5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826681;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iAyx+19s8lPu8YcLGlwM+s59Atq8nVWC+Rpd/XLu9U4=;
	b=idE53ZFw9UuBpxf4FIIt4DN8iN9pNLpt7aywmrg2gzOkQq9XYK0ZSkr/lvPbL3lj+/oy
	 lt10Wdiub/c0iRraeBvKfXZfkiYBJx7m3Jfbu4EDQnfDMuyWtMOHxNdlESefmuFqdKAoS
	 7sv4aAH3UWG4lXlWyoun2M17db68ozUYtimgb4llhxGMXvtinNHGxTcW6K0sIRI7lWnbn
	 wtcSRDgD97PR7Fl3ZYarfCgYSlnojaI4U9sz5ba+48vSd1UBKnDWprMaKXQvAS7pO4pCl
	 Yif+8YUECHEXM7aMcOYObBefVWmHoCPRFXD891nKChvaJ1jGJC/w1+b3lBzEcM76aww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="Ibvaur/c";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724A2606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 724A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ibvaur/c
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL10Ncv040580;
	Mon, 21 Dec 2026 04:17:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=iAyx+19s8lPu8YcLG
	lwM+s59Atq8nVWC+Rpd/XLu9U4=; b=Ibvaur/cfT2iJslePccSnL9wWeYj+D0+8
	FksQpmey77y1gtDDYzbaN4CbA9R2jVFtqnnqJjGktBb+ziH+Z35/gk+dGKPdvshz
	K9o9iUdemDcioie0bPJko1EWTFFkIsIqmFFTIJaoEecLsizqiYPYIARDCmZkDXOw
	yX/O1mG6eeYoDlrd0u+j+C7VsnwBsiuy9XG39IJiX4kIryENkiVVNnQ1qVJjKK4E
	5Junsc1rZBJC+cqiTOpBOcxIZYRnux+krpHXH+XRvIQH48v0oJJak9oo0UcX1Q+4
	ZRHAYJq86axWU4cVtBnzjEGCncG3U6zVHsYJK7+tqUMABmDJF8axw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uem8k2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 04:17:44 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL14KlM1943471;
	Mon, 21 Dec 2026 04:17:44 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvbfav-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 04:17:44 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL4Hh8d58393036
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 04:17:44 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B473758064;
	Mon, 21 Dec 2026 04:17:43 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5FAA858060;
	Mon, 21 Dec 2026 04:17:36 +0000 (GMT)
Received: from li-fdfde5cc-27d0-11b2-a85c-e224154bf6d4.ibm.com.domain.name (unknown [9.43.43.130])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 04:17:35 +0000 (GMT)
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
Subject: [RFC PATCH 4/4] sched/debug: Show wake-pair statistics in /proc/<pid>/sched
Date: Mon, 21 Dec 2026 09:46:47 +0530
Message-ID: <20261221041647.65688-5-vineethr@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfXyK6yHvapjJea
 OX4ic3/kes2YsJINFBtZzZrLu5LVaRAxYah7WBIOxFZ6zPrfGYaTTEz6kKeGs2l2qZcu8RVECqa
 vniqrQCt0iKDSHSzAgAsKObMLQIiueiRhy0UmA0s0oWE/9VhJ08fOCgpbXfUTD4MBk2OkrQvtJr
 idyXPlxj35BfXuU+uxLDyPpc39BZSuUFUIfDZJyU253m9sGmnzJJk4eSEPyzJ1U4S8ZO59V18fb
 iqADU6btmf7aXfarRLfp9ybpwLHFazAL43v0oy0J4ja1SFaonr/GqtPwAgyUXHH2PseTU5ebFVa
 tpTz2fPJRXLeFmSshm9ockW1QOn+PfurSnuDHr5CUnK1BhcJD2XHpKjFFfwjBWIrqo/D/fAyh6D
 vYfFrDfaOquNTqBqFG1wXqGVbPNoe2C9oPnI4Vv/tHHGylybM6Io+niP0UeLuYoQy6Nz0W6ytoU
 7HevVfoDkyHXOuH7GKw==
X-Proofpoint-ORIG-GUID: j8hPXFlDA87zoNKRhWOxUyBNp0RsQB3f
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b28a869 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=XIfxiNaQ4I8P_yk_K04A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX2KdHRHVfUbb5
 nbfhEeJVJfwoWMXwTNPaFxyUVOsklWvwSlgedwN7gSjfrw+bKJVvNPkAtIB59TrOT5sAIpNokbG
 CXkSsP6jACz6jRM6TgASvtbZr4Bnsv0=
X-Proofpoint-GUID: pEy2yNpr7xqD67rYsD_4TRXY3MuezJvm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210011

Print the per-task statistics that WAKE_PAIR_CORE decides on, so that it
can be seen why a pair was or was not moved:

  pair_repeat       wakeups of last_wakee in a row, up to 8
  pair_nr_runs      activations measured, up to 16
  pair_avg_run      CPU time per activation, in ms
  pair_avg_overlap  time the task keeps running after waking its
                    partner, in ms

Signed-off-by: Madadi Vineeth Reddy <vineethr@linux.ibm.com>
---
 kernel/sched/debug.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index 073957fba26f..84cf30775ac4 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -1503,6 +1503,10 @@ void proc_sched_show_task(struct task_struct *p, struct pid_namespace *ns,
 	__P(nr_switches);
 	__PS("nr_voluntary_switches", p->nvcsw);
 	__PS("nr_involuntary_switches", p->nivcsw);
+	P(pair_repeat);
+	P(pair_nr_runs);
+	PN(pair_avg_run);
+	PN(pair_avg_overlap);
 
 	P(se.load.weight);
 	P(se.avg.load_sum);
-- 
2.56.1

