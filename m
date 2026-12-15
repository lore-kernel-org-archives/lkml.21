Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370416;
	b=bKb1L4dkHTjP2NGGy9D90gsekTa976wzTlLjnS0n5zjh+vGVMMwhsVBRUP5Ng8j3Qx8q
	 XScDKkhRp4tllJMJUEaOOPkDLdi257RVGFA4hr/TvmBHnYEJ+LjDD5fqXGOnvkTg0zDT1
	 Jn9UPhJujX1NhVSDCu8US4bqY3bQzVnh4FJALfsAzNyl0VD0yi1sXYoYxfXylOAAJQxAM
	 rUCUcU06JoqAXG2HjeMz5FzS1T08ado10+Is3eZyxSVybFqrixx7B1m+ltjZAWzSbCGy0
	 8EOFpMhHYj64qR0KfamS9XXQLuRyoxsCFgb5AuRkxav4EoBe7G9R3dOTkBxtC/nRxPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PJLySEWxCMvYvFYTNc7/KJDf/ztu9iWjGbWHo4UyPRw=;
	b=BxEiDxyBF1jcYxoHGBML+pQ288TfsD6irFUw9EMsiFXYOg1jVSPXg1Fjqk9kdwZt3VHQ
	 7bDc+bGiJzTwwjV+oqL0z44R2hoaf3+1ylMKy8sRcHwmKQnK6XRlPcPpgOrGpWaYHWdpZ
	 rlz8vRFXwvTlea6mZqLYEg44xmDLuORCoC0HbJGkd+6zV+IYyUxpifDQWH+ZTcwmk/IMJ
	 dApapxiwIe83pGHzqo6153kgA5yclnTUkN0jOOpJqFmCuSrb9e9JIC4nDkuziQ3WEidpu
	 urBjx8qlt9Nq+zIZzn+b5JYRrJ02JHPudVr2E+OiNZECcOSh2AD6w+74njVyAmzrW8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=faOz466+;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D44606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D44606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=faOz466+
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1627555eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370414; x=1797975214; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJLySEWxCMvYvFYTNc7/KJDf/ztu9iWjGbWHo4UyPRw=;
        b=faOz466+IlyxO203SMHepZyhg8xa5xzD2baePIVahkD8+fXx9k4fwqqo89mcIQOtb9
         Nb5q4jZzJSZIaXsrJuTZs90HIyD56Ln697bXtvYbY6qRkR4hrmoxP1DbH1Mbe1ZHf6qz
         bx6zv9J8ZSBbEJEhxnHMOwMxAIiRk+eQ12FExNQZesWRMxeJEdLOtB/OBe9EdClyzTt4
         ++R0VGCkbWkaFrFxgxRj8Uh8eV4mi8GCYWo1/nDwzqfjJR7X2lmWNrxOJUb1+8NREUyV
         BqGHlOyqfRu5H8+WY5a1ITEUsgnACi9T1dNDT0WLm5MjeflNpHV7nRyZFH5h/7+gn8DS
         hyaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370414; x=1797975214;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PJLySEWxCMvYvFYTNc7/KJDf/ztu9iWjGbWHo4UyPRw=;
        b=1bbZOumByb9y3wz9tXBhTPUssDNpGLmTGjFg0r0fXJHU/ogZrpsphVAX1ONfFu5ebn
         fX1xzHfA/q+DEWCvDBUFqgYSBCYgUi3y99LNU2TbOWKXwrXw1YlZZh5PYtPk9EDfu62h
         BM7ygJiNbjgUnEcP7Ys8dCVBXi5dqYaDB3P0tmhtzbZit5/AWjv37i7rI+qEO89ww0vF
         S/LRhJVrVTpfUhEWvKdec2/zEDdXe3psE1MyGqJzPL/nS7VQXleCWmJIL8fxKzr4ynpv
         6ucBa3bIdLsULZM/4xxvjPj4R3+5Us5bwmqrUlcx6dSkBl4eNIQwgstetQ0ncvqkbFKr
         tFLQ==
X-Forwarded-Encrypted: i=1; AL+hErGT0OPRmDkZbORJIxXwt8GDMHNd6oVnyvpkhaLe+soP9W7Fv1zVvlIQl+8pZ2v4EmHU4tfEiqarTUrWt0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAIPuLhvRoIUBAeaj+ltiHiQk/Q0SM8d0DIgRS14TYpk39MDbM
	RQVvZe/LDaCsavzan1JWwQTqFPHjyvEk38w9NkkRe9ozkGMkZmTCoCnudoIecqNzs0T+khJgXMT
	B4i1wTv0opQ==
X-Received: from dydn4.prod.google.com ([2002:a05:7300:7304:b0:386:2134:b328])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:53d1:b0:38a:41c3:a969
 with SMTP id 5a478bee46e88-38a542fbcbemr743884eec.19.1797370414051; Tue, 15
 Dec 2026 13:33:34 -0800 (PST)
Date: Tue, 15 Dec 2026 13:32:25 -0800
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
Message-ID: <472dca4684cbc6feeb76e7aec5c82f80ef34c152.1797367001.git.irogers@google.com>
Subject: [PATCH v2 06/11] perf vendor events intel: Fix graniterapids PDIST
 counter descriptions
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

The MEM_TRANS_RETIRED.LOAD_LATENCY_GT_* events list counters 1-7 but
advertise "Available PDIST counters: 0", a counter they can't be
scheduled on as intel_glc_{,pebs_}event_constraints restrict event
0x01cd to counter mask 0xfe. Re-generate graniterapids events with
create_perf_json.py, which now only lists PDIST counters within the
event's Counter list.

Fixes: 82acba742dfe ("perf vendor events: Add graniterapids retirement latencies")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../arch/x86/graniterapids/memory.json        | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/graniterapids/memory.json b/tools/perf/pmu-events/arch/x86/graniterapids/memory.json
index b3e43be07eda..a13877825aa1 100644
--- a/tools/perf/pmu-events/arch/x86/graniterapids/memory.json
+++ b/tools/perf/pmu-events/arch/x86/graniterapids/memory.json
@@ -72,7 +72,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_1024",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x400",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 1024 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 1024 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "53",
         "UMask": "0x1"
     },
@@ -84,7 +84,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_128",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x80",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 128 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 128 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "1009",
         "UMask": "0x1"
     },
@@ -96,7 +96,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_16",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x10",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 16 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 16 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "20011",
         "UMask": "0x1"
     },
@@ -108,7 +108,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_2048",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x800",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 2048 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 2048 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "23",
         "UMask": "0x1"
     },
@@ -120,7 +120,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_256",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x100",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 256 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 256 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "503",
         "UMask": "0x1"
     },
@@ -132,7 +132,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_32",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x20",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 32 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 32 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "100007",
         "UMask": "0x1"
     },
@@ -144,7 +144,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_4",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x4",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 4 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 4 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -156,7 +156,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_512",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x200",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 512 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 512 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "101",
         "UMask": "0x1"
     },
@@ -168,7 +168,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_64",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x40",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 64 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 64 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "2003",
         "UMask": "0x1"
     },
@@ -180,7 +180,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_8",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x8",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 8 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 8 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "50021",
         "UMask": "0x1"
     },
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

