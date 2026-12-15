Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315323;
	b=3AFRxYwpkfi/TIoRc7sDtvFE63OvD5SXE4Dd6PjqmsciAQowjzuVoC1DLuGud74tP0sS
	 l2ummsogPUQxlK7wd9ZRRta/Yz9sPAvXkN2SbBAzxyGljcz8u8NndDRaUO1VLQd1TJ67C
	 eeNA0YDw6aiaDTUnGVYUCx6CkUaHFSDufkq7+Z586Y3lf9RYYwuvCJpCY7rN2lb02t78e
	 WjmYV9sgGWGHpaUfKQbVWC43lAhBkuN2+NaMDNgxYGFS6p4BpOxTIzPgnILgE4OCEZ+aw
	 m194su0KP8Z4/x5tQ5Tab1nefZRSLs5icy9ZS3tnSiiZ36jQyCTMyLUcoNMWvQf8ZEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Z9fka+ebX24BMgBfaVHWQxd9JHriivTQ8kdu9vaJRTU=;
	b=Ft9QU3rnjw2lGZXi2yLghOk/HK9o4PYc+C/QWburAzkffPWRgcxs1G7nSTErjHZ3HaQ3
	 HLkY9BTiJ9HPfCYJDe4jJEF7XfBdT35avlkzTzeMmj2bBXFZVuPhpq5/MJwVb8LIXMtnZ
	 ERYSBxKWDcC6tNoW2IvkE/TQLOfaN4+OcLV+PCK3KxJU43RFiYlm22DfXZLcUyJ19l52A
	 BUMaOioppixd7AB2AHQWRd0sARq43IEjWSIv6X532upX2qIYVScmPVIZSGg8Z0D4h4SFE
	 aywlaWKP64KDaJi0H+y/BfS5tigK/wfXDdfUpqwLhoe2s8KgNBRlJP/m+Ue7b8EhzvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U1XXi6RB;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62B3606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U1XXi6RB
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d6036854so910862c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797315322; x=1797920122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z9fka+ebX24BMgBfaVHWQxd9JHriivTQ8kdu9vaJRTU=;
        b=U1XXi6RBVXSPGFW3+R2qp46x2QktK75QAVSW/jNfGGpjvnKC5DDgrdYNiOCuJg628d
         clzuRu5YHSuW89TVIALIRqzBsuLTEuD2yXBA+j4p7XkpEDN+wRozispbwjYAT+P9Z2aY
         gSQgXcaXQXvJCZPfdUWzYbtGjq4mv0Mf+2byQSfmm7xNkFgD9w1Fi0Ap0slgmnbv9UU7
         2SvLr0hjAPKPGmXfO39Y+uXPy1h+2a7rYBQCS6ea4FuiRkvOXwF5FpouYjs9PSQqQVxl
         a7HJDt7C+zL1mt3YnGsuAtumnd/YJsYcHNSpWAKoMFN8k+is0g8uPoe+PItTTcfVFuiS
         9Vcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315322; x=1797920122;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z9fka+ebX24BMgBfaVHWQxd9JHriivTQ8kdu9vaJRTU=;
        b=xtv5h+jQ/8xTx2fcEi/XG0iL669LsxPk8f9wPKe8j/VcPurFCG7XlXA6PjaekTV1uT
         5QBzEWDgyfifMZeyoXiQ8SruL2NCmRrO6HzjjPBCkfKlx+zeDoHkM5Y+oBE6aqWY7CPY
         MKuY1XqjxstMmxbxTGgx/AhVs0vBoAeFTq++jJRp9CP8SkqXEisR7dV0aC0RLGObYZca
         0Tc8YONfgU39t699TqPHctX2e+dpwm6A1vnfTI/45D09g+zBshU1X/kddC+bQb3vbqoP
         a/B8ZYTYSgDkB4UXTUPOyxewa2kEMjixOGzfjzDKHZPEN8+VYkBOhJ3aoVe9wVOkbmFs
         2k8g==
X-Forwarded-Encrypted: i=1; AL+hErEBEA+8uT7tV4WfRipGE2rpi91zi0HgekQ29Dwd2wVkfSUjrmq3fKnxOrw3j3gMG52zT5f9AO5MVxE/8+8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4LIjz74GEo/qMMtNXjjxTA3PsgudurhzpazavsHg+ZGBwlU95
	sh8OhBZnfjXR7h6rrbZRNZiTUfHD4djltgfpKBPkTJlyK4vRq/EFZ+B5OUlZpGoxkSniZu4wNXt
	IbmOcaluLrg==
X-Received: from dleb20-n1.prod.google.com ([2002:a05:701b:4254:10b0:1b6:1fc3:df7d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b160:20b0:1b6:2f11:662
 with SMTP id a92af1059eb24-1b62f110d92mr5760986c88.2.1797315321528; Mon, 14
 Dec 2026 22:15:21 -0800 (PST)
Date: Mon, 14 Dec 2026 22:14:51 -0800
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
Message-ID: <497f84a400cb70dae3f29223377a1909400081d8.1797314884.git.irogers@google.com>
Subject: [PATCH 04/10] perf vendor events intel: Update clearwaterforest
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

- Add MEM_BOUND_STALLS_IFETCH.*, MEM_BOUND_STALLS_LOAD.{L2_MISS,LLC_MISS},
  and BR_INST_RETIRED.{FAR_BRANCH,TAKEN} events.
- Update MEM_BOUND_STALLS_LOAD.* descriptions to note the 1023-cycle
  per-stall-occurrence limit.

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
2.56.1.987.g2ec0ab4260-goog

