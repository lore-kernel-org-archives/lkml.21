Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366481;
	b=NR+ZdNl3l4VKDpPLKRgqS/BiI1CplrR3PVKhFjg25PLJVJZGPCDr89lIQaV429Dei/uj
	 NEB6RBXcNxp0juVbSw7gin0GQykzs+Wy4WW06Yg91BMt8K9H5RpvFmh2141ijOwtAzWoJ
	 VXTnQ+DrEATZKbkYOq3+n28CckeibkppCgOsHCjHxPgaD4PTcOW2rEIG5ak9FScHTYmvv
	 SY5lc2ac0tVj868JJ8YAIy8ed8W3XtGawNXEeyLT9J2LYSxuDelmjHHTnmV4mp4bhuQAz
	 gwyUF2Cqte+IHgebgAQCyxB9kFCnF3ADmKuJWqCxnKM0cYNdYKV2PjBD3nWiIQ97d5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=24QlaOCkLOS0idQVUxB2BVoUdE9GiuENWvAKq3QPr7s=;
	b=e373tdUPxwYKnoebpdZEh710N6aPsJY7JdLdIcmJKnLC8xXKNOnNZ2SlvKmm+M92K0P3
	 Njo/aGvD/v0guVOfF0j4mSGLcyCNfmG2RcfANgyU7ptf33ZTWAuJb8wSevDm2E9u2uCij
	 0hBNPVrkvpTYcOLTzyr+bm7NNGB/1JHlOz8NwfHGD8ABZFJQFzR4obSxJUsi4Rt/rbpAK
	 d5CZ4qkqh7lXegB3lu0TR7YsRdukyiIdQJLfpl4TnhQ3lieKu2WeEK8du3SmhJux8dRgO
	 r/y5LVBmfSxEItd/F39xXNMXPj6JdnK3i3zwlBjz1CugyEXDyX0ACARxenYG2MLjOxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v3/dMDV3";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B780606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B780606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v3/dMDV3
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso1837710eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366480; x=1797971280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=24QlaOCkLOS0idQVUxB2BVoUdE9GiuENWvAKq3QPr7s=;
        b=v3/dMDV3/cliZiP5H1H+8Jvau590rf0ldN9hAqBqwUBJZv39nf3YnbOGNnZE4PYpIL
         +theCtbHdpO82FQDqlq7Nls1WmC7CQPxMKKHfm0G9xalt3WnyzYw5aP0KUfr6GgjNVq0
         vZXBnO0WhUeAnnM2bPpck2L8vhxWGqMOOwyP04/1hgIagQZFoo7xh4cLO3Rg/b42FRbh
         bymGHEclEwQdTbszziRV6lg2nbk9OvQntISj7ZvhiUpPwh6dblDkpCBySqpy+rqb++aW
         Gq0QOflF8OhKTBN//5fRP8dmyZBAL7q/XyaM7gbONKil3GMA2Nr7wk7euyO6OJA45amK
         Z5mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366480; x=1797971280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=24QlaOCkLOS0idQVUxB2BVoUdE9GiuENWvAKq3QPr7s=;
        b=ESwIB12ZBniU5TTtACDDJw5nF6Eqxo+QhsHAWtgJqDdJ+XZ5itHAF+yIZ9HdIwXWtW
         1tKHdElc/YqfXQ/OfBZ7dtnBPDTqmvdfDoCKrYGhHVUYD3gKzDME+vlkLTdp3YWUf+ee
         g5XGxHtnnKWRDeZ6KJXrXHtEJkUk5qOCQbaFmKdUuB08pr2Wql3CFd6f5bATVaht1EpI
         uS8RNVvtEN7VSuOE15bcs84TRFQYBh0fymg4Znh1ZbGTTbLOwi6k7HZh2iEIjY2YPO/l
         r9Lq9Kwwpq1e/X1+LUx9kwom10gEoVt5t5w/840v2si7kGm4WGlqmXoX/L0YNl3xTfha
         wWmA==
X-Forwarded-Encrypted: i=1; AL+hErEuEKwxiQVlQ9RhpbFNQNMQDium9EQ24CDKBbi7Wbs6eJrU10wbIcQSyweZ/UI5wMuo9w/K759/z1b4ACM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmZqebdUHNTSl+HIRsTd3k6+in2xrgXZ+E3dRzmh6UxVdBi2eD
	KPgb2oEsjH8FDMmxDnQuvNBi7PyJ197V5rvTkmgw6y4Rny0UDuYUM2bD
X-Gm-Gg: AZFdTZcRA+Q/d4DUp/IeQeQeoptw2OcQCAwk939wjqeKaMONhCslGyU2VJBrBfhaxUA
	XNPTshDvE//UDxjiBQRmu/QdFl30bwMrtdKaRlu1TEJqbMy1zbCJzQiadETet7dwY0ajjsdpz8e
	Rp74QjN61A0HoTi9jvO5alh8M/OJaSLoCcBNwAnmGviaUEo07TrGgB3wvjbOooxPIH5H3zJl2DF
	9R6hWxhFvBH6U2odIH1rHOiuwKWnsGR+pFcxrGatlprAORNR8/0gC3Sy1kpF4Vd3Vo1d7xcWEf9
	AEZVROktRT1TZ5vtT/PExjuRzz4HPzEjTYpwwrHkOdMz3XO/tknwjY0g1WCBkRsiupuJ5eoVg/g
	dm75uKpZHF9UpboLhKSqj2MVoZvSHPUmvuu2ePvUkCDzULroZ8AbCUSnKcOqndfrYY15o/6fHj9
	08g8ro4X3Qc2jTmaWiF0mKrXvHulP9hgxpfyt6UCsb2A+UCmgFhTTMyzDj3e6TKLYZcnOj61jLv
	G4YIw7LkwSsH2DcQLErdkK8DwrkPwBoOGNuw1yWYUKeTJPHD1GtnR8F/ryaENWn9iRXUvqe/HMe
	ruFDAwWhY8VFUW9TpuhKIw41ZGhSr8ubuC3IWtP3yg==
X-Received: by 2002:a05:7301:3c0c:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-38a542d66femr623365eec.7.1797366480012;
        Tue, 15 Dec 2026 12:28:00 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm6582951eec.11.2026.12.15.12.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:27:59 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-kernel@vger.kernel.org,
	TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PATCH v25 1/3] perf evsel: Handle a group leader without a descriptor
Date: Tue, 15 Dec 2026 20:27:51 +0000
Message-ID: <20261215202753.1520091-2-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215202753.1520091-1-takano32@gmail.com>
References: <20261215160512.1227308-1-takano32@gmail.com>
 <20261215202753.1520091-1-takano32@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

get_group_fd() required the leader to be already open and asserted
BUG_ON(!leader->core.fd).  A tool event keeps at most a procfs
descriptor, hwmon keeps a sysfs one and drm keeps none, and a
retire-latency event keeps none either: none of them is opened with
perf_event_open(), so such a leader has no group fd to hand to the
members.

Return -2 with errno set to EINVAL for a leader perf does not
open, and for a leader whose descriptor array is NULL, as the open loop
does for a leader that was skipped.  Keep the errno of a leader that was
skipped: a strong group whose leader failed with EACCES has to keep
reporting the perf_event_paranoid diagnostic, and a weak group whose
leader was skipped is not split by an open that never ran.

evsel__enable*() and evsel__disable*() walk the members of a mixed PMU
group in userspace.  A member that was never opened, or whose open
failed and freed its descriptor array, has nothing to enable or disable.
Return early for a non-tool event without a descriptor array in these
four functions, so the check covers leaders and members alike instead
of repeating it in each member loop.

Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v25: Address the review of v24 by Namhyung Kim and the Sashiko review of v23.

     Split into three patches: the evsel helpers, the perf record weak group
     reset loop, and the perf stat check.  A weak group (:W) that mixes tool
     and kernel events is now split before the open loop, in either order,
     instead of being refused in one order.  perf-stat.txt, the commit
     messages and the shell test are trimmed; the test is 162 lines instead
     of 480.

 tools/perf/util/evsel.c | 53 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 48 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index d060fca8090f..0837c627ecc1 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -1906,6 +1906,8 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_map_idx)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_enable_cpu(evsel, cpu_map_idx);
+	else if (!evsel->core.fd)
+		return 0;
 	else
 		err = perf_evsel__enable_cpu(&evsel->core, cpu_map_idx);
 
@@ -1936,6 +1938,11 @@ int evsel__enable(struct evsel *evsel)
 {
 	int err;
 
+	if (!evsel__is_tool(evsel) && !evsel->core.fd) {
+		evsel->disabled = false;
+		return 0;
+	}
+
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_enable(evsel);
 	else
@@ -1976,6 +1983,8 @@ int evsel__disable_cpu(struct evsel *evsel, int cpu_map_idx)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_disable_cpu(evsel, cpu_map_idx);
+	else if (!evsel->core.fd)
+		return 0;
 	else
 		err = perf_evsel__disable_cpu(&evsel->core, cpu_map_idx);
 
@@ -2005,6 +2014,11 @@ int evsel__disable(struct evsel *evsel)
 {
 	int err;
 
+	if (!evsel__is_tool(evsel) && !evsel->core.fd) {
+		evsel->disabled = true;
+		return 0;
+	}
+
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_disable(evsel);
 	else
@@ -2371,10 +2385,33 @@ static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
 		return -1;
 
 	/*
-	 * Leader must be already processed/open,
-	 * if not it's a bug.
+	 * Leader must already be processed/open, unless it is one of the
+	 * events perf reads itself: a tool event keeps a procfs descriptor
+	 * or none, and a retire-latency event keeps none.  Both are refused
+	 * below rather than treated as a bug.
+	 */
+	if (evsel__is_non_perf_event_open_pmu(leader)) {
+		/*
+		 * A tool event has no perf_event_open() descriptor, or has
+		 * only a procfs one (user_time, system_time); hwmon keeps a
+		 * sysfs one and drm keeps none.  None of them can be a group
+		 * fd for the members.  builtin-stat.c decides on the weak
+		 * group split from errno.
+		 */
+		errno = EINVAL;
+		return -2;
+	}
+	/*
+	 * A leader that was never opened, or whose open freed its
+	 * descriptor, has no group fd to hand out.  A retire-latency
+	 * leader is read by the TPEBS reader rather than opened, and a
+	 * weak group keeps it, so report it the way the open loop
+	 * expects instead of reading the NULL array.
 	 */
-	BUG_ON(!leader->core.fd);
+	if (!leader->core.fd) {
+		errno = EINVAL;
+		return -2;
+	}
 
 	cpu_map_idx = evsel__hybrid_group_cpu_map_idx(evsel, cpu_map_idx);
 	if (cpu_map_idx == -1)
@@ -2385,9 +2422,15 @@ static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
 
 	/*
 	 * When the leader has been skipped, return -2 to distinguish from no
-	 * group leader case.
+	 * group leader case.  Keep the leader's errno: a strong group that
+	 * failed with EACCES has to keep reporting the perf_event_paranoid
+	 * diagnostic, and a weak group whose leader was skipped is not split
+	 * by an open that never ran.
 	 */
-	return fd == -1 ? -2 : fd;
+	if (fd == -1)
+		return -2;
+
+	return fd;
 }
 
 static void evsel__remove_fd(struct evsel *pos, int nr_cpus, int nr_threads, int thread_idx)
-- 
2.53.0

