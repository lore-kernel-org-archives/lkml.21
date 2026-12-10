Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892895;
	b=MXEFHx82P5VwuAH1WaTqzefsa0Vjg0UYHrOlJ4kxBKelBCx3F6ycb+HgEBaWb3/9ugAk
	 NWByO0BQVUkLxqf/BUchse3ZYPm6nFNYBDIm0M+KdLsT0jsP/uA2hlBwLj3+vjj9ST//e
	 hSVuF2H4CyxnKoQ5P1grH4e91M+Kl3NJMOYcaEGDwklhDRUDrUfWY1sjGXGi+3vv87tMM
	 jGqudfG34RrVFOKnUrikuLVwYPun7pextQUoTmqPRMj7XglG0P+Hp4XsXrCwduDgDCK8M
	 yWOqEiQVgiQRYQO+WwBtDSFnBGaMyauDbQriMvptX6oY6Pnuh8+sZb8Bfyy3wUOF+oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892895;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=FdKn0P+hfGzWH9DKmQNIKpZP74Fz/Wu1KKpG8kGQ4m8=;
	b=RlYTRYoT/uNBRtri2wnP1N7iBU/dMwdLasoIcCrH8dDNW0RKUeqUiL3UsEMYsyIWoVDD
	 loLwl/19QzmQXrtcgX9cWH7REy7cT+oGgGLkUNJmZE7vYPOzz7YL4JTi240D+IQl0SLv5
	 YMhFmYyOpVWJbGZAYJGPLY7Lz7plh7jjfdRKVtsxzRGAXecP8ZEyEL/IvwOSWFYUUiZ4w
	 OKfYKRYC1NC0jQYaGe76ndnB6lrqpx19pk3GvXeFWNnkSKHtrKanihrtNBVOFu6TMh+Y7
	 wCXn8T+eKuxb7+WJIO9eYBO/gB2/AKZTmDE8GQViHRGtabFGmXF2LvIOLOFbxumQ9eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PQnQft7C;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2omDBYaB;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B108C60A2634;
	Thu, 10 Dec 2026 08:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B108C60A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PQnQft7C;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2omDBYaB
Date: Thu, 10 Dec 2026 08:54:51 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796892893;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FdKn0P+hfGzWH9DKmQNIKpZP74Fz/Wu1KKpG8kGQ4m8=;
	b=PQnQft7CgnOjE7jo/dXjxZ/Fmmf/nOX8c/335o0cY3Gi1p3U8uyMskgEeeuQ13jhLTUK/d
	NzvmRjB4kTVI2QroOd6eGvE43rVqlIMF3+GXlbpHByzAylOq7zSIk10w0V7VrC2E5eBmew
	dy0NR36y2y1ITOZZhRoh2gaIopCx9311Q0rrCUDl0CrgkUrMzEqL4dG2x6lwQe3V6j6e0j
	QETbXla1rdtdt/ojvJvxKi+g5oZFzysCTUP/Q0iX0mFrfpveHIbzVBUboSw6FvNDhTS+AI
	uX1mmCHd8aES/kEqLw9VXSgP7lqmpmD+/wa0EAQF/G8m5L7kOZ1/f+/Q46YXsw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796892893;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FdKn0P+hfGzWH9DKmQNIKpZP74Fz/Wu1KKpG8kGQ4m8=;
	b=2omDBYaB5arQf+UaxFhLeWPhZlyTHDXmeK3pStsNhD1oHHa+LVBRY6hfmYfNrbK5uchTwm
	WXsH0XiTF/kfGbBQ==
From: "tip-bot2 for Weiming Shi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: perf/urgent] perf: Robustify perf_ctx_{dis,en}able() vs EVENT_FLAGS
Cc:  <co+6bf73c6ff8ad908c@bugs.sh>, Weiming Shi <bestswngs@gmail.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261208112650.GU2668564@noisy.programming.kicks-ass.net>
References: <20261208112650.GU2668564@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179689289150.2286038.12824466012082408610.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/urgent branch of tip:

Commit-ID:     d4cfe088dab780abde3a00e0ae9c34a143aedfda
Gitweb:        https://git.kernel.org/tip/d4cfe088dab780abde3a00e0ae9c34a143a=
edfda
Author:        Weiming Shi <bestswngs@gmail.com>
AuthorDate:    Tue, 08 Dec 2026 12:26:50 +01:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Thu, 10 Dec 2026 09:30:02 +01:00

perf: Robustify perf_ctx_{dis,en}able() vs EVENT_FLAGS

It is possible for the perf_skip_pmu_ctx() filter conditions to change between
perf_ctx_{dis,en}able()), causing an imbalance in perf_pmu_{dis,en}able()
calls.

Therefore mark the state on disable and keep iterating the same set until ena=
ble.

[peterz: rewrote everything]
Fixes: f06cc667f799 ("perf: Optimize perf_cgroup_switch()")
Reported-by: <co+6bf73c6ff8ad908c@bugs.sh>
Tested-by: Weiming Shi <bestswngs@gmail.com>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261208112650.GU2668564@noisy.programming.kic=
ks-ass.net
---
 include/linux/perf_event.h |  2 ++
 kernel/events/core.c       | 29 ++++++++++++++++++++++++-----
 2 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348e..aa8ce4f 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -972,6 +972,7 @@ struct perf_event_pmu_context {
=20
 	/* Used to identify the per-cpu perf_event_pmu_context */
 	unsigned int			embedded : 1;
+	unsigned int			disabled : 1;
=20
 	unsigned int			nr_events;
 	unsigned int			nr_cgroups;
@@ -1016,6 +1017,7 @@ struct perf_event_context {
 	 * nr_active, and the list:
 	 */
 	raw_spinlock_t			lock;
+	int				disabled;
 	/*
 	 * Protect the list of events.  Locking either mutex or lock
 	 * is sufficient to ensure the list doesn't change; to change
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 629ecee..ef2a0e3 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -807,20 +807,28 @@ do {									\
 	___p;								\
 })
=20
-static bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_ctx,
-			      enum event_type_t event_type)
+static inline bool perf_skip_pmu_ctx(struct perf_event_context *ctx,
+				     struct perf_event_pmu_context *pmu_ctx,
+				     enum event_type_t event_type)
 {
+	if (ctx->disabled) {
+		WARN_ON_ONCE((ctx->disabled & EVENT_FLAGS) !=3D (event_type & EVENT_FLAGS)=
);
+		return !pmu_ctx->disabled;
+	}
+
 	if ((event_type & EVENT_CGROUP) && !pmu_ctx->nr_cgroups)
 		return true;
+
 	if ((event_type & EVENT_GUEST) &&
 	    !(pmu_ctx->pmu->capabilities & PERF_PMU_CAP_MEDIATED_VPMU))
 		return true;
+
 	return false;
 }
=20
 #define for_each_epc(_epc, _ctx, _pmu, _event_type)			\
 	list_for_each_entry(_epc, &((_ctx)->pmu_ctx_list), pmu_ctx_entry) \
-		if (perf_skip_pmu_ctx(_epc, _event_type))		\
+		if (perf_skip_pmu_ctx(_ctx, _epc, _event_type))		\
 			continue;					\
 		else if (_pmu && _epc->pmu !=3D _pmu)			\
 			continue;					\
@@ -831,8 +839,15 @@ static void perf_ctx_disable(struct perf_event_context *=
ctx,
 {
 	struct perf_event_pmu_context *pmu_ctx;
=20
-	for_each_epc(pmu_ctx, ctx, NULL, event_type)
+	WARN_ON_ONCE(ctx->disabled);
+
+	for_each_epc(pmu_ctx, ctx, NULL, event_type) {
+		WARN_ON_ONCE(pmu_ctx->disabled);
+		pmu_ctx->disabled =3D 1;
 		perf_pmu_disable(pmu_ctx->pmu);
+	}
+
+	ctx->disabled =3D EVENT_ALL | (event_type & EVENT_FLAGS);
 }
=20
 static void perf_ctx_enable(struct perf_event_context *ctx,
@@ -840,8 +855,12 @@ static void perf_ctx_enable(struct perf_event_context *c=
tx,
 {
 	struct perf_event_pmu_context *pmu_ctx;
=20
-	for_each_epc(pmu_ctx, ctx, NULL, event_type)
+	for_each_epc(pmu_ctx, ctx, NULL, event_type) {
+		pmu_ctx->disabled =3D 0;
 		perf_pmu_enable(pmu_ctx->pmu);
+	}
+
+	ctx->disabled =3D 0;
 }
=20
 static void ctx_sched_out(struct perf_event_context *ctx, struct pmu *pmu, e=
num event_type_t event_type);
