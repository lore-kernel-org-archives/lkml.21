Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315332;
	b=wrG3tspZ7yNOeCa5Nor0eCi9E6a2YyRMTCubmuwq6S2ipBrp95FYi5AUxl1Y2jAAkzNT
	 VT77G3CfYPUJNKsJYGO3Ymp/Kf5H+/zAhkmvEVpLHHX1/BhkClEAGwIhfdEtDeMqfGWUS
	 eb86JrmxZx8vfO52WOpEMu5Guopuhzlft9ZtTQ5XsRfmKfEI1cE9CDCZ3GSPgPTUWWTRF
	 5Di/+abgc/6OPLm335SYII4HB8r8pl9eRs60YUvQyAhmGQFAXTnW8E6MgwVTWdjKG4Bm3
	 /YNMnPP9xfBsGXPUAhHD8HoOkU5qYwvsT4aXZBz5wEmOSm+pyLgUoAPemDdPaVuhXNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4PO0Fn3a9qmEUB3uH0ZcBOsLwfmoYpHQ+RLxFonL24g=;
	b=RcGxzSk070tsTdOaWVJEozEmab8QVAFC3GeIrxgQyaA1Ts2q+xF+P2vrp2aEbASfzMX7
	 O5HV12mM6mMbLLAVCrZlfKkYIVkdGMV1YgxS3rdnVW5M5QdM/u1TndNZwGIJLe8hOndtU
	 eGLF8HaYwlzixaWZd+CsShn96jux61PFfZzXYSllSMVOEecdDynhTzErvG4PbaAFCXOE+
	 t9Kt5qn+8/vNwQYN2h6lTofJnOw1ETmd96Bn60FbqL830KNSXXo0zDEEHfNPl1vMloYmB
	 G5R6Hd6Zt3g1T0w0TIvYrUVNQpGaQv0ED/I1v65C6k/gpnmBP5EP4AXNysft3HJuo1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g6lap0av;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3815B606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3815B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g6lap0av
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso510827eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797315331; x=1797920131; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4PO0Fn3a9qmEUB3uH0ZcBOsLwfmoYpHQ+RLxFonL24g=;
        b=g6lap0av42EvGAafScyFFRxTU7wT/ZrwhTq2tvEhVGv1Js6ZDU92o/v3xdqNqXfcvf
         dSyfkvT350g85yCpKphsBQdFABHmIEOAe0gPCikN9wXY0aDYCRyLJyrfi6eqJpIoTOgO
         U+v5PbBkV9maDoJJNs6KQOVr3XetX294re9liacR+a7b1mdAS0sMXDo3It1ldVcQ0WvT
         jwPtS0apRItUMavRhkGLMoR866skJ309VAgJ0aQSaOQnCA/vnAS//Cqkx9TIG9gkCxDZ
         94ZGhk2QZJ8ctUbxp9VJWwuyRg/jJ9wS7qIRhd6d1jiAlT4AQ8g3t3IlmwMi0Uj7BMKR
         8G2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315331; x=1797920131;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PO0Fn3a9qmEUB3uH0ZcBOsLwfmoYpHQ+RLxFonL24g=;
        b=gO6HdiWm6mWPu0KftW+bt4chkdDSu2eE/ln3m1Dk5grvlIL67okI1+01S/3vkPzSAv
         Z6yUJMWEQ+ktotymnqcF63CyA7pns74GC+t5GPE9oD1D1JAuvQoG8G6Rt9r9UkPuhyYF
         sIr/Sd4omWVK25QUSYNa3e2FHLXvbPZUr4Nk1EAR/v8rwW8LAlJnTKuursa+O6W/fGqr
         2XPAjbi0UTqxNCmqCwsH1LPLi0BaqJv0yQmzIW6LJr6xMvZ52LZxfrg31JcCP0Zm+5Lf
         2C4xtCK3VjWRHxoi+MMVjIFzBsYB9Ga0Z+4fq9wmaDuNzzQoH4eDIsXq4Eq2pnZTKnj2
         2deA==
X-Forwarded-Encrypted: i=1; AL+hErHsJu92wMVSRDJzrRkFrnqWEBdkBhlEyhRpsiDsrZadZa0r7/MrO/J0m5oOM6RNdOZ3vHO+0NER0NuFF0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGo8J478QMFU0A31RsCJD2VSm3TTQ4YAi6xx/Mtp15L1o4chod/
	PuTX1sa81BIEPEfF2reU+hpucP49vqpYhWpn6llq9gIylddkzTR0MYQcRQWL0SA7UxmTqjVnS/X
	M2GavVZqmGQ==
X-Received: from dyu22.prod.google.com ([2002:a05:693c:8116:b0:38a:4697:cb25])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2144:b0:36f:551:2bd5
 with SMTP id 5a478bee46e88-38a40bc18d9mr1586696eec.32.1797315330942; Mon, 14
 Dec 2026 22:15:30 -0800 (PST)
Date: Mon, 14 Dec 2026 22:14:55 -0800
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
Message-ID: <74480235a1a257eef1d5f77ceb4f8938c419ddd0.1797314884.git.irogers@google.com>
Subject: [PATCH 08/10] perf vendor events intel: Update novalake events from
 1.05 to 1.06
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

  https://github.com/intel/perfmon/commit/7ed0e4838fa7adc3fccb2ab13091d476ea4b25ac

Re-generate novalake events with create_perf_json.py:

- Deprecate cpu_core L1D.REPLACEMENT.
- Update cpu_core ARITH.IDIV_ACTIVE and cpu_atom UOPS_RETIRED.MS
  descriptions.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/arch/x86/mapfile.csv            | 2 +-
 tools/perf/pmu-events/arch/x86/novalake/cache.json    | 4 ++--
 tools/perf/pmu-events/arch/x86/novalake/pipeline.json | 5 +++--
 3 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-events/arch/x86/mapfile.csv
index 55a7f4bec439..f19227366946 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -27,7 +27,7 @@ GenuineIntel-6-BD,v1.28,lunarlake,core
 GenuineIntel-6-(AA|AC|B5),v1.24,meteorlake,core
 GenuineIntel-6-1[AEF],v4,nehalemep,core
 GenuineIntel-6-2E,v4,nehalemex,core
-GenuineIntel-18-[13],v1.05,novalake,core
+GenuineIntel-18-[13],v1.06,novalake,core
 GenuineIntel-6-(CC|D5|E5),v1.08,pantherlake,core
 GenuineIntel-6-A7,v1.06,rocketlake,core
 GenuineIntel-6-2A,v19,sandybridge,core
diff --git a/tools/perf/pmu-events/arch/x86/novalake/cache.json b/tools/perf/pmu-events/arch/x86/novalake/cache.json
index 808858f1871e..079ac99f6348 100644
--- a/tools/perf/pmu-events/arch/x86/novalake/cache.json
+++ b/tools/perf/pmu-events/arch/x86/novalake/cache.json
@@ -29,11 +29,11 @@
         "Unit": "cpu_core"
     },
     {
-        "BriefDescription": "Cachelines replaced into the L0 and L1 d-cache. Successful replacements only (not blocked) and exclude WB-miss case",
+        "BriefDescription": "This event is deprecated.",
         "Counter": "0,1,2,3,4,5,6,7",
+        "Deprecated": "1",
         "EventCode": "0x51",
         "EventName": "L1D.REPLACEMENT",
-        "PublicDescription": "Counts cachelines replaced into the L0 and L1 d-cache.",
         "SampleAfterValue": "1000003",
         "UMask": "0x5",
         "Unit": "cpu_core"
diff --git a/tools/perf/pmu-events/arch/x86/novalake/pipeline.json b/tools/perf/pmu-events/arch/x86/novalake/pipeline.json
index 382d08f79416..9b0dbe677683 100644
--- a/tools/perf/pmu-events/arch/x86/novalake/pipeline.json
+++ b/tools/perf/pmu-events/arch/x86/novalake/pipeline.json
@@ -31,12 +31,12 @@
         "Unit": "cpu_atom"
     },
     {
-        "BriefDescription": "Cycles when integer divide unit is busy executing divide or square root operations.",
+        "BriefDescription": "Cycles when integer divide unit is busy executing divide operations.",
         "Counter": "0,1,2,3,4,5,6,7",
         "CounterMask": "1",
         "EventCode": "0xb0",
         "EventName": "ARITH.IDIV_ACTIVE",
-        "PublicDescription": "Counts cycles when divide unit is busy executing divide or square root operations. Accounts for integer operations only.",
+        "PublicDescription": "Counts cycles when divide unit is busy executing divide operations. Accounts for integer operations only.",
         "SampleAfterValue": "1000003",
         "UMask": "0x8",
         "Unit": "cpu_core"
@@ -2413,6 +2413,7 @@
         "Data_LA": "1",
         "EventCode": "0xc2",
         "EventName": "UOPS_RETIRED.MS",
+        "PublicDescription": "Counts the number of uops that are from the complex flows issued by the micro-sequencer (MS).  This includes uops from flows due to complex instructions, faults, assists, and inserted flows. Available PDIST counters: 0,1",
         "SampleAfterValue": "1000003",
         "UMask": "0x4",
         "Unit": "cpu_atom"
-- 
2.56.1.987.g2ec0ab4260-goog

