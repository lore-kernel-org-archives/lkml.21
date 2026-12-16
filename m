Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395345;
	b=EleyNf7iWKlcyd9SxNq6b0HDIZSgBZzLkbn+qe3LhQZ3GlHCNt0LjJjZ0dDh31qORPvq
	 W2kLO7MbavcGVVFpHfeRUQ4wljTBQlFrUzTJYE9nwcUrfGVDnquB1bBm+igy/49jOCuuF
	 i8S40ntbW+N/LsQv+GJKRXAIGBCClLD9XRThy0HYW+5XHh/wI0no/3mYPAUBxZImHpeqj
	 gieW3PkE4wyGZcGMa6dU39SRxCq5IkJaDnz6/8FH8Qdqgtza4e+YrTvpneKiDp8ouVMXd
	 B3PHH+cFxSRF/qcKyhfRvdCr5KvEzYCc4I2xFGCrfvFRCerOj3mq3KBk8ZuJ7pibihg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kNHqxoU5gidNbSKuw27CdK0sjQnf8y2s2Hl93IXE3LA=;
	b=KXi7dFhxNa3N61A2v+amF4Q937oDlMr9GCln8X90Q8CgIXaC28Mj+iq206zk46FsnDyz
	 TusRQBpX8+QZIACqE3yU60AKuVuXbOS3Ubr9f85dZaHAJw2D3lwWbitiR0b3f7wpllDyf
	 RfgyY/PeUDZvDzmgt4e/kr52xtblbQsQ9AG1bhSd0iFW9AtvSVYAeIW06cSpDwUGOH5y0
	 wP1bPnJ0uM4WHLqr8kUqXq8anf1sFU/toAykPKMZSFuFEWXVMFwuSzQgqwYfXRjhbxiKW
	 yEHqrLLWVqcJogQxqt3OwlqQRTLQbMYQ1+MeH6nxviVy8h0E11TYFYobzJ1vUCgmPQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezH9etkt;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79559606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79559606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezH9etkt
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso2343486eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395344; x=1798000144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNHqxoU5gidNbSKuw27CdK0sjQnf8y2s2Hl93IXE3LA=;
        b=ezH9etktajglUDytQqVQWz4UhgntKE5QGEJpMREQFPgxk6sP8tguQF5Nf/DEzmOlW6
         088izlCaFFNZ1ZLbfDIuaSFLqlLNThZzFlLS/fOl3LywMOyzyXaA32EW9JfNQNs8LrKs
         Yc9fjpEZvk60pIgZp/iO+9iCEsS2vuBNHHQH7L613HHBf6c0qI0R2zT4LprjkE4dyilZ
         k+315+9kk2ItNqiHfTGwIAe8yoXxXTjInhf0sZU0fTcsU53jPLoQvJ1vtlz0hc6c5tmO
         J4Q6brckpDci7GQmvon4X5MB8kKIYnl+6eisue+VNIDb/zL+FdBzhyiqeAdWqv/hPr4h
         0D3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395344; x=1798000144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kNHqxoU5gidNbSKuw27CdK0sjQnf8y2s2Hl93IXE3LA=;
        b=K+miLH9eDzHbkdKXa7jWNbyQvYDAKuo8O0jg9Bsq6EQI/gPu27WMu9vVjr3qQU4eUZ
         XdEtC3ksG22VBusc9rDCBAi5IYA8ua5f+zkcm7KZyULUMbUNWwKpM2DVRSFpeKZ7fICe
         S5SiDGOqQCoi/HgXYe6yghU4a7aE4K16P+nREBTo2pysYjcPeoRo82acbjJ20L+bdqcE
         0TowmofLys7n/EOn+bDs9DDhJsxOK0pEreeTQ0+IJhv7RoGBjJNMBE3s1TdsoXERAygq
         K7ZMvQQo1B9fKBTpHE2XXgCLYPVbIPTkyADOemATNTVZhSAy1XG7/EejbDfBqURB48v3
         nqCg==
X-Forwarded-Encrypted: i=1; AL+hErEzL+AW5vrvRSW8W0wisTHAv4wJvvuq9g/fPexIOJ98bfNKB7mRBlxFa+6V4lnmPWBeb5YjGSp8szFLZA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0W71Zo4gf+aidX9zBQ0gDW08tKjDX43rCOcWqNs7yc/1QDdyx
	YeAIJ1yUR7VB250RuFylfunK+qTfJDtiODbmB7WQWCUKqsmccbSlj/pn
X-Gm-Gg: AZFdTZd5p/xoCMyowwbyJFfnUSboJMfD1dz6RBNnszfGXZpRCpwNTbkyZyZPOR3RSjb
	LgNv8TqawLHa1xnmrGEptj3fqgqSKsJ+QtPIe6cQz0/QTD0Bxeq8X0W7ueTYiJGri3plbnIGvss
	fe5U+52CyK00gnnELLvaRhkBxqZ2eVTtC3e4pUJf2JxAVamhItWlRy8HmC+8V9XtBrtNHyU6ZFp
	e18oz/f8NoGwptZsEc2F9fHPe89QqD3irbZvoGUo5V1GiUEGYWKnstAcA9K3UsBtX5eJx03SUa8
	vaQ2/0R7Ctw0wmTgKg/Y+8N/TcFrVZqJGcu06jjULT+72E3jfEl+hpbqK0jE9ifYXLGZst78NZg
	lcNzMKr+qnw5JSA17ur6PP5IVRbvowMSgw21DK4+V52xGB3jt23vi3CSRJg/BNPGdE0fC6XqEdQ
	2/m7v5NdHbRNnAm2ksxqDsqnwTdTke+Fkhz2JfnLzcu/Kj7yDvofBNSBNP9i3rjxvWYqBR4XOYp
	hRiZ8NA5sElsfBpwtqI+OqA3CeOsapDFfkY64xBNgFzhsHpnFLBk3fN6TTpMVtoI/eGiBfcJLyq
	XB7NTMzGrPmx9md8eLRDN7XQpa/fpyTBkKhDqDmqbw==
X-Received: by 2002:a05:7300:478f:b0:386:bc40:1508 with SMTP id 5a478bee46e88-38a57668e92mr1333310eec.14.1797395344336;
        Tue, 15 Dec 2026 20:29:04 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm8969952eec.29.2026.12.15.20.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:29:03 -0800 (PST)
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
Subject: [PATCH v26 1/3] perf evsel: Handle a group leader without a descriptor
Date: Wed, 16 Dec 2026 04:28:56 +0000
Message-ID: <20261216042858.1914294-2-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216042858.1914294-1-takano32@gmail.com>
References: <20261215202753.1520091-1-takano32@gmail.com>
 <20261216042858.1914294-1-takano32@gmail.com>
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

Return -2 with errno set to EINVAL for a leader perf does not open, and
for a leader whose descriptor array is NULL, as the open loop does for a
leader that was skipped.  Keep the errno of a leader that was skipped: a
strong group whose leader failed with EACCES has to keep reporting the
perf_event_paranoid diagnostic, and a weak group whose leader was
skipped is not split by an open that never ran.  Preserve errno across
the debug message that reports -2, as pr_debug() may clobber it.

evsel__enable*() and evsel__disable*() walk the members of a mixed PMU
group in userspace.  A member that was never opened, or whose open
failed and freed its descriptor array, has nothing to enable or disable.
Treat a non-tool event without a descriptor array as a successful
no-op in these four functions, so the check covers a leader and its
members alike instead of repeating it in each member loop, and the
member walk still runs when the leader itself has no descriptor.

Fixes: 0b18bced5444 ("perf tool_pmu: Make tool PMU events respect enable/disable")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v26: Address the Sashiko review of v25 and a four-way review of the first v26.

     Run the check before evlist__check_cpu_maps(), split a weak group in a
     linear pass over the evlist (also without setting reset_group), refuse a
     weak group holding an event that must stay in it, and treat a non-tool
     event without a descriptor as a no-op in the enable/disable paths.

 tools/perf/util/evsel.c | 51 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 46 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index d060fca8090f..ed5e77529d96 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -1906,6 +1906,8 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_map_idx)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_enable_cpu(evsel, cpu_map_idx);
+	else if (!evsel->core.fd)
+		err = 0;
 	else
 		err = perf_evsel__enable_cpu(&evsel->core, cpu_map_idx);
 
@@ -1938,6 +1940,8 @@ int evsel__enable(struct evsel *evsel)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_enable(evsel);
+	else if (!evsel->core.fd)
+		err = 0;
 	else
 		err = perf_evsel__enable(&evsel->core);
 
@@ -1976,6 +1980,8 @@ int evsel__disable_cpu(struct evsel *evsel, int cpu_map_idx)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_disable_cpu(evsel, cpu_map_idx);
+	else if (!evsel->core.fd)
+		err = 0;
 	else
 		err = perf_evsel__disable_cpu(&evsel->core, cpu_map_idx);
 
@@ -2007,6 +2013,8 @@ int evsel__disable(struct evsel *evsel)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_disable(evsel);
+	else if (!evsel->core.fd)
+		err = 0;
 	else
 		err = perf_evsel__disable(&evsel->core);
 
@@ -2371,10 +2379,33 @@ static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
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
@@ -2385,9 +2416,15 @@ static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
 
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
@@ -3093,7 +3130,11 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 			group_fd = get_group_fd(evsel, idx, thread);
 
 			if (group_fd == -2) {
+				int saved_errno = errno;
+
 				pr_debug("broken group leader for %s\n", evsel->name);
+				/* pr_debug() may clobber errno the caller needs */
+				errno = saved_errno;
 				err = -EINVAL;
 				goto out_close;
 			}
-- 
2.53.0

