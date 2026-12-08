Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717621;
	b=uCRyOR0UAr0p3PxR+Ln8gzxabXP9Wl1Np3FO4iOoO080iN3rkylkodM1Bb/xo4F+JI3v
	 kjBK6uNq3H6+YWzcw72bxeLMlJlZlPew9jFznTn/823taMhyCuq6Ybe2Od+F8n+ksnbeB
	 uRDRgv7P98c/4HqiUjKjDDGx1MxBkqJZqhm+qEGQi/jCyrRPI3bxe5Oi4eYbYXQbT27zD
	 3aA2n7JFosEFPfk6gK6zN4ud4N/DjBPJJxykPSAJkKBFMbsrFW9Rh0LHWjI3p7zCjkE5N
	 4Uvc4uJzelF31tP+yyykOlsBthUds+gxCgEWVipOUx7M9s7z+sgQJ6JHIAqmkwSIM3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JhuEN4le1YIwj6reaRmPl7RkkiK5jmrRWaHXTXxaGTI=;
	b=ViUXZ4zbAwQ6nkfQnSV8HfoGo8dbLr5p1z28KMsCRf94up/ODMBi8eIMVdF5vwl1zexM
	 Pg3KmVBM/rdP4EfbBHINSGiL2AhiIck1oyFaoh+73In/sVAnERJlMb3eCJyUNr529buSE
	 xiDPuhJ9YDlUuOnndp+2yd/L5tQcjP0phlDtr+0XMLQE94UX1oBafoIfXAXxFc3k995zs
	 IofxYIgAJSY1CoE8oAWKEYueXNzS1HQ0yfYLEX7VX9E2GC3vHw9Ud//h46bt3Hgu9fV2d
	 TNoaSU9TyBIjtXrfko107fI6bbO1vQfCv6GH3F1yV6DJyO/xUB9Yb6B4ZSiEQ4/oJbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0DZxV+6;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3C8606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C3C8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0DZxV+6
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so5733725eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796717619; x=1797322419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JhuEN4le1YIwj6reaRmPl7RkkiK5jmrRWaHXTXxaGTI=;
        b=V0DZxV+6csH18bgOWZCDfgH2mbp9a+1V3DYWmYjOeDEf521HeYOvuMmRvS/zDbWvG6
         Yo1kkBdVJY9YUAzdvCxo1UuUmCUnQDpL7jDoBF3aFWiLw4dBOY/3QK/64cY12kvmZkGB
         t+Tsv9FnF0c5vkNYX5EB97HbNdQ/dLQsi+L5uKHIDdKtXvnonpXpNDfyG/5bQIe8iTr4
         mfkjDd11mM139iUuxklf/JYRwe8zpkyoBoU2I0x6aMTy+YEN2/A9fqvKqJZcgkRTpis9
         TxbLmCG3rb6E8hJXg/PQ1RFWuW/qjbeI+Oix9gwAAqjYoHu3T5cFikiNeMnumJJZNlmn
         tEPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796717619; x=1797322419;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JhuEN4le1YIwj6reaRmPl7RkkiK5jmrRWaHXTXxaGTI=;
        b=eo1gLod9Wqo0OrIeIuN6lEJ4KnTH3EJrDO25Dn14QdJGAp27E8OIF5J0Jx0SRMHrPb
         2TNmLQ7URlJClHu8JGJjs2KtMna1RBbMrRUSZst2HNt3a+hfFHTF7OHGRUl9H8QGRBj1
         asT0VKcJCAyh/7cM/ClMMvKx2H9Md6yv6Y3g2eKhOMBY/ky505XNoxCVLLqCAHqkY8Bp
         Uf6QXksbBVt9937S7Xmc7CPQAxhIX8Zjfo1tTimWsZ2iyegerhxRhX9IsnzSzUidc4yA
         5opftmeNNM6GYCG8jY6uBhrjGtSYVLwJfUWjAPSZxtKjbNxqx5rdeKrIJaDIltLbmXik
         K0Ig==
X-Forwarded-Encrypted: i=1; AL+hErHyAa0LRiUfzEn47sDCuBIkEz8oc5nEVxfhfIQnY3Gpd9nAqULS0802zNz2uOJCHt4ac7yEphsmPj3YOwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhAWb4lCEKDgMiZj++Y2sEOWno6HA0HjEOZGOnAVgmPuEU3tl8
	luQfJWs4C/nJnncTcioPx0C5xzHTGmIZo37GdMVq8IKFCBZ3TakpdhXi
X-Gm-Gg: AZFdTZfJ0+dJ2ilAtEcvHxoTGfx/44P2Zk66VsxI1SnRA+it60FVv8zk311QqwhI4nG
	RDpLIvC2Q7dgcO25h/FSH+JSl9wwM0xxETYlnrg26EkiYGBe3fFmNbzq1itKcDAXMO+m3C3LR03
	OqRW1ujVs6cTCbz125gnRm7ioZUfNcYh9omhR0c+LfY4emvtV3n/jHZrLganhAjKN/r7/JmMHjF
	S0PRz0BLCFn0DEZtcs4M7n70S27fYo/+Tupxq55PWelmMQMN2FD5c44KalOAgwPyn6IFw4u/nAI
	zu80G74Ju2gfki3LwPoT1ccuF/D55p8PMvmoy3PRBERq56GBNhhAn+wsrWAfm1KxO9iYJEJ6gx7
	KVl+ap6xGdQuXWy6hl8UBju1ZOqbXDnPBg+rEFHEB037jgFbGALdVZJefjRcKJDlSjVEZHQpdJ6
	dEhgtDpw/BC1hTQp63CTLLbb5K+2iCibnRkoYbZeMN3eBMePG+qywDp8U8m5Am0LqnOwpBTf+3a
	9P0KIIYRm1jO1gkHzfc/E9MWfgXz/VtoEL8orVHIRkl3qzEXmfKbtkI91x+Zk+XOnlARcEnsuE7
	UWnS1yvsX5kBzu60thyw8MtG+a1sZsT07GTNFD7hDmN6Wxk5hAa3MXk69u9jpBD/PHW1wBrutsO
	xUi1nKICO2wEl6J5iH8rdj34=
X-Received: by 2002:a05:7301:5157:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-387521cab7fmr11677509eec.27.1796717619087;
        Tue, 08 Dec 2026 00:13:39 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm49535037eec.12.2026.12.08.00.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:13:38 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org,
	co+6bf73c6ff8ad908c@bugs.sh
Subject: [PATCH] perf/core: Snapshot cgroup pmu_ctx set across perf_cgroup_switch()
Date: Tue,  8 Dec 2026 00:11:52 -0800
Message-ID: <20261208081151.347658-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

perf_cgroup_switch() brackets ctx_sched_out() and ctx_sched_in() with
perf_ctx_disable() and perf_ctx_enable() using EVENT_CGROUP, where
perf_skip_pmu_ctx() skips any pmu_ctx with !pmu_ctx->nr_cgroups. Inside
that bracket, perf_cgroup_event_disable() can drop pmu_ctx->nr_cgroups
to 0 via event_sched_out() consuming event->pending_disable or
merge_sched_in() disabling an inactive pinned cgroup event. Subsequent
EVENT_CGROUP walks then skip that pmu_ctx, leaving scheduled-out
non-cgroup per-CPU events inactive and leaking pmu_disable_count. On
x86, a later active hardware event never gets hw.idx assigned by
x86_pmu_enable(), so x86_pmu_del() accesses hw.idx == -1:

  BUG: KASAN: wild-memory-access in x86_pmu_del (arch/x86/events/core.c:1818)
  Write of size 8 at addr 1fff88806c829440 by task cgroup_pmu_test/129
  Call Trace:
   x86_pmu_del (arch/x86/events/core.c:1818)
   event_sched_out (kernel/events/core.c:2503)
   group_sched_out (kernel/events/core.c:2536)
   __perf_event_disable.part.0 (kernel/events/core.c:2724)
   event_function (kernel/events/core.c:320)
   remote_function (kernel/events/core.c:96 kernel/events/core.c:76)
   ...
   event_function_call (kernel/events/core.c:157 kernel/events/core.c:348)
   perf_event_for_each_child (kernel/events/core.c:6529)
   _perf_ioctl (kernel/events/core.c:6751)
   perf_ioctl (kernel/events/core.c:6768)
   __x64_sys_ioctl (fs/ioctl.c:52 fs/ioctl.c:598 fs/ioctl.c:584)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

Mark each disabled pmu_ctx in pmu_ctx->cgrp_switch during
perf_ctx_disable(), do not skip it in perf_skip_pmu_ctx(), and clear
cgrp_switch in perf_ctx_enable().

Fixes: f06cc667f799 ("perf: Optimize perf_cgroup_switch()")
Cc: stable@vger.kernel.org
Reported-by: <co+6bf73c6ff8ad908c@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
 include/linux/perf_event.h |  1 +
 kernel/events/core.c       | 13 ++++++++++---
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef..c6a375f70154 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -972,6 +972,7 @@ struct perf_event_pmu_context {
 
 	/* Used to identify the per-cpu perf_event_pmu_context */
 	unsigned int			embedded : 1;
+	unsigned int			cgrp_switch : 1;
 
 	unsigned int			nr_events;
 	unsigned int			nr_cgroups;
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac78e..2c2b9ba7a0ba 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -810,7 +810,8 @@ do {									\
 static bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_ctx,
 			      enum event_type_t event_type)
 {
-	if ((event_type & EVENT_CGROUP) && !pmu_ctx->nr_cgroups)
+	if ((event_type & EVENT_CGROUP) &&
+	    !pmu_ctx->nr_cgroups && !pmu_ctx->cgrp_switch)
 		return true;
 	if ((event_type & EVENT_GUEST) &&
 	    !(pmu_ctx->pmu->capabilities & PERF_PMU_CAP_MEDIATED_VPMU))
@@ -831,8 +832,11 @@ static void perf_ctx_disable(struct perf_event_context *ctx,
 {
 	struct perf_event_pmu_context *pmu_ctx;
 
-	for_each_epc(pmu_ctx, ctx, NULL, event_type)
+	for_each_epc(pmu_ctx, ctx, NULL, event_type) {
+		if (event_type & EVENT_CGROUP)
+			pmu_ctx->cgrp_switch = 1;
 		perf_pmu_disable(pmu_ctx->pmu);
+	}
 }
 
 static void perf_ctx_enable(struct perf_event_context *ctx,
@@ -840,8 +844,11 @@ static void perf_ctx_enable(struct perf_event_context *ctx,
 {
 	struct perf_event_pmu_context *pmu_ctx;
 
-	for_each_epc(pmu_ctx, ctx, NULL, event_type)
+	for_each_epc(pmu_ctx, ctx, NULL, event_type) {
+		if (event_type & EVENT_CGROUP)
+			pmu_ctx->cgrp_switch = 0;
 		perf_pmu_enable(pmu_ctx->pmu);
+	}
 }
 
 static void ctx_sched_out(struct perf_event_context *ctx, struct pmu *pmu, enum event_type_t event_type);
-- 
2.56.1

