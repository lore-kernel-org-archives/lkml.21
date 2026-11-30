Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005355;
	b=GBr02nFInMVlIleBA1xIER/dY6kSJZIHXlEFZI30qWjZ1VeEbMWVLoermGHW8xGaVN92
	 Ym37aSmzN44KBM1VwDv/rAJF6bewra50C9GXaAu2Ox/M/o+pQ7TCy2xtTFX3S2mGe8YpI
	 y/rcOkJOwmL5Pv3ShiioX/n5ERNtFTGTW8hftU0F6/ZfPB2/hL+bIO7wEZMCo0zi/clUI
	 LBKjNi9NuwGTIKlAQKmDTnz8J+bVVsHTZpjDKF9kzP8Zin/sigRdafZVd10J4SkPse1di
	 J5WammwQdJBs60tzPmakhDWlq9fFamPUuPS2b/WLHeL8X69XbDguAmsjiC8JeyggUDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005355;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WKDvBGF6N22wXNc0tRNrJsgkOzcs5cNd5sGwypWbJf8=;
	b=lIi/0iaC6hmD61KAqiwYLpLyAqWBPWWJ24K8pSpcjp6N39ZQTTWxi4SnIt7jR96hZBw7
	 Lll5mC3X5wzfWTog/+FnbpemYmKAzNnMg9Cc7ona+jkJ2ToWNkIfNgLn+v+8PtTdjMc/E
	 BB/59XyUgGXgNz8RiPFbUnMMa1tYix7Tw92zT7+RggVRT+vsriXVbPYPbLgpR8WNfOLSJ
	 iF7AOBHDyWausw4W/ZiRXNav+dBNTJT2wwSzinB+6iQLP0fzkUQ1r+Uxg2J82e1QwcwFc
	 D/kNHJKiKfTJJn9HxujYN4mk6n3Awhg4RHmgbj7NMMJ/fWiRGXac4Sq58f/FSs6Zrfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.219
Received: from out28-219.mail.aliyun.com (out28-219.mail.aliyun.com [115.124.28.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA5D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FA5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07772671|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0211419-0.000576809-0.978281;FP=13097804780155788798|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032106048;MF=likunyu@open-hieco.net;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kCwuiJY_1796005341;
Received: from localhost.localdomain(mailfrom:likunyu@open-hieco.net fp:SMTPD_---.kCwuiJY_1796005341 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 10:22:24 +0800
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
Subject: [PATCH] sched/fair: Initialize rss directly in task_nr_scan_windows()
Date: Mon, 30 Nov 2026 10:22:12 +0800
Message-ID: <20261130022212.3879-1-likunyu@open-hieco.net>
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

task_nr_scan_windows() initializes rss to 0 and then assigns
get_mm_rss(p->mm) to it before rss is used. Initialize rss at
declaration and drop the redundant assignment.

Signed-off-by: Li kunyu <likunyu@open-hieco.net>
---
 kernel/sched/fair.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index da0d9e19c457..a6ee29238e62 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -2453,7 +2453,7 @@ static inline unsigned long group_faults_shared(struct numa_group *ng);
 
 static unsigned int task_nr_scan_windows(struct task_struct *p)
 {
-	unsigned long rss = 0;
+	unsigned long rss = get_mm_rss(p->mm);
 	unsigned long nr_scan_pages;
 
 	/*
@@ -2462,7 +2462,6 @@ static unsigned int task_nr_scan_windows(struct task_struct *p)
 	 * on resident pages
 	 */
 	nr_scan_pages = MB_TO_PAGES(sysctl_numa_balancing_scan_size);
-	rss = get_mm_rss(p->mm);
 	if (!rss)
 		rss = nr_scan_pages;
 

base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
-- 
2.47.3

