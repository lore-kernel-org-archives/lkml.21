Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149470;
	b=S3+QH1HQq9XoPvh110VJE/NqfD6un2URKg3PQfF0nUZv0xwqSuS7UNsD752khWlKf14D
	 IsbmLbYIeVVmgTcElyJ5urQCacpyS8gU6i1ZBX9oqKT3obQfIz8ljYk7MurzsWSMa9OQ2
	 YaDKCzkiuTaqV38aJ+PKL5Fo8Oo1FMdwSA6MD1vmRNhLLSqbLPRWOzehb+8BBfEjtVdcY
	 DkbXrBCpN1nzE13uapcERzIzXKnUu2QJGCn6LMCq4fGmpnB2GPv5kZQtnTqGekfyUAJDN
	 VwJ93dBg/d8ATwAquA9NOVaIMhRh8HwTr/Lojy9tA4ejOivNBTuFcNdJpJ1+/+/D03g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0NI2XAGg93a1aGm1pOCNEAJvIeX8w+/uX/QFX4wCZU4=;
	b=rPvyfqXXY75hGzVrAWqF+cUCh9CirzHdOWx1Mxo/olaCoHNZdkbfYm8PL+4yfdTu08bM
	 2VNlZGZJiwI3Q+Hd802+5QpAKKw3pPwZ5w0S7jmnjjhMryDdwMIMAPZFXdbbTKOrnPZih
	 E6GLSyqp7d863n3cgMcEjGRHYbbKFI2ShsoO7qVcYjKJ2uFM44l0PATctScXX2Lj0ruch
	 LJv77WiFCBx24iYhvUozGC7HjuYlFEbsxOKFLAqfbHUYZb663lyEKj8CDSSIkrkESIpYC
	 1lHEQuweYpQfJVj/NrcEvmCCS6XVqt0S/qfe3pPEiZdqWsMaFoWGMy0pdntjvRbnukQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqOUwRNT;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16736606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16736606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqOUwRNT
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso22290725e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798149468; x=1798754268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0NI2XAGg93a1aGm1pOCNEAJvIeX8w+/uX/QFX4wCZU4=;
        b=fqOUwRNTNCd+ghIGomWoQLnoYIIMRhr6BiePvXV++gAsZhS13g7A6GgczuA7rtzRH6
         3pEuizJsGA+Fq9gdHXxxDGjFSmeL5VmQ9zd7ktfk5GG8KO/sbL16tYeoSqjDx1rPvNOz
         XFiNA2Zj3W8TPcQxiykjDJxWtulxaHTlS1RWUHgJBel2BrMdH1XqfPL/iMRH/2IUFMbM
         /zKXfovH+UQNwQNrhmRycxehPxij9jMK+Si56Y/DSDHb57tVpwu3OHZN6OMDwM7k1NLD
         HOwwI9cDBEi7ZCkGcOGuqoHluleq5H9tZ8nKHkcX520Hf8wlf29ikDtZWg8LVR/5GUVf
         qgPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149468; x=1798754268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0NI2XAGg93a1aGm1pOCNEAJvIeX8w+/uX/QFX4wCZU4=;
        b=TREfMPXaGks8dfvOfKyyvjahj0clSfbx6N6ZpdTBxyhT2bMQOG3bJpvW9Qm/HofV2X
         v1I/Z7Vps7taVMJrweH4zgk8y802V4I0+jwCNj+5NtiIKToqkQpzsTM9L4N6DUX4GbXT
         pXZJwP9vbNrbCTG03nbfv3tp09I+cJgRsREdxZrVNdOJdqCWwfr+ZIHVhSe/jxqZseIu
         t3u2V5w7aAC0yFVTt42zNXKbq/z4x3ejzfllartpRhLVo85Hr4Lu8fWNerTDiKW1RAiM
         tNzWzBiuo0EWwKCIjfTklnz2wuOUioPHfjLpvYonR6Wodd7CvurNXdDJUwAP6ALk6/VB
         Wyow==
X-Forwarded-Encrypted: i=1; AL+hErE/vSu6SjPkjnzstsY4cYPvBg0jAYm9jXFfPLE4vhQQKCwNz+6Ac3F2PzUjBHv/rz3JgeDHscBQte8JTX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6SSKv2qNwk2eOaqTVwmQbyaWmJqmKVV33FvWgG58onmo/J6mt
	Vj6ba83Zo949i5A7KLax8MgD5ryhq6hooPJ+Zj0xJywgoXhNlioM0NQ=
X-Gm-Gg: AZFdTZckv4O38xiqn3dVHpdMaT6rUh4fv4AG7ICn4Y0MbKaiee0sfOKZvB8rla0VXP9
	KkMnvqWOcM42hRWTkytAtt17/erGRUFqZ5p564gJPig2QbfnGDNENo2spWnqMARxFdB8I/6xcWj
	yzclp3WNeBNaWCtCY6jqqXg+7Kz6OZG+7GMTPg6PlVRXiDCUjJCfKRkzbpViqakiGrjU9y0OtZG
	1WIlw34pHnaXj2wL5JHZoaRn0ouA9cs/qE7x0xdbYOGfmCiO6/6CE5mX9I+t3okxhHTHAaYTAuQ
	AhiAyBrHuRaSaQ6LqWNuJ4aC6WtFBsmkJcpfr6zGGhchPn4v2PA8nBhnAYB+5xOSvHXMFcw7OMH
	rq0qk0ApFvHB27YVIlFTLw0pavbrO3ZQPnZ85qq6ERu2eim4vc6RY+UDKKsg8kjH1koDL+HTPZ6
	ItQyuUVI2RC0uk/sIrLFBe6QS0h3wEiH6CJ5IATL6wlhgN6Nq9kC/S0sNM+ohUWsf4lUrHvCqWe
	6reQ0GM6H62oxFAfIH8xaGXuaN+fQGeN75N/hg2DxE++gY9C+BTmkk1NjEjuKU8kA3zz2jHaK9t
	VvO30cQ4DE76cG6CEAMJz2m1GuF3G5ZCh30PfE9qtrRpvmvVta7sJo1WhSE=
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr165985595e9.30.1798149468380;
        Thu, 24 Dec 2026 13:57:48 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm420444395e9.4.2026.12.24.13.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:57:48 -0800 (PST)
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
Subject: [PATCH v3 2/2] perf: Fix use-after-free of ctx->task in perf_event_addr_filters_apply()
Date: Thu, 24 Dec 2026 21:57:38 +0000
Message-ID: <20261224215738.418632-3-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224215738.418632-1-tristmd@gmail.com>
References: <20261224215738.418632-1-tristmd@gmail.com>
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
index 11c0991df8b1f..f9d3ecffc122d 100644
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

