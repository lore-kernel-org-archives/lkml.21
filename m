Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370400;
	b=dReJcf9/hESYRu3FRYl9wVNhC5vnHhWS7MUrEF7WBOcNexY6VSgC7WKyoHiaUj7o17Wy
	 DZZGDO5Dtk9JiRL1gpksLZOr1/SlUHN/IG4AkWmKs5x6ToSdDLnctEU0l8pZlVkya5fAB
	 H7/s7ibfYg0xtD576XiG225BgSfrxK0wU6Q3ah77iPsYfZ5jX5RZbKx4lCWXcz6oBb2om
	 4o9x238R59q2uFsQ0lJKTbzYAbQlKHJAbvWVG74onyI88wcbVrp6z1DK9MBHUgynLF6Cv
	 vWBu8+kkYymAhMv1YSaJSWh7ebVVkt4rQsjEcZmVex2PG1TI8FqtZ6ogMnvAV+ZJ64Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oLMWM8UJoIOgckWdybLKN2N01duTbrVhl74E0ZuZQzQ=;
	b=zN9zpcXLGbrLozGBOt1Pr80d8SwNntPtpFRSEi+3T2gVR5Ko7MoY26NvKFCGvUUmxOU8
	 32m20WUFK2N1YxDKPfioTcsGXcQ2p0FwMHe5x/yfHW7s6elFlnXLXpuYt8ndpRNhM57SJ
	 tBb4sxgOjOuPnYJPn4+n7bFpWfO9FpeNhsbTvSTb5g0BWVkkiyWhNOeZ57XAOATpT8vNm
	 9fwwxTNwFbDIbOlABELQc5SYaJk96ABSmB0rx50tL1AlMIdADZQ4fRm2k2TwLt6tEVX8B
	 m8JCveO0Pwj+cqEAhL4XEeNPrldkOWvJlcDZvmdV9KfV+QbjVNfPk7r4WjT4RN1StJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fMY4BrtA;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644EB606A332
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 644EB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fMY4BrtA
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a489564e1so851619eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370399; x=1797975199; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oLMWM8UJoIOgckWdybLKN2N01duTbrVhl74E0ZuZQzQ=;
        b=fMY4BrtAgQWGOZ0T/sl+ap8hwCDkGyoxvt5XuMCqtRn7CDskCIiz///x+xm3x3/z6r
         fFp2VFtjB1cj8W5ZLCISsaWDgCMnqFIxgjF60cx774P+MgiiCJVxtxK+Lb8KXtXlHRx+
         RVSBlaNFNAf+DfJ76rHYXe+XVF4xpErieNlSBvg94/hpkzsmDVNiQDnUdBap5ae9nlZT
         GD4CBNlnfDFftQENoPk6ebI5vXuMaLhankK/KF9QmIly8L6bRuq91gJQqUYaoVi5P6Ic
         GcFHCBazPtNUCTfaZiydDO9PzwrQQ/SQn0itKm0BBZQ8+Xqs9qWyknUJpN87BjL92OiF
         a6RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370399; x=1797975199;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oLMWM8UJoIOgckWdybLKN2N01duTbrVhl74E0ZuZQzQ=;
        b=kj2OWlJwNMA3lpxykWJQPKINko9VyXwMMQyZ5GOJD1RW7Z7LezMiKD9x0x/SktyT8k
         p/FaW9VRAb3uU3uaYE72k6bG1sGZMmaqSgLmaOA+E9ugkXfDhmTEGGPTs6AIJZhMZo/L
         wO47Tr3+C5W9IbqZIYs5KJGcGKy32OAnnEv+01JJPwuK8jJ+pB1e0v/QbS0qYj9e/64c
         S0cGyop7jw81YrUEQKu7v2stO/CsQFWSKG9G6IqNnjIk0ieEZyWrgG7E619pbYCJ2/Ce
         wYGAhjw/D57LfAkFWR4XOMWmYC8BMVb8VP+IfmlwUXrqn0KnRZqPG5AymB5e1NAAijQZ
         X0kA==
X-Forwarded-Encrypted: i=1; AL+hErHKqFz1//rq5QyjC+ViHO5nyEli6SMXULnb5Wsj/qai/hNovRUJSu0IOVG9Yt/DbNmaRDkEgZMZmIdYITE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC2FbMY6c14MTHweVKqyg0KrvhrN9MWRkfGSjLBlHHRBfntCey
	EJmSidl26FXoOheroX8z9kG8wRd44eKl3jSOQHdDCYyWXbKhwfL/WwS/8LDw3Hj/F9PS/qstjKY
	kUpEem5qDcA==
X-Received: from dycoz6.prod.google.com ([2002:a05:7301:fc86:b0:385:d2b9:379d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6885:b0:387:43db:4d5
 with SMTP id 5a478bee46e88-38a53f18fd7mr881621eec.2.1797370399240; Tue, 15
 Dec 2026 13:33:19 -0800 (PST)
Date: Tue, 15 Dec 2026 13:32:21 -0800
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
Message-ID: <342fd102f3d98005af24d9750c8a00907f37160d.1797367001.git.irogers@google.com>
Subject: [PATCH v2 02/11] perf vendor events intel: Update alderlaken events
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

The updated events were published in:

  https://github.com/intel/perfmon/commit/9a84868c0e145d9dca4a1bcac4d0e170f803d61e

Re-generate alderlaken events with create_perf_json.py:

- Add MACHINE_CLEARS.ANY event.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/arch/x86/alderlaken/pipeline.json | 7 +++++++
 tools/perf/pmu-events/arch/x86/mapfile.csv              | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/perf/pmu-events/arch/x86/alderlaken/pipeline.json b/tools/perf/pmu-events/arch/x86/alderlaken/pipeline.json
index ad3acb109bd8..f9c7884e0137 100644
--- a/tools/perf/pmu-events/arch/x86/alderlaken/pipeline.json
+++ b/tools/perf/pmu-events/arch/x86/alderlaken/pipeline.json
@@ -416,6 +416,13 @@
         "SampleAfterValue": "1000003",
         "UMask": "0x1"
     },
+    {
+        "BriefDescription": "Counts the total number of machine clears for any reason including, but not limited to, memory ordering, memory disambiguation, SMC, and FP assist.",
+        "Counter": "0,1,2,3,4,5",
+        "EventCode": "0xc3",
+        "EventName": "MACHINE_CLEARS.ANY",
+        "SampleAfterValue": "20003"
+    },
     {
         "BriefDescription": "Counts the number of machine clears due to memory ordering in which an internal load passes an older store within the same CPU.",
         "Counter": "0,1,2,3,4,5",
diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-events/arch/x86/mapfile.csv
index f58f0d34757d..83d55c0e7d61 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -1,6 +1,6 @@
 Family-model,Version,Filename,EventType
 GenuineIntel-6-(97|9A|B7|BA|BF),v1.42,alderlake,core
-GenuineIntel-6-BE,v1.41,alderlaken,core
+GenuineIntel-6-BE,v1.42,alderlaken,core
 GenuineIntel-6-C[56],v1.21,arrowlake,core
 GenuineIntel-6-(1C|26|27|35|36),v5,bonnell,core
 GenuineIntel-6-(3D|47),v30,broadwell,core
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

