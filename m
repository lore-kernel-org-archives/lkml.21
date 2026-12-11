Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020863;
	b=tghfj1BMkFPGtk5wb73idsDVR+M/HHTGYiu1joiI7+H+XY9rSH4LCAETa+MKPsS6BHDo
	 qr/xy60IagmwnA2d2Mr5mj7GJYkj9BfvK4WKJuo+4p16/xt+8aloAYUaNrxrrFmsEbDdU
	 1fOYXBGC3LanhYysjpIBOh1VCGQjE4Aa7MwWZO64JS/XFLEzar4F4WxzvNo1HA9vBt0kQ
	 Y0GvGBcxLpUUvvgyCFZ3AXsD6so3ENdWETLjOln758tA7EIJIQdLqHjXbSfFUS+JkY52c
	 MKItDfivewPPFwaUAy2W9yUrRef2I12tLaA1NHe3GXnBcj5Hxrn/zE7oBfJ/9jJW7+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5+wlTkQbFjZjl1hlbP4arhMNaFxtorUNKE/y7Q8S9d0=;
	b=hsyanVMrmyGLnTVfsmO5Zr0Wbd8VcpOmCOteOr3PjtFMPul5Xp/UWTuEYpT3+EPo1TBW
	 uWkXbHuoXmV8pRPKT4OvkWUXvEB44jvCi+35zzDSHtpC5KYueH9th0g++iQv1z5X17TcR
	 GlB1neQj2vaRpffUlGD3xE+U7fg9hyr1MtDn+EkOrDUaVMP0gENwV/ZXLyT5CjfabqYQK
	 Ocwfu7PEZ9+bkMIqsbBjrhue/Q9S6tA0vLiNyTXei/+0Us6uz4au+QUvHA2Exb1nmQqTp
	 gPxEuv4JH6WzaoPiV3ko9pUI59bk3bRF3ALR0v4tzwnhe/8JWTDc2/tJWz5VkrYZS+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ca6plpoy;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E661606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E661606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ca6plpoy
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8643f333126so1205208a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797020862; x=1797625662; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5+wlTkQbFjZjl1hlbP4arhMNaFxtorUNKE/y7Q8S9d0=;
        b=ca6plpoy6sD2PGo4j/QIQs99gazeTMVeC7SS2odQ9OrfvsYoevBuuW3rpmsprVfuoP
         xapdFmGFsmLOsrx+SQ0uVWjYfLOP9mBmX1gIIK/4ei58wM/UHDO7ZX2rLBFQQqatStv9
         2KXwF3sfvXamVW+TOHZka0OesoknE0rhPDW17aa+GHBcAvHuHL7uq8wMtJSqnFmpcmf9
         2OsW2bcXQVLF66l3FN1HOmWYlwygiy5YDXA+GyBT/xpbCNbS8R1LxuBa7Ld5rxUqC8J6
         L8e/8znKIh5xw5eO77rLevbDS4k26rMV15tdlcE5kQ4mW0dEYWgQXp7SqTJKjjXP58Xa
         l6Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020862; x=1797625662;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5+wlTkQbFjZjl1hlbP4arhMNaFxtorUNKE/y7Q8S9d0=;
        b=yB4/Q9nEzUVy+3ZjQ57YYDsMJn+b1kzJuJCpTsAPRAt0wet3ymYgJqTW+6ngkQZmH5
         rLHwp6veAUe5327Cc58SBMVNIzeeYJnOCOBJE2c7akvmjw0EQz5tVrGo/maoAmfUjLZw
         gQp3TOhBI0XLvxstAwcbk93pc5mbJ/I8FsnjzP6SnuMUCCHfAVP0gAsE0w1B0X7V5f7x
         r1scuZf1W4P7SCnS4y5uQc21WAnd1UtUNuPQWVhFm0/dOJUUTJhEmFXu8eQQU8owmcC5
         rPTJr2WQZSZMJVdYNwIcFFaw/+XtwrXvarzevE2kBMTivStNnRbHrljOZ9kc0lsbOuJL
         XGdw==
X-Forwarded-Encrypted: i=1; AL+hErGCt0/yaiOOrHGAfa5E5hgYpheHEs3ex8bgigZdevBe0MrUrc8KRaZ/H2rZg1/bpcjqmK2SOTtKmSEvmAo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YpfehK1VPYn6fGbNSX20Wf6AtCFnOwVQDGEMm4SJe2p9xhd1n
	wvgQx01wbRpK0o8gm3RdR4hzLpJd10I1zcg6I2eijcYCSqNx0u5fW+ynUhIJoo630W58JjoAmyS
	FKVduNF7yOA==
X-Received: from oagx9.prod.google.com ([2002:a05:6871:ac29:b0:4a8:57aa:3e44])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6904:b0:4f5:e13:95e2
 with SMTP id 5614622812f47-57fc5e7839amr4285886b6e.9.1797020861847; Fri, 11
 Dec 2026 12:27:41 -0800 (PST)
Date: Fri, 11 Dec 2026 12:27:39 -0800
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
Message-ID: <20261211202740.3666088-1-irogers@google.com>
Subject: [PATCH] perf/core: Account perf_event slab allocations to memcg
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

perf_event_init() creates perf_event_cache without the SLAB_ACCOUNT
flag, and perf_event_alloc() allocates from it using GFP_KERNEL. As a
result, struct perf_event slab allocations are not charged to the
allocating task's memory cgroup.

Because unprivileged tasks can allocate struct perf_event objects via
perf_event_open() and multiply them across child tasks via event
inheritance, leaving perf_event_cache unaccounted allows a task inside
a memcg-limited container to bypass its memory limit and exhaust host
kernel memory.

Pass SLAB_ACCOUNT when creating perf_event_cache in perf_event_init()
so all struct perf_event allocations from the cache are automatically
charged to the allocating task's memcg.

Fixes: bdacfaf26da1 ("perf core: Add a kmem_cache for struct perf_event")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-83d96148-5109-41b8-9975-d17680148a68
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 7a517bf3151f..182f950ba6a7 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -15590,7 +15590,7 @@ void __init perf_event_init(void)
 	ret = init_hw_breakpoint();
 	WARN(ret, "hw_breakpoint initialization failed with: %d", ret);
 
-	perf_event_cache = KMEM_CACHE(perf_event, SLAB_PANIC);
+	perf_event_cache = KMEM_CACHE(perf_event, SLAB_PANIC | SLAB_ACCOUNT);
 
 	/*
 	 * Build time assertion that we keep the data_head at the intended
-- 
2.56.1.987.g2ec0ab4260-goog

