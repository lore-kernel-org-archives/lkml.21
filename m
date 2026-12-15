Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366487;
	b=oUvt4o28cwkck4k3M22sDbAnHWL7QdDE00cXRrI4DGC6KYFD/gD0silGhQjhILqEfrFV
	 3DMWISlp+MFFYuxtfOxZvBEgGrNt1lcgccTf4wcPqoHVOkuQpJ58EOAMmmVXFIOSXXyhe
	 vfPOFsDxqsB8tDYOn6h6xcoSLj1J667Wqu4KFSAGFtCmyRlCVLbrKm+tc5GDeOxtWIywP
	 tyd3LN4YsxQ3wWQ6ZcXNAo8Ks5D3SWoBXhcUGQ2QCpfliFLnYLeEdYjn7Y5i8cRo0zl4H
	 7gwTzGRo5Xyd7HiYmReAZEp4JVBgy/V/fJdpvwCQ73stReXwju0FXTUn4jmWQSpjlwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+52CyFz9Wv9jW3bS6AJITn8MLdlLnXkbGHglu7J3Vno=;
	b=W4SV2k0uOhyTk55A8/5mm8b0qR42F3ljoUVOSvruq2zcZ3Qt0OjZlaTG1X1fdlQy3ntE
	 1+jFCdabFyQssnpvuHPgI4S9U6RYoudpqW5QibGb0BTPPCDDNDYN8WLkYMPpZyqqXMMfe
	 fitde4lg6HItc/NjOW/U6Mv0ahKSXTfbGDmnxCEVlDUv8w1JAwkiTlIY8A9S3BMOxtOS+
	 ZFKhhq9fGpqXVrqNNSNzws5yRqOH3+AzlyK/2f9jrxyREPuNPwe0Mcw+vpoOV6hYjue88
	 I/TzF+X8SsBFrlYkptlSc/Ovu5p55B1ygjZmgRgRIO/cbm6m3Ye4nNb8Hjf6l0BGgpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLZHhWWR;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD31606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD31606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLZHhWWR
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a43c0b706so1834874eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366486; x=1797971286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+52CyFz9Wv9jW3bS6AJITn8MLdlLnXkbGHglu7J3Vno=;
        b=CLZHhWWRXWlbrdE5Si7Lbrb5Q1pP0N19mUQO4q5ns7Hxg4Icr1JDtZbBCJzBU8yryQ
         t9LnBxSuvIZgLci4PYKXTb+wbPbDxBf9/uOCMHTqiRDv6vXsuzof6CPE6U3LneHmRXyM
         ojfupNXXtJnNfnpvXPEoHRaRhHse99HAAqjZViTUgk0N8A0InWpe3L2Bm1Ee5g+4iUib
         anOZYRx+HS+3+RWyKoLMw70BmMjolB9l1aRFDJdBsiA8FuF+hXpo3ZfSvVhgjpohu+M4
         Jxz4KG7D2t5FHKvjeHCXPnLaWBkxrg6BeRtjd9Wxg8M/aIHht4Qpi0DvjY/3jopdHBM4
         EOWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366486; x=1797971286;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+52CyFz9Wv9jW3bS6AJITn8MLdlLnXkbGHglu7J3Vno=;
        b=VSouQDOERRWnpEqjLXlPcnBfL7wULQmg5GEFPSUk4QH9k4H93KwvgSFPWA1pRjRAfR
         PpVreQBJTpLa6U5g1Drg5yMoSva06SSuCrYZu+1ZYIedzXRCoNa94pemK3Jz3o4gZpeH
         hY9HYhmDyU6Tz1gMKwGsUKy9TsZjs2SdDSqmfNz7gX9jYGGMzwEEtPHz62c80n9nYuH+
         XLAudqZrRKmK+kfE4/3wiJAkA5k7OuxM0GtEtk8Ds1J4rZCrQ5Ds4WbesUouasJygA2y
         8kTF9YwhjboRXjIqwWBHekF00y4vuKPYYL/bOfIINF2CRsGpLBDugZF5cFpTwFT7JxB2
         W+Ig==
X-Forwarded-Encrypted: i=1; AL+hErE9bJQrUVXXs5DyLvA4Xwe9pzuqI1tZaU4fc4ffNLgC3g9tESkq9Pncp/UbN0d9QmF60r8OFn/nXd3FMWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAxtBP+Q2LY4Zpd1AMmCCbLDbGphNgh5HX3Qkm2STQgmKFjtNJ
	exMjViqEjydaBo/jg8v5nV/eLmluC0VESsvg19gX8Y2oLBlJPwlY72YW
X-Gm-Gg: AZFdTZc65dvurXv2WWG2YVhSMSwn46yNn879e3wGNbLlXg9Cf1mAuF5eWV11sxhcRYb
	LoCPgsNfg8Va0iumfy3i+GO2jq0DQOJ+1y1RCcNd09WIK4N53VnpSMjAN0YHzDnJvUYKNDUQGFa
	kXNzgylNEwaqcqqiWmwoIH8ouGUfKfriv501kyBAEu0UX7vW2PnWwMWUIhU9Wm1WPraTIaSoIAr
	cW6fVGh6iPhNktxi5oYxFPVa8LeMg93OeE4XllIr+mGJhUi/NzbczjPWA+kGA5nMiml4A8ChgXc
	yiKw0V25QnAooxalCVLq87K0ZucFL+1NZQYdVokgT0fsguafoBQFI0sFRYFUtSrbLPLrrGrhDUw
	u1AeISUMEZefJWDYvZqdQUshI0slZXo9pDOEGK5keIfH+byf6XOBPTrJufMN3oeLUy0wId2Ki4V
	TvEPDBVQF8vYM8akLZT59kNgedRGLP+Il6Ed7Eg1Bp8ruKKFsyN4RsOpKbiHgppL+YVJNh7/IyT
	+aUAqSZsciIIPq149uooBWI6OnGggTrD4RczFl8vJZCSNG7fsVCBlnssKrTuDu/9WS/xtTdL0De
	qVwl3iW0A4L9GQFRE5KeFOk4odOvGOOO5Cje/3v0nA==
X-Received: by 2002:a05:7300:53d1:b0:38a:43f3:f05a with SMTP id 5a478bee46e88-38a542fac79mr610475eec.13.1797366485231;
        Tue, 15 Dec 2026 12:28:05 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm6582951eec.11.2026.12.15.12.28.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:28:04 -0800 (PST)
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
Subject: [PATCH v25 3/3] perf stat: Refuse a group mixing tool and kernel events
Date: Tue, 15 Dec 2026 20:27:53 +0000
Message-ID: <20261215202753.1520091-4-takano32@gmail.com>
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
  Put it outside the braces, as in -e '{cycles,instructions},duration_time'

A weak group (:W) that mixes them is split instead, whatever the order:
the members perf does not open are detached from a leader perf opens, or
every member from a leader it does not, so the first open pass opens
them separately.  A group that holds no event perf opens is accepted,
and a group the parser already splits because its members resolve to
different PMUs never reaches the check as a mixed group.

The check runs before the workload starts, so -p, -C and -a take the
same decision.  It classifies the members of every group whose leader is
still in the evlist in a linear pass and checks the leaders in a second
pass, so --for-each-cgroup clones do not cost O(N^2) with a stale
nr_members.

Fixes: 6828d6929b76 ("perf evsel: Refactor tool events")
Suggested-by: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v25: Address the review of v24 by Namhyung Kim and the Sashiko review of v23.

     Split into three patches: the evsel helpers, the perf record weak group
     reset loop, and the perf stat check.  A weak group (:W) that mixes tool
     and kernel events is now split before the open loop, in either order,
     instead of being refused in one order.  perf-stat.txt, the commit
     messages and the shell test are trimmed; the test is 162 lines instead
     of 480.

 tools/perf/Documentation/perf-stat.txt    |  10 ++
 tools/perf/builtin-stat.c                 | 159 +++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++++++
 3 files changed, 331 insertions(+)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh

diff --git a/tools/perf/Documentation/perf-stat.txt b/tools/perf/Documentation/perf-stat.txt
index 8ea17da89976..c833a177c802 100644
--- a/tools/perf/Documentation/perf-stat.txt
+++ b/tools/perf/Documentation/perf-stat.txt
@@ -65,6 +65,16 @@ report::
 	Multiple PMU instances are typical for uncore PMUs, so the prefix
 	'uncore_' is also ignored when performing this match.
 
+	Tool events such as duration_time and user_time are read by perf
+	stat itself and have no event in the kernel; a hwmon event reads a
+	sysfs file and a drm event reads /proc/<pid>/fdinfo.  None of them
+	is opened with perf_event_open().  A strong group that mixes one
+	of them with an event perf opens with perf_event_open() is
+	refused, whatever the order, as in -e '{user_time,cycles}' and
+	-e '{cycles,duration_time}'; a weak group (:W) that mixes them is
+	split, so the events are counted separately.  Put the event
+	outside the braces instead, as in
+	-e '{cycles,instructions},duration_time'.
 
 -i::
 --no-inherit::
diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index 37752d6bfef4..cec35ed1d738 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -2469,6 +2469,159 @@ static int parse_tpebs_mode(const struct option *opt, const char *str,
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
+	bool has_kernel;
+	bool weak;
+};
+
+static int check_unopened_in_group(struct evlist *evlist)
+{
+	struct evsel *evsel;
+	struct group_check *groups;
+	int nr_entries = evlist__nr_entries(evlist);
+
+	/*
+	 * Classify the members of every group whose leader is still in the
+	 * evlist in a single pass, then check the leaders in a second pass.
+	 * evlist__expand_cgroup() clones every group once per cgroup, and
+	 * perf_evlist__remove() can unlink a member without decrementing
+	 * leader->core.nr_members, so walking from each leader until
+	 * nr_members are seen would degrade to O(N^2) when a cloned group
+	 * has a stale count; two linear passes keep the check O(N) without
+	 * using nr_members as a bound or relying on adjacency.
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
+	 * mix them too.  A group is refused as a whole with the name of
+	 * the first member at fault in evlist order.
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
+		 * it here, before the open loop sees it: detach the
+		 * unopened members from a leader perf opens, or every
+		 * member from a leader it does not, so the first open
+		 * pass opens them on their own.  reset_group is not set,
+		 * as the group is not being retried.
+		 */
+		if (g->weak) {
+			struct evsel *c;
+			bool leader_unopened =
+				evsel__is_non_perf_event_open_pmu(evsel) ||
+				evsel__is_retire_lat(evsel);
+
+			evlist__for_each_entry(evlist, c) {
+				if (c == evsel ||
+				    !evsel__has_leader(c, evsel))
+					continue;
+				if (!leader_unopened &&
+				    !evsel__is_non_perf_event_open_pmu(c))
+					continue;
+				evsel__remove_from_group(c, evsel);
+			}
+			continue;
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
+	free(groups);
+	return 0;
+}
+
 int cmd_stat(int argc, const char **argv)
 {
 	struct opt_aggr_mode opt_mode = {};
@@ -2947,6 +3100,12 @@ int cmd_stat(int argc, const char **argv)
 
 	evlist__check_cpu_maps(evsel_list);
 
+	err = check_unopened_in_group(evsel_list);
+	if (err) {
+		status = err;
+		goto out;
+	}
+
 	/*
 	 * Initialize thread_map with comm names,
 	 * so we could print it out on output.
diff --git a/tools/perf/tests/shell/stat+tool_group.sh b/tools/perf/tests/shell/stat+tool_group.sh
new file mode 100755
index 000000000000..0f3d773397ad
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
+  pattern="${pattern}([/:][^ ]*)?([[:space:]]+\\\\([^)]*%\\\\))?[[:space:]]*$"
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
+cpu=$(awk -F'[-,]' '{print $1; exit}' /sys/devices/system/cpu/online 2>/dev/null)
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

