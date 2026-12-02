Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236863;
	b=Oe6/FrWFxxabwhrdfny8mZXaychGQIx7mjJDKZorph5BiJM9+M2H6Vy5cAgnreYwwNwx
	 YmXoAMZ9oQmBYaOHXOfZTKVn7c1CFgnMfk0cCu/GCMbk6+L+L+VLpeTb879qwMhHW5S1U
	 Jkj/GELVoeCHTZ5ow0revD1PkN4sQf1CMM89pr9joQGgsdovgFMNXStPAbDemGCUrAs0C
	 +ryNNZQu8IEd1xJyaG0XBi3jO4R+MmZsu8VD0HZNd2uObOsEMZNJwHPNt1Y17uPIjSt21
	 MFtuZSTOt1WS/GE7uU6VbXe/VKaVKRGiJMriNBN6Fp4lv2TJm8jS89WWNWf7sW7RcBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0P8paPT5/1SvFDEhvHzc0z4efesew6UV5qkVmD73mpA=;
	b=01+Uz0BNHmlsuHKjfhUCzKqA7f8lLXfx3ggH9OiCf67HHwCJw0wlsJ/0dgdbxhS3EJu9
	 TWE3Or1F9sCmp39ITyildn/1UwQimUI3xjX8YwJasKuhNuhzwhCiL4CbQXQC0UD2POrnt
	 t+QUy7fXatRagJ1XeEdKJyUQvyBWgLXa/1yoAGBcm2IlAQ0OJargN6A9dM+8bu1cnqAdk
	 gz8QvoJlqrELW/HBmveF4S3Wx70E+xh5QOyCkYjX0ieAcemsZJq15s7pEH/T3I9BTUYrf
	 U/fk2JkRH0x3nH2cMbw3+DmtV9Ym0noMR3gFdmtT4jxu2/o5/+hfr7lWxx5TARBtQzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HPNUb8XS;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154E1606A6B8
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 154E1606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HPNUb8XS
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71b689a4226so10803000eaf.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796236857; x=1796841657; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0P8paPT5/1SvFDEhvHzc0z4efesew6UV5qkVmD73mpA=;
        b=HPNUb8XSU584KzpBC9l7sgu7KCvJuRKvmqx7raALmeb9IeyPhZlwqdwWkF+2Nl4LzJ
         ORKX8ahKHJCeB2ONDeVerkoKGZmTjjScDCzf7lbMjJ2zQE29ThTlle+6PfuNhZS/bA2X
         y4TCrhbVb+4p5XLaDRap0TtljIUItxFUInl52BUon/Ea0OcBrouO/F1qtZOyp7sUyUXp
         kzdYNn3wO0dT1dyF/p2tuk7dcgMxzztG7gN+EZ04bV01ejSE63nHKC0qMexUY/RQYB1g
         7sXfnTTVyCFlsvUa8JPPl3OzsJyMXNw3NuTgEeC8k+FVIp23uq4TZFLbT3XFYQ+zjS+C
         5TVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236857; x=1796841657;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0P8paPT5/1SvFDEhvHzc0z4efesew6UV5qkVmD73mpA=;
        b=IgsNXKaBfAVeMOhkbVuG4OKA53Vdf6EZRpeVH50OIR0y9y8s9FeXrjBMM5Er3FRShZ
         2nhgPS//8oxZJ2k83v2Tf2wEGwtz4sZ+/RiHZoe6/Ou7iUKyGDuo+k+hWeON+jPYkh3Q
         Otr9d/58mrziYpri0g4W/s++JwxJ/EDA1sPLY0C+JRKPTrcGWypvBbc3HH3lZimDHAB+
         tDrrgH0o6EuzpFR2Fns4Rb8jD7x/gsaa8Lq3OPouENhHb4KJghvHj905MRtIXxh2c8Kr
         Y7q05ZPC9aVZJtky/+9Cci4sviz0/JQ9+9p0FDOzGp9EDmQl+wBr5K8wVBD8bw+yU+0W
         fFnQ==
X-Forwarded-Encrypted: i=1; AL+hErHzH5stb45HpSvAVCkw4bUUuh4ptQXQ4vlvMd/hJggKOu5uKBkyGbZDd/Bqw6LJAhb4R13V7I5q+NrR5JE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UDAEnY62kQc1TXmyHqvmb9Q6FHxXvF68k4Wey8BdEpyblh21M
	DbL63769lnBimimhnLpUqTPvvfXnjuruY6Vf75pDSpBaAEdlTP+wKnhv9sZva+5M5e6Z05qigIM
	7BzXGe+yJGQ==
X-Received: from oobgt11.prod.google.com ([2002:a05:6820:560b:b0:71b:7a0d:a879])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:83c5:10b0:6f8:2346:cd8e
 with SMTP id 006d021491bc7-71b395b82d5mr24528697eaf.80.1796236856802; Wed, 02
 Dec 2026 10:40:56 -0800 (PST)
Date: Wed,  2 Dec 2026 10:40:08 -0800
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
Message-ID: <5d894215c0aecf449827c90f2a8c1bccc0e4d8ac.1796231665.git.irogers@google.com>
Subject: [PATCH v2 03/36] perf pmu-events: Remove 0 * slots simplification
 exception in metric.py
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

Commit 8dcd27b1b866 ("perf parse-events: Fix missing slots for Intel
topdown metric events") updated parse-events.c to automatically inject
a slots event when Intel topdown metric events are parsed without one,
so metrics no longer need a "0 * slots" workaround.

Remove the special case in Operator.Simplify() that kept "0 * slots"
unfolded and its corresponding test in metric_test.py.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/metric.py      | 5 +----
 tools/perf/pmu-events/metric_test.py | 5 -----
 2 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
index 04bb29ce7722..5a8418347fcb 100644
--- a/tools/perf/pmu-events/metric.py
+++ b/tools/perf/pmu-events/metric.py
@@ -302,10 +302,7 @@ class Operator(Expression):
       if self.operator in ('+', '|') and lhs.value == '0':
         return rhs
 
-      # Simplify multiplication by 0 except for the slot event which
-      # is deliberately introduced using this pattern.
-      if self.operator == '*' and lhs.value == '0' and (
-          not isinstance(rhs, Event) or 'slots' not in rhs.name.lower()):
+      if self.operator == '*' and lhs.value == '0':
         return Constant(0)
 
       if self.operator == '*' and lhs.value == '1':
diff --git a/tools/perf/pmu-events/metric_test.py b/tools/perf/pmu-events/metric_test.py
index 0221ac746ec2..da9de9758680 100755
--- a/tools/perf/pmu-events/metric_test.py
+++ b/tools/perf/pmu-events/metric_test.py
@@ -166,11 +166,6 @@ class TestMetricExpressions(unittest.TestCase):
     after = 'a'
     self.assertEqual(ParsePerfJson(before).Simplify().ToPerfJson(), after)
 
-    # Pattern used to add a slots event to metrics that require it.
-    before = '0 * SLOTS'
-    after = '0 * SLOTS'
-    self.assertEqual(ParsePerfJson(before).Simplify().ToPerfJson(), after)
-
     # Constant folding for non-add/sub operators and simplified lhs.
     self.assertEqual((Constant(2) * Constant(3)).Simplify().ToPerfJson(), '6')
     self.assertEqual((Constant(6) / Constant(4)).Simplify().ToPerfJson(), '1.5')
-- 
2.56.1.915.g69d5ec7298-goog

