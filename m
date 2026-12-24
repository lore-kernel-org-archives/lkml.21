Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122519;
	b=cpo/OO6tPIngQP0m89B8XRavd0Bwy7TbIDcRrFuVwFzwyVyjgNT/ICRc3hYpZbBZwniZ
	 eW1r9uc5oE8k3XJRanO4CCUrXclC75O2DlJGUQbWCzA1I1mXyVaYxw/OAVi7N9RhJ0hoI
	 bP7P4rVAvj6fYTtpdUXQdJiRH8yk7cc6EyW6c2GG1J+4CwFVUELro/aXQvKmqsehTlqHf
	 4lhMNLpYAMEIgRucv52aeyb8AEJPEH1IZJcPjrrMMgQlADtRfjyYLqq1/XwzTrW6cGS+D
	 5yVNVXeAj5KbD2TQNJPN8VhZUz2ARJ0TclwLL3SmWOv7A+qdbL3Jgc2fUINng6Hy+Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LSaH0YFS5Dk3VihGN0PiGiGodBzICi0hgmaigr1Fgec=;
	b=AywKF3XKEUeefMIT2pXnvOjScf7eV0MArE+y6rsm95n7MVcGH8zVwthvB/OBVAG8DwN8
	 vuPzqf8o3BB0YBc55Wz+IqkbwNcL+4BFDDG47AibrU/wael5ahtH6667mgg087Op1Uk5a
	 TkEQeKib2B/c0PPuk//kP/bKrUM/62/x/QD4pWY5xKYbKdtXzm6VKcWHNTJrCSaGY9d0E
	 af2Ho7292O8yyHIso9WmJeGD+a3+GIdKGjhTrCS3hqssuSWrSDQ8ZJ6Jb+Obs6VXdSFyR
	 qur4LDHnI8XNdDxoIYb9moXhKOKk2ecwuK8BoyEPzQfNdcE5gcUP/yVy3MrFLhucsYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vc4Gbh1w;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E128F606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E128F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vc4Gbh1w
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so15297475e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798122517; x=1798727317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LSaH0YFS5Dk3VihGN0PiGiGodBzICi0hgmaigr1Fgec=;
        b=vc4Gbh1wJZOq/4hj/r6S77ekYTKdExNZowUkWUkUdXeTocoU+StpeyBnXvElt5mzKS
         rmNL31kukbBDnFDNoaqXzGLijfag+x+tEAMB8PR3aav1hiaa4DtNw4rxjfi/7CDgxqlt
         dwVFPVcQmBMGy3LI9do4TpeDQZ+WQowyfoEaHrET3E3yhjDtIpoSEAr02XLfUlnhG10g
         XiOPd80G7w5J+bqpXTw4qnsv/eyc0D9pBfjejNn12yTI3bPGltZNS9oLKZDonNsHHcSR
         xql69NX0L5BSYYlhEJ+ahGVh87ftbar3bHSCwQGwroqF2OoJmMkP3ED7TyV3fTKXD4kQ
         hDqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122517; x=1798727317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LSaH0YFS5Dk3VihGN0PiGiGodBzICi0hgmaigr1Fgec=;
        b=o25WO3pwVJ+PUBISBig1tmUEtDmHGFNztbQyqp3TEUE6YdDCDzo6vo9cbYuelNrlfN
         iPZdeGkqVHUB2oZUhy5xQnDs82R23Ie0HkPXrgvBbsW1ZHReqwQ27fVdLrlMzgdBtKmP
         t0dZFobs9SFv/GfPP/jaz8qTjQ9CcXtKes2WbKRnGF7mvwkp4Jsmn/GiO+kTdmW5nNW8
         XsZoxARwS0otZOUPVZcw8Q07vohxgEOX7i8ZnI0lbYbwoWX+fXuNdBzLTEpgAWHzR1c1
         yx/lHqEqbpE5i3eDOaiCk5rvw0jT/rccccXg3GA2UZIKfONqyWttKxKwFoAovYMO+XGx
         5nng==
X-Forwarded-Encrypted: i=1; AL+hErEFkiD4E4+YiPzq0JWD81T6C5KEYZ8FKqkoBTIDFd8220HRIB3cESgTPhV2V60wjfYMi7JZfg4q+yl+LSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMFRAJeiDwfjRPMNLtcd7Q4wpRVfJWZiT3wv/vIsJ3Fz/DFHKf
	Js+E03qcRhyEltnNQzucEfOUaNtiZQIBbhP+IH7Ho0wDu5lU+R1mbZU=
X-Gm-Gg: AZFdTZfWqdoBPwLdIj9dxTFc0EeDo2/kITpUvH/KLMxRnkOZETeLtchWT1tifSUrynb
	RB3Hp/fhX6lgs4BQjX7mP8acHDn1xa4x46GOXK/wi93AaX6maAXFaTgIRBD0VVNacIO74wKqqO8
	CmCI/4/+uny4bekz1nnYv4Jp57GcWDEl7rgHiDNAn8zuLMiMPzTjGpAzh8LP1Bf4yw3dVXDS6DR
	4V3oFbBqYvCHqi/Qjuhbh7E9DuU/R5vA6D40aPvpO1dV9SinAuXr2VuudAup5TVrrfc4I0ujTzu
	V1c2M5zvXi6A9cecD3R5oNFt1xdPUVc1dQ/c/jf0ciYs9t00rLI8QX+ORrTEtvOsg9iQ0KiJ5kX
	ISRUg9puwDr1gStntpu2tpcLPb0iMclU20RtW/N+sWBBbeMD3Yi80kDeCkexPA0hozAYifyaw3C
	NQreCr1JfYU6CYw/qMI+lzqeHo/ac5Uj1Qg2l1P3/LDzoLd4SsL0lfa4QiuMyf0AHLc5zWvXff7
	/4Eu5r3oj9+2PVYJCbYw/FzuXGBNwh3YggMdpg6lxrylCAD+4zOXcv0oEjzuwq99eNrDC2oDzTL
	VWlCIjJBpvr5JCCAv79xCRVgoV96CFwXvPKp
X-Received: by 2002:a05:600c:c8f:b0:4bd:c862:b810 with SMTP id 5b1f17b1804b1-4bdcf8a0abbmr155186905e9.13.1798122517331;
        Thu, 24 Dec 2026 06:28:37 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm6314309f8f.2.2026.12.24.06.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:28:37 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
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
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH 2/2] perf: Fix use-after-free of ctx->task in perf_event_addr_filters_apply()
Date: Thu, 24 Dec 2026 14:28:27 +0000
Message-ID: <20261224142827.762700-3-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224142827.762700-1-tristmd@gmail.com>
References: <20261224142827.762700-1-tristmd@gmail.com>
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

Reload ctx->task under ctx::lock and hold a reference across the
function.

Fixes: 375637bc52495 ("perf/core: Introduce address range filtering")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 kernel/events/core.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index ab9334b2847d0..deb2d2a9a7970 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12190,18 +12190,28 @@ static void perf_addr_filter_apply(struct perf_addr_filter *filter,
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
 	 */
-	if (task == TASK_TOMBSTONE)
+	raw_spin_lock_irq(&ctx->lock);
+	task = ctx->task;
+	if (task == TASK_TOMBSTONE) {
+		raw_spin_unlock_irq(&ctx->lock);
 		return;
+	}
+	get_task_struct(task);
+	raw_spin_unlock_irq(&ctx->lock);
 
 	if (ifh->nr_file_filters) {
 		mm = get_task_mm(task);
@@ -12240,6 +12250,7 @@ static void perf_event_addr_filters_apply(struct perf_event *event)
 	}
 
 restart:
+	put_task_struct(task);
 	perf_event_stop(event, 1);
 }
 
-- 
2.47.3

