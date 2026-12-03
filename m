Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334773;
	b=lHtzsepIEsAmjV1wFShhAUkLPmO7L1XNOQlnC1BfSboTitBm9Myn+58s++KQsys6UcgN
	 T55DHIewDZvKgkYO7K94d05HohbJ9SSoRwgq8dlasVelWW+68kwpEHnxZTabyAWa5Rdbw
	 rnLUU1j6BS9rtOrhO0GCGA6IM24NQpSFFiqecVGznm4F3ARlmo2GAoHQZv/AXHxJx5HG3
	 BLpJcZNiTQhaALyleaaK6nizU7F0UaaGO7dKxsGtezKsGUQThzMniJ2BnNJQTjP3lRLuQ
	 Mz9ueUR2Uy7jSmj+VjnNsv62Q3dxGr6ZUUEQbN8svsm2e5I9+RSGBJ8IjWlQEzoAerQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=c5jJwj+xWR4fw6w+OmT1SShs7m3spiFfShT1umHiGYA=;
	b=n1asmAjm2q1fIWmghHNl8GawjKPfTj47sOxXuuFTC5V6ZSwSM3mqlPLikSZPxaBV4Il3
	 K2PtL37BORxFfvmWgI/f5yvN+99iRcchPafXq2Fa6xr1iOC3opB2FiGntxbx7HEVqzbLq
	 ZZwPic0KCW3McQbfWhbzrlbrcXpmwuaH2D0NR9omP1An9mEwPSXGNI3ZhbCbt4S4s6bwR
	 5oMetEodoeez1ws9hSEOJhXO3mMY3w0b5HsoXy9I4aZi1X2Zy2MBQjb7x7u8tra6OTX/g
	 f7nuNHUB6dlryGrJmn3B0XsfZRdElB7WJPbmhOu7mcHij4aft3Rb+5o2sOq88CgYcqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SqkpU3Dp;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4311C606A6AC
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4311C606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SqkpU3Dp
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso86941eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796334771; x=1796939571; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c5jJwj+xWR4fw6w+OmT1SShs7m3spiFfShT1umHiGYA=;
        b=SqkpU3Dp7+OJ+eKk7edoup7vjTikQvCvfQZ0V100B+ov5oX3lgbknq6ffu9S7kKVuR
         rJg5byZ3wXwOb9i0jqJObBIP2PfWvjvsWSVvbveiCZCokb/I0Y350AyZFeKBhSjgeNm0
         zpBwZf3V+ya1/tohEjPgSBxHgYrnlA9lttLUBjlwym0HDVNAXRoGJyWot9TvQrq2wTWM
         qdIVTp5eh8EJdV2ngrJfSo8qzdZ2H6ihgQ4g+OG+mmCzPuaqYE72K/8CsofCawAd0OCP
         7Yp8GWy5KTonwuiGcRHzbD/REPLZKC1LqwTyMeJ/iYflg/UnQCrh05Dnllk7WkCRIzYb
         YMXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334771; x=1796939571;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c5jJwj+xWR4fw6w+OmT1SShs7m3spiFfShT1umHiGYA=;
        b=Mn5X/5YXswkqeyybF4o8M7tLK9BsvRrvIrK+WYlvbt13lJb1xPfaVd2tFLq0UftMdT
         WrYVKajQWgxbzl5kgzdOJe5EaWbJU6nrJ4kF5waggAenxgge5st3qwEfS/Mc9s4e45CY
         nPlIk8B+XLp2gflT48iFj90U7aL9FcCJiWo/cmCaZwRmQ8i74iSyoftHfak/3uWbVrSF
         e0Qp3A+Xy6Tb3g+2tOxGBg3os9qejLpURBVK3l8MqDpslcYK9+Ow86G7oMQsz8lbt/8M
         Z07WB9FhAOzE7Kq/lsmCBl9kEpsnjPO4C6z2LdbVeoFyRpz4CLTNxi5EF9cA5+Q/v3+i
         i5rg==
X-Forwarded-Encrypted: i=1; AL+hErFuv7+jawzdLOvky3iGmOGD0ev3Cxxj0tIDCcThHPiuf/xZokmb0ANuwj4xoNOx6Nxy4tCx5lsht/Fj2zo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/u52+nv5zgim9v8m9BvACwQcb84e167w6zWeOnplNtl3Ru5xBn
	LqmoMfI9KyD1wV8PGb0wwCvjP2Z6UJqLe4KRXYgmHjvn04lT2PFdIDYaDTFBGLIUevM9v9dxg+B
	gYRpgRCV9MA==
X-Received: from dylq9.prod.google.com ([2002:a05:7300:5989:b0:387:4468:72c7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:60c6:b0:387:47d9:aa0e
 with SMTP id 5a478bee46e88-387521e2745mr119997eec.31.1796334771034; Thu, 03
 Dec 2026 13:52:51 -0800 (PST)
Date: Thu,  3 Dec 2026 13:52:19 -0800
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
Message-ID: <20261203215222.1392035-11-irogers@google.com>
Subject: [PATCH v2 10/13] perf bpf-filter: Fix bpf_link leak by using PERF_EVENT_IOC_SET_BPF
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

In perf_bpf_filter__prepare(), the unpinned filter path attaches
skel->progs.perf_sample_filter to each FD(evsel, x, y) using
bpf_program__attach_perf_event_opts() and ignores the returned
struct bpf_link *, leaking the allocated struct bpf_link_perf and its
BPF_PERF_EVENT link fd.

Furthermore, bpf_program__attach_perf_event_opts() is designed for
callers that transfer ownership of the perf_event fd to the returned
bpf_link: when bpf_link__destroy() is called, bpf_link_perf_detach()
unconditionally disables and closes perf_link->perf_event_fd. Because
evsel->core.fd owns FD(evsel, x, y) and closes them in evlist__close(),
destroying the returned bpf_link would double-close the perf_event file
descriptors.

Fix this by attaching the program directly with
ioctl(FD(evsel, x, y), PERF_EVENT_IOC_SET_BPF, fd), matching the pinned
filter path right above it in perf_bpf_filter__prepare(). In the
kernel, PERF_EVENT_IOC_SET_BPF takes a reference on the BPF program and
_free_event() -> perf_event_free_bpf_prog() automatically detaches and
releases it when the perf_event fd is closed. This also avoids enabling
the event prematurely, allowing pe_opts (.dont_enable = true) and the
LIBBPF_CURRENT_VERSION_GEQ(1, 7) guard to be dropped.

Before (built with EXTRA_CFLAGS="-fsanitize=address"):
  # perf record -e cycles --filter 'period > 1000' -- true
  [ perf record: Woken up 1 times to write data ]
  [ perf record: Captured and wrote 0.024 MB perf.data ]

  =================================================================
  ==51328==ERROR: LeakSanitizer: detected memory leaks

  Direct leak of 1568 byte(s) in 28 object(s) allocated from:
      #0 0x7ffbe76ef24f in calloc (/lib64/libasan.so.8+0xef24f)
      #1 0x625df7 in bpf_program__attach_perf_event_opts (tools/perf/perf+0x625df7)
      #2 0xbeddc0 in perf_bpf_filter__prepare util/bpf-filter.c:507
      #3 0x8f3def in evlist__apply_filters util/evlist.c:1421
      #4 0x44bbcf in record__open tools/perf/builtin-record.c:1469
      #5 0x453f9e in __cmd_record tools/perf/builtin-record.c:2594
      #6 0x45dadb in cmd_record tools/perf/builtin-record.c:4427
      #7 0x5df56b in run_builtin tools/perf/perf.c:383
      #8 0x5dfa0e in handle_internal_command tools/perf/perf.c:436
      #9 0x5dfddc in run_argv tools/perf/perf.c:480
      #10 0x5e0333 in main tools/perf/perf.c:581

  SUMMARY: AddressSanitizer: 1568 byte(s) leaked in 28 allocation(s).

After (built with EXTRA_CFLAGS="-fsanitize=address"):
  # perf record -e cycles --filter 'period > 1000' -- true
  [ perf record: Woken up 1 times to write data ]
  [ perf record: Captured and wrote 0.024 MB perf.data ]

Reported-by: Namhyung Kim <namhyung@kernel.org>
Closes: https://lore.kernel.org/linux-perf-users/20261020053226.55936-1-namhyung@kernel.org/
Fixes: 56ec9457a4a2 ("perf bpf filter: Implement event sample filtering")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf-filter.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/tools/perf/util/bpf-filter.c b/tools/perf/util/bpf-filter.c
index 72e83ac1d6a4..506414e5c407 100644
--- a/tools/perf/util/bpf-filter.c
+++ b/tools/perf/util/bpf-filter.c
@@ -40,6 +40,7 @@
  * The 'dropped' map is to keep how many samples it dropped by the filter and
  * it will be reported as lost samples.
  */
+#include <errno.h>
 #include <stdlib.h>
 #include <fcntl.h>
 #include <sys/ioctl.h>
@@ -423,16 +424,8 @@ int perf_bpf_filter__prepare(struct evsel *evsel, struct target *target)
 {
 	int i, x, y, fd, ret;
 	struct sample_filter_bpf *skel = NULL;
-	struct bpf_program *prog;
-	struct bpf_link *link;
 	struct perf_bpf_filter_entry *entry;
 	bool needs_idx_hash = !target__has_cpu(target);
-#if LIBBPF_CURRENT_VERSION_GEQ(1, 7)
-	DECLARE_LIBBPF_OPTS(bpf_perf_event_opts, pe_opts,
-			    .dont_enable = true);
-#else
-	DECLARE_LIBBPF_OPTS(bpf_perf_event_opts, pe_opts);
-#endif
 
 	entry = calloc(MAX_FILTERS, sizeof(*entry));
 	if (entry == NULL)
@@ -501,14 +494,13 @@ int perf_bpf_filter__prepare(struct evsel *evsel, struct target *target)
 		goto err;
 	}
 
-	prog = skel->progs.perf_sample_filter;
+	fd = bpf_program__fd(skel->progs.perf_sample_filter);
 	for (x = 0; x < xyarray__max_x(evsel->core.fd); x++) {
 		for (y = 0; y < xyarray__max_y(evsel->core.fd); y++) {
-			link = bpf_program__attach_perf_event_opts(prog, FD(evsel, x, y),
-								   &pe_opts);
-			if (IS_ERR(link)) {
+			ret = ioctl(FD(evsel, x, y), PERF_EVENT_IOC_SET_BPF, fd);
+			if (ret < 0) {
+				ret = -errno;
 				pr_err("Failed to attach perf sample-filter program\n");
-				ret = PTR_ERR(link);
 				goto err;
 			}
 		}
-- 
2.56.1.915.g69d5ec7298-goog

