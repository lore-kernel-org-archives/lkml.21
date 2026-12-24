Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143539;
	b=bH7C+gm8ACOQdtUebmwM8lGG6Z+cJJe8uEQl+8cHJkZkhEdRM9T5AE9Pb71afTUW/uod
	 iM0ARY7zg4EAZ/uWCLjEofs8O95bIcxW1+HsYVGgPt6HgHcJf/+YzqVr9vdsgntXfrXLP
	 w+Mt03tieX5Orow4mZl8K7yGSTh4dPSjURce6tcMq5NrsacdI+sLxH/HrdX4erRgrtve4
	 AuDiqip5/ibDy0QJDhz8srePxHoZKc6qCDtVXB2AcH+1RudIS6jkOiPf3X8LF2wnA34pt
	 IlWL2rhDVZoURPDD6txx8pBiZ+d/+D8z+zMWzzMODlN6CWZ4Qt8IEpyCs4Lrc5CZ33A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T4tCCarJbSflkGX+TBbePAim6V6ktpyg8RaWb2mBpUc=;
	b=M0iXiStD1vPlh4HKh7TBO4KSw3ktbgVOzjrSNspVlldsIR9kmmPiUeDbsqmrhaSuTm7z
	 3Y/cYXZ/4KoV3p+AU882W9LKVzDuMJ5P1pmx3ipzuQPYSDvu8DX6wUIYDq915jDzItk+S
	 CN79aWavlan9V1PurX8cAFuy4rAPlYmE8ummBMAuTtWuNfSq/pnsfU4rVC+A1qM0TrTIf
	 UDggJpXq45GxKBxA0urfhSQlXAAIGOmtj+XiKEDWwWwojTe8Q16rA22wp1Ea4Ha5ePI5+
	 af4KkbLD0PkGF2q1tgu+/ELsjTGpnlPSxzGOpvJeovp41TOrP5MJxQYkZwmgBJqI6/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l/xGwx25";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7011606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7011606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/xGwx25
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so2005057f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798143537; x=1798748337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4tCCarJbSflkGX+TBbePAim6V6ktpyg8RaWb2mBpUc=;
        b=l/xGwx25J8WAYwwLNwuF9s1JNFRIHt897cITySong+3uA1YoVLfNOD24R4r/rJrPBh
         nUnma/gpO/41HJZtdpADey5hQCkCgr+SX1ANVET4QMkzLfU18ubUXc7W3zwt9hxN2G0Z
         JirkWDkJiyzg9bRMYt2UXjep2XU8A6n868Fqin2zcOwIXhOnnFdEY4ES9u+iFEbk5BTF
         N6oQuv5XimIlXzwN/h25A+QU3yC1NgRzfTmEHn64wSmLpGMk0MWN+OIOMyVZOyHYL2Bd
         DGigEO7jdKO5bbgy29eDgKhJA4COy8TO9DQtzeVSPITYHiYLuhue7EERXLyOuEGyqbzY
         vTBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798143537; x=1798748337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4tCCarJbSflkGX+TBbePAim6V6ktpyg8RaWb2mBpUc=;
        b=MJE2RUTIoO2+e0AyQSd0cJBIEnJrF8x3juUS5RZ1eQ+diU+LQVzC/Sd6pctAD/C2BF
         fKx27sxgfcWwFq/V5NrQPHaY2e3OvefeNrxrFIYDV3r1OkulsbgrqIz4JO9i4QJ2ysFO
         Rvr/2OJfpcK1yDmFV/4509uU296ySHpxCDVCMGwQbxRRUO/Fjmth6YeTFKvmOuovmprA
         hgzenXG3rBn/+jURk+5Gz46Km3+KGP6bWtW1RItWJXIt3OQ0YdbsJgtwf9M9YbCNPrSh
         m8MpNwgtalv1/Iv4AuUTI+fyGIgJ+ScuU2mEs6JsyXk4rURNoMBcbpvTGFlt3HfACSTx
         FWfQ==
X-Forwarded-Encrypted: i=1; AL+hErGXGka4GAyU1nmOxcIsqmp09njvi8bFvI9DLQajpl1JhzCUrLL2VydqU208sp8SIKaSaCZ/PFudQYgPMvE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZt1lQr1QKDpfrb4Mds6qCB8OMcvkZYACb4yUY1/oG7B4wSzbr
	jhYnmMDwWA5cO+lZQAcYqTJaMaiRH1Ko1bWBMYluPfCNntBgrucORk8=
X-Gm-Gg: AZFdTZfDMiMiHygcbZZIJPVwWUYFjGneTyN9KqjsyVg0Z1Db9uXnAe9Oktz4/Zpl9vR
	ihIZ78jy5Oxcie8PzH79LntJHzMuy1P/vjxXuskxuXLXVroI7KeA0CE8KkZpV4bhH1l/uYmvRoe
	VmaIHMsNMOmN+voU12vf3Ab2qzEkokcgzy/rlVDX8Oxc0Ked7g6uo2nIAqX9J5novtclXgra4xp
	F9qDoP3se8nauK6Zcnt/FQp7ibt4uZgCTXmvDnyJUJcxlh27lVWVpyOpMb0tV91rpDKizQL2JZ1
	d0Elsczty+cN0xDdBP4XjhuYFQuwBPdBNNrzmECb3AVo3aCMXtBJclYjsUcaZKNW6o6vuNV8Nwd
	yF5nHUznsS65Dc+o1mVZUtmzv+GMPczcifHrCtDoeGz3HQuGFxVs4nHQMABcSbwhUdWlcc6qOjP
	uELPV/V0oEy6swJJX26SZp5p5VN2a0kdg8YFckU/k+pGWVvakg3OyX1XYF7jhTLMaI439lyhg4z
	/sU8kL2NXlOu6uXcMZPL1MtjZGjajXy5Q7GEBiizhkYKOOhk0hG9yDonRLIeiJfAek6y6gTcpdU
	H2U3Mv20IV0xO1z/gHUDt219QGPYZMUttWBC6DvaNfkEG9HufT53bNz4ug==
X-Received: by 2002:a05:6000:2383:b0:4ef:d4dd:44a6 with SMTP id ffacd0b85a97d-4effbcc1efemr17537287f8f.30.1798143536975;
        Thu, 24 Dec 2026 12:18:56 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm37489017f8f.30.2026.12.24.12.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:18:56 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2 2/2] perf: Fix use-after-free of ctx->task in perf_event_addr_filters_apply()
Date: Thu, 24 Dec 2026 20:18:46 +0000
Message-ID: <20261224201846.3749435-3-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224201846.3749435-1-tristmd@gmail.com>
References: <20261224201846.3749435-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

perf_event_addr_filters_apply() reads event->ctx->task via READ_ONCE()
without taking a reference, then passes the pointer to get_task_mm()
which locks task->alloc_lock and reads task->mm.

The same clone-context-swap race described in commit 6f85bca6e8f03
("perf: Fix use-after-free read of ctx->task in event_function_call()")
applies here: perf_event_context_sched_out() can reassign ctx->task
without ctx::mutex, and the original task can exit and be freed.

CPU-wide events have ctx->task == NULL (not TASK_TOMBSTONE), so guard
all task dereferences: skip get_task_struct()/get_task_mm() when task
is NULL and let the existing !mm path handle the restart.

Reload ctx->task under ctx::lock, hold a reference when task is
non-NULL, and release it at the restart label.

Fixes: 375637bc52495 ("perf/core: Introduce address range filtering")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 kernel/events/core.c | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index ab9334b2847d0..0224cd1863651 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12190,21 +12190,34 @@ static void perf_addr_filter_apply(struct perf_addr_filter *filter,
 static void perf_event_addr_filters_apply(struct perf_event *event)
 {
 	struct perf_addr_filters_head *ifh = perf_event_addr_filters(event);
-	struct task_struct *task = READ_ONCE(event->ctx->task);
+	struct perf_event_context *ctx = event->ctx;
+	struct task_struct *task;
 	struct perf_addr_filter *filter;
 	struct mm_struct *mm = NULL;
 	unsigned int count = 0;
 	unsigned long flags;
 
 	/*
-	 * We may observe TASK_TOMBSTONE, which means that the event tear-down
-	 * will stop on the parent's child_mutex that our caller is also holding
+	 * Reload ctx->task under ctx::lock and take a reference.
+	 * perf_event_context_sched_out() can swap ctx->task without
+	 * ctx::mutex when contexts are clones, and the original task
+	 * can exit and be freed.  get_task_mm() below would then read
+	 * freed memory.
+	 *
+	 * CPU-wide events have ctx->task == NULL; guard accordingly.
 	 */
-	if (task == TASK_TOMBSTONE)
+	raw_spin_lock_irq(&ctx->lock);
+	task = ctx->task;
+	if (task == TASK_TOMBSTONE) {
+		raw_spin_unlock_irq(&ctx->lock);
 		return;
+	}
+	if (task)
+		get_task_struct(task);
+	raw_spin_unlock_irq(&ctx->lock);
 
 	if (ifh->nr_file_filters) {
-		mm = get_task_mm(task);
+		mm = task ? get_task_mm(task) : NULL;
 		if (!mm)
 			goto restart;
 
@@ -12240,6 +12253,8 @@ static void perf_event_addr_filters_apply(struct perf_event *event)
 	}
 
 restart:
+	if (task)
+		put_task_struct(task);
 	perf_event_stop(event, 1);
 }
 
-- 
2.47.3

