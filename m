Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364688;
	b=12i4KrQdERK1vWkEcvx9JKwPZDEA0DMRPPps2cDEeE6m0/AlwI/VF2rjBA35WY2jeqiY
	 i7q1jmxSAzxld9lyPnkjE1qizkHsWe49sQedAlABZay92IZq52YOKX70jrvO99IYlTCKz
	 VzzAaszaoVB2ydjE5XOA7GrcVcPZuHYU8DyF3vtfOk6gVLVggyLl/N9GV77hM9vWqB7oB
	 5bzaviYxjQhJqrrfbxl6MaP+IsDaqnMe+ChCASRoYmeVUUVP9wRYSNTzdjQvEZZAW0W6L
	 +UvDOmSUVQj5Fsik31aIT0MAPjF4XkWv+3dSPIKBUj9uYCv2ADbuNqMRvIAF2wy0UDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=t9VCk2F9m3Fzx8oAZGFM/vG51uCwOm1X1Zozsdw2Tmg=;
	b=l4ZcBcF7b8PGhBfNXn4GwnGOjbKik5c8NirWwZumP/pPeSeBAaC/KEwSkIlmV0wlbdJw
	 mobdP9kfpGbif/0E1Z5+kt69F8jJnBt5HOKoZa8+cqNjcH8Kl6naVDgBrluKpBdxUvj27
	 j7ymbrf6cf5UV9MNXjOEkRh9HMlMpE3b/gHLvBDwIQT4/hwmbFxyYGNhtDz0i5PhDrHtJ
	 KgQZxekDG4oHST9nid9IS88rUqBJaSBlcp9vHiTUvaXUM8dmczLrtuPi7dBYcGLhDqmuj
	 lx4NSBgybUjdP3xHkusKtNK6cFaGCpkQ83KDeE0097aptudFRaxMb07jdaiYfSXOHKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V1QXg0Vq;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E98B606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E98B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V1QXg0Vq
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso720965eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796364687; x=1796969487; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t9VCk2F9m3Fzx8oAZGFM/vG51uCwOm1X1Zozsdw2Tmg=;
        b=V1QXg0VqWsia6bm9fMdnpcMMxR3FX2h+xxHk4j0Frbe+ZDVJQ9tBMhQrwxqFvnEJfq
         dWaKsAFRMX+F/KUvMgY6tCj28dK3vDqYzZ3JGyUO443rwMFmfb2yJWC/+jYU+lLXaac0
         9hTj0OWMFJbYnfZV6ntfkCKDfmS8K+QGenykmNnW97YbA23U9wjU1jqZBUt0tHXMiiuv
         EpvJeQRzQtHYHlV74WONVoOq9Dkea2Gia0PcuUw8UZuZcdGFz6m55XSnQ2AW1Tjyi5VV
         EKK0nBsiTsUj26d7WgLWz7lOkRzuM4A131nXD8z2lpNjml4msgGWTDnQ12T5iWdF3J+Q
         WEJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364687; x=1796969487;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t9VCk2F9m3Fzx8oAZGFM/vG51uCwOm1X1Zozsdw2Tmg=;
        b=F5BTrOAKsi9Vy+eaPCP4hneWUMcKtLAB8HDsiMERsXTtJkEQZGztbxSZzKgXDVYhvD
         HgICfe165o8j7Fchs5l0XUwRtzE2uqooynk9QSii/zUmL9rvG8+r/iVqufb33EnLs4EU
         /owEx4p7XGM718N4FkPEAqWIYmXjW8S14q64ifQfhsQGr+tCCYf+IlVhBIg6xIn+dKqA
         OZ0sjF0TR4dxd5+H+282obOyTgBYOKI0W63peyaxfOpWlR4NbQVei1/cqFAZezUoeaql
         bfGt/3LE05G+3V7jIj1GEPAA7cFNkfaiuC/urAKOIy8IJvsCGGDMc0uBc6sSn7LdQQLl
         FepA==
X-Forwarded-Encrypted: i=1; AL+hErHnj7aOHWRIGsYd2HWojYCWabpfg+/3MO4Tw8wZ2J03SFrCgb7YQCx4vrqnn3YifNKNxQ9H89ybU4RV+AU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gxyOuQq4dtQ6p+6DdDewKzDRXpfSeWXw4VliaAxEGCOvQPG72
	EbBcr9N7SvfcHIHr6bQOW6X5gXBkiJtrnYJMFqYNTwdrupRpcrXdk3+F65YM4/KVlYasa3ugp7r
	OPYhMnhYe1w==
X-Received: from dyvt2.prod.google.com ([2002:a05:7301:d802:b0:385:6c3c:3ea1])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:d0b0:b0:386:b494:864e
 with SMTP id 5a478bee46e88-3875218f964mr1117406eec.15.1796364687158; Thu, 03
 Dec 2026 22:11:27 -0800 (PST)
Date: Thu,  3 Dec 2026 22:11:23 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204061123.2477233-1-irogers@google.com>
Subject: [PATCH v3] libperf evlist: Update group leader and nr_members in perf_evlist__remove()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

perf_evlist__remove() deletes the evsel from evlist->entries via
list_del_init() without updating group leadership or member counts:

1. If the removed evsel is a group leader, remaining members in the
   evlist keep a dangling leader pointer to the detached evsel whose
   list_head now points to itself. Subsequent group walks such as
   for_each_group_evsel() in evsel__group_desc() then spin in an
   infinite loop.

   This can be triggered directly on hybrid x86 systems (for example,
   with cpu_core on CPUs 0-15 and cpu_atom on CPUs 16-27):

     $ perf stat -C 0 -e '{cycles,duration_time}' -- true

   The parser regroups this into '{cpu_atom/cycles/,duration_time},
   cpu_core/cycles/', __perf_evlist__propagate_maps() removes
   cpu_atom/cycles/ because its CPU intersection with -C 0 is empty,
   leaving duration_time->core.leader pointing to the removed
   cpu_atom/cycles/, and evlist__check_cpu_maps() hangs forever in
   evsel__group_desc().

2. If the removed evsel is a non-leader group member, its leader's
   nr_members is never decremented, leaving stale group sizes.

Update perf_evlist__remove() to dissolve the group (making each
remaining member its own leader with nr_members = 0) when removing a
group leader, decrement leader->nr_members when removing a non-leader
member, and reset the removed evsel's leader and nr_members. Dissolving
rather than promoting a remaining member avoids promoting a
non-perf_event_open PMU event (such as duration_time or user_time in
'{cycles,duration_time,task-clock}') to be the leader of kernel or
software events, and avoids losing leader-only metadata such as
group_name.

Add unit tests in tools/lib/perf/tests/test-evlist.c covering direct
removal and empty-CPU map propagation removal for both group leaders and
group members.

Fixes: f7e36d02d771 ("libperf: evlist: Fix --cpu argument on hybrid platform")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Changes in v3:
- Guard the leader dissolution evlist scan with evsel->nr_members > 1
  (matching perf_evlist__nr_groups()) so removing standalone evsels stays
  O(1) instead of O(N) (Sashiko).
- v2: https://lore.kernel.org/linux-perf-users/20261204011714.1956940-1-irogers@google.com/

Changes in v2:
- Dissolve the group (setting each remaining member's leader = self and
  nr_members = 0) instead of promoting the first remaining member to
  leader, avoiding promotion of non-perf_event_open tool PMU events to
  leader of kernel/software events and avoiding lost group_name metadata
  (Sashiko).
- Update Fixes: tag to f7e36d02d771 ("libperf: evlist: Fix --cpu
  argument on hybrid platform") (Sashiko).
- v1: https://lore.kernel.org/linux-perf-users/20261203221656.1581722-1-irogers@google.com/

 tools/lib/perf/evlist.c            |  17 +++++
 tools/lib/perf/tests/test-evlist.c | 114 +++++++++++++++++++++++++++++
 2 files changed, 131 insertions(+)

diff --git a/tools/lib/perf/evlist.c b/tools/lib/perf/evlist.c
index c1c5b0684eed..2344fa942140 100644
--- a/tools/lib/perf/evlist.c
+++ b/tools/lib/perf/evlist.c
@@ -188,8 +188,25 @@ void perf_evlist__add(struct perf_evlist *evlist,
 void perf_evlist__remove(struct perf_evlist *evlist,
 			 struct perf_evsel *evsel)
 {
+	struct perf_evsel *pos;
+
 	list_del_init(&evsel->node);
 	evlist->nr_entries -= 1;
+
+	if (evsel->leader == evsel) {
+		if (evsel->nr_members > 1) {
+			perf_evlist__for_each_evsel(evlist, pos) {
+				if (pos->leader == evsel) {
+					pos->leader = pos;
+					pos->nr_members = 0;
+				}
+			}
+		}
+	} else if (evsel->leader && evsel->leader->nr_members > 0) {
+		evsel->leader->nr_members--;
+	}
+	evsel->leader = evsel;
+	evsel->nr_members = 0;
 }
 
 struct perf_evlist *perf_evlist__new(void)
diff --git a/tools/lib/perf/tests/test-evlist.c b/tools/lib/perf/tests/test-evlist.c
index 10f70cb41ff1..1403e04ae212 100644
--- a/tools/lib/perf/tests/test-evlist.c
+++ b/tools/lib/perf/tests/test-evlist.c
@@ -20,6 +20,7 @@
 #include <internal/tests.h>
 #include <api/fs/fs.h>
 #include "tests.h"
+#include <internal/evlist.h>
 #include <internal/evsel.h>
 
 #define EVENT_NUM 15
@@ -571,6 +572,118 @@ static int test_stat_multiplexing(void)
 	return 0;
 }
 
+static int test_remove_group_leader(void)
+{
+	struct perf_cpu_map *cpus;
+	struct perf_evlist *evlist;
+	struct perf_evsel *e1, *e2, *e3, *evsel;
+	struct perf_event_attr attr = {
+		.type	= PERF_TYPE_SOFTWARE,
+		.config	= PERF_COUNT_SW_TASK_CLOCK,
+	};
+	int count;
+
+	/* 1. Direct removal of a member and then the leader. */
+	evlist = perf_evlist__new();
+	__T("failed to create evlist", evlist);
+
+	e1 = perf_evsel__new(&attr);
+	e2 = perf_evsel__new(&attr);
+	e3 = perf_evsel__new(&attr);
+	__T("failed to create evsels", e1 && e2 && e3);
+
+	perf_evlist__add(evlist, e1);
+	perf_evlist__add(evlist, e2);
+	perf_evlist__add(evlist, e3);
+	perf_evlist__set_leader(evlist);
+	__T("wrong initial group size", e1->nr_members == 3);
+
+	perf_evlist__remove(evlist, e2);
+	__T("removed member leader not reset", e2->leader == e2 && e2->nr_members == 0);
+	__T("leader nr_members not decremented", e1->leader == e1 && e1->nr_members == 2);
+	__T("remaining member leader changed", e3->leader == e1);
+	perf_evsel__delete(e2);
+
+	perf_evlist__remove(evlist, e1);
+	__T("removed leader not reset", e1->leader == e1 && e1->nr_members == 0);
+	__T("remaining member not dissolved", e3->leader == e3 && e3->nr_members == 0);
+	perf_evsel__delete(e1);
+
+	perf_evlist__delete(evlist);
+
+	/* 2. Leader removal via empty CPU map intersection in propagate_maps. */
+	evlist = perf_evlist__new();
+	__T("failed to create evlist", evlist);
+
+	e1 = perf_evsel__new(&attr);
+	e2 = perf_evsel__new(&attr);
+	e3 = perf_evsel__new(&attr);
+	__T("failed to create evsels", e1 && e2 && e3);
+
+	e1->pmu_cpus = perf_cpu_map__new("1");
+	e2->pmu_cpus = perf_cpu_map__new("0");
+	e3->pmu_cpus = perf_cpu_map__new("0");
+	cpus = perf_cpu_map__new("0");
+	__T("failed to create cpu maps", e1->pmu_cpus && e2->pmu_cpus && e3->pmu_cpus && cpus);
+
+	perf_evlist__add(evlist, e1);
+	perf_evlist__add(evlist, e2);
+	perf_evlist__add(evlist, e3);
+	perf_evlist__set_leader(evlist);
+
+	evlist->has_user_cpus = true;
+	perf_evlist__set_maps(evlist, cpus, NULL);
+
+	count = 0;
+	perf_evlist__for_each_evsel(evlist, evsel) {
+		__T("dangling leader pointer", evsel->leader != e1);
+		count++;
+	}
+	__T("wrong evlist entry count", count == 2);
+	__T("removed leader not reset", e1->leader == e1 && e1->nr_members == 0);
+	__T("first remaining member not dissolved",
+	    e2->leader == e2 && e2->nr_members == 0 && e2->idx == 0);
+	__T("second remaining member not dissolved",
+	    e3->leader == e3 && e3->nr_members == 0 && e3->idx == 1);
+
+	perf_evsel__delete(e1);
+	perf_evlist__delete(evlist);
+	perf_cpu_map__put(cpus);
+
+	/* 3. Member removal via empty CPU map intersection in propagate_maps. */
+	evlist = perf_evlist__new();
+	__T("failed to create evlist", evlist);
+
+	e1 = perf_evsel__new(&attr);
+	e2 = perf_evsel__new(&attr);
+	__T("failed to create evsels", e1 && e2);
+
+	e1->pmu_cpus = perf_cpu_map__new("0");
+	e2->pmu_cpus = perf_cpu_map__new("1");
+	cpus = perf_cpu_map__new("0");
+	__T("failed to create cpu maps", e1->pmu_cpus && e2->pmu_cpus && cpus);
+
+	perf_evlist__add(evlist, e1);
+	perf_evlist__add(evlist, e2);
+	perf_evlist__set_leader(evlist);
+
+	evlist->has_user_cpus = true;
+	perf_evlist__set_maps(evlist, cpus, NULL);
+
+	count = 0;
+	perf_evlist__for_each_evsel(evlist, evsel)
+		count++;
+	__T("wrong evlist entry count", count == 1);
+	__T("leader nr_members not decremented", e1->leader == e1 && e1->nr_members == 1);
+	__T("removed member not reset", e2->leader == e2 && e2->nr_members == 0);
+
+	perf_evsel__delete(e2);
+	perf_evlist__delete(evlist);
+	perf_cpu_map__put(cpus);
+
+	return 0;
+}
+
 int test_evlist(int argc, char **argv)
 {
 	__T_START;
@@ -583,6 +696,7 @@ int test_evlist(int argc, char **argv)
 	test_mmap_thread();
 	test_mmap_cpus();
 	test_stat_multiplexing();
+	test_remove_group_leader();
 
 	__T_END;
 	return tests_failed == 0 ? 0 : -1;
-- 
2.56.1.915.g69d5ec7298-goog

