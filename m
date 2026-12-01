Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109285;
	b=409GmVnIZ2LMTVFPhM5gdyYS56N/LGdQt5wHLzlissArN/ASKDHXpinSGHReswnUutMG
	 6qQPJ6PqXIwAaXvAtk1gNpzCAErujLpkFaMDkAOtqT8F3KwCSrMEEQZZcV9cpIkRHwQHB
	 By0sn2NfnBeqTwF+52FVSvLGMG3rN23lRuAlNfvMJ2dcm3IR3g0MnkByo9KW6FFuV18bG
	 2hex6KVEhAbFfDobyBNvPt+zwsa5Le/suuDhGsk/dO35nunOYnWgdm4DAR1sSd7n2silU
	 4wkQy3uVc/51e+ega+kd0EYr/2Dg6Oetu1YBdYwX0PVxc6qeEuJVmYoEMQg4+keDZcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8CRcQM9R0D0+1MhFoIETOzkHbUNi9joFYoR6Cc1m+Z8=;
	b=Zi1Tm3OJ0cyObkyaDf6D35vOIrbyd9C7UV48hulIvjXc+isEggVWERy6i/uyhs7tDl+3
	 bHmJ8vHsN4U/Z+F55UU1l5c7u2Fq/WU6CYzlOMO9AZFXGmqWZVooyCCETzZzYRG3VVWIV
	 Rwfw8j1AlUCSHBQuOf1KbDdVYAPm1I4Dc/p4vbS8Zcsz3oQSFUoban0sHpDVKHqSgGFeH
	 e3Vj/6r3nLYTxFflylveQcUn+Bu9LijZ39D/vGwp3idwcHfE9qlDMevqi1z9a5DkLLRHZ
	 knuBWZTmXUPLSTrKasqJ4uMvWxhc+3r+9a9YBY60CGdBMDG/5cadoNI+KoFM6Sej7FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YGCw0nUL;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84467606A6A5
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84467606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YGCw0nUL
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so10885647eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796109279; x=1796714079; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8CRcQM9R0D0+1MhFoIETOzkHbUNi9joFYoR6Cc1m+Z8=;
        b=YGCw0nULYkY7QTaSmfmg8wNEs57YvH2ENXKLb4z5Wok5dCYLsVLtCSnTKTbwBuD1uI
         bG4/y6iiW1OpItKfUZLdSBldarjspg5VNVLyBZsh2rAiW/IKEQVhRNWUalOkzdef5rZT
         pmcC6ae1WAVz7B4SlXGJRVyCdszQzVBTJ/mcKZZZf0YO0x01SuOOYIl+Vi53dS831r5/
         9fan/5uQb4yicl6x9YnktFrGS65zx25X0ATCw5xZWdPnI5iqLbs/a4woPidOCNhpXsnX
         KSH4H0TqI5kmi0yNktiv1tsBDa/Tty818x6WG2uk7x+lUcRb8raAMfgz41GL156ZJKB0
         uyAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109279; x=1796714079;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8CRcQM9R0D0+1MhFoIETOzkHbUNi9joFYoR6Cc1m+Z8=;
        b=HTdS/JPIH9payC0vCPG/nyEVBcGFWvy+uMUMgbo65/KgKDZlW0No6tz5EwSRa5E13+
         vL2L9TH0mVB9rwZj9ObrnHyRvxNgM01Vb9yYmhNCmeLvOWx9S4HC3/ptcW469skNx2/m
         8hKAvbqn+DF65G9jQkKbLWr++CKunlRdjCxab9fI2/idoQXnzMHH+4C6KqNxTUM/PPrw
         lzlICaB50ja1eOIsYzSzV2ZLwJ/jgxDRVlZMQGjys1Y8YGHdQdkxaMLGHGf4soe2PpMh
         m7RstqHsrQdDaotGolnwQ5Ktr5zuQtTzXUv5twUHAQ0bFrO8gji3PyRFqbJcM6dXz0Y0
         t6Rw==
X-Forwarded-Encrypted: i=1; AL+hErFm5f4wQEESII9vNYj/F18B9t2VltEE/IQNINrAq1fLSD5V3wXgSEcAMtMM42kT/Ng9xVxhW1reUkqumZU=@vger.kernel.org
X-Gm-Message-State: APuU4Z//sHaCMQ4rBbZhHenQHUmMN0I7SClwrdqtzBbGyQJFm0Hj/q4b
	V6fMsuiAt4bV/ZHIaBFYCrpI4aMXfnvqboxruPjlJ41fK3UP6ik7YcYYKibB+9Nr2s67xZBPxuf
	awR8YP8XiFg==
X-Received: from dyhd8.prod.google.com ([2002:a05:7300:8288:b0:386:d33:70e9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:414b:20b0:386:a10b:f709
 with SMTP id 5a478bee46e88-386a10bf99bmr33119628eec.21.1796109279250; Mon, 30
 Nov 2026 23:14:39 -0800 (PST)
Date: Mon, 30 Nov 2026 23:14:34 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201071435.824674-1-irogers@google.com>
Subject: [PATCH v1] perf evsel: Add missing bounds checks in __evsel__parse_sample()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

perf_event__check_size() only validates event->header.size against
evsel->sample_size, which covers the fixed-size PERF_SAMPLE_MASK fields
up to PERF_SAMPLE_PERIOD (plus PERF_SAMPLE_IDENTIFIER). Every optional
field parsed after that point in __evsel__parse_sample() must validate
remaining payload bounds before dereferencing array.

The PERF_SAMPLE_PHYS_ADDR, PERF_SAMPLE_CGROUP,
PERF_SAMPLE_DATA_PAGE_SIZE, and PERF_SAMPLE_CODE_PAGE_SIZE branches
dereference *array without calling OVERFLOW_CHECK_u64(array), allowing
a truncated or malformed PERF_RECORD_SAMPLE event to read past the end
of the event buffer.

Add the missing OVERFLOW_CHECK_u64(array) checks to all four fields and
add truncated-sample regression tests for them in sample-parsing.c.

Fixes: 3b0a5daa0610 ("perf tools: Support new sample type for physical address")
Fixes: ba78c1c5461c ("perf tools: Basic support for CGROUP event")
Fixes: 542b88fd1276 ("perf record: Support new sample type for data page size")
Fixes: c1de7f3d84ca ("perf record: Add support for PERF_SAMPLE_CODE_PAGE_SIZE")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/sample-parsing.c | 59 +++++++++++++++++++++++++++++++
 tools/perf/util/evsel.c           |  4 +++
 2 files changed, 63 insertions(+)

diff --git a/tools/perf/tests/sample-parsing.c b/tools/perf/tests/sample-parsing.c
index bd30f6d4c31b..acbd353d3588 100644
--- a/tools/perf/tests/sample-parsing.c
+++ b/tools/perf/tests/sample-parsing.c
@@ -510,6 +510,61 @@ static int test_truncated_swapped_raw(u16 event_size, u32 raw_size)
 	return 0;
 }
 
+static int test_truncated_u64_field(u64 sample_type)
+{
+	struct perf_event_attr attr = {
+		.sample_type = sample_type,
+	};
+	struct {
+		struct perf_event_header header;
+		u64 canary;
+	} input = {
+		.header = {
+			.type = PERF_RECORD_SAMPLE,
+			.size = sizeof(input.header),
+		},
+		.canary = 0xdeadbeefcafe1234ULL,
+	};
+	struct perf_sample sample;
+	struct evsel *evsel;
+	int err;
+
+	evsel = evsel__new(&attr);
+	if (!evsel)
+		return -1;
+
+	evsel->sample_size = __evsel__sample_size(attr.sample_type);
+	err = __evsel__parse_sample(evsel, (union perf_event *)&input,
+				    &sample, /*needs_swap=*/false);
+	perf_sample__exit(&sample);
+	evsel__put(evsel);
+
+	if (err != -EFAULT) {
+		pr_debug("truncated sample (%#"PRIx64") returned %d, expected -EFAULT\n",
+			 sample_type, err);
+		return -1;
+	}
+	return 0;
+}
+
+static int test_truncated_u64_fields(void)
+{
+	const u64 types[] = {
+		PERF_SAMPLE_PHYS_ADDR,
+		PERF_SAMPLE_CGROUP,
+		PERF_SAMPLE_DATA_PAGE_SIZE,
+		PERF_SAMPLE_CODE_PAGE_SIZE,
+	};
+
+	for (size_t i = 0; i < ARRAY_SIZE(types); i++) {
+		int err = test_truncated_u64_field(types[i]);
+
+		if (err)
+			return err;
+	}
+	return 0;
+}
+
 /**
  * test__sample_parsing - test sample parsing.
  *
@@ -530,6 +585,10 @@ static int test__sample_parsing(struct test_suite *test __maybe_unused, int subt
 	if (err)
 		return err;
 
+	err = test_truncated_u64_fields();
+	if (err)
+		return err;
+
 	/* The declared RAW payload extends past an otherwise aligned event. */
 	err = test_truncated_swapped_raw(sizeof(struct perf_event_header) +
 					 sizeof(u64), 16);
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index d060fca8090f..90269b8d1745 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -3872,24 +3872,28 @@ int __evsel__parse_sample(struct evsel *evsel, union perf_event *event,
 
 	data->phys_addr = 0;
 	if (type & PERF_SAMPLE_PHYS_ADDR) {
+		OVERFLOW_CHECK_u64(array);
 		data->phys_addr = *array;
 		array++;
 	}
 
 	data->cgroup = 0;
 	if (type & PERF_SAMPLE_CGROUP) {
+		OVERFLOW_CHECK_u64(array);
 		data->cgroup = *array;
 		array++;
 	}
 
 	data->data_page_size = 0;
 	if (type & PERF_SAMPLE_DATA_PAGE_SIZE) {
+		OVERFLOW_CHECK_u64(array);
 		data->data_page_size = *array;
 		array++;
 	}
 
 	data->code_page_size = 0;
 	if (type & PERF_SAMPLE_CODE_PAGE_SIZE) {
+		OVERFLOW_CHECK_u64(array);
 		data->code_page_size = *array;
 		array++;
 	}
-- 
2.56.1.839.g22a8290db9-goog

