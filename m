Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315328;
	b=2eDBria/9Nwo/JWBlYZyJx7aJ+NeH+IcNaZYXIUfrZcDwOsPW1CzbwTcjf3zy7Lr5Joo
	 7T619gc/jARritNE8jPUTK5TQZwMty8gC+OnZTUa9c0ZRWvoghB/FY0hAXSnl0n+DLMT6
	 08K0rK2echqP6APMLvJgKs7ctVXJKkCy12WDxaT7gC2qTgHEabhtTjhqHRLY++9uCwY/9
	 V2pOHSIoWHtpshNOFk/B2bDQUxcxEILjyFSe8Fu/NXEn0hYVtmdPGI+bS82lc54LcUeXt
	 UR0w4GbQfgWMgvK9kbHckHqhiYnhWnwPVh6waxBvirY1pTo+7H39ZBRI4nxiRJ7PRnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=P7b1ndRNRhB58cdVrDU1LdD4WpAqH2quaRuyG3+r7Z4=;
	b=TTUO9MMNFk4wgmdDR99BQzWIl0KVJXby25u03tq/hSkJFbPMCSe2QOKCDJpobA4S8PA6
	 oLdbYDydr0xwK9NztNibCueuMQTb2FHGnR0BPdZTLb4E5X4Z55yQx7RvkUahjNhroz4F0
	 5yG11whdwROVMaPtOWbRUUKzxDDyvucuN39iGhHHn3jpmI7ujcVi92r6bYoKzwwQbWHBQ
	 UqsZT9aWO0CEaHdcPvch8nWlhiQFcneP4bkcc91zh+Bn9ek5wKlcoOFUM8uY4wPuiuTjb
	 ABgN8mCrxWIOom5/5t8mLYajVaV1zU3weG4sP6z1+iWpi/O7NOwqRQisw8KdTsUAM8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wl5eDrWt;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FCC606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39FCC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wl5eDrWt
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so730191eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797315326; x=1797920126; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P7b1ndRNRhB58cdVrDU1LdD4WpAqH2quaRuyG3+r7Z4=;
        b=Wl5eDrWt0+T3H3oOXjQgJ4zF8ZJa1ZDP3k05ZD8qqkWbQLFXxx7KzoxBLKlpGWFw1M
         hNSMEdO4wUoMudK27Rw6eO1otT8XzOn8k3NnvDQhZUWupLff/1RU4Zy+af3N2JB9Zyix
         s09iyRUfzcovrm4vR6qwr4ITiv1jwlxFecgWwjOSWsgWxwPmjgx6KWiWY954ta6bK78Z
         VeRg14WnOTuH3d3HBMNsqBoiE3eUe058iZQ4DWTaPd64FcMYxZHgIP9B2+IV/ghRpopZ
         HKU8Odtw8V5ws+lwBsDOwsgIj5ZHkYA8t4xkq/w/h2H9YwYdv5NHntGJOR95Vw/APPld
         Ks4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315326; x=1797920126;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P7b1ndRNRhB58cdVrDU1LdD4WpAqH2quaRuyG3+r7Z4=;
        b=1NjLymn7VIaNQ8ZJET9yuqDM6y3D5duU6R88Ua1k6Szo2zE+gcB9mmbvnZQHcF9kJQ
         rZfzBE8wTPueaFs/UNk3giUBVxjQceP8GUV7qbxSb1LJFm9/7ZpsaHfs05PXi+Ss/zNQ
         D6i7Em6UkdfCkoCMUDoTjNIiqQbWg/dZp6SiCR+6GhVPXghtW9xwWFOv2wynaJBmBED6
         dmjHBJv3ltarOPx+ZLHLILZkYFXeZGa46i9RukZi11LBnlsqFpcYzw6BC7y3h88Endvj
         nwr02cLjvzKSfiG0W+ieeuPV+YUgHrXrnAyrYXrtNEu/6RK1s0WAmDujOhDEv7NeIfzF
         KESw==
X-Forwarded-Encrypted: i=1; AL+hErH5pdrSNyL6jKW3SeBbjqLm54jxGJj67hfDkNDitc0dVgOZBJD5GLSC3pJJxBSCiueObyyCKvNIt7OsqWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIGu4cx4nsO+3VagOBVAb15fCWoDeBhu7YuxWAEJC5p9qOwQcz
	mEQLVSD0In6lODO2UeK0KSGhZLGH6X5KEu3DRdedb8nTSnbv69TXmOnuUW21e/uOGcr0ZzyXp84
	MzCKfiJXIRQ==
X-Received: from dybtx4.prod.google.com ([2002:a05:7300:f284:b0:387:491a:9d74])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7496:b0:389:a992:beeb
 with SMTP id 5a478bee46e88-389fc948884mr10833387eec.14.1797315325797; Mon, 14
 Dec 2026 22:15:25 -0800 (PST)
Date: Mon, 14 Dec 2026 22:14:53 -0800
In-Reply-To: <cover.1797314884.git.irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797314884.git.irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <f52b8c60eaf215641f30007e91ef700585424d61.1797314884.git.irogers@google.com>
Subject: [PATCH 06/10] perf vendor events intel: Update lunarlake events from
 1.27 to 1.28
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Thomas Falcon <thomas.falcon@intel.com>, Perry Taylor <perry.taylor@intel.com>, 
	Ed Baker <edward.baker@intel.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

The updated events were published in:

  https://github.com/intel/perfmon/commit/816178ad0ba51d2d9751208ed60bfe8677993c73

Re-generate lunarlake events with create_perf_json.py:

- Deprecate cpu_core L1D.REPLACEMENT.
- Update cpu_core ARITH.IDIV_ACTIVE description.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/arch/x86/lunarlake/cache.json    | 4 ++--
 tools/perf/pmu-events/arch/x86/lunarlake/pipeline.json | 4 ++--
 tools/perf/pmu-events/arch/x86/mapfile.csv             | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/lunarlake/cache.json b/tools/perf/pmu-events/arch/x86/lunarlake/cache.json
index e324c7e2a954..b9fcc60fdc41 100644
--- a/tools/perf/pmu-events/arch/x86/lunarlake/cache.json
+++ b/tools/perf/pmu-events/arch/x86/lunarlake/cache.json
@@ -39,11 +39,11 @@
         "Unit": "cpu_core"
     },
     {
-        "BriefDescription": "Cachelines replaced into the L0 and L1 d-cache. Successful replacements only (not blocked) and exclude WB-miss case",
+        "BriefDescription": "This event is deprecated.",
         "Counter": "0,1,2,3,4,5,6,7,8,9",
+        "Deprecated": "1",
         "EventCode": "0x51",
         "EventName": "L1D.REPLACEMENT",
-        "PublicDescription": "Counts cachelines replaced into the L0 and L1 d-cache.",
         "SampleAfterValue": "1000003",
         "UMask": "0x5",
         "Unit": "cpu_core"
diff --git a/tools/perf/pmu-events/arch/x86/lunarlake/pipeline.json b/tools/perf/pmu-events/arch/x86/lunarlake/pipeline.json
index 42c82b68a2f2..38c4d2d8b7e8 100644
--- a/tools/perf/pmu-events/arch/x86/lunarlake/pipeline.json
+++ b/tools/perf/pmu-events/arch/x86/lunarlake/pipeline.json
@@ -51,12 +51,12 @@
         "Unit": "cpu_atom"
     },
     {
-        "BriefDescription": "Cycles when integer divide unit is busy executing divide or square root operations.",
+        "BriefDescription": "Cycles when integer divide unit is busy executing divide operations.",
         "Counter": "0,1,2,3,4,5,6,7,8,9",
         "CounterMask": "1",
         "EventCode": "0xb0",
         "EventName": "ARITH.IDIV_ACTIVE",
-        "PublicDescription": "Counts cycles when divide unit is busy executing divide or square root operations. Accounts for integer operations only.",
+        "PublicDescription": "Counts cycles when divide unit is busy executing divide operations. Accounts for integer operations only.",
         "SampleAfterValue": "1000003",
         "UMask": "0x8",
         "Unit": "cpu_core"
diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-events/arch/x86/mapfile.csv
index 57f879fe23d1..274af5be1b8a 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -23,7 +23,7 @@ GenuineIntel-6-3A,v24,ivybridge,core
 GenuineIntel-6-3E,v24,ivytown,core
 GenuineIntel-6-2D,v24,jaketown,core
 GenuineIntel-6-(57|85),v16,knightslanding,core
-GenuineIntel-6-BD,v1.27,lunarlake,core
+GenuineIntel-6-BD,v1.28,lunarlake,core
 GenuineIntel-6-(AA|AC|B5),v1.23,meteorlake,core
 GenuineIntel-6-1[AEF],v4,nehalemep,core
 GenuineIntel-6-2E,v4,nehalemex,core
-- 
2.56.1.987.g2ec0ab4260-goog

