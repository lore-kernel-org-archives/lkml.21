Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236912;
	b=G629b7/4cgcBNKU2gGsa824il4imdXtJjsxDrj+eQqeoz7izA9LW1592kJT4eo/P0A84
	 i2wM+pkvXAUfa6IyR9W7L/GkLIDXGJJ2Pi4cctx6hRSiohxKr0PUKeC1+aQ3WfXgU7z6H
	 Ph0ZVk/woBuBQGs9z+2+oOcx6bu+hBy0DNgBFpylaQLzXbHVKqDeZmkDBjxVwP4DMEQSa
	 raAEaWbWecd2T/xMTqEZd5I9bfGOhcXwGCyOG4CmhM9jDzd3omH5LLDUuaJm+Ga9amUxk
	 JnsTAQ+8bdRo8PAY32TWxzdMkcwN4kDenHgEp97lswVNo7a8ukeytCjzwOuocW1JgsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Qo4cyJFj2avWVBsAWVL0M2ie0BSclQbKTr2U5/w7LzU=;
	b=Zy4uQ1GlNAf/40Ygz2+BXNClJOVULSEcKFVJ0bD+Q46lpSF4UOPR/He5SUFBcuMW4IrQ
	 14rzKJsAEmVOb1aNyBxAto7zSQtiepcg1FpZv2psKkQh6iXtFugJmXK5dXmZmVwZ03uTh
	 zJtoVFNE0mDPNoqHntl3uQlvCI+JWwwb4P4G5RT4Tg+cabcxq7SzZg42obhR6YEZj5LVH
	 oLnHPcGHXo3YPA/fdOlwrzYbg5KXf6Adyf5YCYwdf5dtgJ7PElXpT6cGjKGIXPvq9ZXkP
	 07A70qN1Cb+Hfb2lBs8ViyxrmPjs3ne2/MAiW1/POzNWYTI/sH5X0ADeGow4/38gZ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W4f+HmAf;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 331BE606A6AA
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 331BE606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W4f+HmAf
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b588e4bd7fso9423290c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796236907; x=1796841707; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qo4cyJFj2avWVBsAWVL0M2ie0BSclQbKTr2U5/w7LzU=;
        b=W4f+HmAfS807/s7y1Yr/mSebaU0YXTIi3Keg3ccrMHxShFZeJje8erJJjqdWobDB7M
         N4oeyjsosLU/uACHFg4GVax/DUZKySTTRUqIV4kbHW2fxSq0HmLq59lYTrX8aMc/06o6
         Ow35aIeoBDrZwI96ZlZtypKdkthwfdDc4MDLqdnoQShMif4xdHpVt5gl0MUSi8QxXRtR
         AKWzh+ldfe/wJz3WSUEYwinTHgwRteB/LBh0ETEjx8jYQj/4rUL4jpGpsVphcunbo7MT
         8YCgzKms8zV0K2zdTXeiJQuIsO1PbzTgRxYOfGfm7POXjaNeE0MK222P0FIDeGjNHD/c
         zB+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236907; x=1796841707;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qo4cyJFj2avWVBsAWVL0M2ie0BSclQbKTr2U5/w7LzU=;
        b=Gx3waPlqTY01basl5p7lAaMiU/Cpw8kx51XZ3vz/ldOyHlslAv0gtGZuWkcXimjPiC
         2/uO+SbhEfXkz7gDEjVhEu/yiJ7kn9k2LkgsP54X0Peo61OhaJ30kVgbhYMnADyUeX4q
         zK1IRQN8hxV7MAcTpBXLAhTfOtL2c57YQYdksNJ5H91Ef+XxnAzWnaAsbRn8wD9WvL38
         WhrnH6x8qsC26u5G4uwxq3pTNy1s2J8H6BlSg7m+mRxcts/gyaQC/PzrZTKJk4QHxsYV
         rEQv9GxMg/RsoLAvbyqxii7OYZuoQpmkydY6ihE/3a4n7ZvDbyLs00dzxDv+b3JvBgrB
         gt2A==
X-Forwarded-Encrypted: i=1; AL+hErGn8QN2PzxYixj4aIf9qkB6i5lIUnwsSmabfLZWrJFPNEc3a8siPD2EmvOFTC66/rRbPjn/UnloUFACdjk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z7QUT3oIdx2u6xpcbNs5PBr2G8mFwEKFb9/yppY8XIRtZ8+7k
	rmrPOD1fzpchuq8wAzPFu9V/CbCmKwmcvMeLuCT5vQy+pj9vsN5n30bRwpmxvhzr0QXs/r4PW8g
	R5V4+g5b26w==
X-Received: from dlep16-n2.prod.google.com ([2002:a05:701b:4590:20b0:1b5:55a9:d18a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4583:10b0:185:33ab:4d55
 with SMTP id a92af1059eb24-1b5569101fdmr37938360c88.29.1796236907008; Wed, 02
 Dec 2026 10:41:47 -0800 (PST)
Date: Wed,  2 Dec 2026 10:40:32 -0800
In-Reply-To: <cover.1796231664.git.irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796231664.git.irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <e878dcad38d532c455f3c7b462ddb5a25913763a.1796231665.git.irogers@google.com>
Subject: [PATCH v2 27/36] perf vendor events intel: Update novalake events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Chun-Tse Shao <ctshao@google.com>, 
	Lalit Maganti <lalitmaganti@gmail.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Re-generate novalake events with create_perf_json.py:

- Drop bogus Available PDIST counters text from non-precise events.
- Fix counter count initialization in counter.json.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../perf/pmu-events/arch/x86/novalake/counter.json |  2 +-
 .../perf/pmu-events/arch/x86/novalake/memory.json  |  3 ---
 tools/perf/pmu-events/arch/x86/novalake/other.json | 14 --------------
 3 files changed, 1 insertion(+), 18 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/novalake/counter.json b/tools/perf/pmu-events/arch/x86/novalake/counter.json
index 0ab92c0013b6..5697f95e6911 100644
--- a/tools/perf/pmu-events/arch/x86/novalake/counter.json
+++ b/tools/perf/pmu-events/arch/x86/novalake/counter.json
@@ -17,6 +17,6 @@
     {
         "Unit": "CBOX",
         "CountersNumFixed": "0",
-        "CountersNumGeneric": 2
+        "CountersNumGeneric": "2"
     }
 ]
\ No newline at end of file
diff --git a/tools/perf/pmu-events/arch/x86/novalake/memory.json b/tools/perf/pmu-events/arch/x86/novalake/memory.json
index 8e7488a88e77..02ad16eaf444 100644
--- a/tools/perf/pmu-events/arch/x86/novalake/memory.json
+++ b/tools/perf/pmu-events/arch/x86/novalake/memory.json
@@ -328,7 +328,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.L3_MISS",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xFF03F000000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.L3_MISS Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -340,7 +339,6 @@
         "EventName": "OMR.DEMAND_RFO.L3_MISS",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xFF03F000000002",
-        "PublicDescription": "OMR.DEMAND_RFO.L3_MISS Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -352,7 +350,6 @@
         "EventName": "OMR.READS_TO_CORE.L3_MISS",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xFF03F000004477",
-        "PublicDescription": "OMR.READS_TO_CORE.L3_MISS Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
diff --git a/tools/perf/pmu-events/arch/x86/novalake/other.json b/tools/perf/pmu-events/arch/x86/novalake/other.json
index 1c0d4e729e1f..fbc5d5466f88 100644
--- a/tools/perf/pmu-events/arch/x86/novalake/other.json
+++ b/tools/perf/pmu-events/arch/x86/novalake/other.json
@@ -158,7 +158,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.ANY_MEMORY",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xF5030000000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.ANY_MEMORY Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -170,7 +169,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.ANY_RESPONSE",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0x4000000000000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.ANY_RESPONSE Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -182,7 +180,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HIT",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xED000400000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HIT Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -194,7 +191,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HIT.SNP_HIT_NO_FWD",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0x4D000400000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HIT.SNP_HIT_NO_FWD Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -206,7 +202,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HITESF",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xE5000400000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HITESF Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -218,7 +213,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HITM",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xE9000400000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HITM Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -230,7 +224,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.MEM_REGION_0",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xF5010000000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.MEM_REGION_0 Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -242,7 +235,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.MEM_REGION_1",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xF5020000000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.MEM_REGION_1 Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -254,7 +246,6 @@
         "EventName": "OMR.DEMAND_RFO.ANY_RESPONSE",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0x4000000000000002",
-        "PublicDescription": "OMR.DEMAND_RFO.ANY_RESPONSE Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -266,7 +257,6 @@
         "EventName": "OMR.DEMAND_RFO.L3_SAME_CBB.HITM",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xE9000400000002",
-        "PublicDescription": "OMR.DEMAND_RFO.L3_SAME_CBB.HITM Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -278,7 +268,6 @@
         "EventName": "OMR.MODIFIED_WRITE.ANY_RESPONSE",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0x4000000000000808",
-        "PublicDescription": "OMR.MODIFIED_WRITE.ANY_RESPONSE Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -290,7 +279,6 @@
         "EventName": "OMR.READS_TO_CORE.ANY_MEMORY",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xF5030000004477",
-        "PublicDescription": "OMR.READS_TO_CORE.ANY_MEMORY Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -302,7 +290,6 @@
         "EventName": "OMR.READS_TO_CORE.ANY_RESPONSE",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0x4000000000004477",
-        "PublicDescription": "OMR.READS_TO_CORE.ANY_RESPONSE Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -314,7 +301,6 @@
         "EventName": "OMR.STREAMING_WR.ANY_RESPONSE",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0x4000000000000800",
-        "PublicDescription": "OMR.STREAMING_WR.ANY_RESPONSE Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
-- 
2.56.1.915.g69d5ec7298-goog

