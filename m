Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046632;
	b=rrOVmOUlTGyXMNoSa/T2VfH7rx3zlT0kPOZoP9NVpKSMePYjHb8/lVglhaf7ms3Qpt1B
	 72xrd2D8swywjqoFcTFMj8aODvAkYpABfBPl20MyZJTCKu4TPUlJ0Fc7T9YO7U1Xai8vM
	 NMSXLHvXhHWM2AYwh70+NiSkinEMhXC1Zzi34vfShHH+EuRPh9YPITsrttGKR058ZGLu+
	 uqHi7aTt5P5VxdUoVMX1L5i1OFyVr2083kTFp8gfcYeauT9kNVf40Wq0+/TSzlb0sbx4H
	 zGahvtbE0O6+Gjem6r4QRVsDgE8hn7KCNsoVQxw/LXuAFB3sn5QgrcL5DNrDlX0tn0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VUnkGFqHkmyIenyGfUaxlPlhu8m0lK064l4hbvzwSH8=;
	b=NF6wUx63k02OSbQut/RK0UoJCLkHjAbn/QaD5/9GpM3F7tkJv2YYfEn4onrik0QAGKta
	 hwtJmxceaj/+Ohi2T9USTRANsfCN1eU72VMkJ+q5eNirkVpMqTqvvHtFRutilP6nZ9k07
	 /OK1sbjNKY735PsoI82HSPBh7w6GTZDjw9CwZhSCpXBfndTKxkYfB1KNnxC9Ud67QtDVS
	 Zjbks0nqD+jzS8reGLvHlL9eXmr6s7+YNJOrad19AlrFyT439gf9m9RSo+ZtnoIhsTWZB
	 O39XO0bKLIpiVBTrs9D6mjOtaBC7jFWrGqSp1+hERAW17bzqJR+BbIBSW8UvYuDbZ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g7RTUwgV;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB47606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB47606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g7RTUwgV
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492f0a1b685so7581953f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1796046630; x=1796651430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VUnkGFqHkmyIenyGfUaxlPlhu8m0lK064l4hbvzwSH8=;
        b=g7RTUwgVI04VfSman/W0PBKeymbYLE51jLdegbu7AP7+C0Y9vqfGS3tNS3yv2mkTwU
         PHPKOM2oHAjUrns5ncvDk6QflOkPFCxM/JcHkQ8Ld+h74O+0wQHOlxHg4g0Ntf1dJI6t
         pK3prwlIiKTwyGdR5aX/n+4KX6BKP6GmOEyiOtKW8cRINmlJilpP3Bkt/1emEdoIpZQS
         DP/ASKFIUU7J97XFde4aaP+BytFH0lAiFb8V/1cplFrJF9UxmtXC6TWylB7D18fU88RQ
         HOJH2M35CQHdxDCN7Yw1V835Wa+EXg4R41ZAaYM1fmnSRjJzF+vorE7/V1Gxux6gG5l5
         WP7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046630; x=1796651430;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VUnkGFqHkmyIenyGfUaxlPlhu8m0lK064l4hbvzwSH8=;
        b=XPgVh92crt6Xur5FBr8QqVbT0jkQZQAvO+QHZJCXMrDZpT6cVUOQglNHyF6YerXabz
         rg+Wzzy+HBme2VHMkWm8hr1EX1SVqrLxMJLK6jfFwlZn1D/lUMUChywzc8RLujgmJygs
         OQgpAnI8bTDWyXnhI4XQQrjJTXlPSIqtw1n57V3xXo8jKtB6Y70hlV1en15T24ucP77r
         3jFlxACO90lu2WKpQVRGGJfV0nGFU11dHeWmL7kDMB7hxhN1vrfbJKdpTACLwMjj9jwg
         pdI2apHrogjTU0n4ysOwQ0+BoDI9+jEuaBU1N17hvDU53Bsc/z0SqDGbABwo0aanxyiE
         BgcQ==
X-Forwarded-Encrypted: i=1; AL+hErFyd8IsM1HVqFzqdMk+w/hgzxpia1prdyUWxzXZyIhPDlHK8R8dfJaE/8fuJTBwBW++sTnnREIHUjHwQjY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NWCxtebuMX+OZFVd6lhIfTn9YnBL0A8yuk/HXLcHXG5+tmMsm
	TlpX/m63/Oics4OA0xawIlIFDsP1vYAxp6h2LV+7Wo7kvx9OOXg1uXafCNuQhOlY5Nk=
X-Gm-Gg: AZFdTZcGXCDnsIaTLJQlL1AOQY/iyfT9v3RsZQifVTg/YhZE67kRosOg87U+ctWmPaA
	cHY7VqevLwd7hUJGXadiYV90ol59DUC1Lsah/Q7O13fPnFuI8LwROdFIFdJLySC2scQD56hMOnx
	oRua/bsgzPLkaoOYapO2+Xb9JzQbgeyC2Rz2lta8PM7LOWwr6+7VIxzCN1eKP44e6UeStIiKRsq
	jKqOFcgJTqw4Z8tXLs+mR8t+qAABjEbP+qmqJbyP2T0EzViGpMNe+Etr/Z07ZQvx0x3FE6bD2A1
	bTDXp6+SYiW81HC6xoNAmqLXvPcxovarwlzm1TCee82dO+5B5n/LAu/r1WlWCXCcy1Fn6Nz7qIH
	CO+Ef0Ri7BnuBg4cCUsKnib/8D5e6dbcYPirRztcGpx/kAYBLeOSCzwGHYOoDosTk976DRVBDae
	07qYGGdRhLzWrleYaoh2OSrQCKSgzRJE5eGKhfLRHB/F32907h+3m7JKvWMknP2rLWcw7gJT3qw
	4V7h1+AjjnqufGnacYxFUavksVi65WDNcLII5pTN2HQrBlJXMeA80XI61WNZPfMAwEuH2edUhDT
	prYGjr5npzuQ1+zSFRVF8v4JujOT8MP+FlXaI03+0YvhNCCfmpcZW6fiTdrR5uqV10xNgnjb7ai
	sAPVktRSjHKmZPRW93qsmtsUD3Re3qQ==
X-Received: by 2002:a05:6000:178c:b0:4c8:1a8:1fb7 with SMTP id ffacd0b85a97d-4c801b762dbmr3373722f8f.10.1796046629902;
        Mon, 30 Nov 2026 05:50:29 -0800 (PST)
Received: from aerith (host109-153-232-219.range109-153.btcentralplus.com. [109.153.232.219])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm63374017f8f.30.2026.11.30.05.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:50:28 -0800 (PST)
From: Qais Yousef <qyousef@layalina.io>
To: Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Stultz <jstultz@google.com>,
	linux-kernel@vger.kernel.org,
	Kayra Cizmeci <kayracizmeci@gmail.com>,
	Qais Yousef <qyousef@layalina.io>
Subject: [PATCH v10 0/3] Fix uclamp race against non atomic static key enable
Date: Mon, 30 Nov 2026 13:50:23 +0000
Message-ID: <20261130135026.163835-1-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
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

Changes since v9:
	- Fix warning and build error due to missing define of
	  task_is_throttled() under some config combinations.

Changes since v8:
	- Hopefully fix the last race reported by sashiko in
	  uclamp_update_active() for delayed and throttled tasks.

Changes since v7:
	- Reorder the series so the fair bandwidth control fix is before
	  the static key fix.
	- Address Sashiko's comments about potentially missing cpufreq
	  updates and not handling delayed tasks properly.
	- Handle Christian's point about the WARN_ON_ONCE() if
	  uclamp_update_active() is called when a sleeping task has
	  imbalanced .active set due to static key race condition.
	- Re-introduced the Fixes tag.

Changes since v6:
	- Use uclamp_rq_set() in init_uclamp_rq() to preserve
	  WRITE_ONCE() annotation

Changes since v5:
	- Drop patch 3 to partial revert subtracting rq->nr_running for
	  RT throttling.
	- Drop fixes tag from patch 1 as the series now is partially
	  fixed and not suitable for LTS.

Changes since v4:
	- Fix problems in fair/RT throttling logic that were exposed by
	  the original fix.

Changes since v3:
	- Fix Sashiko report about force_idle paths where
	  rq->nr_running is not 0 highlighted by Christian
	- Update patch 1 commit message to reflect jump_label call
	  sites on the same CPU might not be updated atomically too

Changes since v2:
	- Use uclamp_rq_is_idle() instead of scanning buckets to detect
	  imbalance
	- Do some cleanup on accessing the flag as an additional patch

Changes since v1:
	- Fix kernel test robot report due to missing static inline in dummy
	  definition of init_uclamp_rq()

Tested with the patch below to force imbalance via sched_feat. I could see the
warning appearing and frequencies spiking during imbalance. Correct behavior is
restored when sched_feat is disabled where the idle entry reset fixes things
up.

I had a mix of uclamp_max mainly used in the system via schedqosd.

	diff --git a/kernel/sched/core.c b/kernel/sched/core.c
	index a2035d66270b9..14f9f1e419e02 100644
	--- a/kernel/sched/core.c
	+++ b/kernel/sched/core.c
	@@ -1889,6 +1889,11 @@ static inline void uclamp_rq_inc(struct rq *rq, struct task_struct *p, int flags
		for_each_clamp_id(clamp_id)
			uclamp_rq_inc_id(rq, p, clamp_id);

	+       if (sched_feat(UCLAMP_IMBALANCED)) {
	+               for_each_clamp_id(clamp_id)
	+                       uclamp_rq_inc_id(rq, p, clamp_id);
	+       }
	+
		/* Reset clamp idle holding when there is one RUNNABLE task */
		if (uclamp_rq_is_idle(rq))
			uclamp_rq_clear_idle(rq);
	diff --git a/kernel/sched/features.h b/kernel/sched/features.h
	index 8f0dee8fc4755..b59e532500fd9 100644
	--- a/kernel/sched/features.h
	+++ b/kernel/sched/features.h
	@@ -142,3 +142,5 @@ SCHED_FEAT(LATENCY_WARN, false)
	  */
	 SCHED_FEAT(NI_RANDOM, true)
	 SCHED_FEAT(NI_RATE, true)
	+
	+SCHED_FEAT(UCLAMP_IMBALANCED, false)
	diff --git a/kernel/sched/idle.c b/kernel/sched/idle.c
	index 84301fc49e699..dbc3f5e1a7e01 100644
	--- a/kernel/sched/idle.c
	+++ b/kernel/sched/idle.c
	@@ -519,7 +519,7 @@ static void set_next_task_idle(struct rq *rq, struct task_struct *next, enum snt
		 * are still queued.
		 */
		if (uclamp_is_used() &&
	-           !rq->nr_running && unlikely(!uclamp_rq_is_idle(rq)))
	+           !rq->nr_running && unlikely(WARN_ON(!uclamp_rq_is_idle(rq))))
			init_uclamp_rq(rq);
	 }

Qais Yousef (3):
  sched/uclamp: Use wrappers instead of open coding UCLAMP_FLAG_IDLE
  sched/uclamp: Move uclamp_rq_{inc, dec}() from core.c
  sched/uclamp: Fix race condition leading to imbalanced uclamp_rq

 kernel/sched/core.c    | 68 ++++++++++++++++++++----------------------
 kernel/sched/ext/ext.c |  6 ++--
 kernel/sched/fair.c    | 20 ++++++++-----
 kernel/sched/idle.c    | 19 ++++++++++++
 kernel/sched/rt.c      | 10 ++++---
 kernel/sched/sched.h   | 23 +++++++++++---
 6 files changed, 91 insertions(+), 55 deletions(-)


base-commit: 74ce3843347b0fe192e9bf29f46e1a266515defa
-- 
2.53.0

