Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583113;
	b=dLjUTGIIziLZv2x1lVqjw/AqglOJwOZST8idP4+d8lx6KXpjxsrn3AJN4xL7COxxpzsu
	 b1WOtrfOTnEf0ersxyFhkEr1lOy0J4w118f4uhZvQ+Jey5bQlh0OuIOhLCg0wE9EDiDYQ
	 z+jKDw2i7kbxSBtT6Vhp6EmS579G+8nvpfUlgGLYnadSOTAjktzJcdYxQ6M+MxrNI6ITq
	 yNr6UE6PWOlceZVzNd568bInLTuqqnLkPwx1Vm520guvpb953Xd7uVOyjRaZ1KE2ZTzUS
	 KSIRSkzw8nYUHfrd11vDKvfr+gh8UlBd0rLpkbPbOcYNS18SSmBe2oJrWHiNwrkdbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RiQZ/KjHmd+JCl2NKIiB+66megbnLJYpZG2HNhW2Cms=;
	b=HSS5pzBVgP/MKa+BpdUntfIdocmxGOeD7BFoY84rW62FAYBR0yueGw/jpchlLXmZ2Liz
	 TlqcW47fOehUuRwC7gygmOGM9OORtdLp4sgPpE1YgW5K+6jgxZcsls0p1sIshdTE4pUyH
	 VpUwQc6qlqDpsaLp+UQcQBN4S2E119HGB+jpYyMLV+PEHhhJT2umxyBUVrnnrnlt5eqVG
	 j9xi79wum8Fhp8Dj7cF6O7+nBIk04hKkf7RIK1qeFB6JX98eRQvJ3hx+wQIXxURFVut3m
	 eu+L/tpYokUKgtGFRq/HpMCuifwyv0rU+k9zYPfk10gZDU844mNtsO+GL7+QAiczIjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EWbMp0/q";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E9D606A335
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E9D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EWbMp0/q
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3846d5f54c1so2928205eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583112; x=1797187912; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RiQZ/KjHmd+JCl2NKIiB+66megbnLJYpZG2HNhW2Cms=;
        b=EWbMp0/q9GjJVO5dFCrqaTRb1OpadeawB6K1kGSRZw/PNufjsdKdjSbY7wSRBDgc0C
         nCZ1fBCk9Um2BBZKOrcWuGGYifRYl7M+gVG2R6HBKXOtHvhbosHWjFcmlL2Fx5v6WfOP
         +L3GhRyW1FG846CLQBrJY/UhPfaxYnoPuwmFyV9hizqdNYChjZ/iBgUHZ+Em4n0+3fCs
         fVjGHuoBIj9b2+4m22oHLEqDM9yGT4Dq+WnRcVxo+q1Ub2Ts7p17YMXog8DrJ0jRr43A
         coI2bKK7cU3ADFxvZ4DzUF5Xl0opMlNq7/tcLsXU8uz6DhnifFEWKGbTJ04Fc6KY+0sT
         iZQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583112; x=1797187912;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RiQZ/KjHmd+JCl2NKIiB+66megbnLJYpZG2HNhW2Cms=;
        b=dz66kl4tts9Ah3o/WxmyOF5o5zAFX3Ol2x22EET0H8IqwMe68f0UuDvqesuHCth8TL
         wi3t6VmSYY6N3ArTKRQIEjcxjxIz0PqM+hMXCPpgYPKATJ3uaP4HgFpLeaVk03IYPmgi
         oJaME/+xwVTd86f1ArAKirKVBCpagY3xOYQ3t7PQnuLiGzsbldaWfVxeFLoT1atil2nd
         4YNhRcHbGqTcmFH/vDCN19wQ2kdb5n+++NBVgrEdO4jO4+0UhjvGGmec7f72xEtRZHkw
         FtosIUetJfgWMvQkjKHRFByYREBdp1IkCl+mBiejRlnFmGHQzw9zXpbuNt7LiVeUARXe
         LamA==
X-Forwarded-Encrypted: i=1; AL+hErF1N+bCxbBLRUm8NZPOy0SkcNPVyXT+TjCyZDCJQ+Da5p3k5D1bgXGPZziBySxVGIhQ4R7K784hyxNm72E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0vbA1G4VFMQBy6Glxl7Hh0eImeWDBod7xino/kQXaCVtG45fg
	rgwvWQIYsTt/elHlD8XFz7iXXKz+TBDgN6Werh5MggtAZaM3FSVgsVJOxN06a6xFzbhhUh4Vd0B
	bH+dLALb27A==
X-Received: from dli25-n1.prod.google.com ([2002:a05:7022:299:10b0:184:6cc9:b13c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2044:20b0:1b5:4401:9d69
 with SMTP id a92af1059eb24-1b5d70f9600mr8313123c88.25.1796583112040; Sun, 06
 Dec 2026 10:51:52 -0800 (PST)
Date: Sun,  6 Dec 2026 10:51:21 -0800
In-Reply-To: <20261206185123.4143797-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206185123.4143797-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206185123.4143797-8-irogers@google.com>
Subject: [PATCH v2 7/9] perf build: Run pmu-events tests in parallel with jevents.py
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Currently $(EMPTY_PMU_EVENTS_TEST_LOG) and $(METRIC_TEST_LOG) are
prerequisites of $(PMU_EVENTS_C), forcing jevents.py (and subsequent C
compilation of pmu-events.c and pmu-events-string.c) to wait for the
test-empty-pmu-events.c generation and diff check to complete first.

Move $(EMPTY_PMU_EVENTS_TEST_LOG) and $(METRIC_TEST_LOG) onto
$(OUTPUT)pmu-events/pmu-events-in.o instead so the tests run in parallel
with jevents.py and C compilation while still gating the pmu-events
link step.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/Build | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/perf/pmu-events/Build b/tools/perf/pmu-events/Build
index 227b02ff0bb4..8bcf7223ed73 100644
--- a/tools/perf/pmu-events/Build
+++ b/tools/perf/pmu-events/Build
@@ -233,13 +233,14 @@ $(EMPTY_PMU_EVENTS_TEST_LOG): $(EMPTY_PMU_EVENTS_C) $(TEST_EMPTY_PMU_EVENTS_C)
 	$(call rule_mkdir)
 	$(Q)$(call echo-cmd,test)diff -u $^ 2> $@ || (cat $@ && false)
 
-# Dependencies for jevents.py
+# Dependencies for jevents.py. Test logs run in parallel with jevents.py and
+# C compilation, gating pmu-events-in.o instead of pmu-events.c.
 JEVENTS_DEPS := $(SRC_JSON) $(GEN_JSON) $(JEVENTS_SRC_MANIFEST) $(JEVENTS_GEN_MANIFEST) \
-		$(JEVENTS_PY) $(METRIC_PY) $(EMPTY_PMU_EVENTS_TEST_LOG) $(METRIC_TEST_LOG) \
-		$(JEVENTS_FLAGS_FILE)
+		$(JEVENTS_PY) $(METRIC_PY) $(JEVENTS_FLAGS_FILE)
 
-# Finally, the rule to build pmu-events.c using jevents.py. All test
-# and inputs are dependencies.
+$(OUTPUT)pmu-events/pmu-events-in.o: $(EMPTY_PMU_EVENTS_TEST_LOG) $(METRIC_TEST_LOG)
+
+# Finally, the rule to build pmu-events.c using jevents.py.
 $(PMU_EVENTS_C): $(JEVENTS_DEPS)
 	$(call rule_mkdir)
 	$(Q)$(call echo-cmd,gen)$(PYTHON) $(JEVENTS_PY) --compress=$(JEVENTS_COMPRESS_ARG) \
-- 
2.56.1.915.g69d5ec7298-goog

