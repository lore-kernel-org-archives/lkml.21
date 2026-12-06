Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523135;
	b=M20BzKyWPdlkdCEYevwpwtVh/whKRC+CAGWlVQzsI5YmgGhIitYh4HV8CCpQpXvLojkr
	 bVgbgIs6yy5Kxjf3tRDZg/K0cS2cCijzW4C3xp9WfN6c1Px9gw3QlPuWFxoDWS+5A2JQK
	 V9NUHDXpnnh+8zJsr7MdNYK2w5N0Jo3TPnPOD1Gd2TTAWgBXi4r1ygcgvulkcTx8eZfX7
	 XzUdszztIjQH0z6ccCiCG94QFjPsIZObWurVw/L8UkGG4uZHMAi52ztZhp9/HCw+BXmjr
	 bY7s86ugSCCZEkWobClaB///jf/yMp740vJQotTkUuVpMnOpx3JZyFxu1hJCsvrGhCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XoGAaz0W54kYn4AcXeVL/lllBjp549iPx3N2q4fLcK4=;
	b=xkcICVHYDR3BHY2lgE6p5tj+2ZcXuhsWMJbq9En2GKm6gfNOrJBk0ILFAaxzsIkCwBAv
	 s1ix/dLAjS2akvCg5kx0dhHT8HGnnb8E5i9q5QAWMueSCsVoX7GwktTjiRKJ3suZdIXml
	 T35pTf4QA3HN2bX7vh6sR0RhPI8jpxfNiuOEy3/UGyG9pOb+u84IJ2RhN/nw1I9dDyz9Y
	 PVQHAG4eTAeUcCjvnpATMPFwlomc1g9SFiCfogJ11OqsvstNIC/3vsfHFBuqD2yia/PQP
	 5LAtviKdeBIOAR4CvQ7scYzFACZq14WYtxSL8JST9fcYicHKT1YEqokiHua+a3ATDtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GaNJcbq7;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9DDD606A335
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9DDD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GaNJcbq7
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-387568f8f14so2218070eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796523134; x=1797127934; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XoGAaz0W54kYn4AcXeVL/lllBjp549iPx3N2q4fLcK4=;
        b=GaNJcbq7y9drAjQqkCasBuEGuk5kNZ4XYDfRwZKbw05AAEeFaS19Pp1hD2nTljwJHw
         nLUbKOnhrX07+5aGng7bgXegjwigCPxHUZOidAO/0lekxhcTmJwVCz2MEDpgip0fgTRc
         xAJZkmdnDtohdMFsKHfvSM6ftT4PA9SlfddrMQ5t+hEAovPqjWWC5pyXvI0Drl81uCyn
         mcltHEqCeaE5dWGvzJjdhoju0JiqOvE0SuKfR6e0hUXYL6qsmxManoii8dJPDPKy09Nv
         7m/YR5u8ZZBgKb8NBd1Zk4GJhj3LXhnzsKq9/GzI5oHUlA26Eiut/DU32pDMn0jNLj4n
         9P/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523134; x=1797127934;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XoGAaz0W54kYn4AcXeVL/lllBjp549iPx3N2q4fLcK4=;
        b=TOuHfKMq1zIwt+KCRlYGWQpTqrAYPgz2sGQLPXT1tIuWbt2gFYVLmUjIUUpPN89WAU
         UuWUFut1dnrC5lgFv7k2peFdgD3eRt9MUj6PqQTntA1wJpF/DZKxUZ/SA9wLigRJ3b/6
         Az57gS7sgI8MexPDqyh0xUubp/2oFW4m8eQkmK1E93dYVNn9J8dl9KBaYhFCLAqKMZ78
         1yc0XNZybqE3YBTMFCIxS3pgUbO4HU6oHultA6iCfANAVfYV7e2mVgRfnp836yV8q+WT
         sf1/mAV8va2vEDMPieKuw07fujKOYPHccHFfaRjdpKFJOTmWkjCd1buq5h1PW9m8CgfN
         uI0w==
X-Forwarded-Encrypted: i=1; AL+hErGyGgYymhv8XwLRfmDTP+lrwz8ZlhylS9Kmv5uDE00XgrXkUG+5RI9F0FBOAR5j9/MgxIetR9jFTGuSVdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEMpuS7D250B17GEg15YpbH3qPFjLcPC8hGnBsOKzvwLoIUfuS
	ZeU2VZsnnAFanVjOGwqP95Bn2Y9XxR/ZUyj8HDhzvMNPtcenQYQQCSk4xKnzdOa/D2W8/LBoOVO
	M16c+TTcEpQ==
X-Received: from dybnq7.prod.google.com ([2002:a05:7300:e507:b0:351:4a2a:1ece])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:b590:b0:387:435c:c225
 with SMTP id 5a478bee46e88-38752149c19mr9220760eec.24.1796523133605; Sat, 05
 Dec 2026 18:12:13 -0800 (PST)
Date: Sat,  5 Dec 2026 18:11:45 -0800
In-Reply-To: <20261206021147.3036701-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206021147.3036701-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206021147.3036701-7-irogers@google.com>
Subject: [PATCH 6/8] perf build: Run pmu-events tests in parallel with jevents.py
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
index c0f6855a17c9..1bcb88e8b0e5 100644
--- a/tools/perf/pmu-events/Build
+++ b/tools/perf/pmu-events/Build
@@ -220,13 +220,14 @@ $(EMPTY_PMU_EVENTS_TEST_LOG): $(EMPTY_PMU_EVENTS_C) $(TEST_EMPTY_PMU_EVENTS_C)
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

