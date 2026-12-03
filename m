Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334766;
	b=FNlJ25cN1rOUaogKhw0Umt81bsGOz/Kzi5mutPSgzaH8IuJo3tDtKfsPKnn2Jin9Guhx
	 05hFJUZac5O22pD44jorKMOLXM3fcTPNMmDr4TCcGJodDPq08v8JiX+Bv9l0II4xolrnh
	 gKP9dO2wI/gPo+rFeDaQiXHlHc3xATL2J5fXxMYbadj/kr+ewHDSldwhRGn/VRcrjw0FJ
	 WdFfH/4zf/DuUz+d3VfOWO/aN7aUwkdUh5ITrRdfe2FYvOzzkxrgew3OQSW/4s6h2wAbx
	 XpnIcCX32QFcg33btP7Du5lzwhfm47ztxq1lE0cpEQN5+MU7GjnV1nX6BZXAbBE247g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=r0vLOaSclTajvXkJfP8yIA0aMRpdNVF27twqg3ONeSY=;
	b=z/ODD5Andt0VMkdkFRdbvK8whA+8hKZM9oAxBSsEpyfhfOfbQHuo/HNL2+EVbrybKRd0
	 f52MZf6Lc7tZHZTHcYrm33xA16xGIhNt8Bupt8HLp89DwDNd/gN4uYdCVQ2KDPQBD2J31
	 FA6V2G27oTX6SCr4jUCfsUyz1pPO2t3mQZo/f/sQuJ3T/muSGkX5d6YmiQQXBtXSPuiTM
	 +6x0gNDMO8qttoKxs3BjdhO6w/B1OaEdvmMr1exwkcdvQC9pGjee5bMDjBF4fNUs6lWV/
	 5FQS3cYNJMwXRmmzQCDqH4nqg1cLqyTMeXx9/3REzJ+IYMyFu/kRJAEfIax7nlNh2CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U4kAd24z;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21941606A6AE
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21941606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U4kAd24z
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so424765eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796334764; x=1796939564; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r0vLOaSclTajvXkJfP8yIA0aMRpdNVF27twqg3ONeSY=;
        b=U4kAd24zOtKvgRu5B2gimj/1zmp1m0Yydbi69qVbwaZxojAOnQ25pkBUpjcazPhRUZ
         ocfsrd1vsl8gKIPboOMjgKqNuXz3oLFbIwYfn8jPKcpUMiTWbb3G721bRnHg5onTqeqn
         uDMnuIzhzfISiJDAKH+vRIom8egX0OaPdDip8qla4TL1c9OuK2sxKeVuCINaij9Lx30C
         aH5pct0QUlCZRKl2Do9w8NwJn6pEqAPOUTqsTT94G2BnlRgQvHonL5s7/edur/y3ybMG
         Nuv16wabC5Hr1wi0dlJ8BZ90y2Y/gOeKN76FuhJbYelTBc/QoqSJb0JNk0wLAF0qCueE
         /sxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334764; x=1796939564;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r0vLOaSclTajvXkJfP8yIA0aMRpdNVF27twqg3ONeSY=;
        b=05FNoB4/2crBv9w/47P06oGQJ3+8cQaav6198O+9DrqIYol3Hgvyyjidnc/yq3KjTP
         NyCqhQG2QelyzpopZRBrw6+UhpACo+IpkTsD4tdGaXbAUAbbdgIEgfTS8vNdOI3AqoUj
         m1vDoBg5lzAflwWle4Dcu0BpcjcK96NPt5Xku7nvKfhtp1oLhnW7STg/hGFaEyjGytCG
         yAXuFWbocNdlwCK7POz8c7N8jU7YWFJ2V1MMWD6CZHHx+haWo2OodYu3L+I++/I1po0d
         BsEWEfh6vetySt5i7pZvGYfxMIeUfdit9zDWQbMeGzXQ5YhxhwvRK62j+D1N+qQMhzwA
         uNyw==
X-Forwarded-Encrypted: i=1; AL+hErFQo8AC/9oc8kgOzwtJ8WUKEra3dke1UyKLg+jqAzyzseB6CotIuYfCNjgcezYoRKYeZdMN90XwjHDv1wM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1+qefinZQ/3jg1RH1IhE+48P5TJ9x+Yy2G/md7HzzGVcSgVxj
	iPzUJ3xA7rwUA3hpLNHD/5dSsk9WU4FccYUnh/2DWPHxbczzbqSdv9rSX3UaiR4BzyqI+25tV7+
	S9uvLTZ+H3g==
X-Received: from dly18-n1.prod.google.com ([2002:a05:701b:2052:10b0:1b2:5589:f43a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b1d5:10b0:1b5:88bc:820f
 with SMTP id a92af1059eb24-1b5d70cee21mr170969c88.9.1796334764046; Thu, 03
 Dec 2026 13:52:44 -0800 (PST)
Date: Thu,  3 Dec 2026 13:52:16 -0800
In-Reply-To: <20261203215222.1392035-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203215222.1392035-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203215222.1392035-8-irogers@google.com>
Subject: [PATCH v2 07/13] perf evlist: Enable tool PMU events when starting a workload
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: Athira Rajeev <atrajeev@linux.ibm.com>, TAKANO Mitsuhiro <takano32@gmail.com>, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, Howard Chu <howardchu95@gmail.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Song Liu <songliubraving@fb.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit 0228a8013de2 ("perf stat: Start tool events when enable_on_exec
is used") enabled tool PMU events inside builtin-stat's
enable_counters() when target__enable_on_exec() is true. Move that
enablement into evlist__start_workload() right before uncorking the
workload pipe so that:

1. Tool events start right as the workload is uncorked to exec rather
   than earlier in enable_counters(), and for all callers of
   evlist__start_workload(), not only perf stat.
2. Non-leader tool events in a group whose leader has enable_on_exec
   set (such as '{user_time,system_time}') are also enabled.

Fixes: 0b18bced5444 ("perf tool_pmu: Make tool PMU events respect enable/disable")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/builtin-stat.c | 13 -------------
 tools/perf/util/evlist.c  | 17 +++++++++++++++++
 2 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index e68168ad67f0..a470e2c0f392 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -510,19 +510,6 @@ static int enable_counters(void)
 	if (!target__enable_on_exec(&target)) {
 		if (!all_counters_use_bpf)
 			evlist__enable(evsel_list);
-	} else {
-		/*
-		 * Tool events are emulated in perf, so enable_on_exec above
-		 * does not start them.  Start them here rather than through
-		 * evsel__enable(), which also walks the members of a mixed
-		 * PMU group; those are not opened here and their core.fd can
-		 * be NULL.
-		 */
-		evlist__for_each_entry(evsel_list, evsel) {
-			if (evsel__is_tool(evsel) && evsel->supported &&
-			    !evsel__tool_pmu_enable(evsel))
-				evsel->disabled = false;
-		}
 	}
 	return 0;
 }
diff --git a/tools/perf/util/evlist.c b/tools/perf/util/evlist.c
index c2402e4791b6..d8aab032b4d8 100644
--- a/tools/perf/util/evlist.c
+++ b/tools/perf/util/evlist.c
@@ -69,6 +69,7 @@
 #include "string2.h"
 #include "target.h"
 #include "thread_map.h"
+#include "tool_pmu.h"
 #include "units.h"
 #include "util.h"
 
@@ -1909,6 +1910,22 @@ int evlist__start_workload(struct evlist *evlist)
 	if (evlist__workload_cork_fd(evlist) >= 0) {
 		char bf = 0;
 		int ret;
+		struct evsel *pos;
+
+		/*
+		 * Tool PMU events aren't opened with perf_event_open and so
+		 * aren't enabled by the kernel on exec. Enable them directly
+		 * (without walking group members that the kernel enables on
+		 * exec) as the workload is started.
+		 */
+		evlist__for_each_entry(evlist, pos) {
+			if (evsel__is_tool(pos) &&
+			    (pos->core.attr.enable_on_exec ||
+			     evsel__leader(pos)->core.attr.enable_on_exec) &&
+			    pos->core.fd && pos->supported &&
+			    !evsel__tool_pmu_enable(pos))
+				pos->disabled = false;
+		}
 		/*
 		 * Remove the cork, let it rip!
 		 */
-- 
2.56.1.915.g69d5ec7298-goog

