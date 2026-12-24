Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116893;
	b=iwPgbxSGVhyBivpFB9NAsp0G9jT319o8AVzZfd/3xbNZSA9ngdiv3wqAIyQMdyEmqk9I
	 g9aadgn8+mqZXYVmFVzG/Ea7OOYjgX9LCoowKi2xhUn9kYtT/Kk+PaVRGmilFpyBB3ISi
	 u+L83NTVjHHjdGR+tsni2UKKAULBhy4m8N3+JsDFbhIVZ6a3TFmSDAKJWvTtP0/jAryF8
	 acMdmk+0+IlQi9VMgzh73BXXF9eoZT0t7xqsYOB5a0LnpbbUFha2EQYi+DijFzGv3BqKx
	 tv2McU+VXoEVMn6lpo9CwbbmSs/zocG8Di8SHr/BhomKLQ+jmy4Wid3jj5CXfVdgNGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WqD/+pvbAMu9xJr+DjKoXkgthLvBGxYZEYY1Qq/odK0=;
	b=c0UhWrpV4Df9BaUnR2AFmldH/ZiRv0yPnhNcYf/YPSGzGVLvXNEMePk53RSuTmFxZ6/f
	 rx5hOssMrOPOQkvzD8bONYh+4WcK8uvr2pAZgLUJ1cCxEkMmhXA8VEjh1cPMXNtIWeFSZ
	 YgBY6uKwF0v4ezeSrAFwFirae+rSB0wOta0lAF5Osa0+xuVKVlUEO2a/azt4U4/xjpx4C
	 g6Z5enMEtnJYMXnHEC8np+7b7nJgGabMeiBj7nLD4sLwc4HFbn+1GFLNOmKUNcFs1FGIq
	 aY4LiG4cLzfwmtNWrGLsgGiRBvr2Z60iF/OIOhcyPzUlQuhqOvU0c82MJTu9VU+rEgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMYxuQX0;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E7B606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E7B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMYxuQX0
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so2171287a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798116892; x=1798721692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WqD/+pvbAMu9xJr+DjKoXkgthLvBGxYZEYY1Qq/odK0=;
        b=wMYxuQX0JLKGeeTkXEvubQWY101Ib2wF5VKKFHztcWp6ejJQTl3HyWLhZ6fBv8I3a2
         1Asb8qXaoHiZ/tcPrqjlfw3MWaeVRh3/57d4WPxk04rFhidvaLOE7G4mqkbpwqMJZSPR
         A5oKrfKi9lZAHh4RHLh94iPQ4C1O0Ajmqp1UXDywuFwTwOCPN358+tRgBnss+eWlvXar
         afNuFK/49I22LQDjascHw/EOW8CCsGzz7l76+dJtHgY76Fg/m71u8JaSRmip3oq/IA7z
         bl+VXqp5+9Z1MeHhvVmqq+0ZGEhSRt1EG1oVUrIi1+2XHJGpJE9ZYmd2RtaZU0zBq+GZ
         cmlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798116892; x=1798721692;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WqD/+pvbAMu9xJr+DjKoXkgthLvBGxYZEYY1Qq/odK0=;
        b=Z+qKe36lIfL+3AAFVE1repFBgru/yIP5nnIvVrnmLB9t7tOLIBtFC9mZT7ekydacrY
         D5oSa3alEfMbbvVUa4ALcjvb2RRzi6rEaJbS4fzR7wqXoOyY1bqUht9W571PbjS22TX6
         dc7itpKDyCAwmPBJSt65gPDPvfqDyuLAV5oun1sC5N8kSBe6XvCClMHVi7railusnSQF
         83FZJ1q2/kDtTcqqYzdNqQGpcDvczukqdl0IIQebww+aPxLOByD+wexyQiL338239PPR
         rq+zYYOBRs7ooFtHV4GlLxIZXYBKiggoKbiOdcuVw9lCZc8UutILHPPicbFWvGttDVJ/
         eLfQ==
X-Forwarded-Encrypted: i=1; AL+hErG4VkfmshnBE2i1f+hIMGxSo0gvy2Ool24zCc45lhZHkL5pHMSC03+m/anFcQwZYN7UtIsbFNsPeHDpXeE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIg/Eref+h4BbC9dGdFa8gfDrD5BfdJzZIzsGARpt7Kag2vNIf
	HPHU36rHZqninLByN1OQJK1HLMm1HgA5K71pkS7ud3X173lSpKm+RWM=
X-Gm-Gg: AZFdTZfnnLCuOd/KZt+7hv62TrD2VOZqxSUVBfgoZrN7jpn6dOJYxW/rr8H9NfKc7Ty
	NwtfwlErG7NfNT7Iz8xCgFh2pGyI18tVpxA4a27UJE6J20kyVLbt1Xgg4kt4GBfLhLPrw1xz1OM
	aorJwSKhQ/Nls/bsEzXlfMx1O2r7XY03cu31GaRm/iuIVCb0/fPobyIRiXuYE9XaR/A3R2Apona
	DVKr7OZJkTdhmuDy0xgjepN/Rv6XHuWWHBck5IadHDcjVCWzEg14LVpsSPfnLI8RUF+pR9s8XyQ
	6lAPDlgaxjPNEMAGrldSuHSMyAvQn/EA6TXyJjofkgjllB5RxwBq91Qpgm/52Ixt3Jrq6/p76Xm
	R2hPPp4dBABFgm6B+jmS5TE1iOh7JcRYhOFOWujvLZLqpL8GPdHtKZc5aJ7gQwpDSoSrJ57lPu3
	EuA8aYbFplexO61LGwMVMVDtAJM6QUxPkbPnLNcIJ3EWwAk7UpGc2EOBr5pFOLHrLbxrS1UZ2aT
	oYOqP++8bZjXlM1XUuDcZofmuLjbOQON2X7Q5R7vN9ok+LecBbWp5TSaELps3Wj84sVbbpjToR2
	jCpNeYdyBs7+UxB+XKZeiNUyz5tJwGkqlYpzt5PZybkGcV7TrFFYmiJjs6Ypq5gvgsHHyS4CzMK
	cLdBqrF+0lD0LB6ziWzX2PN3bNTiQMRzbdg==
X-Received: by 2002:a05:6a21:32a3:b0:426:6fcc:cfaf with SMTP id adf61e73a8af0-430d7d51b75mr8965266637.0.1798116891980;
        Thu, 24 Dec 2026 04:54:51 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a24bsm13635282a12.5.2026.12.24.04.54.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:54:51 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf/core: Fix use-after-free of event->pmu_ctx in inherit_event()
Date: Thu, 24 Dec 2026 21:54:46 +0900
Message-ID: <20261224125446.1463728-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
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

inherit_event() looks up the PMU through the original parent event:

  pmu_ctx = find_get_pmu_context(parent_event->pmu_ctx->pmu, ...);

That event can belong to an ancestor of the forking task, and fork only
holds the ctx::mutex of the forking task itself. When perf_event_open()
moves a software group to a hardware context at the same time, it first
drops the references on the old pmu_ctx and only later, after all
siblings have been removed, sets event->pmu_ctx to the new one. If a
grace period ends in between, fork reads freed memory:

  BUG: KASAN: slab-use-after-free in inherit_event.isra.0+0x6eb/0x7c0
  Read of size 8 at addr ffff8881015a8300 by task exploit/156
   inherit_event.isra.0+0x6eb/0x7c0
   inherit_task_group.isra.0+0xe3/0x3d0
   perf_event_init_task+0x3a9/0x7e0
   copy_process+0x232e/0x9430

Only drop the old pmu_ctx once event->pmu_ctx points to the new one, and
read it under RCU in inherit_event().

An unprivileged user can hit this if a hardware PMU is available. My
reproducer (I can send it to you privately) triggers it within seconds on
commit 19ccdec18fd3 with KASAN, in 3 of 3 runs. With this patch, 5 runs of
100 to 110 seconds were clean.

Found with an LLM-assisted code audit.

Fixes: 4b9ce6719606 ("perf: Make sure to use pmu_ctx->pmu for groups")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 kernel/events/core.c | 37 ++++++++++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index d9fad65..db89064 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5387,6 +5387,22 @@ static void put_pmu_ctx(struct perf_event_pmu_context *epc)
 	call_rcu(&epc->rcu_head, free_epc_rcu);
 }
 
+/*
+ * Move @event over to @new. The old context may only be dropped once it can no
+ * longer be reached through event->pmu_ctx: inherit_event() looks at the
+ * original parent event without holding that event's ctx::mutex.
+ */
+static void replace_pmu_ctx(struct perf_event *event,
+			    struct perf_event_pmu_context *new)
+{
+	struct perf_event_pmu_context *old = event->pmu_ctx;
+
+	get_pmu_ctx(new);
+	/* Pairs with the READ_ONCE() in inherit_event(). */
+	smp_store_release(&event->pmu_ctx, new);
+	put_pmu_ctx(old);
+}
+
 static void perf_event_free_filter(struct perf_event *event);
 
 static void free_event_rcu(struct rcu_head *head)
@@ -14487,12 +14503,9 @@ SYSCALL_DEFINE5(perf_event_open,
 
 	if (move_group) {
 		perf_remove_from_context(group_leader, 0);
-		put_pmu_ctx(group_leader->pmu_ctx);
 
-		for_each_sibling_event(sibling, group_leader) {
+		for_each_sibling_event(sibling, group_leader)
 			perf_remove_from_context(sibling, 0);
-			put_pmu_ctx(sibling->pmu_ctx);
-		}
 
 		/*
 		 * Install the group siblings before the group leader.
@@ -14505,8 +14518,7 @@ SYSCALL_DEFINE5(perf_event_open,
 		 * reachable through the group lists.
 		 */
 		for_each_sibling_event(sibling, group_leader) {
-			sibling->pmu_ctx = pmu_ctx;
-			get_pmu_ctx(pmu_ctx);
+			replace_pmu_ctx(sibling, pmu_ctx);
 			perf_event__state_init(sibling);
 			perf_install_in_context(ctx, sibling, sibling->cpu);
 		}
@@ -14516,8 +14528,7 @@ SYSCALL_DEFINE5(perf_event_open,
 		 * event. What we want here is event in the initial
 		 * startup state, ready to be add into new context.
 		 */
-		group_leader->pmu_ctx = pmu_ctx;
-		get_pmu_ctx(pmu_ctx);
+		replace_pmu_ctx(group_leader, pmu_ctx);
 		perf_event__state_init(group_leader);
 		perf_install_in_context(ctx, group_leader, group_leader->cpu);
 	}
@@ -15105,6 +15116,7 @@ inherit_event(struct perf_event *parent_event,
 	struct perf_event_pmu_context *pmu_ctx;
 	struct perf_event *child_event;
 	unsigned long flags;
+	struct pmu *pmu;
 
 	/*
 	 * Instead of creating recursive hierarchies of events,
@@ -15134,7 +15146,14 @@ inherit_event(struct perf_event *parent_event,
 	get_ctx(child_ctx);
 	child_event->ctx = child_ctx;
 
-	pmu_ctx = find_get_pmu_context(parent_event->pmu_ctx->pmu, child_ctx, child_event);
+	/*
+	 * The original parent can live in another task's context, which can be
+	 * going through move_group; see replace_pmu_ctx().
+	 */
+	scoped_guard(rcu)
+		pmu = READ_ONCE(parent_event->pmu_ctx)->pmu;
+
+	pmu_ctx = find_get_pmu_context(pmu, child_ctx, child_event);
 	if (IS_ERR(pmu_ctx)) {
 		free_event(child_event);
 		return ERR_CAST(pmu_ctx);
-- 
2.43.0

