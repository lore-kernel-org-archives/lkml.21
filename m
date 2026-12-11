Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016394;
	b=gq8PpdnyQ/bsqtmj+zGHvREAPwJLBBlHuKPBk9UptMj0REK00TGeM3A97hc6yLJGdur3
	 BBcOlFDSJ1akzx3NqWAxaQDLb6mUaiqVBeRlF0ghOW7cylRtodr6ei1QDg7xyJTKLUjqJ
	 o/VewA8CRxU9D6n10OS7w2962Q5Y5vsLfJfyOiptv0yr//P4WVi/aXOhhD0g+7opxYwXH
	 P812qJvU3j7BqRV0gs7fcstrDJ+qr2wdGY0xUBsp2tZygg0CDaGcd4zv9NqVIaiO1uu9g
	 we47z7k/7c1SmP8LBMPS4i2lh3u7oQ5cYBFDI81h6DykAnqpEJpuQ7xKmrpqJosvpCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=K917mvtMSd8M5Kf17xgp8vHsrHBFinHDJ6NEV6NnLOE=;
	b=gnfJeHN4HZ5HxiMuCgXYF4JjtXh3JrDG41gENdNoF5CwQWFWf9t7JW5+KxxwvhS6RRNZ
	 jkHG1kowUb3W/JW8eRsvP4wxS55HB08aLE2jrwXOjhRCBBxS5eBFjvuMWYEZ/JB+4oK6+
	 G4qg2y+5f1sB6pS+r1hbeWfnuoOOV2dH4rQHXfBVeCl7PVxW8UhIa/KJFppna8+oTOa0e
	 1U5WTb0Ax3eSzXfZK1CBZ0X3dXUAyGKeEt6rbZ5OVuLKnUQBQvkwof/p6XuKKA+8nrG1E
	 AgSrv2JgOyBCKQ36vew8QSwHq/4cP7svc4KpyxEwk38R8z2ZOi1qQrpXmod+xDE9Hcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MugLauDn;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64D1606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C64D1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MugLauDn
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cddf142187aso723700a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016393; x=1797621193; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K917mvtMSd8M5Kf17xgp8vHsrHBFinHDJ6NEV6NnLOE=;
        b=MugLauDntAgkNVZKvrrv4D5+NRH7lqKP6AIMM4kShSJY86RTm0zaco/bbixFy5m22K
         vdh1soZ330Nz4KmZ+oLveVAW2lg/wjM6P8uzn+3xCFr08ZIGdYkXTnd6HIObBSvFzqnJ
         4Q9pYU16WD8LHX1wC4gZGbV5/gBlWzFf5+pfC6aoL4W5mUWuqUQdkGIb0mdwdAdGcnRb
         rSW5pxwJcID0Yyx72qRUiCQqZBJmZFjWZNiUDVL32Pbm4nbi2jVax3eYj6bEN0ywMDff
         YJynRJrsLyXkDgNylKQgezyBT132VxAU3SUfcCOyDIM+vUn3vJReOclx48tbzbHJdtsx
         /KHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016393; x=1797621193;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K917mvtMSd8M5Kf17xgp8vHsrHBFinHDJ6NEV6NnLOE=;
        b=BsU01HdURHncdo9ZWCVhLwDuBuXXUvDu9IxD+GoOXBbth0KeRxyNWXmpMXcVr79VWL
         IFk6vu/LzcgMZYjIxrEG3VJTtZpGtrzxwdIWRIlNNPcYNy2Rnnf5I7AP3ZmG7PqOodDi
         9QhXxrnytdzPaQwgL2juLav7tOswFq275lAZtLAXmPK1LYkNkBz230ncXp6Rb0UiXeT8
         dvkZmF3xReCGUV/SFhR1JWhgxOctJmDJ9HZGhCMrggSEogTuv7mHJS7lS96LB4SEiMVJ
         sg4yWwmkT3QF/zovDD/rDGtGUdn3OZbjLa0Oxj7MMLTo/awwDurx84wId8K28MxSsf+h
         amiQ==
X-Forwarded-Encrypted: i=1; AL+hErGmZa8pcnrbJva/4So12FJS9MpfreVNr7HNOCJCoCxgOky06ieRu6Q2o/wgU3OGCoF4C/jCaYtsI59h3kc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mu9KJ3x5MRpc4pMhZOGqphOwjwnnoub3SEJrqg1TW7Fiyqch0
	TCvVtyjxgwVM1dg1MfHkvx5A9CJ7EYTl2AvOlT95coTLVQpA7Ge9FpRDTRbuNVvfZHJwLmPhbsJ
	W0M/SzF6eQSglCEksyXL6nA==
X-Received: from pggo10-n2.prod.google.com ([2002:a05:6a02:828a:20b0:ce1:403b:b757])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:a11a:b0:414:2f28:b3ad with SMTP id adf61e73a8af0-41f3248963amr3656273637.55.1797016392888;
 Fri, 11 Dec 2026 11:13:12 -0800 (PST)
Date: Fri, 11 Dec 2026 19:13:09 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211191311.1121886-1-ericchancf@google.com>
Subject: [PATCH 0/2] coresight: tmc: Support stopping trace capture in ETF
 link mode
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
	Leo Yan <leo.yan@arm.com>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

The stop_on_flush sysfs attribute was originally introduced to stop a
TMC sink on a CTI flush during a kernel panic so the crash trace is not
overwritten (see Documentation/trace/coresight/panic.rst).

This series extends stop_on_flush to ETF hardware FIFO (link) mode and
exposes the LBUFLEVEL register under mgmt/ to support trace bandwidth
and bottleneck diagnostics:

- Link mode (hardware FIFO):
  In a multi-level ETF topology, routing a sink-full or CTI trigger to
  FLUSHIN stops upstream link ETFs and preserves their latched fill
  levels in LBUFLEVEL. Comparing LBUFLEVEL across ETFs shows which FIFO
  reached 100% first (the bottleneck) versus upstream ETFs that only
  reached a lower fill level.

- Sink mode (circular buffer):
  Stopping capture on buffer full with a known buffer_size and trigger
  or timestamp interval lets users estimate average trace packet
  throughput up to overflow.

Patch 1 honors drvdata->stop_on_flush in __tmc_etf_enable_hw() by
setting TMC_FFCR_FON_FLIN and TMC_FFCR_STOP_ON_FLUSH (leaving the
default FFCR unchanged when stop_on_flush is 0). Patch 2 exposes
mgmt/lbuflevel (with CS_UNLOCK/CS_LOCK as required by the TMC TRM) and
documents the new ABI entry.

Eric Chan (2):
  coresight: tmc: Support stop_on_flush in ETF link mode
  coresight: tmc: Expose LBUFLEVEL in mgmt sysfs

 .../testing/sysfs-bus-coresight-devices-tmc   | 13 ++++++++
 .../hwtracing/coresight/coresight-tmc-core.c  | 30 +++++++++++++++++++
 .../hwtracing/coresight/coresight-tmc-etf.c   | 15 ++++++++--
 3 files changed, 56 insertions(+), 2 deletions(-)


base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.56.1.987.g2ec0ab4260-goog

