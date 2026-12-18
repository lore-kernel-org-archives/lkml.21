Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617846;
	b=2BegcjexQM12g0p1zSQzUJq1U/E+OuUoQ96KFR31T8kEMpS/iTZUg8fP9IaqPKkSCsY+
	 rTHnzkdAZuS2iXv+40eRKiPIDpQ+scYApmCrtXYZc90w7sSyl48tpoEpF5gtRpPW5uHL4
	 s1Ye1fTu5P5+Q30wgGxBUkidYcBWhpmzYt4vFEaTlJ8XUhPcQvZ8PohUjylSbAcWuAbr0
	 Mf4R9+SSTfyNOhMsMPS0hEd52HbaNH/FXe1X0OwLWY5t8YrfpmlT8BbkMaJby4o9EujZx
	 xyZDvP51rbX479S9zplD4erjlNwoC0Hlm7VJlwN7XSz2Rv2M54+5Mnl3IYspxOWty/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CEUz9GODGbrclCxi8Rq/wJ/ViWhKeNoiMI8eHieiXdQ=;
	b=PaLwPAZBQhKRGcppE31WxZrKwEt65IIJcO2ovtbbvYzYQMt6LkSuUw01X0HC2OLU+E4o
	 ce+d3hatob7anq/+o3oC33OMTtct5wYB+syskuq01Q/52L40PBtPOfMpJ1KxCYVdu28L0
	 N9pDiGsujSTyHGu/CZUZmfx9hB2vhUGA6I8KaRkWV7DRndGxgtNOzAB+RergqHthht5ed
	 FjT+SYCs/o+9m9y68RNgg9BJUANamWhsMnElfNkmR8IuHs2JaRuob2gguxNPNnN8Lr9EZ
	 Urd51upDsxwROBH3qcVzs7VQBERXZVrHj4biMiOknxbsgcFC1ohuwq7Kcz8ihxp5Qyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qTinJu+T;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E18606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E18606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qTinJu+T
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8d1aec63541so934520b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617845; x=1798222645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEUz9GODGbrclCxi8Rq/wJ/ViWhKeNoiMI8eHieiXdQ=;
        b=qTinJu+Tpyfdw7u1k0zm7izV+wiGsdSTWR+O/AVFYbRBCM9vHR71EZtQ/0jGUdV7so
         EI+9+HhCsH2vQKs0Ex6UD2XCzaBKNDhmsz92pHaZPCOHYKz9moOn5dgeW7ZuY/F4m0NN
         30TGDu1fSIrvGS5lRCQ7mapLTh9vG2LDaKtzal2x2HLdzrbEjWRYHKB8rcFRQgRQC4K1
         iBMLcoGfh2BptGLB3LvJBR2TaA2DEUoB1fs2zxlcGVED2BvFwiJadz3JT7J4fm/bJF8W
         LuBbd5Uglq7NjRH4ampu8rpyvvRlJrQiteKQKQKoscvyv8hjIj0paUw+J5IiZhtfCS75
         C4Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617845; x=1798222645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CEUz9GODGbrclCxi8Rq/wJ/ViWhKeNoiMI8eHieiXdQ=;
        b=tZbykE7+B38sP/QYVV1fo9w5giMor9imn6858G0gHXPXdrf9H+0xFkXXEe3MCSiSjX
         qXcLlBC1UXjwBfX8iBdUivCiwEwKfbMM3IRBcymWKpm8tWeFrYevyRzSV548EI3IK5UD
         BdiHG939kx+LBHBFsa+rtQ8qMEYQ/UR45Sk6Q/syHklGkuEy+KlD1JgeeNLhNR3YJcTZ
         lzQVX2d37iPpPmXhOc2H5FwQaLlLBtKEeJoVdZkYNvtKI2sszVZbVN/9SSovc387bpLC
         SRnKW8hH3ttPD1PdxV0R7c/uFzBOR6xVS9fKtOy9/z2aWOcFzLpilPDPyAStFvMRU3oO
         IiYA==
X-Forwarded-Encrypted: i=1; AL+hErHhIPxBpfzjUqDwWT3TLP9fsMLQy4LHZzBOC04b/K8pCThPBMAjLYNFLVfSreHd9CT+yjiYQvEnSnAzut8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFfcE5SWshsv/PabPPkvudOfXxrLGZzKGJbNV929d9ZjzeHvI5
	1eLZl90MNK2mDOM6FRErzhSRWUNPT69PUAMXuvvCl8FglJGkK/KEzLOi
X-Gm-Gg: AZFdTZdW+N9AiHebX1OFHYdFcaLG9O6MTw8H4HyjF9Ldd9KAdZkjZrR4yjzQ+0S+1jG
	xcfVC6f/9iN8MFCM09B9LMgDD+CvRNO3B6tRFEO4QpuPc0Hj4SexnmW6pzAjBSepp4joVzNlXGI
	OB1+WJc6AVKVC58inYav/AtQojKsQND7lDhjduaW38mm6tBio4mbDX2EqAYPeYtOddiqi2o1e+u
	uXUuzIiFHFJ2qc8o7rIjLrO+pXWSV8Kna6VCesj8giuNjYLVR8Qa0gXpC8RW06rYsNINPiArRJY
	95uazelP4Vq62B4nGG1+W1KIJYmSAd15+ux8tDJFhosi5mCOrnKFqU/9z3kK8Q7SATb8QaOeSL0
	pdhoORcy6Ail6ucW2+FG9zpnHCc4ZIb5hS/cNatR5i6lM4QqANGOHMo0YGM37B1I6dyRPmckmgv
	DvQqhwuKWCvjZpvUcyPXsb7dTsCEa78U798gKWdaZuHE/NI+BjZwGz9SIvHmYfQUbvCzOBBsEl0
	LpNIbbnjiamYdo3eIIZ87PoWeV8+SJd0NJWwl16+Cvwx6pwC1DSjgkKGN4UrhAguhW/dEKicp53
	GzFJTZzSXj0pmYBUCiXYKjOdWV/wE+QP3r9uDWl0tw==
X-Received: by 2002:a17:90b:1c85:b0:3b8:adae:e1d0 with SMTP id 98e67ed59e1d1-3b970176af3mr5399131a91.24.1797617844747;
        Fri, 18 Dec 2026 10:17:24 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm2863714a91.0.2026.12.18.10.17.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:17:24 -0800 (PST)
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
Subject: [PATCH v31 3/3] perf stat: Refuse a group mixing tool and kernel events
Date: Sat, 19 Dec 2026 03:17:12 +0900
Message-ID: <20261218181712.1685747-4-takano32@gmail.com>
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

A tool event has no event in the kernel: user_time and system_time read
/proc/stat, or /proc/<pid>/stat for a workload, and duration_time keeps
its value in perf itself.  perf-list(1) says events from different PMUs
cannot be grouped except for some software events, and the tool PMU
counts as software, so a tool event stays in the group the user wrote.
hwmon and drm events are from PMUs perf does not open with
perf_event_open() either.  A strong group that mixes one of them with an
event perf opens cannot be counted: perf stat used to print the events,
and leave part of the group uncounted, and exit 0.  It now
refuses the group before the workload starts:

  $ perf stat -e '{user_time,cycles}' -- sleep 0.05
  A tool event cannot be grouped with kernel events: user_time
  Put it outside the braces, as in
  -e '{cycles,instructions},duration_time'.

A weak group (:W) that mixes them is split instead, whatever the order:
the whole group is detached before the open loop sees it, so the events
are opened separately.  A weak group holding a member that cannot be
taken out of it, such as an Intel topdown counter, is refused like a
strong one.  A group that holds no event perf opens is accepted, and a
group the parser already splits because its members resolve to
different PMUs never reaches the check as a mixed group.

The check runs before the workload is started and before
evlist__create_maps(), which removes an event whose PMU CPUs do not
intersect -C, and before evlist__check_cpu_maps(), so -p, -C and -a take
the same decision and neither map pass takes an event out before the
check sees it.
It classifies the members of every group whose leader is still in the
evlist in a linear pass, checks the leaders in a second pass, and
detaches the weak groups marked there in a third, so --for-each-cgroup
clones do not cost O(N^2) with a stale nr_members.

Guard the awk command that reads the online CPUs with || true, so a
missing file takes the Skip branch under set -e instead of failing the
test.

perf-stat.txt also notes that the event parser already splits a group
whose members resolve to different PMUs, as a hwmon or drm event with
cycles, before the check runs.

Fixes: 6828d6929b76 ("perf evsel: Refactor tool events")
Suggested-by: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v31: Address the Sashiko review of v30 and a four-way review of the first v31.

     Set errno = -err on the evsel__open_cpu() error return, treat a supported
     retire-latency event as open in evlist__is_enabled(), and note the parser
     cross-PMU split exception in perf-stat.txt.

 tools/perf/Documentation/perf-stat.txt    |  12 ++
 tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 3 files changed, 369 insertions(+)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh

diff --git a/tools/perf/Documentation/perf-stat.txt b/tools/perf/Documentation/perf-stat.txt
index 8ea17da89976..8b4668709357 100644
--- a/tools/perf/Documentation/perf-stat.txt
+++ b/tools/perf/Documentation/perf-stat.txt
@@ -65,6 +65,18 @@ report::
 	Multiple PMU instances are typical for uncore PMUs, so the prefix
 	'uncore_' is also ignored when performing this match.
 
+	Tool events such as duration_time and user_time are read by perf
+	stat itself and have no event in the kernel; a hwmon event reads a
+	sysfs file and a drm event reads /proc/<pid>/fdinfo.  None of them
+	is opened with perf_event_open().  A strong group that mixes one
+	of them with an event perf opens with perf_event_open() is
+	refused, whatever the order, as in -e '{user_time,cycles}' and
+	-e '{cycles,duration_time}'; a weak group (:W) that mixes them is
+	split, so the events are counted separately.  A group whose
+	members resolve to different PMUs, as a hwmon or drm event with
+	cycles, is already split by the event parser, so the events are
+	counted separately.  Put the event outside the braces instead, as
+	in -e '{cycles,instructions},duration_time'.
 
 -i::
 --no-inherit::
diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index 37752d6bfef4..c2edb1ad9ade 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -2469,6 +2469,195 @@ static int parse_tpebs_mode(const struct option *opt, const char *str,
 }
 #endif // HAVE_ARCH_X86_64_SUPPORT
 
+/*
+ * An event perf does not open with perf_event_open has no event in the
+ * kernel: a tool event like user_time is read from a file such as
+ * /proc/stat or computed in perf itself, hwmon reads a sysfs file, and
+ * drm reads /proc/<pid>/fdinfo.  A group that mixes one with an event
+ * the kernel opens cannot be counted: get_group_fd() has no group fd to
+ * hand to the members when the leader is such an event, and with a
+ * kernel event as the leader the members do open but the group read is
+ * rejected as the kernel knows only the members it opened.  perf stat
+ * used to leave the rest of the group uncounted in both cases, when the
+ * CPU maps had not split the group first; refuse the group instead.  A
+ * group with no event the kernel opens is left alone, as perf reads
+ * each event in it.  A weak group (:W) says to fall back to opening the
+ * events separately, so a mixed weak group is split here before the
+ * open loop sees it.
+ */
+struct group_check {
+	struct evsel *unopened;
+	struct evsel *leader;
+	bool has_kernel;
+	bool weak;
+	bool must_stay;
+	bool split;
+};
+
+static int check_unopened_in_group(struct evlist *evlist)
+{
+	struct evsel *evsel;
+	struct group_check *groups;
+	int nr_entries = evlist__nr_entries(evlist);
+	int i;
+
+	/*
+	 * Classify the members of every group whose leader is still in the
+	 * evlist in a single pass, then check the leaders in a second pass.
+	 * evlist__expand_cgroup() clones every group once per cgroup, and
+	 * perf_evlist__remove() can unlink a member without decrementing
+	 * leader->core.nr_members, so walking from each leader until
+	 * nr_members are seen would degrade to O(N^2) when a cloned group
+	 * has a stale count; the passes over the evlist below are linear
+	 * and do not use nr_members as a bound or rely on adjacency.
+	 *
+	 * The set of events perf does not open is the members from a PMU
+	 * that is not opened with perf_event_open(), plus a retire-latency
+	 * event when it is the leader: the TPEBS reader takes it out of
+	 * the group read and it takes no group fd, so as a member it sits
+	 * in the group while as a leader it leaves the members without a
+	 * descriptor to open with.  The check has to look at every group:
+	 * the parser keeps a tool event in a group led by an event from a
+	 * PMU that is not a software PMU, as the member then takes the PMU
+	 * name of the leader, so a group led by an event perf opens can
+	 * mix them too.  A strong group is refused as a whole with the
+	 * name of the first member at fault in evlist order; a weak group
+	 * (:W) is split instead.
+	 */
+	if (nr_entries < 2)
+		return 0;
+
+	groups = calloc(nr_entries, sizeof(*groups));
+	if (!groups) {
+		pr_err("Failed to allocate memory for the group check\n");
+		return -ENOMEM;
+	}
+
+	evlist__for_each_entry(evlist, evsel) {
+		struct evsel *leader = evsel__leader(evsel);
+		struct group_check *g;
+
+		/*
+		 * __perf_evlist__propagate_maps() keeps core.idx contiguous
+		 * when it removes an evsel, so a leader still in the evlist
+		 * has 0 <= core.idx < nr_entries.  A member whose leader was
+		 * unlinked from the evlist is skipped here; the check only
+		 * applies to groups whose leader is in the evlist.
+		 */
+		if (!leader || leader->core.nr_members < 2)
+			continue;
+		if (list_empty(&leader->core.node) ||
+		    leader->core.idx < 0 || leader->core.idx >= nr_entries)
+			continue;
+		g = &groups[leader->core.idx];
+
+		/*
+		 * A retire-latency event is read by the TPEBS reader and
+		 * takes no group fd, so as a member it sits in the group
+		 * like any other; as a leader it leaves its members
+		 * without a descriptor to open with, which is the case to
+		 * refuse.
+		 */
+		if (evsel__is_non_perf_event_open_pmu(evsel) ||
+		    (evsel == leader && evsel__is_retire_lat(evsel))) {
+			if (!g->unopened)
+				g->unopened = evsel;
+		} else if (!evsel__is_retire_lat(evsel)) {
+			g->has_kernel = true;
+			/*
+			 * Take the weak flag from the kernel members: the
+			 * x86 sort keeps a group merged under a metric
+			 * leader from passing weak_group down to them.
+			 */
+			g->weak |= evsel->weak_group;
+		}
+
+		/*
+		 * evsel__remove_from_group() leaves such a member in the
+		 * group, so a weak group holding one cannot be split.
+		 */
+		if (evsel != leader && arch_evsel__must_be_in_group(evsel))
+			g->must_stay = true;
+	}
+
+	evlist__for_each_entry(evlist, evsel) {
+		struct group_check *g;
+
+		if (!evsel__is_group_leader(evsel) || evsel->core.nr_members < 2)
+			continue;
+		if (evsel->core.idx < 0 || evsel->core.idx >= nr_entries)
+			continue;
+		g = &groups[evsel->core.idx];
+		if (!g->has_kernel || !g->unopened)
+			continue;
+
+		/*
+		 * A weak group (:W) says to fall back to opening the
+		 * events separately when they cannot be grouped.  Split
+		 * the whole group here, before the open loop sees it, so
+		 * the first open pass opens every event on its own and no
+		 * member is left in the middle of the group's span.
+		 * reset_group is not set, as the group is not being
+		 * retried.  A member that must stay in the group, such as
+		 * an Intel topdown counter, cannot be detached, so such
+		 * a group is refused like a strong one.
+		 */
+		if (g->weak && !g->must_stay) {
+			g->split = true;
+			g->leader = evsel;
+			continue;
+		}
+
+		if (g->weak) {
+			pr_err("A weak group with an event that must stay in it cannot be split: %s\n",
+			       evsel__name(g->unopened));
+			pr_err("Put it outside the braces, as in -e '{cycles,instructions},duration_time'.\n");
+			free(groups);
+			return -EINVAL;
+		}
+
+		if (evsel__is_tool(g->unopened)) {
+			pr_err("A tool event cannot be grouped with kernel events: %s\n",
+			       evsel__name(g->unopened));
+		} else {
+			pr_err("An event perf does not open cannot be grouped with kernel events: %s\n",
+			       evsel__name(g->unopened));
+		}
+		pr_err("Put it outside the braces, as in -e '{cycles,instructions},duration_time'.\n");
+		free(groups);
+		return -EINVAL;
+	}
+
+	/*
+	 * Detach every member of the groups marked for splitting in one
+	 * linear pass over the evlist: the array is indexed by the leader
+	 * idx, so --for-each-cgroup clones do not turn this into a
+	 * nested scan.
+	 */
+	evlist__for_each_entry(evlist, evsel) {
+		struct evsel *leader = evsel__leader(evsel);
+		struct group_check *g;
+
+		if (!leader || evsel == leader)
+			continue;
+		if (list_empty(&leader->core.node) ||
+		    leader->core.idx < 0 || leader->core.idx >= nr_entries)
+			continue;
+		g = &groups[leader->core.idx];
+		if (!g->split)
+			continue;
+		evsel__remove_from_group(evsel, leader);
+	}
+
+	for (i = 0; i < nr_entries; i++) {
+		if (groups[i].split)
+			groups[i].leader->core.nr_members = 0;
+	}
+
+	free(groups);
+	return 0;
+}
+
 int cmd_stat(int argc, const char **argv)
 {
 	struct opt_aggr_mode opt_mode = {};
@@ -2932,6 +3121,12 @@ int cmd_stat(int argc, const char **argv)
 			counter->core.requires_cpu = true;
 	}
 
+	err = check_unopened_in_group(evsel_list);
+	if (err) {
+		status = err;
+		goto out;
+	}
+
 	if (evlist__create_maps(evsel_list, &target) < 0) {
 		if (target__has_task(&target)) {
 			pr_err("Problems finding threads of monitor\n");
diff --git a/tools/perf/tests/shell/stat+tool_group.sh b/tools/perf/tests/shell/stat+tool_group.sh
new file mode 100755
index 000000000000..b056865bdc52
--- /dev/null
+++ b/tools/perf/tests/shell/stat+tool_group.sh
@@ -0,0 +1,162 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# perf stat event groups mixing tool events and kernel events (no_mlock)
+
+set -e
+export LC_ALL=C
+
+out=
+stderr=
+err=0
+skipped=0
+
+cleanup() {
+  rm -f "${out}" "${stderr}"
+
+  trap - EXIT TERM INT
+}
+
+trap_cleanup() {
+  echo "Unexpected signal in ${FUNCNAME[1]}"
+  cleanup
+  exit 1
+}
+trap trap_cleanup EXIT TERM INT
+
+out=$(mktemp /tmp/__perf_test.stat_tool_group.XXXXXX)
+stderr=$(mktemp /tmp/__perf_test.stat_tool_group.XXXXXX)
+
+# A tool event has no event in the kernel: perf reads it from a file such
+# as /proc/stat, or computes it in perf itself, so it cannot be counted in
+# a group that is opened with perf_event_open().  A strong group that
+# mixes one with an event perf opens is refused, whatever the order; a
+# weak group (:W) is split and the events are counted separately.
+
+counted() {
+  local name="$1" pattern
+
+  pattern="^[[:space:]]*[0-9][0-9,.]*[[:space:]]+([^/ ]+/)?(${name})"
+  pattern="${pattern}([/:][^ ]*)?([[:space:]]+\\([^)]*%\\))?[[:space:]]*$"
+  grep -qE "${pattern}" "${out}"
+}
+
+syswide=1
+if ! perf stat -a -e cycles -o /dev/null -- true 2> /dev/null; then
+  syswide=0
+fi
+
+refused() {
+  local group="$1" tool="$2" rc=0
+  shift 2
+
+  echo "Testing that perf stat refuses ${group}"
+  perf stat "$@" -e "${group}" -o "${out}" -- true 2> "${stderr}" || rc=$?
+
+  if [ "${rc}" != 22 ]; then
+    echo "perf stat did not refuse ${group} (${rc})  [Failed]"
+    cat "${stderr}"
+    err=1
+    return
+  fi
+  if ! grep -q "cannot be grouped with kernel events: ${tool}" "${stderr}"; then
+    echo "perf stat refused ${group} without naming ${tool}  [Failed]"
+    cat "${stderr}"
+    err=1
+  fi
+  if ! grep -q "Put it outside the braces" "${stderr}"; then
+    echo "perf stat refused ${group} without the hint  [Failed]"
+    cat "${stderr}"
+    err=1
+  fi
+}
+
+split() {
+  local group="$1" tool="$2" rc=0
+  shift 2
+
+  echo "Testing that perf stat splits weak ${group}"
+  perf stat "$@" -e "${group}" -o "${out}" -- true 2> "${stderr}" || rc=$?
+
+  if [ "${rc}" != 0 ]; then
+    echo "perf stat failed on weak ${group} (${rc})  [Failed]"
+    cat "${stderr}"
+    err=1
+    return
+  fi
+  if ! counted "${tool}"; then
+    echo "perf stat did not count ${tool} in weak ${group}  [Failed]"
+    cat "${out}"
+    err=1
+  fi
+}
+
+refused '{user_time,cycles}' user_time
+refused '{cycles,user_time}' user_time
+refused '{duration_time,cycles}' duration_time
+refused '{cycles,duration_time}' duration_time
+
+split '{user_time,cycles}:W' user_time
+split '{cycles,user_time}:W' user_time
+split '{duration_time,cycles}:W' duration_time
+split '{cycles,duration_time}:W' duration_time
+
+cpu=$(awk -F'[-,]' '{print $1; exit}' /sys/devices/system/cpu/online 2>/dev/null || true)
+if [ -n "${cpu}" ]; then
+  refused '{user_time,cycles}' user_time -C "${cpu}"
+  split '{user_time,cycles}:W' user_time -C "${cpu}"
+else
+  echo "No online CPU, cannot test -C  [Skipped]"
+  skipped=$((skipped + 1))
+fi
+
+refused '{user_time,cycles}' user_time -p $$
+
+if [ "${syswide}" = 0 ]; then
+  echo "perf stat cannot use -a here  [Skipped]"
+  skipped=$((skipped + 1))
+else
+  refused '{user_time,cycles}' user_time -a
+  split '{user_time,cycles}:W' user_time -a
+fi
+
+echo "Testing that a tool-only group is accepted"
+if ! perf stat -e '{user_time,system_time}' -o "${out}" -- true 2> "${stderr}"; then
+  echo "perf stat rejected a tool-only group  [Failed]"
+  cat "${stderr}"
+  err=1
+elif ! counted user_time || ! counted system_time; then
+  echo "perf stat did not count both tool events  [Failed]"
+  cat "${out}"
+  err=1
+fi
+
+echo "Testing that a tool event on its own is accepted"
+if ! perf stat -e user_time -o "${out}" -- true; then
+  echo "perf stat rejected a tool event on its own  [Failed]"
+  err=1
+elif ! counted user_time; then
+  echo "perf stat did not print user_time  [Failed]"
+  cat "${out}"
+  err=1
+fi
+
+echo "Testing that the default events still work"
+rc=0
+perf stat -o "${out}" -- true 2> "${stderr}" || rc=$?
+if [ "${rc}" != 0 ]; then
+  echo "perf stat failed on default events (${rc})  [Failed]"
+  cat "${stderr}"
+  err=1
+fi
+
+cleanup
+
+if [ "${err}" = 0 ] && [ "${skipped}" -gt 0 ]; then
+  echo "perf stat tool event group test [Success] (${skipped} skipped)"
+elif [ "${err}" = 0 ]; then
+  echo "perf stat tool event group test [Success]"
+else
+  echo "perf stat tool event group test [Failed]"
+fi
+
+exit "${err}"
-- 
2.53.0

