Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494180;
	b=GY+G8XJFBZb2ExUCeoG+y8s4dTVyEK0cDOGUwSEAh9N/ED/rBtflOzIdOTFWS3y1KD+z
	 +XTTWOlgNSQuBRdtOU56CmZsfRHmV0+pcdLGKGuBKa7sekPauEQ0imuZyJQuk6gyU0q+C
	 I3w7m365D5J5TmKmMWZ8CBXco3gYbhcHXmAEm1UR7nbmenEg7p5+KkXl+nvooRSp/ypuH
	 QsnZXyqJ2O1IlL/1JCgeO62/6YpQaMthaKVR990ZoS1HLEDHTbVTrVYv8qrYedjARCuiM
	 CWjXkblUenRshiYWAvqHS4EvKDyfkBSJoghw7bLFHsIB+pNOH+RIY6FkgZYuNoyaWMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3MrLID4IDmvMTThz580OMZ4VX+MJOVxRa9MLKilQwe0=;
	b=HDMnwSzQUQueSxnVnRuRxzT/R478pcJNbW3cu6mpEm4ezj1pjqyuNGe5OGRQY1dmd9nY
	 LFxJklMpJV4I/HHqzLyO96DGFUTk9imFXEkYzEF/5ueuGd2lsycHe/W6BtPAPQcf4GoLB
	 R633npv3Avz5L3WNajifTpXRYYQReswmHbO2SHxBQq7k/jokPtZRLmte69bENJkXaCzVV
	 nTBUHUYDGXv4YgmjEA1tBsnzlspFQv3VWN0mAcnWZMn95JxAaZWAJFL/2DEcSSWo700wW
	 lAYQtUC5rEE/IMMeiJiYpW28wwJq6ZRC2aJNP6/9Ft28LsIt4Uj4y2iPBm13tTX1bXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxUxOS3v;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25FC606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E25FC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxUxOS3v
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so220233a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494179; x=1798098979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3MrLID4IDmvMTThz580OMZ4VX+MJOVxRa9MLKilQwe0=;
        b=ZxUxOS3vuZiKO/PMoXHl43qW+b+Xe5uXXg5oSewfgr7WqEx8n8GJbsZNGvjBxRT+On
         u/2Psy9tbfBWHyI2/OqKDaqFfWf4uGp3AhTDoXcHe6eE2o3ngATQaebAXN2bgkdqNW70
         bkzRKyqSI1Pt1OvWv3vWDTHRTaJgm/7AwwYdAgmN1pQOK+FL603NjkK0+PeGIQqxq9lI
         cJl9au1ss+dT6F1dXJ1DZDaUErw7vUveEfEUDOt7hHBqonPJQQXXjZxgvf7/+ZkC7jnV
         B+DCo+NMuDKFT1PKSeVkGmK91FjtmO44ivJ3oC4zzDjSWBoCyfkmCLXjT7VCtfvSaHlE
         Qlhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494179; x=1798098979;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3MrLID4IDmvMTThz580OMZ4VX+MJOVxRa9MLKilQwe0=;
        b=qNaM+HrqcRLiqXhO9mBpNF27Hg6v9aHvGNJYWbPYu6sFN8MIkmYJy4zblQneV7zeKN
         VBShNP0bXVBXOadkyKaY0xg0eUeFjb/2Tmsll/UoCBRs1etUP5oPZhD4nD2tgKbUDak9
         Eoekjif9ClRlhrdq0FQyEz73JCNYA2xdGrly7yHcm+bsH1GOQ95wzsy7Ob5IG5KGmBHC
         c2NjUrrEsEtFpN3lRJTjazj5Xqqj+VzNOH2b+lbu/5kZHcO61mlPIJhitd2ouGQpEEJc
         d8uPvjAhmIwWmYu53rdpYoWsVjKPbglnC3vkDSZIdYILA2W5jKt1XjKHbBzjddgGSWaY
         3yVA==
X-Forwarded-Encrypted: i=1; AL+hErFf80ZS5fKUDQyfJFo5NnNL0pvgkOFSpnGmeHVcr0mfFsNzS2ZnXF0qw+lJlDDZfvwdODUYS0InGFPAd+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd5af2Uth3f6AasvPrdVVaXGsvfXK2uI2Z22jrEBQ9AWPVhPiy
	QKphBbYIcmaF2jTL9AXULt7cTnqT4TR33X/EJZkqv/gWkZqhENrDpYO/
X-Gm-Gg: AZFdTZePtheW1e59GQHZ6/eWqG73+B8dkQtKxCqwjdmwMErxgv0Slxi8xn5oS4RaXqF
	9MGi5mwD7bqUnQ0MEEVRExVgKkmBn8CWUN1N+8eAsedzbvAyqzKCDOt0HKEixmzjgLy2a4elKz7
	fl1F6QCABzCr3p2xUvmNGHQrtiU6X187zbMKJz8Mj+GWtL1QLjb1RnZIEbiV/BPJnydZmnNLEq9
	Xr69QOhVR2pIfpXdLLpD8+0Nhs2eDI9kvUaBKcPHU2Yj5f5DRgVOsVbPbnphOSA1GVJhe0sj2DR
	zBm6wRGSIRBMB/Jkcdb3jDypa37H8QjMhzK4vIKLQ/EXrQvIedWjoTqzmlXuu2xqN/Y6Rg+7pRC
	w06af/PvKW1vLhh1lJCFjivCBo16OfdUPI0R2CxEs8lEDEaZ5c8aylruUu5iox2hMwFuhxWi/1M
	rT2N+ji9chTei5CbKFH1tIijZ6b5DWYiYNkhfGokBuOXHiGL/3JznoGOsyvSXRT2HxXqNLWBqki
	aD6bf6DrkNyYfg58B63lpPe/JpJwccxcTFdb3v3oSi1ZNd5E6nsIGtgNK7bfM0nlnsnHEIWpAcR
	ec1uHKRL8+CZ3vzXMfojxCmSaweMjz7IYWlcXisss93YPdTHotBiDlcaX+eZ
X-Received: by 2002:a17:90b:590d:b0:3b4:691:d073 with SMTP id 98e67ed59e1d1-3b9701eb56bmr790858a91.55.1797494179180;
        Wed, 16 Dec 2026 23:56:19 -0800 (PST)
Received: from iris.. ([36.24.96.102])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm1888469a91.3.2026.12.16.23.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:56:18 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>
Cc: Lukasz Luba <lukasz.luba@arm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] powercap: dtpm_cpu: Move freq_qos_add_request() out of RCU
Date: Thu, 17 Dec 2026 15:56:08 +0800
Message-Id: <20261217075608.3828158-1-xyangxi5@gmail.com>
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

__dtpm_cpu_setup() calls freq_qos_add_request() inside an rcu_read_lock()
critical section. freq_qos_add_request() calls freq_qos_apply() ->
pm_qos_update_target() -> blocking_notifier_call_chain(), which acquires
an rw_semaphore and may sleep, triggering an RCU read-side sleeping bug:

  BUG: sleeping function called from invalid context at kernel/locking/rwsem.c:1573
  in_atomic(): 0, irqs_disabled(): 0, non_block: 0, pid: 94, name: busybox
  preempt_count: 0, expected: 0
  RCU nest depth: 1, expected: 0
  locks held by busybox/94: 2, on CPU#0:
   #0: (dtpm_lock){+.+.}-{4:4}, at: dtpm_create_hierarchy+0x1c/0x100
   #1: (rcu_read_lock){....}-{1:3}, at: dtpm_cpu_setup+0x197/0x3b0
  Call Trace:
   __might_resched+0x13f/0x250
   down_read+0x19/0x160
   blocking_notifier_call_chain+0x26/0x60
   pm_qos_update_target+0xcb/0x180
   freq_qos_add_request+0x6c/0x90
   dtpm_cpu_setup+0x1ff/0x3b0
   dtpm_setup_dt+0x37/0x90
   dtpm_for_each_child+0x53/0xb0
   dtpm_create_hierarchy+0x77/0x100

Read table[pd->nr_perf_states - 1].frequency into a local variable under
rcu_read_lock(), call rcu_read_unlock(), and then call
freq_qos_add_request(), matching set_pd_power_limit() in the same file.

Fixes: e20b7a8172b5 ("powercap/dtpm_cpu: Use new Energy Model interface to get table")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/powercap/dtpm_cpu.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/powercap/dtpm_cpu.c b/drivers/powercap/dtpm_cpu.c
index 21355db..fe8db6f 100644
--- a/drivers/powercap/dtpm_cpu.c
+++ b/drivers/powercap/dtpm_cpu.c
@@ -196,6 +196,7 @@ static int __dtpm_cpu_setup(int cpu, struct dtpm *parent)
 	struct em_perf_state *table;
 	struct em_perf_domain *pd;
 	char name[CPUFREQ_NAME_LEN];
+	unsigned long max_freq;
 	int ret = -ENOMEM;
 
 	dtpm_cpu = per_cpu(dtpm_per_cpu, cpu);
@@ -232,10 +233,11 @@ static int __dtpm_cpu_setup(int cpu, struct dtpm *parent)
 
 	rcu_read_lock();
 	table = em_perf_state_from_pd(pd);
-	ret = freq_qos_add_request(&policy->constraints,
-				   &dtpm_cpu->qos_req, FREQ_QOS_MAX,
-				   table[pd->nr_perf_states - 1].frequency);
+	max_freq = table[pd->nr_perf_states - 1].frequency;
 	rcu_read_unlock();
+
+	ret = freq_qos_add_request(&policy->constraints,
+				   &dtpm_cpu->qos_req, FREQ_QOS_MAX, max_freq);
 	if (ret < 0)
 		goto out_dtpm_unregister;
 
-- 
2.34.1

