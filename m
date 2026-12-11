Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956206;
	b=2ZdkIv+rZc2UGYq24Q8GhQcTppAyuNShlxA3M5zI0595iCrh9N6IyGjjM4/CNTQKA7uH
	 IhiCiJ1m2mUyUmwW3v01afUTjjdHQ1QYKrAOaJuPJ2Fg662ALMriQfif+L0uAPMW0Dc1e
	 N/4NSriUM1l5gl1Wmr1Yk+RIkj2bf/CZ7bJeXxNuTtgoeQwitIzGJGg+kkumSQh2x3hdR
	 gHd69bd8SyR9Cu/HmjdtMDOcz3ADbmc8eOKsyVdmbxWOw00Rx9kcqIRnD3LUmBXQqJPbl
	 sP2TNu68WhSLmKIp2aSNRpEyCf7EwJ09ORvk2ceRIEDyc/zDO9FpPWRZgSAXKSHoq/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/cGqKd/d/Ig8+OJCVfxDBBfCLNBLhDPkdhqnN2siSgI=;
	b=VsVMKhI+oW3Eft38brXkT3Qs95G+jamRp6vgTNkja0FIfF42zSxk+krglHQlMYDoKoFm
	 jn+2PavTCE+GhjcvfsKGeir7cDOjXoWSZlZy0KakhmFEBQkReknV0i+nCwa42UR1vVjNk
	 /27Jacmg3QGKn0MKJz6UEON34LEHd3HajTLEZH9IaNeVlmIy54js7mtrQQd9ActfAsrsQ
	 owNAW3SvMVVXwRK2VSnZshtCsq0y1pXcrcB4UKZbfQNkHtzGBLYHFJijclBpPa2Oe3Rs+
	 GJQ3BgqHnO/ElcexT5CaXP+iLN5ukaQ99pioqLuEcigMk2aOEBbgM4owdd0a1vfTIpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aClZWIsT;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0E8606A331
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0E8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aClZWIsT
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387504b29bfso14863eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796956205; x=1797561005; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/cGqKd/d/Ig8+OJCVfxDBBfCLNBLhDPkdhqnN2siSgI=;
        b=aClZWIsTzdt9UPcrtxFv9tNhIyxgUTKcaTYIKwDmwL6R2ZOWHe2TPY27wxNeAPS56m
         NI8RELJPoe5igfdR0s135oHCeNNT5aqIB98QxTsmxUJ5p204GfKc4ykmgfJ4fZexNiQ5
         n4hI+tI86ouUAm4/djbUXnM1A4bEVj2MIqv0y3qC3J6ywLLf+m4XrUEUKEd6RzgATLXd
         lhO8/+DUGRe3iKv+vFCzyd14yr5HyGTJF2MEeEuZKB6KaKVCVKynmiEn1OaEFSvfUwaQ
         NkSKd4az1rx0MrALpR+k8xhfBuyT5CLsQVcOUydOxnHPk90TZP+qBl6yH3P6Wm63VRlh
         MLbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956205; x=1797561005;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/cGqKd/d/Ig8+OJCVfxDBBfCLNBLhDPkdhqnN2siSgI=;
        b=l9Hfn6IdmPHUZer30uq5rPFJv4EKiYcim1P85GXJS7K0KAWxG/wKUM3exoynDi7ocS
         9Vr/RW8YJ2GRTc66w9q/ShfVxDf4c5fncZYlu8W8NCyu5j4VO2kDm2ZFtxoJH0eDcPtj
         rdBnJ/hUjIc4uy1A7YdYb3uGEEDkwcz0N1FVjX2b0Rhub+Vxi1y3bxFbRH/I/+b3wnAz
         WI4toeG0ggUTVn0BoRa8ah93CXtMgFRE82ic+qfNyna/buLr77MDk+iqqTQa653ORZEQ
         TyFM5ui+TfJ++3wnfBjGfQbC5SIJ1tpzWg1nsfnQaalhZUC6kJ31H5cQmo40T/MrMvWn
         fasQ==
X-Forwarded-Encrypted: i=1; AL+hErFfDYyH++qmNxbcPcgSPFus25OXl8BWVpbVlMPxS5TuL37AjMk91Fq2JkJ8M6b0MAYNGGHw4yIkqfa18zk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/hLm0Uu7vH9YZxPjNe0VVYz6wPJuffYPLAo2FEL+GgN+h3HTk
	gfD5DYF5M12McRjiHDLTV543ROSNueSYPO9GXaibyogt45a0ZCKIYJuiCPQaloPaAI7ULhpURtb
	aV7JVcSfmMw==
X-Received: from dybry4.prod.google.com ([2002:a05:7301:4d04:b0:389:e839:7f8b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2d06:b0:386:3817:354e
 with SMTP id 5a478bee46e88-389e35bbd31mr947160eec.9.1796956204668; Thu, 10
 Dec 2026 18:30:04 -0800 (PST)
Date: Thu, 10 Dec 2026 18:29:41 -0800
In-Reply-To: <20261211022943.4144106-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211022943.4144106-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211022943.4144106-10-irogers@google.com>
Subject: [PATCH v4 09/11] perf build: Run pmu-events tests in parallel with jevents.py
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
2.56.1.987.g2ec0ab4260-goog

