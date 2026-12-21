Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826647;
	b=bemoajt5PW1x7N4VWezrPkLhXhSN3AKIRstKgdKqIYvGoTOaOyk9KP3Nj/luKsHN65/n
	 d8m5+o8lSUC0F8Wrvb1qLHXwSaZAfQSsv2gewiPczdp1TjXQ4h9YDBawiV31nD1pqL3Yq
	 jalwCAMdeGPn3xsH905OjjFaqCzWw5wbNSIU9VuFA9KWokxftCoRBfI+uu3YUK02Fl9by
	 0ZXFVW7nAyBojjWN6W4c6Cyzudf1u5BuNjZ7l1BM+Om4M9i11co9zF1KTkQPRcxk31ia7
	 ppCb2hURahQtWylEvEoWTbXIyZs0y0kYoQwN+WMWsHGFmYTLD2lLDqAMkGk2BeigDUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826647;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lcy6jw/yXsFBzIW2UVYj/wgX57JWMvHbpsJc5o4oZos=;
	b=xO9U68+s0ifFdwJTElW+AC9/CW+9o6Gx0fO07MRKCGeK7mamH/k4R8xJOgRzQfreOOCU
	 TU+B6Q9aE1Tulf3Y3TW29LZcMYCUukUO8MZEBG7fNRqKBkfaFOiyVzkuke2tohvtHnPxv
	 G2wWKQzUwCaBXGCcfWpdL0va0BBB5CP9coAIpnPA5QcTpBJsPFwTfQeokYarlC1n6uexX
	 LYAp1Ygqu/yk/5zzCZT3g6cOZPeVwG1/r6cTZt1FiOsnuPcimrf+EDmG04l/alvVw8v4M
	 Zh7tLwVs/i9yd4PpP5xGa2JAHm0gWBIWZXfD7RY0S7/U0Y4YSh/uW5GN1uCANWXSRbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZqX36Loo;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2914606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2914606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZqX36Loo
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL10ACY112990;
	Mon, 21 Dec 2026 04:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=lcy6jw/yXsFBzIW2UVYj/wgX57JWMvHbpsJc5o4oZ
	os=; b=ZqX36Loo4bP1qcWAP7oYJlu6oO7preT3w2yA5sdjJmDlVnKFTpbqX4Azm
	eX/T5BjNU3isgXJTw7b2oL4NZoiKyNFrnzplQTJyQp8Ry40EdJ1HHkKiuuuVFS88
	YpKjbLxSiNIpiYGf918zBmndezK5rM54Hb+vOrgB26dFNiIHF3FqYaEuNe/Fgnrl
	vm0ohK993aBg4Apf7DGwk6KwI3sS2t87nrxr78rTpJXYXvH4iuaNfLadMSGBgxfW
	WnPwPwQJhLiRTsbUEZFzNgzCBGtsqZuXoCtKOxTUQ9aTHU7cceP8SLXQ4oRKMfWy
	/DweL8VUOrclug8FUuESOoIBnVGhw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp4y1jx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 04:17:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL14K591557687;
	Mon, 21 Dec 2026 04:17:01 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffu6rb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 04:17:01 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL4H17S32178816
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 04:17:01 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EBFE258056;
	Mon, 21 Dec 2026 04:17:00 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EE6FD58060;
	Mon, 21 Dec 2026 04:16:53 +0000 (GMT)
Received: from li-fdfde5cc-27d0-11b2-a85c-e224154bf6d4.ibm.com.domain.name (unknown [9.43.43.130])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 04:16:53 +0000 (GMT)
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
Subject: [RFC PATCH 0/4] sched/fair: Place stable wakeup pairs on one SMT core
Date: Mon, 21 Dec 2026 09:46:43 +0530
Message-ID: <20261221041647.65688-1-vineethr@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX8T9QFLsAduXv
 kPNXnvgz/scb4OHKW6pxp/0QpDlLfB2u/UA93gW7Pd2SPKQ4qIfixw+bvr62AU9A9fXyi69HbNG
 RkFiYOztEGRTRcrfKvlbDYu0EMPxjpg=
X-Proofpoint-GUID: ondBXSvP1j64roxytYZdBzREYgtYNgL8
X-Proofpoint-ORIG-GUID: teKAEaBZCaEg7fWimAwZB6LExp3dnaW7
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b28a83e cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=zr4Xfd_Jrjy8IBgG3Q8A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX9+SVkBdliQAt
 pOU3i+Vdlh7BxJYNKvUSkfLrTnf/2K6aYFrE8/hZGFYBjA1a7z+C3dViiR1aBHrqCnpulIbwkui
 Zt3jYNSFKbMZv8cMdtkQ+PTAlwB9aCEUIW51DxagrR5D+nP1zvLHL/8gvAdUHuSVmiA7c5lE3MH
 wamW9jOzyltbu58lkQkGonW22jmGLMPyh9BXjKLT2GnFrgO2V4b0F60difuRu+TgZoB/zZ426P+
 AWajPKAM31EBP3AdXdEqtcimj38EcVcF5nvqP007FPR4eW48Hv2zUDLXvT2BXuvJyHWrdhN7ISr
 9zhavE5/YF/NFEmjZYVV1SavixIbScHDbDZP/6PfOSzeRe+w9dH+xiiXqKQyBEvS6xK/FO2iVZI
 sulSe2mKpSpvEoCLo08NPLUTI4kEEeHpqzu/DWSSnVR4rssR21kgQKN/69nwk029au52TYqkNCv
 o4TaYJP79iVMZGwzrbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1011 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210011

When two tasks hand work back and forth, running the wakee on an idle
SMT sibling of the waker lets it read the handed-over data from the
core's own L1/L2. select_idle_sibling() does not do this: it keeps an
idle prev_cpu, so a pair that starts out on two cores stays on two.

Sharing a core has a cost too: until the waker blocks, both tasks run
on the core, each slower than alone. This series moves the wakee to an
idle SMT sibling of the waker only when:

 (1) the two are a stable pair: each of the last nine wakeups of either
     task was of the other;
 (2) they take turns: their utilizations add up to at most 1.25 CPUs;
 (3) the wakee's average CPU time per activation is at least
     wake_pair_ratio (default 4) times the waker's overlap, the time
     the waker keeps running after waking it.

Patch 1 counts consecutive wakeups of the same task, patch 2 tracks the
CPU time per activation, patch 3 adds the decision and the placement
behind a new sched feature, WAKE_PAIR_CORE (on by default), and patch 4
shows the per-task statistics in /proc/<pid>/sched.

Below are the numbers that were run on Intel Xeon Platinum 8260,
2 sockets x 24 cores x 2 threads.

producer_consumer:
-----------------

iterations/s: higher is better
case       load       baseline (std%)   patched (std%)   compare%
unpinned   -l 5          1.00 ( 0.65)     0.91 ( 0.13)      -9.49
unpinned   -l 64         1.00 ( 1.99)     1.08 ( 0.77)      +7.94
unpinned   -l 512        1.00 ( 0.52)     1.42 ( 0.64)     +41.87
unpinned   -l 4096       1.00 ( 1.04)     1.26 ( 0.47)     +26.40

consumer time/iteration: lower is better
case       load       baseline (std%)   patched (std%)   compare%
unpinned   -l 5          1.00 ( 5.38)     0.33 ( 2.41)     +67.46
unpinned   -l 64         1.00 ( 1.22)     0.47 ( 1.06)     +52.83
unpinned   -l 512        1.00 ( 1.23)     0.30 ( 0.92)     +70.11
unpinned   -l 4096       1.00 ( 0.77)     0.37 ( 0.68)     +63.30

perf bench sched pipe:
---------------------

usecs/op: lower is better
case       load       baseline (std%)   patched (std%)   compare%
process    4B            1.00 ( 2.82)     1.05 ( 2.17)      -4.75
process    4KB           1.00 ( 2.15)     1.00 ( 3.52)      +0.04
process    64KB          1.00 ( 2.02)     1.00 ( 1.52)      -0.10
thread     4B            1.00 ( 2.93)     1.05 ( 2.99)      -5.04
thread     4KB           1.00 ( 4.60)     1.05 ( 2.89)      -5.11
thread     64KB          1.00 ( 0.84)     1.01 ( 1.68)      -0.85

perf bench sched messaging:
--------------------------

Total time: lower is better
case       load       baseline (std%)   patched (std%)   compare%
socket      1-groups     1.00 (12.60)     1.09 ( 9.94)      -9.38
socket      2-groups     1.00 (14.14)     0.98 ( 8.73)      +1.60
socket      4-groups     1.00 ( 0.71)     1.00 ( 1.02)      +0.22
socket      8-groups     1.00 ( 0.58)     1.00 ( 0.50)      +0.17
socket     16-groups     1.00 ( 0.44)     1.00 ( 0.24)      -0.01
pipe        1-groups     1.00 (18.85)     0.94 ( 6.64)      +5.69
pipe        2-groups     1.00 (22.09)     0.98 (21.58)      +2.25
pipe        4-groups     1.00 ( 1.27)     1.02 ( 2.92)      -1.79
pipe        8-groups     1.00 ( 1.01)     0.99 ( 0.78)      +1.10
pipe       16-groups     1.00 ( 0.41)     1.00 ( 0.48)      +0.21

schbench:
--------

p99 latencies (usec): lower is better; average rps: higher is better
case          load    baseline (std%)   patched (std%)   compare%
wakeup p99    -t 1       1.00 (18.11)     0.67 (32.71)     +33.33
wakeup p99    -t 12      1.00 ( 4.56)     1.17 ( 7.81)     -16.67
wakeup p99    -t 24      1.00 (51.23)     1.19 (31.02)     -18.75
wakeup p99    -t 48      1.00 ( 3.48)     1.04 ( 7.85)      -3.52

request p99   -t 1       1.00 (11.38)     1.03 (14.72)      -3.49
request p99   -t 12      1.00 (12.20)     1.01 (11.25)      -0.90
request p99   -t 24      1.00 (13.40)     1.01 ( 0.71)      -1.24
request p99   -t 48      1.00 ( 0.58)     1.00 ( 0.17)      +0.00

average rps   -t 1       1.00 ( 1.99)     1.04 ( 2.18)      +4.38
average rps   -t 12      1.00 ( 2.91)     1.00 ( 2.10)      +0.10
average rps   -t 24      1.00 ( 4.46)     0.93 ( 6.99)      -7.00
average rps   -t 48      1.00 ( 0.57)     1.00 ( 0.25)      -0.29

Madadi Vineeth Reddy (4):
  sched/fair: Count consecutive wakeups of the same task
  sched/fair: Track the CPU time a task runs per activation
  sched/fair: Place a stable wakeup pair on one SMT core
  sched/debug: Show wake-pair statistics in /proc/<pid>/sched

 include/linux/sched.h   |   6 ++
 kernel/sched/core.c     |   6 ++
 kernel/sched/debug.c    |   5 ++
 kernel/sched/fair.c     | 161 +++++++++++++++++++++++++++++++++++++++-
 kernel/sched/features.h |   8 ++
 kernel/sched/sched.h    |   1 +
 6 files changed, 185 insertions(+), 2 deletions(-)


base-commit: 225ee624ae3a8f070d51f99429a895faa3de765c
-- 
2.56.1

