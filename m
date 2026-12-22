Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908768;
	b=kqAJc5sCzCfHwm+KOALg0EKea9xtJzpaWR7wvDC1s29GJacGW7acvzwv0500C2Dli5W1
	 tOAT8LpZ3c7KNvzc9JPHy/aemNWz87H7Z9dcLsf+fp4uojkWxtfxLv4bwRP4/4d5QuK0A
	 q/QSoTxuNb8+JnS9iq7WgxnEn5tKgPCcXLAA+aIlI5tsgLGzIzKGe7D+LOYr3+DASOOU2
	 RxXvveZ0o3ACaGYez27bx7voFaraogXhrTZe97BaxArvnc3eDbnIqFJUZbcJp7HAkHEvE
	 0ICXegn18tiBaKBlOtzjtbwkEcmef1xhdcEfOe8oAAniGEBWxEWn6uy9sOjHTiKAMJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908768;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=034q0syhea3ANZzIoUxONCcXvvCr/wHdaRm2MJKWKIg=;
	b=5YwQE97lm6GrsrFBfyu/+66AjYQIamh5I9wvgvQFeosS3X1yHgjm7ef1+oWvp3GgrHh4
	 27bOr1qADd17/LlN0hjh1AXhB9n/6o1dApEbhAnuRD0i6RSNd3lksyEZmgSHR7ifGe3NE
	 Q8QtoWSTcMDBRIPahuUZRDS9xC5NRCDRzbZg1kz+yHHy5uAbUQI5H/JGLYuKmOqqeEybC
	 9yIo19laAIuuDCAt0mcBXFSGJQFvTn21tInumMcBJYTY6vO6H6EGNW7nyzR3ybz9RxMEU
	 xRS/KJwJd0S8XntGgn2u8bQb71e8x40z2RH3aCv37yHVpanrdfyX53NV+nm3K8hRH1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C574A606A6AE
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C574A606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jtg3Q71Glz1c27m
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:05:06 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 1F1DE4056B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:06:00 +0800 (CST)
Received: from huawei.com (unknown [10.67.174.193])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgC3oJcP6SlrmeYdCA--.24101S2;
	Tue, 22 Dec 2026 11:05:59 +0800 (CST)
From: Luo Gengkun <luogengkun@huaweicloud.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Chen Yu <yu.c.chen@intel.com>,
	Tim Chen <tim.c.chen@intel.com>
Cc: Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	Luo Gengkun <luogengkun@huaweicloud.com>
Subject: [PATCH linux 0/2] sched/cache: Fix epoch_period dynamic update issues
Date: Tue, 22 Dec 2026 03:37:17 +0000
Message-Id: <20261222033719.3446273-1-luogengkun@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:cCh0CgC3oJcP6SlrmeYdCA--.24101S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ury3uF4fKrW3tFyxGF13twb_yoW8XrWDpr
	Z0gw45tw18W3y3Kw13Zw4xXrn5Z397Ja42g3W3Jr4xA345Zr1Fqr1jyr4fG3sF9a92krsF
	qFs8t397G3Wjk3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Y14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E
	2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJV
	W8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2
	Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF
	4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCT
	nIWIevJa73UjIFyTuYvjfUonmRUUUUU
X-CM-SenderInfo: 5oxrwvpqjn3046kxt4xhlfz01xgou0bp/

Dynamically changing llc_epoch_period at runtime currently suffers from
two synchronization and responsiveness issues:

1. Cross-CPU epoch drift: Because CPUs advance their local epochs
lazily using the current period for all elapsed time, changing
llc_epoch_period while CPUs are at different catch-up points leaves
their epochs permanently out of sync. This can stall cache work
queueing when tasks migrate across CPUs.

2. Delayed LLC scans: task_cache_work() caches a static deadline
(grp->next_scan) computed from the old period. Shortening
llc_epoch_period does not take effect until that old deadline
expires, delaying scans unnecessarily.

This series resolves both issues:

Patch 1 serializes ll_epoch_period updates, freezes all CPUs to take a
consistent jiffies snapshot, catches all runqueues up using the old
period, and then resumes with the new period.

Patch 2 replaces grp->next_scan with grp->last_scan so deadlines are
evaluated dynamically against the current llc_epoch_period.

This series is based on tip/sched/core (commit 225ee624ae3a).

Luo Gengkun (2):
  sched/cache: Fix CPU epoch drift when changing llc_epoch_period
  sched/cache: Fix delayed LLC scans after shortening llc_epoch_period

 include/linux/sched.h |  2 +-
 kernel/sched/debug.c  | 19 ++++++++-
 kernel/sched/fair.c   | 97 ++++++++++++++++++++++++++++++++++---------
 kernel/sched/sched.h  |  2 +
 4 files changed, 98 insertions(+), 22 deletions(-)

-- 
2.34.1

