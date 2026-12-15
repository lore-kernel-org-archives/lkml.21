Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315317;
	b=rUINNsllNdFVdvL42z1ObZN5T7JxF58mERBs/jebWebM+P7C8AHHzi4zYxJmEzCmH/nE
	 h3yhnbcCfXaBY4dOE0m0sgkXEehpAcgHhTK6bX79Fq/7SclmR8W65krkuInEKyzduXsLF
	 GHZJELOjP4/r1UITxg6S9AqGNfwtwn4CK6kT6xUS1//0LK/6tRm1ykk0K3HHPI3ROdjHl
	 ZKwCyUs4ves/MGd8agz9FJ3YeHlAPVWKKAUbTwciBuHzbH1TmVG0LX7eh+wgFoxFkoC9O
	 EvzGTkGPtg7JbXAY6cRUvhIvGRrzKPr1eMY9BKeAlt1q+1U5JCe73SCRAZRN11cu21w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=h7QpyvNBJ5D9/pglROkpuKCzBlsHT9f+SUA4pODqctA=;
	b=QnwYCiB4aYOPmOyhLmOpia3EO+h2lOy4EGcRD3Yy0QgjSrJJ7htQPWspR2rfAkyuW1xu
	 YT+ZFV1SbcQ3lAbDrz8zqYsVDE5ct0rXfN/sOZOLgSbOINVeiQK4zXTl2fEzlMl+JO6lE
	 /OTPByFI4vR8wtbev1IHIPVdHANHCEzjJu0DzDtB5wvgxkwD3rgeBfO0x4skqVk/I/x8P
	 fO9GM9nnMG2GME3kZWt8EmOzdpxbHVbcPtQodKYQ6x0Tzu7M/gWOpQmd4hcJqoirDTS5x
	 NBvg3q9oNjRnViJkNNHInCF/lfj8Hui3dBYXD8g0rCifyR3SGkcXzMGjYMOXbyjWuYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SiXx8JNC;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6640606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6640606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SiXx8JNC
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386df943355so538303eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797315316; x=1797920116; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h7QpyvNBJ5D9/pglROkpuKCzBlsHT9f+SUA4pODqctA=;
        b=SiXx8JNCsar5Lia7Jecgok33M1S+yv5wNVtyttyhcGv+/JRr1rIJUA7PkOdmLbabyS
         k2egF1owUnub2CgC6/vL/01Vn/NmeRTc7j3Z+aU89KTH/r9ipwGgdBw7pr+CQbMWFV94
         tycdYcrhWqILAQIPir8hkVAmB+0rKNr1qDDlA71Bz/pcr/E5R47Jk1OkJ4cC46To143K
         bJWt1KgfAy5DhXg4l7nk1zENCEnsfy0DchXJ6BLuTUYJG21yaweTbiws80C/HC5hCTWy
         W8N7DEAqVz5jippMuw6fGubVPccpqq0wjqI3iufHpU+nCnK0KhwRBSLpksrTdEKpZ1lc
         oPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315316; x=1797920116;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h7QpyvNBJ5D9/pglROkpuKCzBlsHT9f+SUA4pODqctA=;
        b=Jz14So0/Lisv7lgtx5sdCs6D/myFEjxuAUQS7fOj1sdKAA5s6RN/5XL3oUhtjjAKFI
         2+Yq9RonieoDpVWN60MelFUqwh1UNHW7LQOdfXJDkysFZT584MR9Mkzi478av7EfZnQM
         /aQ7Tl8UoEK2oKIMIGYzcvCPqgT6fevjk9POXzkKs91MDCqYvnXAxl11Z9yIwku9I2mx
         54mG9y2dHHisno4hyKmkryTQQnw2JIA3RWWQTjIlxyAOZDl+Br4jnkoAK3jcKjneWFO0
         2XcmeWW2xSnHvRD7AkeubF0nBevTglaif19qpAQbsRQPIfnuKXcNolSAaH1RO0QdzxTe
         DgNA==
X-Forwarded-Encrypted: i=1; AL+hErEQBKGCYWkCSkVP2co9A1Fnl9ENAueFYp2l/2KGiZtnblUb8Bz2Sw+1Fa+r8XEQL9K2RFlN6hlpkYCtoXE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tLENmDaqnG57GJgzKknvJUbfZ/q2jf7/m4CJCLoFf92rDpXmm
	RLQUgJGO7a4ow7D6Iq/7pOA4BQ0in3h+CNZTMuizkqMX8vugKLWc0m+CKfkt8c7mJnK3JDlHVFM
	0e0VEubeM1g==
X-Received: from dldyr5-n2.prod.google.com ([2002:a05:701b:4505:20b0:1b7:770a:fdf7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4249:10b0:1b7:7a07:a1d0
 with SMTP id a92af1059eb24-1b78604d7f2mr547032c88.15.1797315315349; Mon, 14
 Dec 2026 22:15:15 -0800 (PST)
Date: Mon, 14 Dec 2026 22:14:48 -0800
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
Message-ID: <71b5a86fc6d12ba65f25d27fdf93ce1b2ccbacde.1797314884.git.irogers@google.com>
Subject: [PATCH 01/10] perf vendor events intel: Update alderlake events from
 1.41 to 1.42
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
- Update SQ_MISC.BUS_LOCK SampleAfterValue and fix typo in
  MACHINE_CLEARS.MEMORY_ORDERING description.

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
2.56.1.987.g2ec0ab4260-goog

