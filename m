Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122518;
	b=lRiFQ1Kf3LcbGwX3garZZsunb1rjK5hWzu6BNY9y1U60RxRhBZpf3H3xXLRARUAHME4T
	 BJ7sM3ZCvWwBBFAxZ9SN5Z8CrTy+MF7P0Z5pe0uFCfpW5FpU6ATQHGCjfLCQD9CAiOlp5
	 Tg78HQVQwSj8p37OpjWM/QlhkMxT8ZiarmBN8Ta32Eo9CJGdc02qAQMLCKNGh5jXgmxv0
	 prlroolMU4A10hNdH8jKiFZU5XUdWslXvi2S5guMn5BlVyMNW755qCCCcF+1Byrk0rQnq
	 WuXYrPX33gnvzSco9KNWL71FRGMglrCK6a7cWGUmtsPrBRY84RNB43E7l8Phoc7Nlxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OBnn3tdhGg0hKj9rwoticIMzdXJtX23xFz9gKRoVPg0=;
	b=VZjMzfocuYyORrDbiCXZ1NGfE7FhkfLOb4TlSOXNooMfogBF9uq49wafftnP6DelbOMy
	 F1x16to60GrYM/NZ7KlzmxcVFwEEZIQJgvLvt1nBwFlxOL/m8Se34nCHcU07h5v4xUTCg
	 3FjjpOhPbyrgbIRGWsRSg8ulIt1zQ9dH7awb5zE3UtjFlD4JlEH8k7dRyXAtD1GIaUBQe
	 xI2+UHNgdkE1FsPpV2rXc8FgqCXZ4ZpAYmqAPV6sBiG6KxKSeut3ow1id3mvykN+arXkH
	 dgfVMz/3mfUOBz9VMZkVUMQTDIYSo32nQLRgUO1gDf4zVz0omCYakiRJSJyFuzNdKfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9Lp7fz6;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FCA606A32A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92FCA606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9Lp7fz6
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so22974445e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798122517; x=1798727317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OBnn3tdhGg0hKj9rwoticIMzdXJtX23xFz9gKRoVPg0=;
        b=p9Lp7fz6U5LWbjYBzRvGc6W2cTYLFeUHXmywhvSkPhdm4IT2zN2xQbVPES+cijR3ye
         3gqLUGHmY/qTqzFCy/sdgQGdMqJJG6nE2+npIM091rDI/Xz+oEstmub09gixoVgIiIwa
         ZX2CSz5DVX5FnXIAxZHbR4o+GT4YnGoc1KT7iCdzSudpMlqA/l4gty6ci1K+HVfx3d+b
         g59DdIHwj/wPJKdk0i8TcqFz8eevU4CLWjj7pyME3yIADvaG+T/XqgkRfata4iIOeL0F
         3iYvvvpna7toVeJEE8DN8H3YOSkLPX4OJuCIBsL9eU4tObMiVnW/5y3C93aHlycYZtaE
         9j2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122517; x=1798727317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OBnn3tdhGg0hKj9rwoticIMzdXJtX23xFz9gKRoVPg0=;
        b=m6bzATT+/2t3iAhBrAG090gOs/m/IJipBe8anwKdJarCH3in4qd0pOaUUsdjNDm+QR
         TThpZxjvqpl/VRN0ZXX8hVL4rpu69KtVK0NUV2vMd4xMATOIbw9RlYRhi+4IyTEsfXv8
         fJTwj5kIyaE162b5Fg+mCbZezw+u4tcY7fxwbj8kOwF0nrVGrm/NZfUcIwUkco79PDFt
         TDIhNKTTwRSubydv/RQTYu9AC0zqq8U4SUfdTJYRAY/CjGJjh3NM6Xz9IQ3PK9cZ2S6D
         W22U7YgyrogGlj9J0l1g9bB2tv3na2NJxXkMIASj2rQPgIVYhMGmTurhuEJwdhHjAuzX
         U2fQ==
X-Forwarded-Encrypted: i=1; AL+hErEF3gNd7VgicthHfczNV7sVONnI35wL/JVKDn9o3jUTdq7JRzIL70uspMydRAGbmVylcuOgGsoxn8m/j7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRbeX29eE1BRHA9xzrLeuq53fqYSdja4FFoDggGe9E+wcC2Ln3
	xwtRDs963XDNweQUTgP/q6rKkiCOs0sotDKnLhlw3sscfC+qCog5zkI=
X-Gm-Gg: AZFdTZe9udYlWNlirb+AQ/GVnTv5zzwA9pG31a+uCBtzMlcq7AvZe1a3jeXkgzeHiXg
	yhH3fFfHNPyQgRkM9eSdbLiZ3TxtL+w9CmCvXvzzb4huW99tUhhebtF8Gu296jJaWLM3BU11pbC
	hv2OqFwEuCRClEYafHYhrlAwR7NjVIa/w/odeGZ8PbSVuc03+JtDlx4lAQTwo2ezYa969gse3RJ
	hrmBubtZiBUd/ckxhnkn7mn2csIKYq3UuaYGInZPyQwRPsG3jqUrSDOULW32rS3V9PIBe2g04Bq
	pzkFkwZH+JTtsLb3PZGkXpwf0hTXDi1n0ZGCHmwSv6MW0BKSCerbm0w9L12EuQOMgv0xkqhfd/A
	vAoxVFETnFJB4bUUingANHit0sP8heg2t0C/fqKB6FqT4LJ1C/Z1Tp+QbGv29k32uZqEu3GVfl1
	AWKM6RSrGGYlhCtK1tsBOqDhDQYdk/9AyznI6JhGwj6tvdyzsk8y0cY01Z6rx5qkT5HrlIx70l7
	EoWv86ayWg593c0te4T1ntJmRrF+QYem+tyoF7grZDwUu7+bPVo3YliztXs59YN9f+FCQbL30Zv
	hI12Z6JxYjVG4X+XXsxviuQeGIPeN5p+Yl4F
X-Received: by 2002:a05:600c:3e85:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bdcf8d67e4mr156152985e9.21.1798122516753;
        Thu, 24 Dec 2026 06:28:36 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm6314309f8f.2.2026.12.24.06.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:28:36 -0800 (PST)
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
Subject: [PATCH 1/2] perf: Fix use-after-free of ctx->task in perf_install_in_context()
Date: Thu, 24 Dec 2026 14:28:26 +0000
Message-ID: <20261224142827.762700-2-tristmd@gmail.com>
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

perf_install_in_context() reads ctx->task without taking a reference
and passes the pointer to task_function_call(), which reads task_cpu()
on every round of its retry loop.

ctx::mutex, which the callers hold, does not keep that task around.
perf_event_context_sched_out() hands a context to the next task without
taking ctx::mutex when the two contexts are clones of each other.  The
original task can then exit and be freed while perf_install_in_context()
still passes the stale pointer to task_function_call().  The reload of
ctx->task under ctx::lock has the same problem once the lock is dropped
for the "goto again" path.

Commit 6f85bca6e8f03 ("perf: Fix use-after-free read of ctx->task in
event_function_call()") fixed the same class of issue in
event_function_call() but did not touch perf_install_in_context().

Reload ctx->task under ctx::lock and hold a reference on the task
across each call to task_function_call().

Fixes: 0017960f38a2 ("perf/core: Collapse common IPI pattern")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 kernel/events/core.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index d9fad65f4c40b..ab9334b2847d0 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -3264,18 +3264,33 @@ perf_install_in_context(struct perf_event_context *ctx,
 	 * store.
 	 */
 	smp_mb();
+
+	/*
+	 * Reload ctx->task under ctx::lock and take a reference on it.
+	 * A concurrent perf_event_context_sched_out() can swap ctx->task
+	 * without ctx::mutex when contexts are clones, and the original
+	 * task can exit and be freed.  See commit 6f85bca6e8f03 for the
+	 * same fix in event_function_call().
+	 */
+	raw_spin_lock_irq(&ctx->lock);
+	task = ctx->task;
+	if (WARN_ON_ONCE(task == TASK_TOMBSTONE)) {
+		raw_spin_unlock_irq(&ctx->lock);
+		return;
+	}
+	get_task_struct(task);
+	raw_spin_unlock_irq(&ctx->lock);
+
 again:
-	if (!task_function_call(task, __perf_install_in_context, event))
+	if (!task_function_call(task, __perf_install_in_context, event)) {
+		put_task_struct(task);
 		return;
+	}
 
 	raw_spin_lock_irq(&ctx->lock);
+	put_task_struct(task);
 	task = ctx->task;
 	if (WARN_ON_ONCE(task == TASK_TOMBSTONE)) {
-		/*
-		 * Cannot happen because we already checked above (which also
-		 * cannot happen), and we hold ctx->mutex, which serializes us
-		 * against perf_event_exit_task_context().
-		 */
 		raw_spin_unlock_irq(&ctx->lock);
 		return;
 	}
@@ -3284,6 +3299,7 @@ perf_install_in_context(struct perf_event_context *ctx,
 	 * thus we can safely install the event.
 	 */
 	if (task_curr(task)) {
+		get_task_struct(task);
 		raw_spin_unlock_irq(&ctx->lock);
 		goto again;
 	}
-- 
2.47.3

