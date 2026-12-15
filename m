Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370398;
	b=YhHsLDUNoHWppp7/o0CPNbu01R8a48zZswO0X/3GC/Bjmz7aW39K8cY5memXJ/v8qwpO
	 HXKknQ2A6+MNPfB1v4jSEdY7gloInCMhzYPt4+fi5V2laUrBMkcBq6f0yp2fd/b4LCPHY
	 3HjxEocwhHQEP3dcnm5ll4Mzd9cHIkltQXo/Y+wST5MDV2uX3WlzsCwEel3cWI1JTfd4d
	 7HKbeJhlBf4ILjJneQvomX62xCyJApU70IWVCh/o3SGnGGOHrO79CVnV9h1dvIRT/mkZ6
	 TiqEVT5BXWeHbnxTTLCupmsS2CjOvVzpWKDkQIsI2A4mgPNqYUtcefDofgpEpS5lG1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8wskUwQK3uwrnDFXTfQFlFWt89ccN9nsWNVNc6Hr+kM=;
	b=dhzJmNpYq5PgjTz/EkrooUQwa2PaptCAuTeQejYH4Yb2eGOO2wvTguON8+Nn8RA7cSN3
	 u22Msd0w7C0GsPMUbSA2b5237Ugc/BRYjN/sN3eTidvnddHJEgb60prNd9DQIEXWVLrDK
	 MALR9iYr/XccHl/3PCoEWgOVdT9QCVJgysGBbw1hqFwFRW/xNCI8NCVjiboyTCANl1pTA
	 i3QSR2YND3dZxHiQTpaiz8jn4pI8QWdxLSZPU132+F281HO8KqmGC9QUmj53MElWYFjxp
	 HNaDLIbIVO169JRXmsGJ+1kGc2Rf8/Ci0U149xDyjKPre7YQ6N+FYc3Xgsb/UWnq9rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SqopS0Hy;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 341E9606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 341E9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SqopS0Hy
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1460478eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370397; x=1797975197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8wskUwQK3uwrnDFXTfQFlFWt89ccN9nsWNVNc6Hr+kM=;
        b=SqopS0HyMfnl7jgMfsYUSj1X4gbQS+ix8PW6n2bnoTcDLWB2Wv/QoP6iRsG+ClU0C2
         bRhK8zYm3SLfSuQj43wqz5tUp9n3HuEnCGDsudHFqjX1tvR2whPFW0NzRNYoN5GB3RD2
         x7dbL8lHEqejae5o/b/aAMN36teF/wymG55hhc51zaCzTGJyaWjX2hJCGhsZ9mfDDo+g
         hjOXC4Ouv+vyqiiQk2rvfzLI3inzpHI+PktzZEHMc/+Mu8Q3MymZSt1NvIa2Zh1QOBSs
         vZmvZAbcRvTnM3GaNrZReW6pXDFjdMBzwqlL3JVXo7tzw9Y/lwoxMTkLyubBLiSOrnN0
         FwuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370397; x=1797975197;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8wskUwQK3uwrnDFXTfQFlFWt89ccN9nsWNVNc6Hr+kM=;
        b=gFO5FsaTQYJz6kYiKpaIAu1Dpl54uK20pDsMwUetl1Ycpe0IYfMrUmk2ispT2/RTwA
         i92tn87OcB6dMjIhLHWUC/Ilaia4C1XKpjHN5VN76psefi+WZtSuKhoaUY/HGo8sEz1i
         ye9fr7F/sR1ejjmrCMwXMJR+Cbuu1pVyvk2k140HBNFrXr30UxsbvqfBhdNghLLKN/1q
         Pcs/WtYbqoV+UMaKjyv8bKSY0fVXw22Ec+gqeLJpUisx4XungG4PCYms8j31EQ1JxSyF
         RVvMsKuln02RUkffR15y4iRD+maXsUlymrYrLKwFX1wJPGKs0Vs8ljCG8BbpsjhGb/eZ
         nfBg==
X-Forwarded-Encrypted: i=1; AL+hErH6a7gnaqqOKPQTrA6ydL6POCoQOtLXQtOsMMFcY1GdGxCOxMfm8YIu0OeATZGXysRk/vKsQYLzyqkxfr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhkMNo+8Wsue+OmoFkEefD80Cy9sCYYXQHQ3li8z8xzmudnsyX
	oeLO/oRGUsrTTDFzi77xLhNH5kBEApettNedO8+ctFrXLrBN41VcjFGRYnGGb0acp1UvZMyCxZd
	iOTQl3qfsvw==
X-Received: from dybci25.prod.google.com ([2002:a05:7300:a499:b0:386:c2e4:36b6])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:bc10:b0:389:ad60:9c8e
 with SMTP id 5a478bee46e88-38a540bcd96mr864682eec.9.1797370396988; Tue, 15
 Dec 2026 13:33:16 -0800 (PST)
Date: Tue, 15 Dec 2026 13:32:20 -0800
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
Message-ID: <9015d89dd02b85bcb374eb1a7632bf5039827149.1797367001.git.irogers@google.com>
Subject: [PATCH v2 01/11] perf vendor events intel: Update alderlake events
 from 1.41 to 1.42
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

  https://github.com/intel/perfmon/commit/9a84868c0e145d9dca4a1bcac4d0e170f=
803d61e

Re-generate alderlake events with create_perf_json.py:

- Add cpu_core MEM_TRANS_RETIRED.LOAD_LATENCY and
  MEM_TRANS_RETIRED.LOAD_LATENCY_GT_2 events.
- Add cpu_atom MACHINE_CLEARS.ANY event.
- Update the cpu_core SQ_MISC.BUS_LOCK SampleAfterValue and fix a
  typo in the MACHINE_CLEARS.MEMORY_ORDERING description.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../pmu-events/arch/x86/alderlake/cache.json  |  2 +-
 .../pmu-events/arch/x86/alderlake/memory.json | 27 ++++++++++++++++++-
 .../arch/x86/alderlake/pipeline.json          |  8 ++++++
 tools/perf/pmu-events/arch/x86/mapfile.csv    |  2 +-
 4 files changed, 36 insertions(+), 3 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/alderlake/cache.json b/tools/pe=
rf/pmu-events/arch/x86/alderlake/cache.json
index 45c4df7a17e1..9f7792859b62 100644
--- a/tools/perf/pmu-events/arch/x86/alderlake/cache.json
+++ b/tools/perf/pmu-events/arch/x86/alderlake/cache.json
@@ -1620,7 +1620,7 @@
         "EventCode": "0x2c",
         "EventName": "SQ_MISC.BUS_LOCK",
         "PublicDescription": "Counts the more expensive bus lock needed to=
 enforce cache coherency for certain memory accesses that need to be done a=
tomically.  Can be created by issuing an atomic instruction (via the LOCK p=
refix) which causes a cache line split or accesses uncacheable memory.",
-        "SampleAfterValue": "100003",
+        "SampleAfterValue": "503",
         "UMask": "0x10",
         "Unit": "cpu_core"
     },
diff --git a/tools/perf/pmu-events/arch/x86/alderlake/memory.json b/tools/p=
erf/pmu-events/arch/x86/alderlake/memory.json
index a8d5470b1b47..62f39ff4a375 100644
--- a/tools/perf/pmu-events/arch/x86/alderlake/memory.json
+++ b/tools/perf/pmu-events/arch/x86/alderlake/memory.json
@@ -142,7 +142,7 @@
         "Counter": "0,1,2,3,4,5,6,7",
         "EventCode": "0xc3",
         "EventName": "MACHINE_CLEARS.MEMORY_ORDERING",
-        "PublicDescription": "Counts the number of Machine Clears detected=
 dye to memory ordering. Memory Ordering Machine Clears may apply when a me=
mory read may not conform to the memory ordering rules of the x86 architect=
ure",
+        "PublicDescription": "Counts the number of Machine Clears detected=
 due to memory ordering. Memory Ordering Machine Clears may apply when a me=
mory read may not conform to the memory ordering rules of the x86 architect=
ure",
         "SampleAfterValue": "100003",
         "UMask": "0x2",
         "Unit": "cpu_core"
@@ -189,6 +189,18 @@
         "UMask": "0x9",
         "Unit": "cpu_core"
     },
+    {
+        "BriefDescription": "Counts randomly selected loads when the laten=
cy from first dispatch to completion is greater than any number of cycles."=
,
+        "Counter": "1,2,3,4,5,6,7",
+        "Data_LA": "1",
+        "EventCode": "0xcd",
+        "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY",
+        "MSRIndex": "0x3F6",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than any number of cycles.=
 Reported latency may be longer than just the memory latency.",
+        "SampleAfterValue": "100003",
+        "UMask": "0x1",
+        "Unit": "cpu_core"
+    },
     {
         "BriefDescription": "Counts randomly selected loads when the laten=
cy from first dispatch to completion is greater than 1024 cycles.",
         "Counter": "1,2,3,4,5,6,7",
@@ -228,6 +240,19 @@
         "UMask": "0x1",
         "Unit": "cpu_core"
     },
+    {
+        "BriefDescription": "Counts randomly selected loads when the laten=
cy from first dispatch to completion is greater than 2 cycles.",
+        "Counter": "1,2,3,4,5,6,7",
+        "Data_LA": "1",
+        "EventCode": "0xcd",
+        "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_2",
+        "MSRIndex": "0x3F6",
+        "MSRValue": "0x2",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 2 cycles. Reported la=
tency may be longer than just the memory latency.",
+        "SampleAfterValue": "100003",
+        "UMask": "0x1",
+        "Unit": "cpu_core"
+    },
     {
         "BriefDescription": "Counts randomly selected loads when the laten=
cy from first dispatch to completion is greater than 2048 cycles.",
         "Counter": "1,2,3,4,5,6,7",
diff --git a/tools/perf/pmu-events/arch/x86/alderlake/pipeline.json b/tools=
/perf/pmu-events/arch/x86/alderlake/pipeline.json
index 1b9482b02bc5..f3e71c1598f2 100644
--- a/tools/perf/pmu-events/arch/x86/alderlake/pipeline.json
+++ b/tools/perf/pmu-events/arch/x86/alderlake/pipeline.json
@@ -1220,6 +1220,14 @@
         "UMask": "0x1",
         "Unit": "cpu_core"
     },
+    {
+        "BriefDescription": "Counts the total number of machine clears for=
 any reason including, but not limited to, memory ordering, memory disambig=
uation, SMC, and FP assist.",
+        "Counter": "0,1,2,3,4,5",
+        "EventCode": "0xc3",
+        "EventName": "MACHINE_CLEARS.ANY",
+        "SampleAfterValue": "20003",
+        "Unit": "cpu_atom"
+    },
     {
         "BriefDescription": "Number of machine clears (nukes) of any type.=
",
         "Counter": "0,1,2,3,4,5,6,7",
diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-ev=
ents/arch/x86/mapfile.csv
index aba6574b3abd..f58f0d34757d 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -1,5 +1,5 @@
 Family-model,Version,Filename,EventType
-GenuineIntel-6-(97|9A|B7|BA|BF),v1.41,alderlake,core
+GenuineIntel-6-(97|9A|B7|BA|BF),v1.42,alderlake,core
 GenuineIntel-6-BE,v1.41,alderlaken,core
 GenuineIntel-6-C[56],v1.21,arrowlake,core
 GenuineIntel-6-(1C|26|27|35|36),v5,bonnell,core
--=20
2.98.0.rc1.278.g4ba0cf19fe-goog

