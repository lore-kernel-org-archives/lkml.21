Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617840;
	b=3TxNaZjY8RP9bSJAOoLLvr81Ul40B/utcBpmN1NVZZs0RkkCZLWweSjHWfEoeBKc91Ii
	 /PtP5WC+txgi6HQ+0FZgO4N5DzHVNxWTeFQZiJlyqKGE125YyizAHC/IWF3lYtAmZP4rJ
	 5sa7AyrSyUiUx9fWHGWeFretd+33Cg+y0+8mfYRqNd6BPMcBWCIdUMBf1yGG+tdwJYmWb
	 5x2dIdtZy3LYa8uBZSThVC6gZ2xzkm6w5DWfYFYic64FxEzlEFMZroSMCAdBUFsqbMZWd
	 7S7WBbtf9Ow4B6I6RUSK9zPYvXrO5G4HVX1RM/CrSc+ZFAH2PB6Novm/Q8JQpZzqMJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqotNXluIBMFNxaeyddoW5cN7UgjpguGo5yyPisNAAw=;
	b=d0cz8BrXIqPNZXpZVP+HLYM1TEXMToxKyb4NylM44uWgW+uXrW6aCUoCN3NHFFLnj5RQ
	 H6UeGhHAYlhx7Zz2op+I/i2mhbqNEqSeEE/imBv8ccJ6wbCiL4qD6R6qfR/Su+D4TBCHY
	 KZQJzTeiUhQCceU66dR92AKV2KfR6gudPoxYOEaJfCBksiojatYbngjf8vNCv5RTt/Eub
	 fRuYIGqecGCcEowUubaqLedOe+cApA+N+x7So7bnMGIFNOeDcQtKEN90A9p6Gko/5k/7h
	 5u2uEVgBbdD7NyAignf0gCcH+fUrt78fYfCBQeCTUdCUuHd3LndUOVVSk6ewap+hqxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7AihEU+;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DD1606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54DD1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7AihEU+
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1530743a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617840; x=1798222640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqotNXluIBMFNxaeyddoW5cN7UgjpguGo5yyPisNAAw=;
        b=H7AihEU+gUTcuE2VCjHaAMLWJZSjCgsCo/1JK/0jZhqupkjR1eElnAwlQsx1tg14vs
         jcuQpaAbb9cXLSnbXHF2rC5gu8p5wykLtFyn6QVRvMcP+J6QJ5pN58nX01omnUF/7Xx5
         /BcCnk5BDhn4v49SmsAnZo4YCVufjWaFSnlrOVWrnEqyBDK4TjWGKC0Z1LRk2niQcOWo
         u4fzel+lLmQAb/0/jtNsoYnLWzG6+NKy7pE2FdtlFVmsTOxBsaFacbJxmN0SgFbe2fMx
         UndMdVBGcIhbyYZbgwyYn1mFm0gS0uWSGz3rO3GGyE5HWY1kX7BVDmxb/ADy3BMXAWoj
         Ubzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617840; x=1798222640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqotNXluIBMFNxaeyddoW5cN7UgjpguGo5yyPisNAAw=;
        b=uiC5oZeJnauxRZzUNB7N2lZsOZLEJPPHGtP2y3uw6spiRkiIQsSHFUGYZ4HPQu9rLV
         EbxYPTckmlKwbN9BT9RY597tEjp4nfhC/YwrGe0E5gxL1bw22eHcRknj6H3kmYdT9Nvj
         pxI7FMvu0NernMZbGXd25E6LEMmoK4JJGYztoop0tOP6gfeOYuvHSGNmIMo3rMa/TgTa
         4u4R3A1OEwsbg87pDW4UNtWmx1jVzquj43sT9XNrdU8gm+a/T7WPkHiCCqZQgG3V5f9S
         ga7fMRAHjLuoTtPivRbF5rqMnOuTPcmshAHqpEUc8S7SlXqZTsH8zNVr710XgSbqeoAt
         getQ==
X-Forwarded-Encrypted: i=1; AL+hErEmoVmU00apU5KbKhyKrVuQkjibsEatUEW5q9hiDC1i6AN/Hxsbumhs8rEZukt2gzcZOPjjFjt4Avp8arE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCcfGAzsH9CGlRWLo6C9znfQ+96LamdqZ7fi9+S0QPMHBW/9Nv
	DTKuELV87zu/dzBp+3e49H/8UDvg21aiIC3LuJz03UNt6VtWrlQl5XiC
X-Gm-Gg: AZFdTZcsFM80R1hehaRBVgLIcimWWlCu8DZULwIRbFQsur6V5ZH08n0FjpZKBatYKeo
	VX8wTcIWBk0uwdsXhfWwvyQRdaSnWJu1VT2z4MSu/IcTNfPRwRq3lePVkuDZ6F/XMgFvXXZ3kzp
	R9nfL6mNiVSFL4nCDYaj9LAjE7fB73J1Y62i2cs1XS/GNK2To3AsGtOpMeDo+1vODr2WXly8KzL
	GA+sST8TsCgElWyp/EpgUOneX9Mle72uiZmxR8y/1DPTnHFZF8rvWiSCA66vDuG2HBU52+QO39+
	ttWz+6TX81oz8SquMESnJOZTege2bOkOyi5F/T15bkJrryNPlKPVrY72eJWtFGJL3G/DLfeZ9mp
	znR7e90qgTRj1gsCZUAIJbzu4Ry77gPHpy+sxiyTGfvTFS1nJAe3/3L1SnrbDDNWmyIXq6To4zS
	uqXCg3tsVZgolRziao423/nQGby5YA2MnUwwkFwphihJOS3e2dOqHqlA4sBMxgf1U+kyk2PWxtM
	m9ie1YQB+G14H6TD85+EEvYHFtUfPP0fAUAwkEVx9Uls6NQmxA/kQjD2eSLSSI3sMH/nMI8KuDC
	aqNQgU7vVVypBQrM3tHAynX/0PQWPOODJglpwwTdxzdAZZvmvksXEAQL2hwlu80=
X-Received: by 2002:a17:90b:48ca:b0:3b4:1714:5bfc with SMTP id 98e67ed59e1d1-3b9702e0770mr4777973a91.61.1797617839431;
        Fri, 18 Dec 2026 10:17:19 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm2863714a91.0.2026.12.18.10.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:17:19 -0800 (PST)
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
Subject: [PATCH v31 1/3] perf evsel: Handle a group leader without a descriptor
Date: Sat, 19 Dec 2026 03:17:10 +0900
Message-ID: <20261218181712.1685747-2-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218181712.1685747-1-takano32@gmail.com>
References: <20261217150919.51959-1-takano32@gmail.com>
 <20261218181712.1685747-1-takano32@gmail.com>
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
used to leave errno unset.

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
retire-latency event as disabled.

Fixes: 0b18bced5444 ("perf tool_pmu: Make tool PMU events respect enable/disable")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v31: Address the Sashiko review of v30 and a four-way review of the first v31.

     Set errno = -err on the evsel__open_cpu() error return, treat a supported
     retire-latency event as open in evlist__is_enabled(), and note the parser
     cross-PMU split exception in perf-stat.txt.

 tools/perf/util/evlist.c      |  38 +++++++++----
 tools/perf/util/evsel.c       | 102 ++++++++++++++++++++++++++++++----
 tools/perf/util/evsel.h       |   1 +
 tools/perf/util/intel-tpebs.c |  13 ++++-
 4 files changed, 127 insertions(+), 27 deletions(-)

diff --git a/tools/perf/util/evlist.c b/tools/perf/util/evlist.c
index c2402e4791b6..89fe15b9ef7b 100644
--- a/tools/perf/util/evlist.c
+++ b/tools/perf/util/evlist.c
@@ -748,15 +748,29 @@ static int evsel__strcmp(struct evsel *pos, char *evsel_name)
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
 	struct evsel *pos;
 
 	evlist__for_each_entry(evlist, pos) {
-		if (!pos->core.fd)
-			continue;
 		if (!evsel__is_group_leader(pos) && !pos->merged_hybrid_group)
 			continue;
+		if (!evsel__has_open_state(pos))
+			continue;
 		/* If at least one event is enabled, evlist is enabled. */
 		if (!pos->disabled)
 			return true;
@@ -781,7 +795,7 @@ static void __evlist__disable(struct evlist *evlist, char *evsel_name, bool excl
 			if (!match)
 				continue;
 			if (pos->disabled || (!evsel__is_group_leader(pos) &&
-					      !pos->merged_hybrid_group) || !pos->core.fd)
+					      !pos->merged_hybrid_group))
 				continue;
 			if (excl_dummy && evsel__is_dummy_event(pos))
 				continue;
@@ -801,14 +815,14 @@ static void __evlist__disable(struct evlist *evlist, char *evsel_name, bool excl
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
@@ -846,7 +860,7 @@ static void __evlist__enable(struct evlist *evlist, char *evsel_name, bool excl_
 			match = !evsel__strcmp(evsel__leader(pos), evsel_name);
 		if (!match)
 			continue;
-		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group) || !pos->core.fd)
+		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group))
 			continue;
 		if (excl_dummy && evsel__is_dummy_event(pos))
 			continue;
@@ -858,7 +872,7 @@ static void __evlist__enable(struct evlist *evlist, char *evsel_name, bool excl_
 			match = !evsel__strcmp(evsel__leader(pos), evsel_name);
 		if (!match)
 			continue;
-		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group) || !pos->core.fd)
+		if (!evsel__is_group_leader(pos) && !pos->merged_hybrid_group)
 			continue;
 		if (excl_dummy && evsel__is_dummy_event(pos))
 			continue;
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index d060fca8090f..828a3bd80907 100644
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
@@ -2365,16 +2373,47 @@ static int evsel__hybrid_group_cpu_map_idx(struct evsel *evsel, int cpu_map_idx)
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
@@ -2385,9 +2424,17 @@ static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
 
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
@@ -3024,6 +3071,7 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 {
 	int idx, thread, nthreads;
 	int pid = -1, err, old_errno;
+	bool group_err = false;
 	enum rlimit_action set_rlimit = NO_CHANGE;
 	struct perf_cpu cpu;
 
@@ -3035,6 +3083,14 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 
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
 
@@ -3093,8 +3149,17 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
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
 
@@ -3176,15 +3241,28 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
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
index b41171b5df77..12ffd060af76 100644
--- a/tools/perf/util/intel-tpebs.c
+++ b/tools/perf/util/intel-tpebs.c
@@ -308,10 +308,17 @@ static int tpebs_send_record_cmd(const char *msg) EXCLUSIVE_LOCKS_REQUIRED(tpebs
 	}
 
 	ret = read(ack_fd[0], ack_buf, sizeof(ack_buf));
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
 	mutex_lock(tpebs_mtx_get());
-- 
2.53.0

