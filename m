Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734202;
	b=CrSVrJDrHYUtWQx5d5E9o2KKsO7xFfQu9FJ8HYhpks+340MeU0b37I3m4j9QftoayHJI
	 LQfHS7n7HI8OrjJ3/i6OCsNsXblIH0mF3l+5W4TSjr5fi97q+l+6yjnOaCj4F6GQbzd2r
	 Cr5QK2iHySO/Y+EOfMdftiokZscFCcmZxZlNVKrZBe2/TSTA6yCkateBAt0QTWgYDGk2s
	 CyT4Z4xeUi6oO2JDfOU8EzIK5Gxe2m4iIONTZu5ZWfyhTIqseRfnV4gj3cj7tMHRWDc5l
	 OFVQ9L4lOV0r6kO3i0CXElLPfMmgtCPpxtAqsb9oSBOK1V22qirvwb5A6K9cIjDming==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YLsyUG+f4gmvrx5oWvyaia2gZhDMMZ4in9Y4Rt8BEb0=;
	b=Qc/L+AkufIxS6roUscaKjp+oARfxSsZ0IpGWFVQVQU2LYjgwPGpPy53kJO7UpeQesYBn
	 BVmIX3ZOZ3H41UWZVXcn50wW3k5Fz01uI6Zx5M6rVrBR77Kg9ibQTEbctRkTrnzqqz7aS
	 X2Yqxe4x1ERsnWxq5HOzuwh62I6NpmGbqRGK15X5gOI05Jdt+gWydrl0W3OvO0MkGKIvm
	 /48kNphAVrdX1WWq36X1Lszx8cIs2r0HX2TC0V6ceM+AdYtkIrk8MnUsg8l3tvXSAgYYN
	 N9aonaGWhI2EMcdPczrOH0WMQ9utYbT6X+Jr7/H8zcN+9QTHk4YzWfVBwvHFKit4bJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vq6RYup8;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8BC606A684
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB8BC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vq6RYup8
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so6677977eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797734201; x=1798339001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YLsyUG+f4gmvrx5oWvyaia2gZhDMMZ4in9Y4Rt8BEb0=;
        b=Vq6RYup8dt0izdQCkgANXLaYG3csBvYizELIp+qMMeVoBRzBZUmT7TvAjdisb3tmYe
         +SO0760Wr8HpvA7ryEllMSveR15L+ALyDC6yLhOMflpn8twNeEtTfJcoRIOlTx30hnIn
         JP+MXBBQpTgFs/QOQbHR1mR9Qvx/BBoUTCp+HhJ6lUhMp37Wnx1XByCw//Yx87hVplW2
         S8dGJCNskcO0OWwzI6U+VmtDG9QS81/zULWBqNiocSItOS8yDB0VcrubxMa5xDyaqO8Y
         kK1uiY5casMRPM4yiaJ6LoYa6X9t6ZVDxcwTCX57g+dsC84OVNzMRWwu+Ne5m0XNVAGl
         7O1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797734201; x=1798339001;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YLsyUG+f4gmvrx5oWvyaia2gZhDMMZ4in9Y4Rt8BEb0=;
        b=vO2snvudTdv92wRRZu7j0PRwuW5sOQPNWNRXEMb09DGvjXoGxdxPmm5XJJGn8BjghV
         yIKxCuUEl/0Vxd+KxqKcFMWrjAv+fiIG3OrJ1xsxooJKkJtNCk3oJ/Ob+5kfHQ9g6uy+
         OP/jcCIUOowO9lz5LztXcFDGxtOli7MTtjG6xRuOKIkwwuf9qpzWgh33dZLMwuOp1p9v
         i0+1TZDrrfotR+UdM97xuBTVIelv7R1W7DvDUekjGfP1bXxktmJPX6H8oNq/9g3/CWXD
         4WKKrSCJAHz7e3j3melKpv15wth6XOl0SRhEvJdw179eTkGUANsg5gzdVnZ9UoSDb/24
         Yn6w==
X-Forwarded-Encrypted: i=1; AL+hErFFQHx8h+0FzLCZ5JLXPx4gt9xXzjaYcOPokcpSGg7bUW6CVhVI3GTi3P8Y23Hna5MSOIX/YjUHy+u4wj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAINR1ylvPHqFEF43BXxPt8aniF8rXq09jdNH+QECWvbFFbG50
	c+iwgD4avg+JpwTL/wKWnRWeM8Eks5ZCH8DX0GeeU0vwpfyf1Txvj2G6
X-Gm-Gg: AZFdTZcAIejQeXjdWSpX5Bo1WAgDxvIvQwOPGQS/YwTGgOZVNEcfzhH6Mz86jBo5TAo
	Fj5M0UNmu1D7YYxRRnuYIKIgmrhKQSIm6a+q6KMR8l7O4JnCgdCP5MfWKIcvkY6UJBWux4X/bdl
	bHqE3ER2mBCJFZAb9R5xsifZIvizwNr/VV0S8M87yEpVAldHlQmoOP2QBh4DG/ibz9So368Znkr
	NhqgDdQWCIdU3hXKz6k4fy/xZyvYY/DiP11yYEhy4r4sfiSH+/IHrwH79W+3pEQBHq0KmcZ+CU8
	yOl1tl5uNf7IeyCqlZnchaLGh+fxGZu3e+T8XSRk7+DY3luOz+mJ56Iz4BG9+kZz6c8LA3tXBeK
	ZitUfzlaqMqP7wDvZp59j1t4LUez127dYud4BbBKICFefVMoJAKqs7Emjr1bmQOiVRc2CV06Z7l
	MakVxn/ogB9Uhc5nzumf1M9UdwrH0rAnUH8JiCpRNZ83gPFfgfDSri1tsoviuJKN6HEQK300CrK
	kDgEBe9yHwpPZnlHvQ2V7iAZkRKZcs5Cn4O5C3X/eGYodlCr5odM3ResG5FxVYyJVq6KjwFEtir
	zZYpWzXlkxohNAnqPN1zzwFMkaEhEA8ksSCl/2lZLTCfyfKDPsb8xer/J4q7/joh
X-Received: by 2002:a05:7300:8b15:b0:38a:91d3:194d with SMTP id 5a478bee46e88-38a9cf41fa7mr4429457eec.9.1797734200521;
        Sat, 19 Dec 2026 18:36:40 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm10927927eec.18.2026.12.19.18.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:36:40 -0800 (PST)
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
Subject: [PATCH v34 1/3] perf evsel: Handle a group leader without a descriptor
Date: Sun, 20 Dec 2026 11:36:31 +0900
Message-ID: <20261220023633.4103163-2-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220023633.4103163-1-takano32@gmail.com>
References: <20261219130337.3527051-1-takano32@gmail.com>
 <20261220023633.4103163-1-takano32@gmail.com>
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

Return -2 for a leader perf does not open, and for a leader whose
descriptor array is NULL, as the open loop expects.  Report EINVAL for
a leader that was supported and so has no group fd to give, and the
error the leader failed with otherwise.  To carry that error across
calls that clobber errno (evsel__open_strerror() reads sysfs, and a
-EINVAL from evsel__tool_pmu_open() does not set errno at all), record
it in evsel->open_err from the error evsel__open_cpu() returned and
hand it back on the -2 paths.  tpebs_send_record_cmd() now reports an
unexpected ack as -EIO instead of the strcmp() value, and the
retire-latency call site normalises the remaining non-errno returns of
evsel__tpebs_open() (the -1 of a failed pipe() or pthread_create(), and
-ERR_RUN_COMMAND_* from start_command()) to -EIO.  Return the same error
from the group_fd == -2 path of evsel__open_cpu() as -errno instead of a
hardcoded -EINVAL, and do not mark the thread as bad in out_close when the
failure is the group leader's, clearing threads->err_thread instead, as an
earlier event may have left it set: __run_perf_stat() would otherwise
remove a healthy thread for --per-thread and retry until no thread is
left.  Preserve errno across the debug message that reports -2, as
pr_debug() may clobber it.
Set errno to -err on the out path of evsel__open_cpu() too: callers such
as __run_perf_stat() and record__open() inspect errno for weak-group
splitting, evsel__fallback() and evsel__open_strerror(), and a negative
error returned from evsel__tool_pmu_open() or __evsel__prepare_open()
used to leave errno unset.  Have evsel__fallback() leave a group member
alone when its leader is not supported: the leader's error would otherwise
make a retry rewrite the member's name or PMU, and the retry fails at
get_group_fd() again.  Clear threads->err_thread on entry to
evsel__open_cpu() when threads is not NULL: an early goto out path, such
as a retire-latency open failure, would otherwise let stat_handle_error()
see a stale err_thread left by an EINVAL skip and remove a healthy thread.

evsel__enable*() and evsel__disable*() walk the members of a mixed PMU
group in userspace.  A member that was never opened, or whose open
failed and freed its descriptor array, has nothing to enable or disable.
Treat an event without a descriptor array as a successful no-op in
these four functions, checked before the tool PMU branch so a tool
event without a descriptor has nothing to enable either; the check
covers a leader and its members alike instead of repeating it in each
member loop.  For the
member walk to run at all when the leader has no descriptor, drop the
core.fd check from __evlist__enable() and __evlist__disable(): they
skipped such entries before calling evsel__enable_cpu() or
evsel__disable_cpu().

evlist__is_enabled() skipped every entry without a descriptor array too;
consider a supported evsel with a descriptor array, or a supported retire-
latency event, open there and a failed evsel closed, so disabling one
event through --control does not mark an evlist that still has an enabled
retire-latency event as disabled.  It also looks at the members of a
leader that failed to open: a retire-latency member does not go through
get_group_fd() and can be open and enabled under it.

Fixes: 0b18bced5444 ("perf tool_pmu: Make tool PMU events respect enable/disable")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v34: Address the Sashiko review of v33 and a four-way review of the first v34.

     Skip evsel__fallback() for a group member when its leader failed to open,
     so the propagated leader error does not rewrite the member's name or PMU.

 tools/perf/util/evlist.c      |  49 ++++++++++----
 tools/perf/util/evsel.c       | 119 ++++++++++++++++++++++++++++++----
 tools/perf/util/evsel.h       |   1 +
 tools/perf/util/intel-tpebs.c |  13 +++-
 4 files changed, 153 insertions(+), 29 deletions(-)

diff --git a/tools/perf/util/evlist.c b/tools/perf/util/evlist.c
index ac92b1ad77b6..5ee5bf2b351d 100644
--- a/tools/perf/util/evlist.c
+++ b/tools/perf/util/evlist.c
@@ -750,18 +750,39 @@ static int evsel__strcmp(struct evsel *pos, char *evsel_name)
 	return !evsel__name_is(pos, evsel_name);
 }
 
+/*
+ * An evsel is open when it is supported and has a descriptor array, or
+ * when it is a supported retire-latency event: perf reads that one itself
+ * and it has no descriptor array.
+ */
+static bool evsel__has_open_state(struct evsel *evsel)
+{
+	if (!evsel->supported)
+		return false;
+	if (evsel->core.fd)
+		return true;
+	return evsel__is_retire_lat(evsel);
+}
+
 static bool evlist__is_enabled(struct evlist *evlist)
 {
-	struct evsel *pos;
+	struct evsel *pos, *member;
 
 	evlist__for_each_entry(evlist, pos) {
-		if (!pos->core.fd)
-			continue;
 		if (!evsel__is_group_leader(pos) && !pos->merged_hybrid_group)
 			continue;
 		/* If at least one event is enabled, evlist is enabled. */
-		if (!pos->disabled)
+		if (evsel__has_open_state(pos) && !pos->disabled)
 			return true;
+		/*
+		 * A member can be open and enabled when its leader failed
+		 * to open, as a retire-latency event does not go through
+		 * get_group_fd().
+		 */
+		for_each_group_member(member, pos) {
+			if (evsel__has_open_state(member) && !member->disabled)
+				return true;
+		}
 	}
 	return false;
 }
@@ -783,7 +804,7 @@ static void __evlist__disable(struct evlist *evlist, char *evsel_name, bool excl
 			if (!match)
 				continue;
 			if (pos->disabled || (!evsel__is_group_leader(pos) &&
-					      !pos->merged_hybrid_group) || !pos->core.fd)
+					      !pos->merged_hybrid_group))
 				continue;
 			if (excl_dummy && evsel__is_dummy_event(pos))
 				continue;
@@ -803,14 +824,14 @@ static void __evlist__disable(struct evlist *evlist, char *evsel_name, bool excl
 			match = !evsel__strcmp(evsel__leader(pos), evsel_name);
 		if (!match)
 			continue;
-		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group) || !pos->core.fd)
-			continue;
-		if (excl_dummy && evsel__is_dummy_event(pos))
-			continue;
-		pos->disabled = true;
+		if (evsel__is_group_leader(pos) || pos->merged_hybrid_group) {
+			if (excl_dummy && evsel__is_dummy_event(pos))
+				continue;
+			pos->disabled = true;
 
-		for_each_group_member(member, pos)
-			member->disabled = true;
+			for_each_group_member(member, pos)
+				member->disabled = true;
+		}
 	}
 
 	/*
@@ -848,7 +869,7 @@ static void __evlist__enable(struct evlist *evlist, char *evsel_name, bool excl_
 			match = !evsel__strcmp(evsel__leader(pos), evsel_name);
 		if (!match)
 			continue;
-		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group) || !pos->core.fd)
+		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group))
 			continue;
 		if (excl_dummy && evsel__is_dummy_event(pos))
 			continue;
@@ -860,7 +881,7 @@ static void __evlist__enable(struct evlist *evlist, char *evsel_name, bool excl_
 			match = !evsel__strcmp(evsel__leader(pos), evsel_name);
 		if (!match)
 			continue;
-		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group) || !pos->core.fd)
+		if (!evsel__is_group_leader(pos) && !pos->merged_hybrid_group)
 			continue;
 		if (excl_dummy && evsel__is_dummy_event(pos))
 			continue;
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index fd03ef64a766..7abee18ddab4 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -1904,7 +1904,9 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_map_idx)
 {
 	int err;
 
-	if (evsel__is_tool(evsel))
+	if (!evsel->core.fd)
+		err = 0;
+	else if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_enable_cpu(evsel, cpu_map_idx);
 	else
 		err = perf_evsel__enable_cpu(&evsel->core, cpu_map_idx);
@@ -1936,7 +1938,9 @@ int evsel__enable(struct evsel *evsel)
 {
 	int err;
 
-	if (evsel__is_tool(evsel))
+	if (!evsel->core.fd)
+		err = 0;
+	else if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_enable(evsel);
 	else
 		err = perf_evsel__enable(&evsel->core);
@@ -1974,7 +1978,9 @@ int evsel__disable_cpu(struct evsel *evsel, int cpu_map_idx)
 {
 	int err;
 
-	if (evsel__is_tool(evsel))
+	if (!evsel->core.fd)
+		err = 0;
+	else if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_disable_cpu(evsel, cpu_map_idx);
 	else
 		err = perf_evsel__disable_cpu(&evsel->core, cpu_map_idx);
@@ -2005,7 +2011,9 @@ int evsel__disable(struct evsel *evsel)
 {
 	int err;
 
-	if (evsel__is_tool(evsel))
+	if (!evsel->core.fd)
+		err = 0;
+	else if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_disable(evsel);
 	else
 		err = perf_evsel__disable(&evsel->core);
@@ -2371,16 +2379,47 @@ static int evsel__hybrid_group_cpu_map_idx(struct evsel *evsel, int cpu_map_idx)
 static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
 {
 	struct evsel *leader = evsel__leader(evsel);
+	int leader_err = leader->open_err ? leader->open_err : EINVAL;
 	int fd;
 
 	if (!evsel->supported || evsel__is_group_leader(evsel))
 		return -1;
 
 	/*
-	 * Leader must be already processed/open,
-	 * if not it's a bug.
+	 * Leader must already be processed/open, unless it is one of the
+	 * events perf reads itself: a tool event keeps a procfs descriptor
+	 * or none, and a retire-latency event keeps none.  Both are refused
+	 * below rather than treated as a bug.
+	 *
+	 * errno is not a reliable carrier here: evsel__open_strerror() can
+	 * read sysfs files before a member is opened, and a failure like
+	 * evsel__tool_pmu_open() returning -EINVAL does not set it.  Use
+	 * the error the leader's open recorded instead, and EINVAL for a
+	 * leader that was supported and so has no group fd to give.
 	 */
-	BUG_ON(!leader->core.fd);
+	if (evsel__is_non_perf_event_open_pmu(leader)) {
+		/*
+		 * A tool event has no perf_event_open() descriptor, or has
+		 * only a procfs one (user_time, system_time); hwmon keeps a
+		 * sysfs one and drm keeps none.  None of them can be a group
+		 * fd for the members.  builtin-stat.c decides on the weak
+		 * group split from errno.
+		 */
+		errno = leader->supported ? EINVAL : leader_err;
+		return -2;
+	}
+	/*
+	 * A leader that was never opened, or whose open freed its
+	 * descriptor, has no group fd to hand out.  A retire-latency
+	 * leader is read by the TPEBS reader rather than opened, and a
+	 * weak group keeps it, so report it the way the open loop
+	 * expects instead of reading the NULL array.  A leader that
+	 * failed to open reports the error it failed with.
+	 */
+	if (!leader->core.fd) {
+		errno = leader->supported ? EINVAL : leader_err;
+		return -2;
+	}
 
 	cpu_map_idx = evsel__hybrid_group_cpu_map_idx(evsel, cpu_map_idx);
 	if (cpu_map_idx == -1)
@@ -2391,9 +2430,17 @@ static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
 
 	/*
 	 * When the leader has been skipped, return -2 to distinguish from no
-	 * group leader case.
+	 * group leader case.  Report the error the leader failed with: a
+	 * strong group that failed with EACCES has to keep reporting the
+	 * perf_event_paranoid diagnostic, and a weak group whose leader was
+	 * skipped is not split by an open that never ran.
 	 */
-	return fd == -1 ? -2 : fd;
+	if (fd == -1) {
+		errno = leader->supported ? EINVAL : leader_err;
+		return -2;
+	}
+
+	return fd;
 }
 
 static void evsel__remove_fd(struct evsel *pos, int nr_cpus, int nr_threads, int thread_idx)
@@ -3031,6 +3078,7 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 {
 	int idx, thread, nthreads;
 	int pid = -1, err, old_errno;
+	bool group_err = false;
 	enum rlimit_action set_rlimit = NO_CHANGE;
 	struct perf_cpu cpu;
 
@@ -3045,8 +3093,24 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 	 */
 	evsel->supported = true;
 
+	/*
+	 * An earlier event that skipped with EINVAL can leave err_thread
+	 * set through an early goto out; do not let a failure here make
+	 * stat_handle_error() drop a healthy thread.
+	 */
+	if (threads)
+		threads->err_thread = -1;
+
 	if (evsel__is_retire_lat(evsel)) {
 		err = evsel__tpebs_open(evsel);
+		/*
+		 * evsel__tpebs_open() returns -1 on a failed pipe() or
+		 * pthread_create(), and -ERR_RUN_COMMAND_* from
+		 * start_command(); neither is an errno.  Report such a
+		 * failure as -EIO.
+		 */
+		if (err == -1 || err < -4095)
+			err = -EIO;
 		goto out;
 	}
 
@@ -3105,8 +3169,17 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 			group_fd = get_group_fd(evsel, idx, thread);
 
 			if (group_fd == -2) {
+				int saved_errno = errno;
+
 				pr_debug("broken group leader for %s\n", evsel->name);
-				err = -EINVAL;
+				/* pr_debug() may clobber errno the caller needs */
+				errno = saved_errno;
+				err = -errno;
+				/*
+				 * The leader failed, not this thread, so do
+				 * not let out_close mark the thread as bad.
+				 */
+				group_err = true;
 				goto out_close;
 			}
 
@@ -3188,15 +3261,28 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 		goto retry_open;
 
 out_close:
-	if (err)
+	/*
+	 * A failed group leader is not this thread's fault, so do not
+	 * mark it bad; also clear a stale err_thread left by an earlier
+	 * event, or stat_handle_error() would drop a healthy thread.
+	 */
+	if (group_err)
+		threads->err_thread = -1;
+	else if (err)
 		threads->err_thread = thread;
 
 	old_errno = errno;
 	evsel__close_fds(evsel, start_cpu_map_idx, idx, thread, nthreads);
 	errno = old_errno;
 out:
-	if (err)
+	if (err) {
 		evsel->supported = false;
+		evsel->open_err = -err;
+		if (err < 0)
+			errno = -err;
+	} else {
+		evsel->open_err = 0;
+	}
 	return err;
 }
 
@@ -4325,6 +4411,15 @@ bool evsel__fallback(struct evsel *evsel, struct target *target, int err,
 {
 	int paranoid;
 
+	/*
+	 * Do not rewrite a member whose leader failed to open: the member
+	 * will fail again at get_group_fd() with the leader's error, and a
+	 * rewritten name or PMU would stay in the output.
+	 */
+	if (!evsel__is_group_leader(evsel) &&
+	    !evsel__leader(evsel)->supported)
+		return false;
+
 	if ((err == ENODEV || err == ENOENT || err == ENXIO) &&
 	    evsel__match(evsel, HARDWARE, HW_CPU_CYCLES)) {
 		/*
diff --git a/tools/perf/util/evsel.h b/tools/perf/util/evsel.h
index 53f3641b66e1..92ef674d861f 100644
--- a/tools/perf/util/evsel.h
+++ b/tools/perf/util/evsel.h
@@ -137,6 +137,7 @@ struct evsel {
 	u8			probe_type:3;
 	struct hashmap		*per_pkg_mask;
 	int			err;
+	int			open_err;
 	int			script_output_type;
 	struct {
 		evsel__sb_cb_t	*cb;
diff --git a/tools/perf/util/intel-tpebs.c b/tools/perf/util/intel-tpebs.c
index 2f3231bab61c..dbc8c397fb31 100644
--- a/tools/perf/util/intel-tpebs.c
+++ b/tools/perf/util/intel-tpebs.c
@@ -349,10 +349,17 @@ static int tpebs_send_record_cmd(const char *msg) __must_hold(&tpebs_mtx)
 	}
 
 	ret = read(resp_fd, ack_buf, sizeof(ack_buf));
-	if (ret > 0)
-		ret = strcmp(ack_buf, EVLIST_CTL_CMD_ACK_TAG);
-	else
+	if (ret > 0) {
+		if (strcmp(ack_buf, EVLIST_CTL_CMD_ACK_TAG)) {
+			pr_err("tpebs: unexpected perf record control ack\n");
+			ret = -EIO;
+		} else {
+			ret = 0;
+		}
+	} else {
 		pr_err("tpebs: perf record control ack failed\n");
+		ret = -EIO;
+	}
 out:
 	/* Re-take lock as expected by caller. */
 	mutex_lock(&tpebs_mtx);
-- 
2.53.0

