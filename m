Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961417;
	b=XvSfomRG07zt6TxH0EExxfnrb2sJTZ0PcRaP433zo6+sUo2k/LMMc11kkXEbIOsgnmkS
	 2zWbPEk10quixRFohV7lPcD6a5OryyLkOWrGObQ0ECPlM1aeocXS3yQoLW+pZ/wv2iPqM
	 2hSlEc+mer/Edb+RpeAXrwNCNQ2AqTrv1e9GjI875JHKGjEf4/Yvp53xxh4npverhjcYy
	 9Ouo5KZQSFP5vt1DErfWdc28n97vXFIRAyrPFWk8aldJoWHCiwES8pHL4I8i7A3+tW6MF
	 SQjXP+5z06MHbdcrRm+/TcZzbkMqz1Mja/NP8ovNGHewJbr5scyZtIV6/r3lRq++LaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wpXfuzno+b0m9WW7VXMH5dPA3HwOH3p4pIxEr0lB5xA=;
	b=jHBRlTe/8G5nspHw8fgL5ZByRMFB3gbF+Qb83U1TgZ1hZg0Idp9kGDWFtGoi3ClLsmXR
	 GIuN/I8nQ1NgvlLMUPOn7D/sAsk92n91o/ETRkBM019CBADr+NkF+KiCt8+YuxU3T7IfR
	 MLfbPJxHHqTTNyG9WV5jtDMbJ35RUWdhbCUAfivoR1PX9yAmXXDTriyPQ4/Waf+0x/Xfa
	 kJR1cf9F/fMktvA6LVyrX77z3BpWoAb2w2HEBg2ABFReB+VjQqBh4TMX3yez7Q2yAjec9
	 lfI6ru5fPdo3Dv0WwzaRG0BSt57XJk2US9m60MzFFcXyyJHMP4Out0+BpBKs3hEuQEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D3SYNosm;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15C6606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D3SYNosm
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so428297a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796961416; x=1797566216; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wpXfuzno+b0m9WW7VXMH5dPA3HwOH3p4pIxEr0lB5xA=;
        b=D3SYNosmg6VitrNPnkCce8ruJe080RaecuYihNEMOJSlVPWmUrS4jCdtsSKOWAvU9j
         wjjjT4hv1Odx8NpVBIqvuuqPwS9lnzuu3iceKxX92NhKhJuj+h6XXWZGKjxY9NBnw36Z
         zttrZu98elO96iORO8xJfnixq3arq4ot/wp5CbXy1Gyi8EMeS7Shjb32CnygqQgbyYq0
         bgpBh6YoXMT/8TmtXV3Jfo3j3nv3Tx83d0dkod4dR+sxk2SSAA4Ul60Ko4w5MkVnsBiZ
         kwzaRt2R3L8qv6lEqX+a2g3B1VxtRlTTvCtUJVzDf0L2pSgWRoZPL+BSlqS9/C6uYmCe
         NeLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961416; x=1797566216;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wpXfuzno+b0m9WW7VXMH5dPA3HwOH3p4pIxEr0lB5xA=;
        b=sI7+zFcwjkoTAvq5i9+zhqKmRtlOjQeGkN2F3ogARsZuVFa8X6ujK+ESuRmjEmgZEt
         glXTTYQGGcNi9gtHqWURU98h7mZRe4NIY6OuRj/AFKI98aRUvGhrWj4zuueh6eI2y7HN
         qcIZ7n6523gm2tEnyz/uRepC305VwS1yLM2SG3n4UPKTIFaqandMFsql55HrdJUkB3ug
         jFhJKjjbyd3W3/SMdCww+ZbuOkieJlAofAa7bfAc952ZzcRz78Vkmaw+Ub588OTigiPo
         C+2Hbt6k51qEvmpfrfhGw7Tk7ISNgsnBz6P0bOAy6goP5/vQqZMUYkstyazOIlzSddau
         2gbQ==
X-Forwarded-Encrypted: i=1; AL+hErEIkBoytFCjAAkruEVWjIIWJeY/Veeu437RbxvPBbt0YcZfN7+uoacMyvwmH8lfX/HWdg4DH8JyfOWQkoY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pljMHH6N0vQdWih2TECFmD2QKjSbdbxlcIJyGbFkEY15BZmET
	AMNc3Epo0HR7h9yhHC0f/+qEQOrJcwtNFGA+wffAQYmkF5cFfaXNhuKGY82HJwmFkPn9Zinr2Oa
	bzAt2GQBPHveU9OE+Wg==
X-Received: from pgbeu26.prod.google.com ([2002:a05:6a02:479a:b0:ce1:6357:b0fc])
 (user=tsehanlin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:ed12:b0:41b:352d:8496 with SMTP id adf61e73a8af0-41f31e8acabmr1555417637.45.1796961416002;
 Thu, 10 Dec 2026 19:56:56 -0800 (PST)
Date: Fri, 11 Dec 2026 03:56:30 +0000
In-Reply-To: <20261211035632.2181390-1-tsehanlin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211035632.2181390-1-tsehanlin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211035632.2181390-2-tsehanlin@google.com>
Subject: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
From: Hans Lin <tsehanlin@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Hans Lin <tsehanlin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In perf_mmap_rb(), event->attr.wakeup_watermark (__u32) is passed
unvalidated to rb_alloc(), which currently accepts a signed long
watermark and forwards it to ring_buffer_init().

On 32-bit kernels, any wakeup_watermark >= 0x80000000 converts to a
negative long. ring_buffer_init() then computes min(max_size, watermark)
as a signed comparison, storing a negative value in rb->watermark
instead of clamping it to max_size.

Change the watermark parameter of rb_alloc() and ring_buffer_init() (and
max_size in ring_buffer_init()) to unsigned long, and clamp rb->watermark
to LONG_MAX as well. This keeps the clamping unsigned and ensures
rb->watermark is always non-negative (<= min(max_size, LONG_MAX)) on
both 32-bit and 64-bit kernels.

Analysis and this changelog were prepared with assistance from an AI
coding assistant (Google Gemini).

Fixes: d57e34fdd60b ("perf: Simplify the ring-buffer logic: make perf_buffer_alloc() do everything needed")
Cc: stable@vger.kernel.org
Signed-off-by: Hans Lin <tsehanlin@google.com>
---
 kernel/events/internal.h    |  2 +-
 kernel/events/ring_buffer.c | 13 ++++++++-----
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/kernel/events/internal.h b/kernel/events/internal.h
index c03c4f2eea57..e9bddd0fea11 100644
--- a/kernel/events/internal.h
+++ b/kernel/events/internal.h
@@ -80,7 +80,7 @@ static inline void rb_toggle_paused(struct perf_buffer *rb, bool pause)
 }
 
 extern struct perf_buffer *
-rb_alloc(int nr_pages, long watermark, int cpu, int flags);
+rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags);
 extern void perf_event_wakeup(struct perf_event *event);
 extern int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
 			pgoff_t pgoff, int nr_pages, long watermark, int flags);
diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
index 95f4fbdfd276..39448cdf758c 100644
--- a/kernel/events/ring_buffer.c
+++ b/kernel/events/ring_buffer.c
@@ -311,12 +311,13 @@ void perf_output_end(struct perf_output_handle *handle)
 }
 
 static void
-ring_buffer_init(struct perf_buffer *rb, long watermark, int flags)
+ring_buffer_init(struct perf_buffer *rb, unsigned long watermark, int flags)
 {
-	long max_size = perf_data_size(rb);
+	unsigned long max_size = perf_data_size(rb);
 
 	if (watermark)
-		rb->watermark = min(max_size, watermark);
+		rb->watermark = min3(max_size, watermark,
+				     (unsigned long)LONG_MAX);
 
 	if (!rb->watermark)
 		rb->watermark = max_size / 2;
@@ -827,7 +828,8 @@ static void perf_mmap_free_page(void *addr)
 	__free_page(page);
 }
 
-struct perf_buffer *rb_alloc(int nr_pages, long watermark, int cpu, int flags)
+struct perf_buffer *
+rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags)
 {
 	struct perf_buffer *rb;
 	unsigned long size;
@@ -909,7 +911,8 @@ void rb_free(struct perf_buffer *rb)
 	schedule_work(&rb->work);
 }
 
-struct perf_buffer *rb_alloc(int nr_pages, long watermark, int cpu, int flags)
+struct perf_buffer *
+rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags)
 {
 	struct perf_buffer *rb;
 	unsigned long size;
-- 
2.56.1.987.g2ec0ab4260-goog

