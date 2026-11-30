Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027747;
	b=QFEymnJTa95giwDtLh92Y/WKYQHj8xMZXo/m9m/mx8xzMczPcIvKhaHQukGdo1tbTbKx
	 6ZJSx9+9Q+BpV+W0pWb9C3UHSLhKKBoeXq/QumqnZbg34hVJRZpmMeuPtmEnOIMcU3M/6
	 Ivz/3nQ3izh73pz2UgZCMOB2b9GRhcp9wMN8qOgcwSYNtVcGVjIxMbMUaE4x9Dhvs4IoS
	 URGuWaftqHAep0zklOTHELkpZEaz3DycuR+x3QegGv4GZ5heiygBVYZ7JgyiCZ2mPE6U2
	 qFKmh2z2932si6NAGNbXwkDM77VYmWxWM7xb/cbpDXveMbxmLWk0PNjneWXVLQ+p99w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027747;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ihFR+2yiGy4+VFu8DlVKPGx85a/RvgWrWHhuzjAqHiE=;
	b=z0FO8GfTcBFtjZEKlfzSLj3i+3LvUYb/vRfvKwJXtgm9L69LCPdMQvxbvn6MI1FhPD76
	 7dd4ed1DIRBa+TFlJIajRZfRFYm0GxL/QCbXraSMyL4CfwkKxWVofFf9Icok3Bz+RQXH4
	 xtboOT2vqAeV0Aiqgq1M4B7NPuvJBPook/GeaR96MUuqukv2HswlSR2VH3gc1yAD/1RKP
	 ZtCCa/xa0TP+xSv0l40XRVw/Cxxi7gSrg/j5FLPOqO/PbxVl2F4NP+IhlCzon5UN9Dp7n
	 ApS1DBpuckrmCfM8hmLR1Zbf4QudvhXJioQughyhVSG+bND+0f7+1qzrBiesCPAYSQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.75
Received: from out28-75.mail.aliyun.com (out28-75.mail.aliyun.com [115.124.28.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C7B606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C7B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07651866|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0112176-0.0354486-0.953334;FP=13610541338250220968|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=likunyu@open-hieco.net;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kDGZmYe_1796027734;
Received: from localhost.localdomain(mailfrom:likunyu@open-hieco.net fp:SMTPD_---.kDGZmYe_1796027734 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 16:35:35 +0800
From: Li kunyu <likunyu@open-hieco.net>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com
Cc: linux-kernel@vger.kernel.org,
	Li kunyu <likunyu@open-hieco.net>
Subject: [PATCH] sched/fair: Use atomic_long_sub() in clear_tg_load_avg()
Date: Mon, 30 Nov 2026 16:34:59 +0800
Message-ID: <20261130083500.5131-1-likunyu@open-hieco.net>
X-Mailer: git-send-email 2.47.3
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

clear_tg_load_avg() currently builds negative deltas with temporary
variables dl and dr, then calls atomic_long_add() to subtract the
cfs_rq's load and runnable contributions from the task group's shared
load_avg and runnable_avg.

Use atomic_long_sub() directly instead. This makes the subtraction
explicit and drops the temporary variables.

Signed-off-by: Li kunyu <likunyu@open-hieco.net>
---
 kernel/sched/fair.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index da0d9e19c457..5338ae9b5565 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -5370,7 +5370,6 @@ static inline void update_tg_load_avg(struct cfs_rq *cfs_rq)
 
 static inline void clear_tg_load_avg(struct cfs_rq *cfs_rq)
 {
-	long dl, dr;
 	u64 now;
 
 	/*
@@ -5380,10 +5379,8 @@ static inline void clear_tg_load_avg(struct cfs_rq *cfs_rq)
 		return;
 
 	now = rq_clock(rq_of(cfs_rq));
-	dl = 0 - cfs_rq->tg_load_avg_contrib;
-	dr = 0 - cfs_rq->tg_runnable_avg_contrib;
-	atomic_long_add(dl, &cfs_rq->tg->load_avg);
-	atomic_long_add(dr, &cfs_rq->tg->runnable_avg);
+	atomic_long_sub(cfs_rq->tg_load_avg_contrib, &cfs_rq->tg->load_avg);
+	atomic_long_sub(cfs_rq->tg_runnable_avg_contrib, &cfs_rq->tg->runnable_avg);
 	cfs_rq->tg_load_avg_contrib = 0;
 	cfs_rq->tg_runnable_avg_contrib = 0;
 	cfs_rq->last_update_tg_load_avg = now;

base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
-- 
2.47.3

