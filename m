Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370408;
	b=l03VmLyldrrMCJJsyQ3Cyxh7pkLH1PQH13XThK//5EkZmG946GB5csVBmzOEggxfA39q
	 qd+z7S3XB5pJk8UFDTgC/ZtBVG8skON5Vg903Dqf/GaJdDfDODgLwcMdCAePeAkZEGjJj
	 pzr6Yj+YY/+GFMK3kfIJ0r0rtJ14TclUZ8lpcgM603TsJLnFdr5uQ3DmkLNceAaogUvTD
	 FduEnvh5IOsUrSmcGqjCH7NXqGKJvAB+wS4Rr4JQ8KAZvYzLi5+/C/LeKtmj7J13dwTwF
	 LbydJG36qQsxSezczWMNvGtIq0EM++u0seF9xWMzu61YsWwzMloH3WXDg+I4hqRsjNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/+SruzVVqoizKsb0C+J3ceqPrPJgpR8Dt96dMqp6UuY=;
	b=qJ51eYCXBfRq8CPWYu9XTLUI+5ibbUtWvIvKts87iJw1yL4lhFPl3Ps94gqJDBIGZnp3
	 tHVXDeN3klEUmqmTHdy1zzH+E6DmKnTsKhCQ0RPDnQF2X2ieq0tm0MuKek+LR2C5yyTBW
	 UHQZU9Ws/TfBsIoFi25Jju4JynQMoiGG3AoAPLfuEvoBb5FI/P09p7fYFI60iuN2y2vnW
	 11MUQaYhAOzUHHsn6l2VSR6PpO/4sgIDm8pHkJEhRDSh0wBkyW9+5BG1qIh4jNBqkqrqu
	 EsZmqfn3rcM0V3j3KKIgWxp1yczmtq8lTPJbS/WaFvAuz4++1N6jSoS4tn6XJMWSDuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ogM8VbbM;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA50606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ogM8VbbM
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-139b62317d0so3097161c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370407; x=1797975207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/+SruzVVqoizKsb0C+J3ceqPrPJgpR8Dt96dMqp6UuY=;
        b=ogM8VbbM6AO7AA8xTQ++zDQjkmj7uJlPvI9UgdNdZfN3w9oAb6vU9N/fpiAEOyM9BC
         gh9S0KlVzS88Y8cbhnimrUShgaMyXFUjJ8kLDUIE+kWbOaP65i8x9FQ0LXZYDzD+GTZs
         /cyDYbxU/2YMnapgmOaVV8km9hv9I16QNUI1UBTeeczBWHmUKF97Ug/BIgaJJW4gKnaJ
         CLHtfXm1i+0sdhXDRrDsylk2NPTY2Alf5DBE5HP55JXVwKuuAOdeZGwtdab+OPso5SUT
         D1VLSxBECfcQAhrXpwc8kXu4Vr/HyFskfZwZkBwsPew2cdCWqeMYGbaSpICRHfmZ7SQG
         c8Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370407; x=1797975207;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/+SruzVVqoizKsb0C+J3ceqPrPJgpR8Dt96dMqp6UuY=;
        b=xrbXrK6IZxvZKWV7JrO5At0LKvrWnmmw93SE59X9mutSqQS/AR7tTOAuquOJmkAp1B
         2ry3tVmI8uEEB8T5bb9+0yq2zp8LRQEs8fVisgBn453VruOPdZWHYa3rsiab24bH/t93
         PYUw9QVjuqxC4ASPX4xehEe5DO5FaJu3eKwocZihI6QsdnvEx7NGyE3L4Su2+xrW0sCK
         fnqCwhV66WwuXLQB+sxkCpoMrtOnU6Ak13Gqc8A/ruwqFzmOH7C9cBtDyefkJ7+NS8pS
         /kT1a3mtN8I7tGr5VNekNb7elHV1P8/IGskwM/CHdS1T/hiA2VPDbWpqA53yK2Aglk0T
         YO1g==
X-Forwarded-Encrypted: i=1; AL+hErFCAFBWzPyw5vAtBWac5xMEil0U4oqQzmoJi7AbNvnHGR8Sz8odTpWoz4Aw6yp9YJRGbmF3Md30EqhUo5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5GKquCzumAcVYAIt5uj5BjHnDoLMiGTiYqolyxSFKvfAX/Uah
	78d+K3+sYLcAjp6ieEhUoGpNvelEUcwUIw6hoWLG0wblsTpCSSbOgr3COI64r4MbHM4SrxlECPQ
	EtitcQ9hDJg==
X-Received: from dldyr7-n1.prod.google.com ([2002:a05:701b:4507:10b0:1b5:a9b3:6bcc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:28d:10b0:1b2:6cba:7f48
 with SMTP id a92af1059eb24-1b8ee7af078mr33960c88.31.1797370406708; Tue, 15
 Dec 2026 13:33:26 -0800 (PST)
Date: Tue, 15 Dec 2026 13:32:23 -0800
In-Reply-To: <cover.1797367001.git.irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797367001.git.irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <9f863a6d09133caec9ac605ac6d992d424cc229e.1797367001.git.irogers@google.com>
Subject: [PATCH v2 04/11] perf vendor events intel: Update clearwaterforest
 events from 1.04 to 1.05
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
Content-Transfer-Encoding: quoted-printable

The updated events were published in:

  https://github.com/intel/perfmon/commit/1f7b71e2c5ac6138954535789256d0f89=
577a926

Re-generate clearwaterforest events with create_perf_json.py:

- Add MEM_BOUND_STALLS_IFETCH.{ALL,L2_HIT,L2_MISS,LLC_HIT,
  LLC_MISS_OTHERMOD}, MEM_BOUND_STALLS_LOAD.{ALL,L2_MISS,LLC_MISS}
  and BR_INST_RETIRED.{FAR_BRANCH,TAKEN} events.
- Update the existing MEM_BOUND_STALLS_LOAD.* descriptions to note
  the 1023 cycle limit per stall occurrence.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../arch/x86/clearwaterforest/cache.json      | 78 +++++++++++++++++--
 .../arch/x86/clearwaterforest/pipeline.json   | 18 +++++
 tools/perf/pmu-events/arch/x86/mapfile.csv    |  2 +-
 3 files changed, 91 insertions(+), 7 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/clearwaterforest/cache.json b/t=
ools/perf/pmu-events/arch/x86/clearwaterforest/cache.json
index c7c43b108022..7e2e9696f08f 100644
--- a/tools/perf/pmu-events/arch/x86/clearwaterforest/cache.json
+++ b/tools/perf/pmu-events/arch/x86/clearwaterforest/cache.json
@@ -154,7 +154,57 @@
         "UMask": "0x4f"
     },
     {
-        "BriefDescription": "Counts the number of cycles the core is stall=
ed due to a demand load which hit in the L2 cache.",
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an instruction cache or TLB miss. Limited to a cycl=
e count of 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.ALL",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x7f"
+    },
+    {
+        "BriefDescription": "Counts the number of cycles the core is stall=
ed due to an instruction cache or TLB miss which hit in the L2 cache. Limit=
ed to a cycle count of 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.L2_HIT",
+        "PublicDescription": "Counts the number of cycles the core is stal=
led due to an instruction cache or Translation Lookaside Buffer (TLB) miss =
which hit in the L2 cache.",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x1"
+    },
+    {
+        "BriefDescription": "Counts the number of cycles the core is stall=
ed due to an instruction cache or TLB miss which missed the L2 cache. Limit=
ed to a cycle count of 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.L2_MISS",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x7e"
+    },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an icache or itlb miss which hit in the LLC. Limite=
d to a cycle count of 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.LLC_HIT",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x6"
+    },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an icache or itlb which missed all the caches, a sn=
oop was required, and hits in another core or module on same die.  Another =
core provides the data with a fwd, no fwd, or hitM. Limited to a cycle coun=
t of 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.LLC_MISS_OTHERMOD",
+        "PublicDescription": "Counts the number of unhalted cycles when th=
e core is stalled due to an icache or itlb which missed all the caches, a s=
noop was required, and hits in other core or module on same die.  Another c=
ore provides the data with a fwd, no fwd, or hitM.",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x8"
+    },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an L1 demand load miss. Limited to a cycle count of=
 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x34",
+        "EventName": "MEM_BOUND_STALLS_LOAD.ALL",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x7f"
+    },
+    {
+        "BriefDescription": "Counts the number of cycles the core is stall=
ed due to a demand load which hit in the L2 cache. Limited to a cycle count=
 of 1023 per stall occurrence.",
         "Counter": "0,1,2,3,4,5,6,7",
         "EventCode": "0x34",
         "EventName": "MEM_BOUND_STALLS_LOAD.L2_HIT",
@@ -163,7 +213,15 @@
         "UMask": "0x1"
     },
     {
-        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which hit in the LLC.",
+        "BriefDescription": "Counts the number of cycles the core is stall=
ed due to a demand load which missed the L2 cache. Limited to a cycle count=
 of 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x34",
+        "EventName": "MEM_BOUND_STALLS_LOAD.L2_MISS",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x7e"
+    },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which hit in the LLC. Limited to=
 a cycle count of 1023 per stall occurrence.",
         "Counter": "0,1,2,3,4,5,6,7",
         "EventCode": "0x34",
         "EventName": "MEM_BOUND_STALLS_LOAD.LLC_HIT",
@@ -171,7 +229,7 @@
         "UMask": "0x6"
     },
     {
-        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which hit in the LLC, no snoop w=
as required. LLC provided data.",
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which hit in the LLC, no snoop w=
as required. LLC provided data. Limited to a cycle count of 1023 per stall =
occurrence.",
         "Counter": "0,1,2,3,4,5,6,7",
         "EventCode": "0x34",
         "EventName": "MEM_BOUND_STALLS_LOAD.LLC_HIT_NOSNOOP",
@@ -179,7 +237,7 @@
         "UMask": "0x2"
     },
     {
-        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which hit in the LLC, a snoop wa=
s required, the snoop misses  or the snoop hits but no fwd. LLC provides th=
e data.",
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which hit in the LLC, a snoop wa=
s required, the snoop misses  or the snoop hits but no fwd. LLC provides th=
e data. Limited to a cycle count of 1023 per stall occurrence.",
         "Counter": "0,1,2,3,4,5,6,7",
         "EventCode": "0x34",
         "EventName": "MEM_BOUND_STALLS_LOAD.LLC_HIT_SNOOP",
@@ -187,7 +245,15 @@
         "UMask": "0x4"
     },
     {
-        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which missed all the caches.  DR=
AM, MMIO or other LOCAL memory type provides the data.",
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which missed all the local cache=
s. Limited to a cycle count of 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x34",
+        "EventName": "MEM_BOUND_STALLS_LOAD.LLC_MISS",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x38"
+    },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which missed all the caches.  DR=
AM, MMIO or other LOCAL memory type provides the data. Limited to a cycle c=
ount of 1023 per stall occurrence.",
         "Counter": "0,1,2,3,4,5,6,7",
         "EventCode": "0x34",
         "EventName": "MEM_BOUND_STALLS_LOAD.LLC_MISS_LOCALMEM",
@@ -195,7 +261,7 @@
         "UMask": "0x10"
     },
     {
-        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which missed all the caches, a s=
noop was required, and hits in other core or module on same die.  Another c=
ore provides the data with a fwd, no fwd, or hitM.",
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which missed all the caches, a s=
noop was required, and hits in other core or module on same die.  Another c=
ore provides the data with a fwd, no fwd, or hitM. Limited to a cycle count=
 of 1023 per stall occurrence.",
         "Counter": "0,1,2,3,4,5,6,7",
         "EventCode": "0x34",
         "EventName": "MEM_BOUND_STALLS_LOAD.LLC_MISS_OTHERMOD",
diff --git a/tools/perf/pmu-events/arch/x86/clearwaterforest/pipeline.json =
b/tools/perf/pmu-events/arch/x86/clearwaterforest/pipeline.json
index 6cea91277d5c..6bf4750e6ef0 100644
--- a/tools/perf/pmu-events/arch/x86/clearwaterforest/pipeline.json
+++ b/tools/perf/pmu-events/arch/x86/clearwaterforest/pipeline.json
@@ -106,6 +106,15 @@
         "SampleAfterValue": "1000003",
         "UMask": "0x2"
     },
+    {
+        "BriefDescription": "Counts the number of far branch instructions =
retired, includes far jump, far call and return, and interrupt call and ret=
urn.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0xc4",
+        "EventName": "BR_INST_RETIRED.FAR_BRANCH",
+        "PublicDescription": "Counts the number of far branch instructions=
 retired, includes far jump, far call and return, and interrupt call and re=
turn. Available PDIST counters: 0,1",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x100"
+    },
     {
         "BriefDescription": "Counts the number of near CALL branch instruc=
tions retired.",
         "Counter": "0,1,2,3,4,5,6,7",
@@ -246,6 +255,15 @@
         "SampleAfterValue": "1000003",
         "UMask": "0xfb"
     },
+    {
+        "BriefDescription": "Counts the total number of taken branch instr=
uctions retired",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0xc4",
+        "EventName": "BR_INST_RETIRED.TAKEN",
+        "PublicDescription": "Counts the total number of taken branch inst=
ructions retired Available PDIST counters: 0,1",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x1fb"
+    },
     {
         "BriefDescription": "Counts the total number of mispredicted branc=
h instructions retired for all branch types.",
         "Counter": "0,1,2,3,4,5,6,7",
diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-ev=
ents/arch/x86/mapfile.csv
index 824782920802..2c959c4da261 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -7,7 +7,7 @@ GenuineIntel-6-(3D|47),v30,broadwell,core
 GenuineIntel-6-56,v12,broadwellde,core
 GenuineIntel-6-4F,v23,broadwellx,core
 GenuineIntel-6-55-[56789ABCDEF],v1.25,cascadelakex,core
-GenuineIntel-6-DD,v1.04,clearwaterforest,core
+GenuineIntel-6-DD,v1.05,clearwaterforest,core
 GenuineIntel-19-1,v1.00,diamondrapids,core
 GenuineIntel-6-9[6C],v1.05,elkhartlake,core
 GenuineIntel-6-CF,v1.26,emeraldrapids,core
--=20
2.98.0.rc1.278.g4ba0cf19fe-goog

