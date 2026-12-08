Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763111;
	b=HXkjN7VGqfL9jt67hQnQjb8G2FI7Aha6/cPLf3+No5s1+TGiHS3XzNJDShQAQYMRTBj4
	 sy8mDppTKi3SxVhr6gFGvTq9rKzPjz7Sy01xHAVNhgWu3ljv55Gp0FJZ0Ls7dnbawYj+v
	 igALKZ0uhZ29sP01TLTUriDtKcYYDyUYILhgM8wg2g86kl4atdhvvSDMA/kD+RJ+DBrv4
	 9TeVxKP/0x9EVdGPMZGw9kvOn1IfPRUaJyrEXZMLbjraNUEH0+JH1Jvn66guWHbqN74yY
	 s0ZCE5HXSoEdjnSLZhq/AWo5AecLDnDPMjh/+ajc6Qu/yAeGmM8dojPT5xp5p9aperA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/cGqKd/d/Ig8+OJCVfxDBBfCLNBLhDPkdhqnN2siSgI=;
	b=PXDey7+oK1FvcCIuc9aymIv8lTPr8E+fIgOaQuzveQ3qi7024RhjDe2feAWupP93eNpN
	 fjsl+rpFjkgG00AcFgM2Mh037Ha/ZrlGnnyAeK7DAAk9GDLVzvmtDUUBjh8oMyF9LTj5X
	 BW6H6C1r9ntb44AnaF1VwE+IRHzWnOpCCOz1pKVe1ejEXeDhTwcicA7eOEBOqozB1zG8W
	 uHmkELrn5Uivqb1F5cFcQUgyUKjxmKQ3LOMIsLNlhkgtjYhqlwUB7MN+Riu6wByD5oUc1
	 AusX3CaE3Jndx7j6QqRz/JtEsmR5OUczQrBsPHggNthVKtV1lxUSrp273MMvbaSGbUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DjbIb5ON;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EDF606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50EDF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DjbIb5ON
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-6df538053fcso125183eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796763110; x=1797367910; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/cGqKd/d/Ig8+OJCVfxDBBfCLNBLhDPkdhqnN2siSgI=;
        b=DjbIb5ON3+i5BD4IK9p16tB8fXCSAdknTgxJo3QCAaxWGRdm871g78zho23QkKn+gL
         oyQuzr4trO3FnZ0Sf88R8N5oxDxPyQ7w4WBjGAtAlUXLeiJUZ7bcGu05l8BYQ9v+JhfH
         7OqlnlceJgKZ4kwulcztg7AbLXwvYUg3iq7aGoikW8dyvMhw3k8VV+oZdEMxki1vqZu5
         nE0UOjm+inN8/SipvmaN2nIn38IyPAzwqQgRuMcdRRZ1Bm2eZbIQivtWfOdkJlP+6JpR
         0r6o1GR6xaO4ryEB4RKeytevIOjRlDMLybYhPENsEztq0uVAKUWsYYQ5oDxPDtNBTi68
         i0Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763110; x=1797367910;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/cGqKd/d/Ig8+OJCVfxDBBfCLNBLhDPkdhqnN2siSgI=;
        b=isCkhF59w70OdAtO08ZpAKOMnVdSesIlQfSlDzog2WDrdLLN4m8vr1bNvwAwiuclfA
         eKaUstyTYHD7lRR43BLBv40JBsmBWDQKUnf//yOexCYVw+beQo7h5jCvPhhtd8+NEKtG
         If8jtWMRLWICyydpZTb7IJQg9KueImobpCYCLHWmHopSgEX/UehdNx+irEQ5F8bVea4n
         XBJI6znwmASunr1SRNZfpS2pwYwJXVtawg+hc3eMUSo8dHidLpUVcIGJJ6EfFZo3d0SF
         K0Bd0ZLxFGzdezEkM4YxWByi7w6aU6fVWBhNF2lEaGkS3EdAz8g9o6OhBohfJoCQ1DKa
         FVRw==
X-Forwarded-Encrypted: i=1; AL+hErF+yYKqTJreKlkKV7dSsfFbe7XZPpGPitWcEHQoMmc6jUITX5EHmwskXL+OhdiIhq2yLGDkcozwjJD+I28=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JvpatXtpntpcFfY6J1h9CNmO+/uxxyPWwMfAUFcfIckwn69s3
	MgyrivMOZL3CxczVC68+sZMD5Bq3gXLryoeqXX/UuLKSpiI1UHbbQgTHzzlYL+ZvowATxeq6B/z
	1fXW/DEariA==
X-Received: from oohx11.prod.google.com ([2002:a05:6820:c7cb:b0:70a:c89b:d13a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:3388:10b0:71a:f498:3054
 with SMTP id 006d021491bc7-71c29a4ace7mr410477eaf.21.1796763110157; Tue, 08
 Dec 2026 12:51:50 -0800 (PST)
Date: Tue,  8 Dec 2026 12:48:58 -0800
In-Reply-To: <20261208204900.2063768-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208204900.2063768-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208204900.2063768-10-irogers@google.com>
Subject: [PATCH v3 09/11] perf build: Run pmu-events tests in parallel with jevents.py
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

