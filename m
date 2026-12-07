Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618142;
	b=qlp5FA9al+jwRuHvpVpQFzwakO7h3+qe4hcQffRXPmgdeUkKpplNc+Goi+venppUxTRg
	 5VjxoAEd6zfHOZAM56NFx4hacugLkx03UY9rYeGwyVeVVXME90qWqcFW2kwM5LusxMw6k
	 Zg7j3v6e/fbhmYyiRcIUcBXFJ17A1tRqZ5LoixI/otIHXpjNXdp+HKDG6KB71QmpUe64s
	 jW1apukoXMh0HEo/l5pUQgRwyPy7wcrDKBbGpkagYnjd7jKSTRxTet97Ycgbrg/ota09F
	 nxXISmyUE2zubGSkxpepCQF2lGE+u6SaeAhbqlH38W6zMHukhgwyM4bb0UYLuVP6QWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dWgap5dxJh5T85A0tYNMRvRCPWfxBlrarnCRk3fKxsQ=;
	b=obErzeghLNSyTH8ey3cPh2S2QIGu2FCAYMs8hLmT0XGO+VGd3MbmbWPBjrEnTOh+dDK9
	 2t3ufTinbEBX0qORlQAFXuI6wSJQOTaZUgrw1rkFPUnmRDEWWX6Vr75dcHncky3hjztjU
	 oIN8CNQ5y79gYg1WQInAQBJ1hGSo53z/2P6phU4mVUQXnaeTrXK1MUmwrEPh57oAj4wYD
	 PYF2pIRHPjv0bC9lEfzcnYagV7gYAd62IajUO+lFIo5SAWjkfwndsmdj0u1K4+hUdEEbT
	 BfbTpNSiPEi2z8u/jZ0zUbyd357G5IGWOakuFT6UTsyV/w2jTCSVE314dSHfbkgw8dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dshp3QnL;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB60606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB60606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dshp3QnL
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b588e4bd7fso3629504c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618141; x=1797222941; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dWgap5dxJh5T85A0tYNMRvRCPWfxBlrarnCRk3fKxsQ=;
        b=Dshp3QnLqrmYdVR96neS98/jiQa9iQ10jBfxDh3IHc1o3u92rKnBKh63ocENrkag93
         zgu2t2sioE58enPlBZ83RT65BlP+v6ksMtGASD9kJ8y1x1DBDqgg620sqFzWYOGAqx0b
         t5QKJ863SgEPWBRDrCcawSQ2dqOHO/DAGiMXOR2mYiQCibUXgDrfi9/tL+njN27hYe/G
         xZTRj0Xe4a8/KX4RYed6KtvAFQC5ipxcB1oW1L5gKYZnwCiVveixhSTVHciUQ0bZk6gF
         GJWdQyamtKN7S6S9uf3k01ijmP1qA0Xw3SkirLVYQRA7DhfYKIKMyhTgfwv+sp2FFYMH
         t5Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618141; x=1797222941;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWgap5dxJh5T85A0tYNMRvRCPWfxBlrarnCRk3fKxsQ=;
        b=xgY6JodafW9rXWzpxDwqS2kFqIvuegtio4CmrGDeMIxcsdQajqnqU4Nx+hs7hY+y79
         68Yt2zMumjidzJOa90Cuvby2AeTbYvyyUTKApsjz35js9pyCW/inCmIbc/8rGD4T4VAP
         zWHtfz5lW6xtNiXluaI9M1P12YWWzqEWlHH+WDqx/UWie6bTjaa07lDUBU2nnt0burd5
         0ippv2rgaOwFzP8DLdFCEuQHB64fWm0EwxV+chX0vnuphQCtskqekl60Wyf7guC/sUUs
         itdh4xWAg9TpysEVU9rytazC3UFzKOMeunT8T6X5m7hw+pmhdClYE+ZNUXhcwnKi3LDP
         GN3Q==
X-Forwarded-Encrypted: i=1; AL+hErG9XHRy3CrZeKdCWNukmL05PVuGkCv3z2O4tY9w+FcPIaXxUbNLJnS2PH7IqkEv77cyodgXCE+1m8NxKcE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CrueDbXLadsJTuQVr8oQZeFnv3ItJAoQrE8zi/5sFHgKyJFNO
	xVDJvA1m4SmTD8Z7owSaCjBiAL3MLT50U0jNWw8vkYet0bLx9hT9+6DMbI8E40dXYUFoQyBs/kf
	hjVg/8RYnzw==
X-Received: from dlev17-n2.prod.google.com ([2002:a05:701b:4651:20b0:1b5:9e8:8738])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4346:b0:1b3:beea:eee5
 with SMTP id a92af1059eb24-1b5d705ed11mr7893404c88.1.1796618140658; Sun, 06
 Dec 2026 20:35:40 -0800 (PST)
Date: Sun,  6 Dec 2026 20:35:20 -0800
In-Reply-To: <20261207043534.1163844-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043534.1163844-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043534.1163844-3-irogers@google.com>
Subject: [PATCH v4 02/16] perf mem-events: Expose PMU init, check, and name
 formatting helpers
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Export perf_pmu__mem_events_init_pmu(), perf_pmu__mem_events_name(), and
add perf_pmu__has_mem_events() so callers can check per-PMU memory event
availability without relying on cumulative shared e->supported flags, as
well as initialize and format per-PMU memory profiling events.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/mem-events.c | 28 ++++++++++++++++++++++------
 tools/perf/util/mem-events.h | 31 +++++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+), 6 deletions(-)

diff --git a/tools/perf/util/mem-events.c b/tools/perf/util/mem-events.c
index 62543df0dca1..df4c1249f41b 100644
--- a/tools/perf/util/mem-events.c
+++ b/tools/perf/util/mem-events.c
@@ -82,12 +82,12 @@ int perf_pmu__mem_events_num_mem_pmus(struct perf_pmu *pmu)
 	return num;
 }
 
-static const char *perf_pmu__mem_events_name(struct perf_pmu *pmu, int i,
-					     char *buf, size_t buf_size)
+const char *perf_pmu__mem_events_name(struct perf_pmu *pmu, int i,
+				      char *buf, size_t buf_size)
 {
 	struct perf_mem_event *e;
 
-	if (i >= PERF_MEM_EVENTS__MAX || !pmu)
+	if (i >= PERF_MEM_EVENTS__MAX || !pmu || !pmu->mem_events)
 		return NULL;
 
 	e = &pmu->mem_events[i];
@@ -196,13 +196,29 @@ static bool perf_pmu__mem_events_supported(const char *mnt, struct perf_pmu *pmu
 	return !stat(path, &st);
 }
 
-static int __perf_pmu__mem_events_init(struct perf_pmu *pmu)
+bool perf_pmu__has_mem_events(struct perf_pmu *pmu)
+{
+	const char *mnt = sysfs__mount();
+
+	if (!mnt || !pmu || pmu->from_env || !pmu->mem_events)
+		return false;
+
+	for (int j = 0; j < PERF_MEM_EVENTS__MAX; j++) {
+		struct perf_mem_event *e = perf_pmu__mem_events_ptr(pmu, j);
+
+		if (e && e->tag && perf_pmu__mem_events_supported(mnt, pmu, e))
+			return true;
+	}
+	return false;
+}
+
+int perf_pmu__mem_events_init_pmu(struct perf_pmu *pmu)
 {
 	const char *mnt = sysfs__mount();
 	bool found = false;
 	int j;
 
-	if (!mnt)
+	if (!mnt || !pmu || pmu->from_env || !pmu->mem_events)
 		return -ENOENT;
 
 	for (j = 0; j < PERF_MEM_EVENTS__MAX; j++) {
@@ -228,7 +244,7 @@ int perf_pmu__mem_events_init(void)
 	struct perf_pmu *pmu = NULL;
 
 	while ((pmu = perf_pmus__scan_mem(pmu)) != NULL) {
-		if (__perf_pmu__mem_events_init(pmu))
+		if (perf_pmu__mem_events_init_pmu(pmu))
 			return -ENOENT;
 	}
 
diff --git a/tools/perf/util/mem-events.h b/tools/perf/util/mem-events.h
index 38b14c03392c..db5d8de72296 100644
--- a/tools/perf/util/mem-events.h
+++ b/tools/perf/util/mem-events.h
@@ -31,8 +31,39 @@ extern struct perf_mem_event perf_mem_events[PERF_MEM_EVENTS__MAX];
 extern bool perf_mem_record[PERF_MEM_EVENTS__MAX];
 
 int perf_pmu__mem_events_parse(struct perf_pmu *pmu, const char *str);
+
+/**
+ * perf_pmu__has_mem_events() - Check whether @pmu supports any memory event.
+ * @pmu: The PMU to check for memory event support.
+ *
+ * Checks per-PMU sysfs memory event availability without reading or mutating
+ * the shared cumulative @e->supported flags.
+ *
+ * Return: true if @pmu supports at least one memory event, false otherwise.
+ */
+bool perf_pmu__has_mem_events(struct perf_pmu *pmu);
+
+/**
+ * perf_pmu__mem_events_init_pmu() - Initialize memory event table for @pmu.
+ * @pmu: The PMU to check for memory event support.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+int perf_pmu__mem_events_init_pmu(struct perf_pmu *pmu);
 int perf_pmu__mem_events_init(void);
 
+/**
+ * perf_pmu__mem_events_name() - Format the event string for a memory event.
+ * @pmu: The PMU providing the memory event.
+ * @i: Memory event index (PERF_MEM_EVENTS__LOAD, etc.).
+ * @buf: Output buffer to format the event string into.
+ * @buf_size: Size of @buf in bytes.
+ *
+ * Return: Pointer to @buf on success, or NULL if invalid/unsupported.
+ */
+const char *perf_pmu__mem_events_name(struct perf_pmu *pmu, int i,
+				      char *buf, size_t buf_size);
+
 struct perf_mem_event *perf_pmu__mem_events_ptr(struct perf_pmu *pmu, int i);
 struct perf_pmu *perf_mem_events_find_pmu(void);
 int perf_pmu__mem_events_num_mem_pmus(struct perf_pmu *pmu);
-- 
2.56.1.915.g69d5ec7298-goog

