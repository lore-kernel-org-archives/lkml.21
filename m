Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346319;
	b=FOKRq/JBqJ/QNtVEkeDmH/Sr9/BVJV8XBqOD0Fzcu5sMq+sxufj+SeRQzVPHPfvLn0QR
	 wyKjAI4c6fFDc8LG+JlqlzuwSetg7K3jEbhu7qKbtKuZxyCLTVr7t3O1FTjKpPvlX1M44
	 tN5Zp8NQiqZ7kJQt31nD19Y8K6HW4grR/xr3Dp5yZKHqVOajevtEH/x0+B2xrX/q/OH7U
	 9zOAhCmDcsYFLrlSqMIZ1hxyQ0xzYx6iI6wAaQRQDiKqpODsFp69tpaQ07q4xP91Yu/mv
	 lvJaJBiai/R+iMne+icp/T8lC1yZb/dxvgWtPrOxhPy1HyI8hXnbpL9vrgTipJlsncw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OvO3wNT8w0S2B58hqOAT6YoXfIlpKllo5MZQKFi/+HA=;
	b=j7j6G2w3sv8qIuSidKuaHNhB3n/LsjxQD9f7QAvnLWFzdRfp4YeiCsgYbGcPj7yfPziO
	 kMogytPQ0UMY2HPUYyGVt4lXWp0jOeKsoviO7/2bn3TTG0QHsBmoFcKY2ZUKpscbvOkt/
	 GeL8/oVqM0B2n2zi6XaHtVxvX+wudqwCnjqKVeme+OO8clhrVhmaChv8PGUByQg5Q9FPN
	 rM+YC5mnKrSfKeqDS+/4aJXr4U6Oq8FQlkMZZMsJt4MFkA4M/bH5Qh9I4/C4TBHQwWHIY
	 43hUwfCbJd1zjm3429bbZPvrrBzgBTJKHFfS44krudZsypqGxaWcN/mNC+WBIQfupTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LDPM4OoH;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96951606A33C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96951606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LDPM4OoH
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so986819c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796346318; x=1796951118; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OvO3wNT8w0S2B58hqOAT6YoXfIlpKllo5MZQKFi/+HA=;
        b=LDPM4OoHWMm/lsg8oiPtmywXf0tw4RsW5nSHZgKXLEO6hB+BLA7+iVl1O1+pxrfAHK
         ZvHUgneLv/zd1xll0sRbv9X4rtec/FIHdnCKbxBUJzOC4INlBHxWMV+xRJL946dau4j5
         zaG4FNNBQwXIvKSUcNAh/uK6szaefwpIxLfu2tfM9PXj4o8Edn23wAqARAXFSU1FM9La
         hexdxAUkJbqYWRyyxXv6DI6+05BEJ7GS5JCU9Dj6vksl9F8dJUH+YNoLcE81SO0Ch7Nj
         sT1qYvNqG6SKrNM/U9yTibObyx93Jn4KCeeipZVwx740GE/5WgqkDr546DWufnAWCDPq
         HToQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346318; x=1796951118;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OvO3wNT8w0S2B58hqOAT6YoXfIlpKllo5MZQKFi/+HA=;
        b=vroTMYErHU2rYVJ7oTUXgcg9AIDUrIqBX+iN5WazQtRjOVG+iiViTT+J5+WGX4mC2o
         9LhD8Y4JORwAmicc3nWeVamsSOts6LHXRSNG/3YQf9ufOTdkZkYhowu6bEWMwhMLZfsr
         UQpmLdiQAeWFDE8GPNY186HLRjumTd9zBGI5/sR3HGs48sNdg56C916f11BlxmscwYCI
         Z+H30qNVoRSrGkS1ud0WW78e8eH1h7IdD1qh1Epa9BRZ5laMSk2b/IETye6LRIELrhYW
         tNJF/5iixTUiPtqUTqOt39xrzIP8tMumgsWQNYI75x2YtqfWDrdvZ6DHR01NoVG3Kd/9
         4jqg==
X-Gm-Message-State: APuU4Z+2WRdxx+NdsPhVtUa+XsNPF03aJa/Ju9AwVyz49F7pWh9tRPHc
	Oog4iusda1Eoa/yJomFseh/mpEiJYE/jZpBz3pDYYw8gElm7t/edhQgdPzjBlpdGroTqPlwVb6j
	IuCyxSHQMpw==
X-Received: from dlgn22-n2.prod.google.com ([2002:a05:7022:b196:20b0:1b5:6bce:2046])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4213:20b0:1b5:888a:a1a4
 with SMTP id a92af1059eb24-1b5d70e42b3mr586276c88.19.1796346317459; Thu, 03
 Dec 2026 17:05:17 -0800 (PST)
Date: Thu,  3 Dec 2026 17:04:51 -0800
In-Reply-To: <20261204010452.1937224-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204010452.1937224-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204010452.1937224-7-irogers@google.com>
Subject: [PATCH 6/6] perf test: Add test comparing PROCMAP_QUERY and
 /proc/pid/maps synthesis
From: Ian Rogers <irogers@google.com>
To: linux-perf-users@vger.kernel.org, acme@kernel.org, namhyung@kernel.org
Cc: linux-kernel@vger.kernel.org, peterz@infradead.org, mingo@redhat.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	dsahern@gmail.com, andrii@kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Synthesize the MMAP2 events of the perf test process both by parsing
/proc/<pid>/maps and with the PROCMAP_QUERY ioctl, and check the events
are byte for byte identical, including the build ID or device/inode
fields, the filename padding and a 3 u64 id header trailer. The event
buffer is filled with a different byte pattern for each synthesis, so
any byte not written by synthesis causes a mismatch. Each synthesis uses
a new machine so that the DSO build ID cache isn't shared. The
comparison is done with and without build IDs and with and without data
mmaps. The events are sorted by address before being compared, as with
data mmaps PROCMAP_QUERY finds execute-only VMAs after the readable
ones. With data mmaps only file backed mappings are compared, not
"//anon" ones, as anonymous mappings like the heap may change between
the two synthesis runs. The gate VMA, such as [vsyscall], is only in
the maps file and so it is ignored. To cover the execute-only case, a
page of the perf binary is mapped with only PROT_EXEC and the test
checks both paths have an event for it. The test is skipped if the
kernel doesn't support PROCMAP_QUERY.

  $ perf test -vv PROCMAP 2>&1 | grep -E 'Compared|PROCMAP'
   30: Synthesize MMAP2 events with PROCMAP_QUERY:
  Compared 62 MMAP2 events (mmap_data=0, build IDs=1)
  Compared 300 MMAP2 events (mmap_data=1, build IDs=1)
  Compared 62 MMAP2 events (mmap_data=0, build IDs=0)
  Compared 300 MMAP2 events (mmap_data=1, build IDs=0)
   30: Synthesize MMAP2 events with PROCMAP_QUERY                : Ok

Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    This change was developed with the help of an AI coding assistant
    (Gemini in Jetski), which wrote the initial code, tests and
    changelog; it was reviewed, built and tested by the author.

 tools/perf/tests/Build             |   1 +
 tools/perf/tests/builtin-test.c    |   1 +
 tools/perf/tests/synthesize-mmap.c | 275 +++++++++++++++++++++++++++++
 tools/perf/tests/tests.h           |   1 +
 4 files changed, 278 insertions(+)
 create mode 100644 tools/perf/tests/synthesize-mmap.c

diff --git a/tools/perf/tests/Build b/tools/perf/tests/Build
index a95ca6cbcb6d..ce36ee23a5e9 100644
--- a/tools/perf/tests/Build
+++ b/tools/perf/tests/Build
@@ -29,6 +29,7 @@ perf-test-y += wp.o
 perf-test-y += task-exit.o
 perf-test-y += sw-clock.o
 perf-test-y += mmap-thread-lookup.o
+perf-test-y += synthesize-mmap.o
 perf-test-y += thread-maps-share.o
 perf-test-y += thread-stack.o
 perf-test-$(CONFIG_LIBTRACEEVENT) += switch-tracking.o
diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index f88e4ad8a319..859b2b70b768 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -145,6 +145,7 @@ static struct test_suite *generic_tests[] = {
 	&suite__parse_no_sample_id_all,
 	&suite__hists_filter,
 	&suite__mmap_thread_lookup,
+	&suite__synthesize_procmap_query,
 	&suite__thread_maps_share,
 	&suite__thread_stack,
 	&suite__hists_output,
diff --git a/tools/perf/tests/synthesize-mmap.c b/tools/perf/tests/synthesize-mmap.c
new file mode 100644
index 000000000000..53c6f2b0eeb4
--- /dev/null
+++ b/tools/perf/tests/synthesize-mmap.c
@@ -0,0 +1,275 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Check that synthesizing MMAP2 events using the PROCMAP_QUERY ioctl gives the
+ * same events as parsing the text of /proc/<pid>/maps.
+ */
+#include <errno.h>
+#include <fcntl.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <unistd.h>
+#include <linux/fs.h>
+#include <linux/kernel.h>
+#include <linux/string.h>
+#include <linux/zalloc.h>
+#include "debug.h"
+#include "env.h"
+#include "event.h"
+#include "machine.h"
+#include "symbol_conf.h"
+#include "synthetic-events.h"
+#include "tests.h"
+#include "tool.h"
+
+struct synth_events {
+	struct perf_tool tool;
+	union perf_event **events;
+	size_t nr;
+	size_t alloc;
+};
+
+static int process_event(const struct perf_tool *tool, union perf_event *event,
+			 struct perf_sample *sample __maybe_unused,
+			 struct machine *machine __maybe_unused)
+{
+	struct synth_events *se = container_of(tool, struct synth_events, tool);
+	union perf_event *copy;
+
+	if (se->nr == se->alloc) {
+		size_t alloc = se->alloc ? se->alloc * 2 : 64;
+		union perf_event **events = realloc(se->events, alloc * sizeof(*events));
+
+		if (!events)
+			return -ENOMEM;
+		se->events = events;
+		se->alloc = alloc;
+	}
+	copy = memdup(event, event->header.size);
+	if (!copy)
+		return -ENOMEM;
+	se->events[se->nr++] = copy;
+	return 0;
+}
+
+static void synth_events__exit(struct synth_events *se)
+{
+	for (size_t i = 0; i < se->nr; i++)
+		free(se->events[i]);
+	zfree(&se->events);
+	se->nr = 0;
+	se->alloc = 0;
+}
+
+/*
+ * An id header trailer as when sample_id_all is set, so that its zeroing is
+ * compared too.
+ */
+#define TEST_ID_HDR_SIZE (3 * sizeof(u64))
+
+/*
+ * Synthesize the process' MMAP2 events. The event buffer is filled with fill
+ * first so that any byte of an event not written by synthesis, such as
+ * padding, differs between the two synthesis runs and fails the comparison.
+ */
+static int synthesize(struct synth_events *se, bool procmap_query, bool mmap_data,
+		      int fill)
+{
+	bool saved_procmap_query = synthesize_procmap_query;
+	struct perf_env host_env;
+	struct machine *machine;
+	union perf_event *event;
+	int err = -1;
+
+	perf_tool__init(&se->tool, /*ordered_events=*/false);
+	/* Use a new machine so DSO build ID caches aren't shared. */
+	perf_env__init(&host_env);
+	machine = machine__new_host(&host_env);
+	if (!machine)
+		goto out_env;
+	machine->id_hdr_size = TEST_ID_HDR_SIZE;
+
+	event = malloc(sizeof(event->mmap2) + machine->id_hdr_size);
+	if (!event)
+		goto out_machine;
+	memset(event, fill, sizeof(event->mmap2) + machine->id_hdr_size);
+
+	synthesize_procmap_query = procmap_query;
+	err = perf_event__synthesize_mmap_events(&se->tool, event, getpid(), getpid(),
+						 process_event, machine, mmap_data);
+	synthesize_procmap_query = saved_procmap_query;
+
+	free(event);
+out_machine:
+	machine__delete(machine);
+out_env:
+	perf_env__exit(&host_env);
+	return err;
+}
+
+static void print_event(const char *prefix, union perf_event *event)
+{
+	pr_debug("%s: ", prefix);
+	if (verbose > 0)
+		perf_event__fprintf_mmap2(event, debug_file());
+}
+
+/*
+ * When synthesizing data mmaps, anonymous memory like the heap may change
+ * between the two synthesis runs due to allocations. Only compare file backed
+ * mappings that should be stable, not "//anon" ones. The gate VMA, such as
+ * [vsyscall] on x86-64, isn't in the process' VMA tree, it is shown in
+ * /proc/<pid>/maps but not reported by PROCMAP_QUERY, so it is ignored.
+ */
+static bool is_stable(union perf_event *event, bool mmap_data)
+{
+	const char *name = event->mmap2.filename;
+
+	if (!strcmp(name, "[vsyscall]") || !strcmp(name, "[vectors]"))
+		return false;
+
+	return !mmap_data || (name[0] == '/' && name[1] != '/');
+}
+
+static int cmp_event(const void *a, const void *b)
+{
+	const union perf_event *ea = *(const union perf_event * const *)a;
+	const union perf_event *eb = *(const union perf_event * const *)b;
+
+	if (ea->mmap2.start != eb->mmap2.start)
+		return ea->mmap2.start < eb->mmap2.start ? -1 : 1;
+	if (ea->header.size != eb->header.size)
+		return ea->header.size < eb->header.size ? -1 : 1;
+	return memcmp(ea, eb, ea->header.size);
+}
+
+/* Is there an event for a mapping at addr? */
+static bool has_mapping(const struct synth_events *se, u64 addr)
+{
+	for (size_t i = 0; i < se->nr; i++) {
+		if (se->events[i]->mmap2.start == addr)
+			return true;
+	}
+	return false;
+}
+
+static int compare(struct synth_events *text, struct synth_events *query, bool mmap_data)
+{
+	size_t i = 0, j = 0, compared = 0;
+	int ret = TEST_OK;
+
+	/*
+	 * With data mmaps PROCMAP_QUERY finds the readable VMAs before the
+	 * execute-only ones, so order the events by address.
+	 */
+	qsort(text->events, text->nr, sizeof(*text->events), cmp_event);
+	qsort(query->events, query->nr, sizeof(*query->events), cmp_event);
+
+	while (true) {
+		while (i < text->nr && !is_stable(text->events[i], mmap_data))
+			i++;
+		while (j < query->nr && !is_stable(query->events[j], mmap_data))
+			j++;
+		if (i == text->nr || j == query->nr)
+			break;
+
+		if (text->events[i]->header.size != query->events[j]->header.size ||
+		    memcmp(text->events[i], query->events[j], text->events[i]->header.size)) {
+			pr_debug("MMAP2 event mismatch\n");
+			print_event("text", text->events[i]);
+			print_event("procmap_query", query->events[j]);
+			ret = TEST_FAIL;
+		}
+		compared++;
+		i++;
+		j++;
+	}
+	if (i != text->nr || j != query->nr) {
+		pr_debug("Number of MMAP2 events differs: text %zu procmap_query %zu\n",
+			 text->nr, query->nr);
+		ret = TEST_FAIL;
+	}
+	if (compared == 0) {
+		pr_debug("No MMAP2 events compared\n");
+		ret = TEST_FAIL;
+	}
+	pr_debug("Compared %zu MMAP2 events (mmap_data=%d, build IDs=%d)\n",
+		 compared, mmap_data, !symbol_conf.no_buildid_mmap2);
+	return ret;
+}
+
+static bool procmap_query_supported(void)
+{
+	struct procmap_query q = {
+		.size = sizeof(q),
+		.query_flags = PROCMAP_QUERY_COVERING_OR_NEXT_VMA,
+	};
+	int fd = open("/proc/self/maps", O_RDONLY);
+	bool ret;
+
+	if (fd < 0)
+		return false;
+	ret = ioctl(fd, PROCMAP_QUERY, &q) == 0;
+	close(fd);
+	return ret;
+}
+
+static int test__synthesize_procmap_query(struct test_suite *test __maybe_unused,
+					  int subtest __maybe_unused)
+{
+	bool saved_no_buildid_mmap2 = symbol_conf.no_buildid_mmap2;
+	long page_size = sysconf(_SC_PAGESIZE);
+	int ret = TEST_OK;
+	void *xonly;
+	int fd;
+
+	if (!procmap_query_supported()) {
+		pr_debug("PROCMAP_QUERY not supported\n");
+		return TEST_SKIP;
+	}
+
+	/*
+	 * Add an execute-only file mapping, that is found by a second
+	 * PROCMAP_QUERY pass when synthesizing data mmaps. Some
+	 * architectures may still report it as readable.
+	 */
+	fd = open("/proc/self/exe", O_RDONLY);
+	if (fd < 0) {
+		pr_debug("Failed to open /proc/self/exe\n");
+		return TEST_FAIL;
+	}
+	xonly = mmap(NULL, page_size, PROT_EXEC, MAP_PRIVATE, fd, 0);
+	close(fd);
+	if (xonly == MAP_FAILED) {
+		pr_debug("Failed to mmap an execute-only page\n");
+		return TEST_FAIL;
+	}
+
+	for (int i = 0; i < 4 && ret == TEST_OK; i++) {
+		bool mmap_data = i & 1;
+		struct synth_events text = {}, query = {};
+
+		symbol_conf.no_buildid_mmap2 = i & 2;
+		if (synthesize(&text, /*procmap_query=*/false, mmap_data, /*fill=*/0xaa) ||
+		    synthesize(&query, /*procmap_query=*/true, mmap_data, /*fill=*/0x55)) {
+			pr_debug("Synthesizing MMAP2 events failed\n");
+			ret = TEST_FAIL;
+		} else if (!has_mapping(&text, (u64)(uintptr_t)xonly) ||
+			   !has_mapping(&query, (u64)(uintptr_t)xonly)) {
+			pr_debug("Missing execute-only mapping at %p\n", xonly);
+			ret = TEST_FAIL;
+		} else {
+			ret = compare(&text, &query, mmap_data);
+		}
+		synth_events__exit(&text);
+		synth_events__exit(&query);
+	}
+	symbol_conf.no_buildid_mmap2 = saved_no_buildid_mmap2;
+	munmap(xonly, page_size);
+	return ret;
+}
+
+DEFINE_SUITE("Synthesize MMAP2 events with PROCMAP_QUERY", synthesize_procmap_query);
diff --git a/tools/perf/tests/tests.h b/tools/perf/tests/tests.h
index c0fb260d3f2f..7d259c24a917 100644
--- a/tools/perf/tests/tests.h
+++ b/tools/perf/tests/tests.h
@@ -156,6 +156,7 @@ DECLARE_SUITE(dwarf_unwind);
 DECLARE_SUITE(expr);
 DECLARE_SUITE(hists_filter);
 DECLARE_SUITE(mmap_thread_lookup);
+DECLARE_SUITE(synthesize_procmap_query);
 DECLARE_SUITE(thread_maps_share);
 DECLARE_SUITE(thread_stack);
 DECLARE_SUITE(hists_output);
-- 
2.56.1.915.g69d5ec7298-goog

