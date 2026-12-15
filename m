Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378533;
	b=GdcK0t//miJOJ+RAHHB3DSmMbG3jFlWCGAdGYPQF9jPsiecJkfOtqXfG4jhWXZG4pp08
	 dth8+um7NuXomVUicT6w7vOh22qgb6VHQ5EuQiXfnLIPsxNYnO1nmhZWhKjZWgBQmAZoa
	 BcSWx4Ia5Jw2HJwCUpLnrtfeSFkXnxF3Ad9PPSJWi275MFubxE0Fqk3KSr1SzzMZxb3nU
	 GMqftg46ISFgLsg8TsRK67Imp7CzPCXUExfsrKmxqSuVOqyZR6CyPt0Gc7HAVIO3k7ox2
	 0LJ8Oux7kP5plhnFcHldD8hq9gZI8H+y0eTvBMSmK9Yn0d5rANtoL0nrbKEuz3FVEZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Y3QWiKOqQOrVgyE9eGkT0/r+L5XwvAit8b58UHEVbiE=;
	b=dklHPQjtpgDbdCRBnRNoRXMSViYJEZCWO6TdtD49oBsD/mh7NLVwKoOIEtugM2UnafnB
	 zrZxe1wVTofIDCmo/68XNVu2/jq3GLA0ixE7KYmywCqHjRSKMu0Ir9eG/s0DYZvE67pCh
	 DyzPJ331TFYr32+YvIE4BfCp5fL82BcgWQP8QROwm9BkK+3esZnRh+94amtMX1SzbHamN
	 hGOAEARa0CpD1bi/6s4Oqx9/jG0NpIuvaOCK7xhzAxZ+ZyL9EsK/D9v3SPJ3d871KoI38
	 fKIxFxsHeh0fNz/4CVFgs0b6tba0OkWeBSX9cF2RMdkDnmbQK2MVfsKpYp5zYegyzxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pQt7MqHp;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405CB606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 405CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pQt7MqHp
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b608b74904so1222735c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797378532; x=1797983332; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y3QWiKOqQOrVgyE9eGkT0/r+L5XwvAit8b58UHEVbiE=;
        b=pQt7MqHpqVWwkd4DpwSFKlO0oCavtHazcXMmPL2M90bIIvmF3NQb4Y+NtqUH3bROLF
         g0tyjuyojk08yXaxHY+Kf2LAuGx6lC02PDh4AinhWbQwaAcnRmo3JOjKBDGVR4+kokXv
         6XRQMPkOsbt9CZamUTWT3j1aFB3n+Hn+ZfgrfNX7hKlgO8dlTX6GVCxEu6y3oSPdvAZx
         0C88ElxgqJE6FXROJM2bWYsssuL/IqxnkK9k+dVZ+v/btBzVnuHrUPSSVZ+uWiIov/Z6
         MTJ5RK+BkXUo6moj9sU636Z7xJVWAxJVdpoZcZZMABdmjCWwnk5UTzCP/vXtpMf9YQ0b
         dE4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378532; x=1797983332;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y3QWiKOqQOrVgyE9eGkT0/r+L5XwvAit8b58UHEVbiE=;
        b=PTKjBA5oW2fLm02niuf+r1XhXMVFan/27DGcdbqqBWOPL7Ex5emzjm1sfZOFvaaHE3
         5gaqlqhlLBWyj29vGiAqrZ77jXxLskuzEL3PvuUEwaYwux9Jeg6tipCY9RUs1znec10B
         1twVXjDmRaxQyTcQX+xn/ZKXmPKefW2OYAgXan4cNYPv1ypcZ6kq7Q5GMYrCNG5kNCXA
         X30TmNB/fof4h7A6abDQv0rUHQ9TDvgyRXIN8VBSaCUxtrY19aVWs76EMfSNy2+CbOro
         Ixg4mQzQ0j5twE/iX/HJOx/0K7sa76OVZkP0QqesHHijcqcWRFHNKjETBP7fXkmpUMzw
         PqrQ==
X-Forwarded-Encrypted: i=1; AL+hErHFvw9pYSpFxDfJeZRHTucMDvAKPxMdb8NBD5TeIzyydY8sj1ZlxEgmhcmlnOhmeAO3MhV+dIB7of8PWKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe49fYYBlYB7FBrgNlb/krCyv8X5tXjkUtkpzO/uit3jT7JnMD
	6qsRNTmyX9pJIOXkoKRyvHM26eRHhPHk4sjFShb+v1utfVOu9X2afTqLQankE05Fz4Ji4HIPpx+
	iudpKY5s64Q==
X-Received: from dly13-n1.prod.google.com ([2002:a05:701b:204d:10b0:1b9:5b9:f120])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc41:20b0:1b5:c353:7f00
 with SMTP id a92af1059eb24-1b8ed06275emr294608c88.20.1797378531947; Tue, 15
 Dec 2026 15:48:51 -0800 (PST)
Date: Tue, 15 Dec 2026 15:48:21 -0800
In-Reply-To: <20261215234834.2625121-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215234834.2625121-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215234834.2625121-5-irogers@google.com>
Subject: [PATCH v5 04/16] perf pmu: Add from_env parameter to perf_pmu__init()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add a boolean from_env field to struct perf_pmu initialized via
perf_pmu__init() to distinguish PMUs reconstructed from perf_env
headers from live host PMUs.

Return false from perf_pmu__is_hwmon(), perf_pmu__is_drm(), and
perf_pmu__is_tracepoint() when pmu->from_env is set so plain
struct perf_pmu allocations reconstructed from a perf.data file can
never be dispatched to subclass helpers that use container_of() or
probe host tracepoints/sysfs. Guard sysfs file/format/alias/caps
helpers and perf_pmu_alias__check_deprecated() on !pmu->from_env (and
initialize sysfs_aliases_loaded and caps_initialized from from_env) so
from_env PMUs do not probe the live host kernel or sysfs.

Avoid size_t underflow in perf_pmu__num_events() for tool PMUs without
an events_table, reject from_env PMUs centrally with -EINVAL in
evsel__open_cpu() and evsel__read_counter(), and defensively guard the
hwmon, drm, and tool evsel open/prepare_open/enable/disable/read
callbacks.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/pmu-events.c |  4 ++--
 tools/perf/util/drm_pmu.c     | 19 ++++++++++++++-----
 tools/perf/util/evsel.c       |  8 ++++++++
 tools/perf/util/hwmon_pmu.c   | 19 +++++++++++++++----
 tools/perf/util/pmu.c         | 31 +++++++++++++++++++++++--------
 tools/perf/util/pmu.h         | 13 ++++++++++++-
 tools/perf/util/tool_pmu.c    | 23 ++++++++++++++++++++++-
 tools/perf/util/tp_pmu.c      |  2 +-
 8 files changed, 97 insertions(+), 22 deletions(-)

diff --git a/tools/perf/tests/pmu-events.c b/tools/perf/tests/pmu-events.c
index c986ac0f5982..3f8b8fc5216d 100644
--- a/tools/perf/tests/pmu-events.c
+++ b/tools/perf/tests/pmu-events.c
@@ -519,7 +519,7 @@ static int __test_core_pmu_event_aliases(const char *pmu_name, int *count)
 	if (!pmu)
 		return -1;
 
-	if (perf_pmu__init(pmu, PERF_PMU_TYPE_FAKE, pmu_name) != 0) {
+	if (perf_pmu__init(pmu, PERF_PMU_TYPE_FAKE, pmu_name, /*from_env=*/false) != 0) {
 		perf_pmu__delete(pmu);
 		return -1;
 	}
@@ -571,7 +571,7 @@ static int __test_uncore_pmu_event_aliases(struct perf_pmu_test_pmu *test_pmu)
 	if (!pmu)
 		return -1;
 
-	if (perf_pmu__init(pmu, PERF_PMU_TYPE_FAKE, test_pmu->pmu_name) != 0) {
+	if (perf_pmu__init(pmu, PERF_PMU_TYPE_FAKE, test_pmu->pmu_name, /*from_env=*/false) != 0) {
 		perf_pmu__delete(pmu);
 		return -1;
 	}
diff --git a/tools/perf/util/drm_pmu.c b/tools/perf/util/drm_pmu.c
index 5e4bdd8e7fa8..a6d7254095dd 100644
--- a/tools/perf/util/drm_pmu.c
+++ b/tools/perf/util/drm_pmu.c
@@ -62,7 +62,8 @@ static const char * const drm_pmu_scale_unit_strs[DRM_PMU_UNIT_MAX] = {
 
 bool perf_pmu__is_drm(const struct perf_pmu *pmu)
 {
-	return pmu && pmu->type >= PERF_PMU_TYPE_DRM_START &&
+	return pmu && !pmu->from_env &&
+		pmu->type >= PERF_PMU_TYPE_DRM_START &&
 		pmu->type <= PERF_PMU_TYPE_DRM_END;
 }
 
@@ -115,7 +116,7 @@ static struct drm_pmu *add_drm_pmu(struct list_head *pmus, char *line, size_t li
 	if (!drm)
 		return NULL;
 
-	if (perf_pmu__init(&drm->pmu, type, name) != 0) {
+	if (perf_pmu__init(&drm->pmu, type, name, /*from_env=*/false) != 0) {
 		perf_pmu__delete(&drm->pmu);
 		return NULL;
 	}
@@ -515,10 +516,12 @@ int evsel__drm_pmu_open(struct evsel *evsel,
 			struct perf_thread_map *threads,
 			int start_cpu_map_idx, int end_cpu_map_idx)
 {
-	(void)evsel;
 	(void)threads;
 	(void)start_cpu_map_idx;
 	(void)end_cpu_map_idx;
+	/* PMUs reconstructed from a perf.data file can't be opened. */
+	if (!evsel->pmu || evsel->pmu->from_env)
+		return -EINVAL;
 	return 0;
 }
 
@@ -657,11 +660,17 @@ static uint64_t drm_pmu__read_for_pid(struct drm_pmu *drm, struct evsel *evsel,
 
 int evsel__drm_pmu_read(struct evsel *evsel, int cpu_map_idx, int thread)
 {
-	struct drm_pmu *drm = container_of(evsel->pmu, struct drm_pmu, pmu);
+	struct drm_pmu *drm;
 	struct perf_counts_values *count, *old_count = NULL;
-	int pid = perf_thread_map__pid(evsel->core.threads, thread);
+	int pid;
 	uint64_t counter;
 
+	if (!evsel->pmu || evsel->pmu->from_env)
+		return -EINVAL;
+
+	drm = container_of(evsel->pmu, struct drm_pmu, pmu);
+	pid = perf_thread_map__pid(evsel->core.threads, thread);
+
 	if (pid != -1)
 		counter = drm_pmu__read_for_pid(drm, evsel, pid);
 	else
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index 72f34098e1e5..e8b030438eb8 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -2303,6 +2303,9 @@ bool __evsel__match(const struct evsel *evsel, u32 type, u64 config)
 
 int evsel__read_counter(struct evsel *evsel, int cpu_map_idx, int thread)
 {
+	if (evsel->pmu && evsel->pmu->from_env)
+		return -EINVAL;
+
 	if (evsel__is_tool(evsel))
 		return evsel__tool_pmu_read(evsel, cpu_map_idx, thread);
 
@@ -3027,6 +3030,11 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 	enum rlimit_action set_rlimit = NO_CHANGE;
 	struct perf_cpu cpu;
 
+	if (evsel->pmu && evsel->pmu->from_env) {
+		err = -EINVAL;
+		goto out;
+	}
+
 	/*
 	 * A failed attempt being retried after evsel__fallback() would
 	 * otherwise keep group members out of their group in get_group_fd().
diff --git a/tools/perf/util/hwmon_pmu.c b/tools/perf/util/hwmon_pmu.c
index 96aeb379e169..24b3660d06bf 100644
--- a/tools/perf/util/hwmon_pmu.c
+++ b/tools/perf/util/hwmon_pmu.c
@@ -126,7 +126,8 @@ struct hwmon_pmu_event_value {
 
 bool perf_pmu__is_hwmon(const struct perf_pmu *pmu)
 {
-	return pmu && pmu->type >= PERF_PMU_TYPE_HWMON_START &&
+	return pmu && !pmu->from_env &&
+		pmu->type >= PERF_PMU_TYPE_HWMON_START &&
 		pmu->type <= PERF_PMU_TYPE_HWMON_END;
 }
 
@@ -365,7 +366,7 @@ struct perf_pmu *hwmon_pmu__new(struct list_head *pmus, const char *hwmon_dir,
 	if (!hwm)
 		return NULL;
 
-	if (perf_pmu__init(&hwm->pmu, type, buf) != 0) {
+	if (perf_pmu__init(&hwm->pmu, type, buf, /*from_env=*/false) != 0) {
 		perf_pmu__delete(&hwm->pmu);
 		return NULL;
 	}
@@ -763,12 +764,18 @@ int evsel__hwmon_pmu_open(struct evsel *evsel,
 			  struct perf_thread_map *threads,
 			  int start_cpu_map_idx, int end_cpu_map_idx)
 {
-	struct hwmon_pmu *hwm = container_of(evsel->pmu, struct hwmon_pmu, pmu);
+	struct hwmon_pmu *hwm;
 	union hwmon_pmu_event_key key = {
 		.type_and_num = evsel->core.attr.config,
 	};
 	int idx = 0, thread = 0, nthreads, err = 0;
-	int dir = open(hwm->hwmon_dir, O_CLOEXEC | O_DIRECTORY | O_RDONLY);
+	int dir;
+
+	if (!evsel->pmu || evsel->pmu->from_env)
+		return -EINVAL;
+
+	hwm = container_of(evsel->pmu, struct hwmon_pmu, pmu);
+	dir = open(hwm->hwmon_dir, O_CLOEXEC | O_DIRECTORY | O_RDONLY);
 
 	if (dir < 0)
 		return -errno;
@@ -815,6 +822,10 @@ int evsel__hwmon_pmu_read(struct evsel *evsel, int cpu_map_idx, int thread)
 	ssize_t len;
 	struct perf_counts_values *count, *old_count = NULL;
 
+	/* PMUs reconstructed from a perf.data file can't be read. */
+	if (!evsel->pmu || evsel->pmu->from_env)
+		return -EINVAL;
+
 	if (evsel->prev_raw_counts)
 		old_count = perf_counts(evsel->prev_raw_counts, cpu_map_idx, thread);
 
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index adf85d0c26c2..dde46d7d3d7c 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -169,7 +169,7 @@ static void perf_pmu_format__load(const struct perf_pmu *pmu, struct perf_pmu_fo
 	char path[PATH_MAX];
 	FILE *file = NULL;
 
-	if (format->loaded)
+	if (format->loaded || pmu->from_env)
 		return;
 
 	if (!perf_pmu__pathname_scnprintf(path, sizeof(path), pmu->name, "format"))
@@ -748,7 +748,7 @@ static int pmu_aliases_parse(struct perf_pmu *pmu)
 	size_t len;
 	int events_dir_fd, ret;
 
-	if (pmu->sysfs_aliases_loaded)
+	if (pmu->sysfs_aliases_loaded || pmu->from_env)
 		return 0;
 
 	len = perf_pmu__event_source_devices_scnprintf(path, sizeof(path));
@@ -1200,9 +1200,12 @@ static bool aliases__equal(long key1, long key2, void *ctx __maybe_unused)
 	return strcasecmp((const char *)key1, (const char *)key2) == 0;
 }
 
-int perf_pmu__init(struct perf_pmu *pmu, __u32 type, const char *name)
+int perf_pmu__init(struct perf_pmu *pmu, __u32 type, const char *name, bool from_env)
 {
 	pmu->type = type;
+	pmu->from_env = from_env;
+	pmu->sysfs_aliases_loaded = from_env;
+	pmu->caps_initialized = from_env;
 	INIT_LIST_HEAD(&pmu->format);
 	INIT_LIST_HEAD(&pmu->caps);
 
@@ -1252,7 +1255,7 @@ struct perf_pmu *perf_pmu__lookup(struct list_head *pmus, int dirfd, const char
 	if (!pmu)
 		return NULL;
 
-	if (perf_pmu__init(pmu, PERF_PMU_TYPE_FAKE, name) != 0) {
+	if (perf_pmu__init(pmu, PERF_PMU_TYPE_FAKE, name, /*from_env=*/false) != 0) {
 		perf_pmu__delete(pmu);
 		return NULL;
 	}
@@ -2173,8 +2176,11 @@ size_t perf_pmu__num_events(struct perf_pmu *pmu)
 		assert(pmu->cpu_json_aliases == 0 && pmu->cpu_common_json_aliases == 0);
 	}
 
-	if (perf_pmu__is_tool(pmu))
-		nr -= tool_pmu__num_skip_events();
+	if (perf_pmu__is_tool(pmu)) {
+		size_t skip = tool_pmu__num_skip_events();
+
+		nr = nr > skip ? nr - skip : 0;
+	}
 
 	return pmu->selectable ? nr + 1 : nr;
 }
@@ -2243,7 +2249,7 @@ static bool perf_pmu_alias__check_deprecated(struct perf_pmu *pmu, struct perf_p
 	const char *check_terms;
 	bool has_legacy_config;
 
-	if (alias->legacy_deprecated_checked)
+	if (pmu->from_env || alias->legacy_deprecated_checked)
 		return alias->deprecated;
 
 	alias->legacy_deprecated_checked = true;
@@ -2490,6 +2496,9 @@ FILE *perf_pmu__open_file(const struct perf_pmu *pmu, const char *name)
 {
 	char path[PATH_MAX];
 
+	if (pmu->from_env)
+		return NULL;
+
 	if (!perf_pmu__pathname_scnprintf(path, sizeof(path), pmu->name, name) ||
 	    !file_available(path))
 		return NULL;
@@ -2501,6 +2510,9 @@ FILE *perf_pmu__open_file_at(const struct perf_pmu *pmu, int dirfd, const char *
 {
 	int fd;
 
+	if (pmu->from_env)
+		return NULL;
+
 	fd = perf_pmu__pathname_fd(dirfd, pmu->name, name, O_RDONLY);
 	if (fd < 0)
 		return NULL;
@@ -2546,6 +2558,9 @@ bool perf_pmu__file_exists(const struct perf_pmu *pmu, const char *name)
 {
 	char path[PATH_MAX];
 
+	if (pmu->from_env)
+		return false;
+
 	if (!perf_pmu__pathname_scnprintf(path, sizeof(path), pmu->name, name))
 		return false;
 
@@ -2611,7 +2626,7 @@ int perf_pmu__caps_parse(struct perf_pmu *pmu)
 	struct io_dirent64 *evt_ent;
 	int caps_fd;
 
-	if (pmu->caps_initialized)
+	if (pmu->caps_initialized || pmu->from_env)
 		return pmu->nr_caps;
 
 	pmu->nr_caps = 0;
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index 2c8916ad073e..ea55882ce670 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -161,6 +161,8 @@ struct perf_pmu {
 	uint32_t cpu_common_json_aliases;
 	/** @sysfs_aliases_loaded: Are sysfs aliases loaded from disk? */
 	bool sysfs_aliases_loaded;
+	/** @from_env: Was the PMU reconstructed from a perf_env header? */
+	bool from_env;
 	/**
 	 * @cpu_aliases_added: Have all json events table entries for the PMU
 	 * been added?
@@ -345,7 +347,16 @@ int perf_pmu__pathname_scnprintf(char *buf, size_t size,
 int perf_pmu__event_source_devices_fd(void);
 int perf_pmu__pathname_fd(int dirfd, const char *pmu_name, const char *filename, int flags);
 
-int perf_pmu__init(struct perf_pmu *pmu, __u32 type, const char *name);
+/**
+ * perf_pmu__init() - Initialize a pre-allocated struct perf_pmu.
+ * @pmu: The PMU structure to initialize.
+ * @type: The PMU type identifier (PERF_TYPE_* or dynamic sysfs type).
+ * @name: The PMU name string (copied via strdup).
+ * @from_env: True if reconstructed from a perf_env header rather than live sysfs.
+ *
+ * Return: 0 on success, -ENOMEM if duplicating @name fails.
+ */
+int perf_pmu__init(struct perf_pmu *pmu, __u32 type, const char *name, bool from_env);
 struct perf_pmu *perf_pmu__lookup(struct list_head *pmus, int dirfd, const char *lookup_name,
 				  bool eager_load);
 struct perf_pmu *perf_pmu__create_placeholder_core_pmu(struct list_head *core_pmus);
diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
index d2f7591747d9..341ddbf507e9 100644
--- a/tools/perf/util/tool_pmu.c
+++ b/tools/perf/util/tool_pmu.c
@@ -209,6 +209,9 @@ int evsel__tool_pmu_prepare_open(struct evsel *evsel,
 {
 	enum tool_pmu_event ev = evsel__tool_event(evsel);
 
+	if (evsel->pmu && evsel->pmu->from_env)
+		return -EINVAL;
+
 	if (ev == TOOL_PMU__EVENT_SYSTEM_TIME || ev == TOOL_PMU__EVENT_USER_TIME) {
 		if (!evsel->process_time.start_times) {
 			evsel->process_time.start_times =
@@ -265,6 +268,9 @@ int evsel__tool_pmu_open(struct evsel *evsel,
 	enum tool_pmu_event ev = evsel__tool_event(evsel);
 	int pid = -1, idx = 0, thread = 0, nthreads, err = 0, old_errno;
 
+	if (evsel->pmu && evsel->pmu->from_env)
+		return -EINVAL;
+
 	if (ev == TOOL_PMU__EVENT_NUM_CPUS)
 		return 0;
 
@@ -522,6 +528,9 @@ int evsel__tool_pmu_enable_cpu(struct evsel *evsel, int cpu_map_idx)
 	enum tool_pmu_event ev = evsel__tool_event(evsel);
 	int thread, nthreads;
 
+	if (evsel->pmu && evsel->pmu->from_env)
+		return -EINVAL;
+
 	if (!evsel->disabled)
 		return 0;
 
@@ -554,6 +563,9 @@ int evsel__tool_pmu_enable(struct evsel *evsel)
 	unsigned int idx;
 	int err = 0;
 
+	if (evsel->pmu && evsel->pmu->from_env)
+		return -EINVAL;
+
 	if (!evsel->disabled)
 		return 0;
 
@@ -570,6 +582,9 @@ int evsel__tool_pmu_disable_cpu(struct evsel *evsel, int cpu_map_idx)
 	enum tool_pmu_event ev = evsel__tool_event(evsel);
 	int thread, nthreads;
 
+	if (evsel->pmu && evsel->pmu->from_env)
+		return -EINVAL;
+
 	if (evsel->disabled)
 		return 0;
 
@@ -608,6 +623,9 @@ int evsel__tool_pmu_disable(struct evsel *evsel)
 	unsigned int idx;
 	int err = 0;
 
+	if (evsel->pmu && evsel->pmu->from_env)
+		return -EINVAL;
+
 	if (evsel->disabled)
 		return 0;
 
@@ -627,6 +645,9 @@ int evsel__tool_pmu_read(struct evsel *evsel, int cpu_map_idx, int thread)
 	bool adjust = false;
 	enum tool_pmu_event ev = evsel__tool_event(evsel);
 
+	if (evsel->pmu && evsel->pmu->from_env)
+		return -EINVAL;
+
 	count = perf_counts(evsel->counts, cpu_map_idx, thread);
 	if (evsel->prev_raw_counts)
 		old_count = perf_counts(evsel->prev_raw_counts, cpu_map_idx, thread);
@@ -714,7 +735,7 @@ struct perf_pmu *tool_pmu__new(void)
 	if (!tool)
 		return NULL;
 
-	if (perf_pmu__init(tool, PERF_PMU_TYPE_TOOL, "tool") != 0) {
+	if (perf_pmu__init(tool, PERF_PMU_TYPE_TOOL, "tool", /*from_env=*/false) != 0) {
 		perf_pmu__delete(tool);
 		return NULL;
 	}
diff --git a/tools/perf/util/tp_pmu.c b/tools/perf/util/tp_pmu.c
index 5ac732e06841..c808a7ff8425 100644
--- a/tools/perf/util/tp_pmu.c
+++ b/tools/perf/util/tp_pmu.c
@@ -95,7 +95,7 @@ int tp_pmu__for_each_tp_sys(void *state, tp_sys_callback cb)
 
 bool perf_pmu__is_tracepoint(const struct perf_pmu *pmu)
 {
-	return pmu->type == PERF_TYPE_TRACEPOINT;
+	return pmu && !pmu->from_env && pmu->type == PERF_TYPE_TRACEPOINT;
 }
 
 struct for_each_event_args {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

