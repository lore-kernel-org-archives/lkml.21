Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541207;
	b=rHQVP4HVQ3oSGMyzcGVRvXUZfUfwiJiNurxjGxL73/Ym3iXEhQ5h3Y+TnGFnC2MwE7hz
	 DxA662uozCjCYUmmj/46ZPt+vG8TbJfaMwFeLpr/Q47zTO8EbUs6BzWPg0ZpdnzcM1lVJ
	 XHZ65LGHiRjhfUlwvtP4SUZ0N8ThkP1KtJ/r668HnfNgYvAH8k/DR+q5C7TWS16b8/EmV
	 JsNG+gNCpmRCRAOT8KLD/bfJSk/ll8uoPz9IkCyvwILTYOOUtcpRNrGrp3ZKSCKYgpn/d
	 RNA0U11gQSQJdSA5Vr1V/2tQeOVDmkOaxfRVzWwX9IIZkHICrsRDaFcOv5f70tjd0Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3nJv/yxpBHkakdRgN+DPS3TFRFwIGQY3NfMylFaFdhY=;
	b=jadvJd73su5wrvaMYVYdIy4CEOIpTdhHZn677880IbfUvTbEPWgf+rGR6/mXBaZrkUnj
	 mDu1eHzkgzuTZYfmu7Hf74TYcVGe5R/kr7r+Svkclxch8MNu76IYSB+NVbA1E13z83B11
	 P9rBYEFhyFRYmmvYqDrpSb2DS2+8CkqjNVyEP1G3+fPRWZgTCUt97VpFwLM7+PuRb2M6I
	 Q443k5enDkzxhglXlqtv6lBZuKrrsBvSQAcYYD74r5oldsZ4+p8FMyOFtOpLw188nkg6f
	 N+aCgSB6P4zp4vkl7ni7MAJF3ap5YcGC1cFdV4U2YYAawO4LTPYQchJwW3nt/MX3iIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhHTGjfK;
	arc=none smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EBF606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6EBF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhHTGjfK
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b507dc8215so1837587b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541206; x=1798146006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3nJv/yxpBHkakdRgN+DPS3TFRFwIGQY3NfMylFaFdhY=;
        b=dhHTGjfKG77r5EcbQHjBJAFbcvmH7ZI3G/SseXClyx8MGtCFl59iLQ5dBtHbrjRtb6
         c8U6ooC5/RRADpBbIgZKZSukSVEWVwlc3lF2faguFsyXxsKf6eLgjaZw7aZFQZDaObH/
         Utors+HFQDpPLYji0yJrEilXfF4kpwTJpI8vWHpj6B0Rf9m37as4vp/Jxwh0YRqG1Zl8
         EP/c21s1qCbV7Yagfk13Oe9pQaZDU1U+p4BOqAekioJNxRnKL9vEk7MTPK8/wnWRPbi4
         Ms+SdOi+uTtyD6g0nM9jxcfvMQwpXzBnnIa7adK3DvTyMhvEkis7PwH9ILSHs/6sKHjr
         +3zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541206; x=1798146006;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nJv/yxpBHkakdRgN+DPS3TFRFwIGQY3NfMylFaFdhY=;
        b=FM0WHLeQogQsHNx9/6Xy4Xw2wCpxGYS7qj8WZmQwrQCFxSv0RADkAOi6ZHf4Zxm83v
         0xCLe7dwi4w1eATddhcpIx/2n6aGHmjNk+rQIV5+J152mCs6cqMa7QNQqqWY5ldi6PQV
         jotOCoLs6X4P5gywqir8OHzeO6WFEoO6KV9JB50RnShrmAZveIaXuISAsCJ/D4zLDRI+
         0Oi3c0ZZvxh3mpdHq8XTCl+2naVAXHgY/YwS4jGt+WiKKre/vyu7i7MDwcv+C1zI3llS
         7mMxmc/ZxMmcWe34a7/XCifkO9FYaIf4IpLKJ7cyEUZMK5lLYPKU+xxXNDUdH3kWVc0s
         l6GQ==
X-Forwarded-Encrypted: i=1; AL+hErHrZk51Mtkrf/AGWLm/5yJvEYnPXif6pkzPNyciw5aqgW6F6lQgW7AOUgRfH2MEGAOMorgbZwWVEkODfFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqd5JT7uRqOcxGT3Fle8SNTBuvOej3M+OkCUz1u24HK56nDDLI
	t8Ha0AzA5tm89Merk/2YTDLy5Wh8lmk8bp0mfVsIMp6++RGm09HRLnw=
X-Gm-Gg: AZFdTZep5IhCc05T0AR8ShR78RBc2DYzUZ46vOsODJ0EJedeqcfTvrCG7OR/wG4msIs
	x0s6cNYYDSgY8jcJP7knLoIn1R4iqFKl0NuEvWEGYWJvd9POQsxTeh2ow9Mhhq0yO3JReQv5w2i
	Y4J1x8B4WdXo2s465+r8osVArrbje3b93LOkgn7T7sgU49wtYC2Fu7MAZa6EDS5mbDqo8rKu61I
	++18c1HeMQfmgtFcgTsas9z93ufgGRcmgYcC93s4dCaVmICUIjRoChnKL74jc8A4LN2tWhUSYAd
	PTwC8Jsdwf3k9VwSdX/1F6N2Vx5mGZZwzktRufffIPjAk0xO95aTTfyeOurFnIMX/WFdvUCL44U
	VQ9t/VGUPYm8ypGJG+95xALjcI/cph5b7oY788GKPuEHgr6X8R06dkDjrIoBwXBp9LVzhno5l3B
	vKy89+eUcR24lo/WI5l1dVq3IGGCd1r6ya8X38vn60jHyZsrZv6zvfU10Ji0esx5YvUrUkB2iCu
	q2yVta0qxcruFSOwy5iKTai3XZm05aPdZOLJV0sStk/8sxkJ5YL1aj/xub0uDaGwtP2zUMhZvGg
	aLrBvniZMLfgYxUywDsN9Z4y/ERuNTgRyT+lqUcFUw4IwRfj6LM/gGX9dcMfhBgbAk0NvBNiCgQ
	NNBmZ+VCUbYgQzl/eLA==
X-Received: by 2002:a05:690c:a844:10b0:8b7:84cb:c0d7 with SMTP id 00721157ae682-8b7d8a1e56bmr10434467b3.48.1797541205610;
        Thu, 17 Dec 2026 13:00:05 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:04 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	dave@stgolabs.net
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [RFC PATCH v5 0/6] mm/damon: PMU-agnostic hardware-sampled producer
Date: Thu, 17 Dec 2026 12:59:56 -0800
Message-ID: <20261217210002.42911-1-ravis.opensrc@gmail.com>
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

This RFC lets DAMON consume hardware-sampled physical memory accesses
via DAMON's report queue and probe interface to drive physical-address
DAMOS schemes.  Following v4 [1] and SeongJae Park's suggestion to
prototype alongside milestone 2 [6], it rebases onto the global report
queue and reports/producers/ [3] on sj/damon/next.  Patches 3, 5, and 6
build on Akinobu Mita's perf probe proposal [2].  Patch 1 fixes a
lock-free publication race in damon_submit_report() and
damon_report_exist() so timestamps follow publication order, readers
start on completed slots, and slot fields are snapshotted inside the
seqcount retry loop.

Questions for reviewers: what blocks this from moving from RFC to
PATCH and merging to mm-new?
- Does reports/producers/<N>/ align with the direction for hardware
  perf samplers in DAMON (overflow producers now, Perf-AUX later)?
- Is any ABI naming or shape change needed before this freezes?

Changes from v4:
- Dropped the per-context ring and VA/write knobs.
- Moved sysfs under reports/producers/<N>/perf_event/.
- Added producer_id filtering, PEBS wakeup_events >= 1 guard,
  NO_INTERRUPT rejection, and KUnit tests.

Overview:
- 1/6: Fix lock-free report queue tail publication and seqcount reads.
- 2/6: HW_SAMPLE report type, producer_id/metadata, paddr overlap match,
  and paddr KUnit tests.
- 3/6: Lock-free per-CPU SPSC perf producer (all possible CPUs in
  single_instance mode), perf_prepare_sample(), PEBS/NO_INTERRUPT guard.
- 4-6/6: producer_id/filter_producer_id, perf_event/ attrs/stats, and
  hw_sample on/off arming with -EBUSY guards.
Companion work: two standalone patches and a report-queue series on
mm-new, and damo [5]:
- node_eligible_mem_bp probe filter [4]:
  https://lore.kernel.org/damon/20261217205833.42732-1-ravis.opensrc@gmail.com/
- damos_quota_goal tracepoint v2:
  https://lore.kernel.org/damon/20261217205838.42752-1-ravis.opensrc@gmail.com/
- report-queue hardening:
  https://lore.kernel.org/damon/20261217205845.42772-1-ravis.opensrc@gmail.com/
Test harness: https://github.com/ravis-opensrc/damon-perf-sources

Reference sysfs configuration (working mode):

  D=/sys/kernel/mm/damon/admin/reports/producers/0
  echo hw_sample > $D/report_type
  echo 1 > $D/perf_event/type
  echo 5 > $D/perf_event/config
  echo 1009 > $D/perf_event/sample_period
  echo 1 > $D/perf_event/sample_phys_addr
  echo on > $D/producer_state

QEMU 2-NUMA run, reference implementation/test harness [7]:

  Sample source              DAMON consumes        Action
  -------------------------  --------------------  ----------------------
  PERF_COUNT_SW_PAGE_        hw_sample reports,    Hot pages migrate to
  FAULTS_MIN (perf PA)       probe_hits_wsum       near node per
                             filter                node_eligible_mem_bp
                                                   target; cold retained
  Wrong filter_producer_id   Reports ignored       Zero migration

Bare-metal hardware PMU runs and live CPU hotplug remain pending.

Once the shape is frozen, we will share references for automatic
tiering built on this producer.

References:
[1] https://lore.kernel.org/linux-mm/20261005-damon-perf-rfc-v3-send-2026-10-03-v4-0-b03452e137f3@gmail.com/
[2] https://lore.kernel.org/damon/20260423004211.7037-1-akinobu.mita@gmail.com/
[3] https://lore.kernel.org/damon/20260525225208.1179-1-sj@kernel.org/
    https://lore.kernel.org/damon/20261115202849.99134-1-sj@kernel.org/
[4] https://lore.kernel.org/damon/20261204234637.93274-4-sj@kernel.org/
[5] https://github.com/damonitor/damo
[6] https://lore.kernel.org/linux-mm/20261209062805.92250-1-sj@kernel.org/
[7] https://github.com/ravis-opensrc/damon-perf-sources

Ravi Jonnalagadda (6):
  mm/damon/core: publish report queue slot before advancing tail
  mm/damon: add hardware-sampled memory access reports
  mm/damon: add perf physical address sample producer
  mm/damon/sysfs: add producer_id and report_made filter_producer_id
  mm/damon/sysfs: expose perf_event config and stats under producers
  mm/damon/sysfs: arm and disarm hw_sample perf producers

 .../ABI/testing/sysfs-kernel-mm-damon         |  55 ++-
 Documentation/mm/damon/design.rst             |   5 +
 include/linux/damon.h                         | 111 ++++-
 mm/damon/Kconfig                              |   9 +
 mm/damon/Makefile                             |   1 +
 mm/damon/core.c                               |  85 +++-
 mm/damon/paddr.c                              |  44 +-
 mm/damon/perf_source.c                        | 408 ++++++++++++++++++
 mm/damon/perf_source.h                        |  50 +++
 mm/damon/sysfs.c                              | 388 ++++++++++++++++-
 mm/damon/tests/paddr-kunit.h                  | 105 +++++
 11 files changed, 1214 insertions(+), 47 deletions(-)
 create mode 100644 mm/damon/perf_source.c
 create mode 100644 mm/damon/perf_source.h

base-commit: 2c6079d3219621d442fabdb7957d2d19d7c70846
-- 
2.56.1
