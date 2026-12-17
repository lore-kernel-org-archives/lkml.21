Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478735;
	b=meZbzDmbdYHQD+Tm4IBYtSuJZShdKBQpq1vGzh3Z4Y43Sh8M0Oxkh3XkCeK5+lJieIwO
	 PQj4nxvnHzCbF/WuV/3/qSU4YFfy5yEm0JoRawfrzLQIxU6DPvevqgKnBjylHZsJi7kxp
	 7ufY9qLLfBjMpDVvlTtFylXZYfFeQ7mEhx7Opr276EcaCR6NxWTl59QvOP9Gz+nYepH2W
	 1f1P7EUjgBxrWftBejViuVmuOyzDiB/QhBGCNa9jniV/K5Wv3fnYnxxTvhYnwD6AnLvqw
	 vX/wACoUxDnqzBLhittO8pEypuqFpm8CyNsuBEVpyRl1Umu9jhJ6+trgwcHV/MMy1eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Vm67uuwkTTVfqV4ivwvFRPWjuU7jJyVQFY8Q9H15GXw=;
	b=F3qO9AHpWIAGFuPELbAq1UhcB+rlULNAjbwPOMIHbm+ucI/iVTQChmnFyI659R4pRFJ3
	 t0eooMnsz9OVV723Ss8R/VWcyjTzBC9eIVt0H8kHGlE6i98hw4We2KOl/fCbU6ESE0Qtp
	 KPMbBaSmbSmDXM4nnZcb6BMKqqv071AGSyB3+S3FItGRNpXtmBVa/xAamp0sHPLIisuDo
	 fY++Uo1PWi+1voCASoWw5KocL9P7MvAD3mMuwkkwObmzOeJfzKpem6Jr7MQ+W3PR1RQfC
	 dZrYC9MltrLd/EiGce7/Tp8ypuAtxKgT7Di66pxdHTw1IgKuavzdk3p8fyBpv/NjbfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpxEyMpg;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B292606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B292606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpxEyMpg
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c734afb8deso389361b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478734; x=1798083534; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vm67uuwkTTVfqV4ivwvFRPWjuU7jJyVQFY8Q9H15GXw=;
        b=HpxEyMpgklx6zuiBvOVb9DULsHUksVBX2WAGfqfAuWO0MKw4LaDQAytWw9PB4AqEdu
         VYWAYtc+QOudOpB7OLgllQSLWj2zZ//qV9DamqIHl3Wn9tO//GlAkIVRn8vcnWd+WCcl
         bR9Lrguqc6aTMARfr8cMSQ0ANNALC/GswFWuuO320Rdk594CBZrI+qvT/8ydaigsUIwT
         CCAljGKUUZ494qmvL56j5kRDmahQwu6Q0keVGj15sYGBhhvAmkfAFNv6EeSVg9zh6yeZ
         UTWx8NrI5rhX1EqGxVHWzLTFVda1Knwnj3jQ+5HofpFsz/ajghX9ysPR+jjH8yxHopbr
         zFdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478734; x=1798083534;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vm67uuwkTTVfqV4ivwvFRPWjuU7jJyVQFY8Q9H15GXw=;
        b=ZGVXECfOI0H1dTF9XtRRp0mPb8KlSuHBks1mxboV4M+imK735sUYOyFiCO0YoftcR/
         bApjH0PyOrT0hL3aRCKs7FPCY+N+5Cn3F3LZUumm6owjMqdFWTHpK6fNKxg4OVVouwJY
         mmhwRoX24cmsvHGE2/Xr8YsoJyflWgdSOWFJ8MRa+YlxMWl/Zmou4C/RnMsKny0K4hpF
         jTHpU9WctQbjEzf9fNUao7dXnGBVctFptY9V/nCpqI6lWGmh4/XR+T3/dg2XxJ4/sH5F
         MFV6hnfjHvBrgtDs14Wz8UoSFx36iVinsQfoqzBFFUTBjSWvd56ADSY06PTSS98+UYU6
         iy+w==
X-Forwarded-Encrypted: i=1; AL+hErHNcXB1yMXvdAV6ttLCKowJp7/b8X5D6dzFtGZvyBbtpiZMjOWQGmkDYsoRJqcC6K2Tvfff2PXU4DMaXYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAgFVJtmsR75J2XMyBgR4Tku3R6xy557vBJDzxsbIsEG/bJLNu
	QUCwxZF6JKThKOVkzqFGB2O1/vG8Nw9+AUW7RhDtAlP2DumL5XzD6dIrotDHJZ6HtRvXFN3f1Q9
	vAdL/8OwQkJvt34GCrw==
X-Received: from ilbdx23-n2.prod.google.com ([2002:a05:6e02:4217:20b0:53d:20f2:6884])
 (user=tsehanlin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6809:8b:20b0:581:b833:6c7f with SMTP id 5614622812f47-58273af1db5mr208702b6e.55.1797478734174;
 Wed, 16 Dec 2026 19:38:54 -0800 (PST)
Date: Thu, 17 Dec 2026 03:38:37 +0000
In-Reply-To: <20261217033839.4044509-1-tsehanlin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217033839.4044509-1-tsehanlin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217033839.4044509-3-tsehanlin@google.com>
Subject: [PATCH v2 2/4] perf/core: Clamp AUX wakeup watermark as unsigned long
From: Hans Lin <tsehanlin@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, David Laight <david.laight.linux@gmail.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Hans Lin <tsehanlin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In perf_mmap_aux(), event->attr.aux_watermark (__u32) is passed
unvalidated to rb_alloc_aux(), which currently accepts a signed long
watermark and stores it directly in rb->aux_watermark without clamping.

On 32-bit kernels, any aux_watermark >= 0x80000000 converts to a
negative long. In rb_need_aux_wakeup(), rb->aux_watermark is then
passed as the divisor to rounddown(rb->aux_head, rb->aux_watermark),
causing signed modulo by a negative divisor (where 0xffffffff becomes
-1, risking a divide error on LONG_MIN % -1), while the signed
comparison against aux_head - aux_wakeup is always true for
non-negative differences.

Change the watermark parameter of rb_alloc_aux() to unsigned long and
clamp it with min3(max_size, watermark, LONG_MAX / 2), while keeping
the U32_MAX cap on the default !watermark calculation for 64-bit AUX
buffers >= 8 GiB.

Analysis and this changelog were prepared with assistance from an AI
coding assistant (Google Gemini).

Fixes: 1a5941312414 ("perf: Add wakeup watermark control to the AUX area")
Suggested-by: James Clark <james.clark@linaro.org>
Cc: stable@vger.kernel.org
Signed-off-by: Hans Lin <tsehanlin@google.com>
---
 kernel/events/internal.h    |  3 ++-
 kernel/events/ring_buffer.c | 11 +++++++----
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/kernel/events/internal.h b/kernel/events/internal.h
index e9bddd0fea11..a3093820da98 100644
--- a/kernel/events/internal.h
+++ b/kernel/events/internal.h
@@ -83,7 +83,8 @@ extern struct perf_buffer *
 rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags);
 extern void perf_event_wakeup(struct perf_event *event);
 extern int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
-			pgoff_t pgoff, int nr_pages, long watermark, int flags);
+			pgoff_t pgoff, int nr_pages, unsigned long watermark,
+			int flags);
 extern void rb_free_aux(struct perf_buffer *rb);
 extern struct perf_buffer *ring_buffer_get(struct perf_event *event);
 extern void ring_buffer_put(struct perf_buffer *rb);
diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
index cfb0ab9fe8b5..1f30fc1bff3e 100644
--- a/kernel/events/ring_buffer.c
+++ b/kernel/events/ring_buffer.c
@@ -680,7 +680,8 @@ static void __rb_free_aux(struct perf_buffer *rb)
 }
 
 int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
-		 pgoff_t pgoff, int nr_pages, long watermark, int flags)
+		 pgoff_t pgoff, int nr_pages, unsigned long watermark,
+		 int flags)
 {
 	bool overwrite = !(flags & RING_BUFFER_WRITABLE);
 	int node = (event->cpu == -1) ? -1 : cpu_to_node(event->cpu);
@@ -693,14 +694,16 @@ int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
 		return -EINVAL;
 
 	if (!overwrite) {
+		unsigned long max_size = (unsigned long)nr_pages << PAGE_SHIFT;
+
 		/*
 		 * Watermark defaults to half the buffer, and so does the
 		 * max_order, to aid PMU drivers in double buffering.
 		 */
 		if (!watermark)
-			watermark = min_t(unsigned long,
-					  U32_MAX,
-					  (unsigned long)nr_pages << (PAGE_SHIFT - 1));
+			watermark = min(U32_MAX, max_size / 2);
+
+		watermark = min3(max_size, watermark, LONG_MAX / 2);
 
 		/*
 		 * Use aux_watermark as the basis for chunking to
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

