Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869700;
	b=ZtWls0M2VhqB7LPLgjBJXAOcDwJwA1oRoAyz4LPF5ZZfu+R8EdLcarOYlaXP3DL7/3yd
	 mwOsCls7xvWmMfe8laIP5Ehe6AVUootk3kRZdOkJ5yueROsOxdXDG5ctEpas9k933eQbH
	 U/sFS4ROFSbXz1hAXrEeawp8RP0ZwySLiGrX7m8asX4sDMAkdpFtIRf6+rFS7EUADNtSp
	 FhSTMF7YGdqDMgkubWt0VT5kf2p26Bqgfn/kiwbbXxRQUak9xicUAWBE1yMprxeV0netN
	 X3IBSt25IW7VIY1Su/4+WAGBHbq3tEoHnC6rtfMHDgIqk2JlV3UQg4zNCnck58RpX3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N++3u5O6MneBFBlRBpDZPp4WqsKPeqamGm0u4MnIdYU=;
	b=t3Izx/vqZLmyhbOMIsfBFzGUa4yrVvLK3TugGzQN0XwVX53+oKiRG+UvL2OBpTQHuWyJ
	 AX3gZGp6y8CJzUZBLxfoVS5e5ahfOnfGiFc4/42f4LK8q8gtpIxo81NAmb8sU1ZqXOs+X
	 sLrr3+aRfJo9ThID5RdW/24u6OyhZBJUtxNVdaRRT+hLyj91qqAGDE0LGyohXoPYoJdWY
	 FdAsQI/Ar0NfGgO9Wi48fX6Cwj4fneL4K8CiFN3Aivo8Qzj1z6259TkQw9D5UuBuWEsRV
	 P9etRWpZ3xqwA2vt6picaLMpJwDYiGIpXi4UbL1fq70d/ywIMewk/KBoqPhbgvq/6YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ZxCqI4Np;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655C0606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 655C0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ZxCqI4Np
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921d1820958so5499066d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869699; x=1797474499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N++3u5O6MneBFBlRBpDZPp4WqsKPeqamGm0u4MnIdYU=;
        b=ZxCqI4NpeWkNBYqkpfN/eX9ITa4W1DgZFkQGHYtpcTe1/pDPi/g3eu87vgZ5EwbFru
         SFL8M57uS4gATcU6k6tIe1vSts4v73Oy0YWvhsd9weLQsQx+ahHaBW9As9lIrJcoW4wb
         L6QtZuem0NyF0Qv2Ijq5SNvef7krbxxiA64zLkZ5/ciT6i2HFnOUC+ZH6z28RKsLB5GF
         0bVFSycezGiwxoc82RogIRUUDb92HEJALTbsizVxwmNldXRtMF6hadPvLFAkLIaFgoG6
         DXJpC5lwNkgcWSp6U2GtVJL0F0fHfyAYc5VT6uisqKwUfwZDzCBcZrfmByiHM2vIKxN9
         vUqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869699; x=1797474499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N++3u5O6MneBFBlRBpDZPp4WqsKPeqamGm0u4MnIdYU=;
        b=2Jfe6zcwFd/PkLI0oGkRU9QwgXvorFid2i1S8CuliEJu/WORUZ7f1C5tKxpLzlaRdB
         5WAoi8C2TOf5d27zvHzw+nIIDsdNJxm95ow47ZTCw9HI920rmIguCrIvCS1zzz+v676Y
         dP8LKtbGjG2c+Zm3To4a400egTTqDsGkzHSlM1p7S0YamPawBiMNT5AeGrOIua3WSJj5
         huNeIlDHIfoVXZQaQvbFIXXnbbQ8uXuvy+lCOSVrW7onlcaV2TRFC5POMvvcxmfA3cZx
         XEQg3Ky5AQtqJIAb2R7hkkQ9wrgg1hIgXM+KHD3c6hm6Yh5TDDQUk8Go3YdGVPynHXsz
         Q91A==
X-Gm-Message-State: APuU4Z/wj4YOZ2YjYCYz63ghyIjzEU44LRT1+goA/IoT5SShSdAiExh1
	v8wP29YoOUEN++E9077P5O3OzKoiOtDtmKkWXouiNgo4zznWKT2sbR5/g+sOYJJJJsc=
X-Gm-Gg: AZFdTZdH/YBGDBi5ErpKzzfUJpJXnY5f54zYeCTZSF92YRJ1UuiZ49EriGZQQGr9VrJ
	A84ojejr7Zyc/tM4pUe/mAe95lvrKUHO4FzJLXp3TMdMt0VmeZILnzK9ncsPkjjVCp0jT+21se3
	aC17RL6RVMQACK61kKUXyjj5FhpZs+dHY/5RL1sOWiTD7DQvRk+M2a+mi0pGYg3lPP8ylI1k7LB
	UjcTJWrSc9rOSM3QJUBIzoIjgJRDio5j0RZLifWXRq/kuhSg2y+M29TCOomQYsTNaucazsEDsYj
	+Yf6rYx74GPj4kQNruCGejZL5RJR1TfZiFm0KPhrSTs+kOmLxLJbqSYJ/7viEKSCcDY7UYILHm5
	jXNJ8wdgFeQuvImTFw4PwXYD2YjkkEFzsehAjme5bUnLvKP/BoPNmwH0bh3LwtWMQmE0lbCpuuK
	/kCF0JUjchncs7BlZ9aKEjOM69DlJhyzW6xOKHNozrwXaz8azn7K6e9ucnX2jIOzfYq+eJ89xxw
	o9VgqArevJiAi9Pu9O1MGeBq6tsM7fAGBYrwdiFonDJy9bTcLVokeOYDCsVw0yGng42sRpCoV5p
	Pok4/LHy+VMGlus+GrF6vdv9q/+gkiPGr5lBxcjyGcGL6BQFI8l9lkZD/PHBwstX+6KR11T/ZDy
	Vv/eStm+SP7hVEr/RdMc0fdcWHlKL
X-Received: by 2002:a05:620a:1a12:b0:946:1dc:a276 with SMTP id af79cd13be357-94ad2dffaa9mr247424485a.18.1796869699318;
        Wed, 09 Dec 2026 18:28:19 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:18 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	ljs@kernel.org,
	surenb@google.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	shy828301@gmail.com,
	hannes@cmpxchg.org,
	yu.c.chen@intel.com,
	yujie.liu@intel.com,
	raghavendra.kt@amd.com,
	stable@vger.kernel.org
Subject: [PATCH v6 4/8] sched/numa: record VMA scan completion when the budget ends with the VMA
Date: Wed,  9 Dec 2026 21:28:01 -0500
Message-ID: <20261210022805.3519876-5-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210022805.3519876-1-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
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

task_numa_work() skips updating `prev_scan_seq` when the scan budget
is used up - but if that chunk of work was the last chunk of the VMA
then this skip is incorrect (we completed the scan of the VMA).

vma_is_accessed() forces a scan of a VMA without recent PID activity
once mm->numa_scan_seq exceeds prev_scan_seq + get_nr_threads().

With a stale prev_scan_seq that check keeps passing, so the PID filter
stops skipping the VMA.  This is a bunch of wasted work.

Leave the chunk loop with break, jump to out only when the budget ran
out before vm_end, and check the budget again after the completion
update. The next pass still resumes at vma->vm_end.

Tested a 64MB VMA w/ 64mb scan size that no task hint faults on.
We would expect this VMA to be skipped aggressively because no one
ever faults on it.

Before: scanned 66 times and only skipped as pid_inactive 4 times.
After: scanned 98 times and skipped 96 times.

Fixes: f22cde4371f3 ("sched/numa: Fix the vma scan starving issue")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 18b77a31c1be..45c1e5990420 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4502,11 +4502,15 @@ static void task_numa_work(struct callback_head *work)
 
 			start = end;
 			if (pages <= 0 || virtpages <= 0)
-				goto out;
+				break;
 
 			cond_resched();
 		} while (end != vma->vm_end);
 
+		/* The scan budget ran out part way through the VMA. */
+		if (end != vma->vm_end)
+			goto out;
+
 		/* VMA scan is complete, do not scan until next sequence. */
 		vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
 
@@ -4516,6 +4520,10 @@ static void task_numa_work(struct callback_head *work)
 		 */
 		if (vma_pids_forced)
 			break;
+
+		/* The scan budget ran out on the last chunk of the VMA. */
+		if (pages <= 0 || virtpages <= 0)
+			goto out;
 	}
 
 	/*
-- 
2.56.1

