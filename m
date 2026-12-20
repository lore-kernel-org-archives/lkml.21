Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795460;
	b=Y4mr8Qj8GOhr1XDDI+D9J674PBaARBXLx3YKmqbO/CA8uMCAWvSJRGXCwrZroEjkbbEE
	 rdj9qOchTiBzNDUtJuh52cBjlHcZndvICApH/5cS55RdW3ZuC+DRZ8ImhfAV0EtZoiH2q
	 Ml2OuFhVpG6CBAkGDUDZLV6r4ipr8NOLHx3sSsLplk/6D4hMeD++35agaoecDAuTKp0Co
	 lv9nHw4xpJgnKy8kLaycT5QPzjDI8Rl65QSinhryXpjeNbCzuqYDSpGitHcixxkrPMnGU
	 jA2HjiTDoh7nbm1FsfCI9B5/9HS6UWfybhTvmDwuXBoFdJdqnKOQm6FWmNx1DAAMpUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2LVXBHjA0pe2vnNmQ4/inxKW865dpUsGStlmLG7XwNQ=;
	b=JkuNsVR/593Y67gj7RfhqDxrh11pqbAvIn1Of/KnNdsMiLej7+oArbFvQpUWFeTBWBlJ
	 h9Po5rjO5Hi7Nmdb7H45+dZl8THaIWjAUXmfQQxcXmQe9lqQOKeU/+A+umtEGQGLhZN+2
	 SjpIt30CwKAvPWiecHookOVFccFFPRS4BruQ6F9eQyUDw5KFJVXQbprDA0lfbTNoLok+B
	 fCsrXcMFU9X3KPk18hu0MavGxIk7iYxaItlTphZcv4sBhIouMRH0CATBZ/0+WZPgiLQRL
	 b3PwCH0EjA1DC5tjsmQJlzUyHW9zdsW4n9onq8YhXu8bu0ZoFjs1doYXytsclWg7/5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHdyceKB;
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B911606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B911606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHdyceKB
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-681d486a0c6so318733d50.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795459; x=1798400259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2LVXBHjA0pe2vnNmQ4/inxKW865dpUsGStlmLG7XwNQ=;
        b=OHdyceKB5MMO3AWIhnFOjURsoN3eTuAqrkI+q4a7XAlWBSdwilECnoVnLAQm0rQhFz
         oI+/aJ1Ul0+nwRSAm4Qh0hGyZmZTpvV790LWWdqkjRz3V95sTUrzUCqEuzOGDIXAFGMd
         adMJV3Z5wzj2f4/CYu391X5W07TCwvsHLltmrnF0lqf2BtJ37X3Ng7L67E5x4ACIlgPi
         1Xvf9C0TFQMmDyz+M1Lz5C8Mwa10oVD/hHPF30VvchkMsF2Ym4iVZd3W68ZooHS8/xHa
         vW3skiVSP5mR7Nh/fHq6YYrRD991FktUWxZGlScWSV5mnflosT2gyclEq8DMLyOtmrDp
         ipLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795459; x=1798400259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2LVXBHjA0pe2vnNmQ4/inxKW865dpUsGStlmLG7XwNQ=;
        b=k3hLbOu8KMBjxuJE9Bq6shlcQj01PfOGfUPGF8hf9+jWSAxjmyrmSBkkIwguaRFMYg
         pWKx5MQbm2dFj/kjSEsNtMdnzJnOHgCb4LUzcOK3zoJhHHNGhS4DEYqaITK41VF9kmpl
         YBCnJ1HnX1gx2OoZAtog37O8gsBgtS0AHhi7iGoo4gK2bulJUdwqPpQLIl9uwRUl8Mr0
         +LT8fHQGCOGOjqd6CGe3OU1Np49D/jbN+8NFd/SIf4/Lo2nAKw5919KuQuILkYVSBpf8
         2aD8kBXFNTzCAIDtC9nN5BLDIdVuMQBptnxGzH637IS2yj8KEDfop78NMvXfnuJjLyGi
         HCWw==
X-Forwarded-Encrypted: i=1; AL+hErF9AXBw56l101b45npo+OeGo1pK9WVp9Tyh047f41iGf7FIM3Lw5jWOJ49Jp4s2oaTMItOGKGpG/RZ2iOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaGsGHhDSMWIImKDhd5LisAmBKX3BWADBHU/P8kxOiOJcFUEJa
	SJv0jbmmSPP2EK27Apxyi9Ty0sk1vfRPYk6vKodBjqQnVYiKyNh6HHE=
X-Gm-Gg: AZFdTZcoqe0tUBHKBKPCGeN669IkBysK95uvkX0l7fPkpxggOlhfD5CFUvOWyQZ1yJw
	rGXl8O4OYnxPcubm0jJnfZIVaNloRB5XI0RVWT483nv+S6HDhNVInELkLzwaqRegkLGN3DdvgRA
	/5diPbf2CfVGfM+IMuRz6aBTNXTBP0v5KjXEOsHoJY2UjzNJOlw81wY1+ktQi+nhAeDsW8zgEuc
	Y80MDJPdHhhQQ3AWSC/8Q9wfJ8rC/i84QsE/DaNfegeruOzeCol74ONytJAZNG26rsRBA9tRiIR
	r5vDRTeAHMxxGz/MFxrSz4xAxsYgXyD8rJTe1fAPGwoyD4QBphzA55uRjcnJmcrULxC2rBQYdB8
	8epgCn9AGn9vfAHqzNymz7QzBHgjufX7XoyiYpHOmlPcO06Fw9QhicgjR1aVgK8++1rb7UnvKD/
	PfGFNBNBuP0A8MEfoOU688foAU849Rgel2YIHkgI2a0yJMhbmihwJ66vr/PXF9TKjHnaaiYeHQY
	u39E9Twl5adxGem7RPG/tzA3XDLwis7eHZwUtG44n4ATX1yOhrfzYiMuK16U4XLFwkGuYkCpjdX
	HDvEUHyRrmjqFOmyPXJo2leG3fY88lC7BgFO54IrukacATlxtkXNpv7a0DmPcP6JRvtcxBBQi0c
	O6KmPWTkqLzKtHSDyrA==
X-Received: by 2002:a05:690e:c8b:b0:681:d1e1:3cca with SMTP id 956f58d0204a3-681d9ee9609mr1597153d50.54.1797795459648;
        Sun, 20 Dec 2026 11:37:39 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:39 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	dave@stgolabs.net
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [RFC PATCH v6 1/9] mm/damon/core: publish report queue slot before advancing tail
Date: Sun, 20 Dec 2026 11:37:25 -0800
Message-ID: <20261220193733.65292-2-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193733.65292-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261220193733.65292-1-ravis.opensrc@gmail.com>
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

damon_submit_report() stamps jiffies before taking the queue
lock and advances tail before writing the slot, while the
lock-free lookup reads slot fields after its seqcount check.
After wraparound a reader can therefore stop on the stale
timestamp of the slot being recycled, or read torn fields.

Stamp jiffies under the lock, snapshot slot fields before
the seqcount retry check, and publish the next tail index
with release ordering only after the slot is complete; the
lookup acquires tail and queue size.  Zero-initialize and
initialize the slots before publishing the queue size, and
reject submission (-EINVAL) or return no match while the
size is still zero.

Fixes: a0785a457720 ("mm/damon/core: make damon_report_exist() lock-free")
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/core.c             | 66 +++++++++++++++++++++++++------------
 mm/damon/tests/core-kunit.h |  6 ++++
 2 files changed, 51 insertions(+), 21 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index bc0ed0b9939f..b78bf1ef4986 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2702,20 +2702,35 @@ static int damon_submit_report_to(struct damon_report_queue *queue,
 {
 	struct damon_report *dst_report;
 	int lock_old_val;
-	unsigned int tail;
+	unsigned int slot, next_tail, size;
+
+	/* Pair with smp_store_release() in damon_init(). */
+	size = smp_load_acquire(&queue->size);
+	if (!size)
+		return -EINVAL;
 
-	report->jiffies = jiffies;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
 	if (lock_old_val)
 		return -EBUSY;
 
-	tail = atomic_fetch_inc(&queue->tail) % queue->size;
-	dst_report = &queue->reports[tail];
+	/*
+	 * Stamp jiffies inside the serialized section so timestamps follow
+	 * publication order, and publish tail only after the slot is complete.
+	 */
+	report->jiffies = jiffies;
+	slot = (unsigned int)atomic_read(&queue->tail);
+	if (slot >= size)
+		slot = 0;
+	next_tail = slot + 1;
+	if (next_tail >= size)
+		next_tail = 0;
+	dst_report = &queue->reports[slot];
 	raw_write_seqcount_begin(&dst_report->seq);
 	dst_report->type = report->type;
 	dst_report->addr_range = report->addr_range;
 	dst_report->jiffies = report->jiffies;
 	raw_write_seqcount_end(&dst_report->seq);
+	atomic_set_release(&queue->tail, (int)next_tail);
 	/* cmpxchg is known to be faster than xchg */
 	atomic_cmpxchg(&queue->lock, 1, 0);
 	return 0;
@@ -2738,31 +2753,41 @@ static bool damon_report_exist_in(struct damon_report_queue *queue,
 		enum damon_report_type report_type,
 		struct damon_addr_range *addr_range, unsigned long jiffies_old)
 {
-	unsigned int idx, nr_read, seq;
-	struct damon_report *report;
+	unsigned int idx, nr_read, seq, size;
 	bool found = false;
 
-	idx = atomic_read(&queue->tail) % queue->size;
-	for (nr_read = 0; nr_read < queue->size; nr_read++) {
+	/* Pair with the release store publishing the slots in damon_init(). */
+	size = smp_load_acquire(&queue->size);
+	if (!size)
+		return false;
+
+	idx = (unsigned int)atomic_read_acquire(&queue->tail) % size;
+	for (nr_read = 0; nr_read < size; nr_read++) {
+		enum damon_report_type r_type;
+		struct damon_addr_range r_range;
+		unsigned long r_jiffies;
+
 		if (idx)
 			idx--;
 		else
-			idx = queue->size - 1;
+			idx = size - 1;
 
 		if (!raw_seqcount_try_begin(&queue->reports[idx].seq, seq))
 			continue;
-		report = &queue->reports[idx];
+		r_type = queue->reports[idx].type;
+		r_range = queue->reports[idx].addr_range;
+		r_jiffies = queue->reports[idx].jiffies;
 		if (read_seqcount_retry(&queue->reports[idx].seq, seq))
 			continue;
 
-		if (report->type == DAMON_REPORT_TYPE_NONE)
+		if (r_type == DAMON_REPORT_TYPE_NONE)
 			continue;
-		if (time_before(report->jiffies, jiffies_old))
+		if (time_before(r_jiffies, jiffies_old))
 			break;
-		if (report->type != report_type)
+		if (r_type != report_type)
 			continue;
-		if (addr_range->end <= report->addr_range.start ||
-				report->addr_range.end <= addr_range->start)
+		if (addr_range->end <= r_range.start ||
+			r_range.end <= addr_range->start)
 			continue;
 		found = true;
 		break;
@@ -4960,6 +4985,7 @@ bool damon_initialized(void)
 
 static int __init damon_init(void)
 {
+	const unsigned int nr_slots = 1000;
 	int i;
 
 	damon_region_cache = KMEM_CACHE(damon_region, 0);
@@ -4968,19 +4994,17 @@ static int __init damon_init(void)
 		return -ENOMEM;
 	}
 
-	damon_report_queue.size = 1000;
-	damon_report_queue.reports = kmalloc_objs(*damon_report_queue.reports,
-			1000, GFP_KERNEL);
+	damon_report_queue.reports = kzalloc_objs(struct damon_report, nr_slots);
 	if (!damon_report_queue.reports) {
 		pr_err("report queue alloc fail\n");
 		kmem_cache_destroy(damon_region_cache);
 		damon_region_cache = NULL;
 		return -ENOMEM;
 	}
-	for (i = 0; i < 1000; i++) {
-		damon_report_queue.reports[i].type = DAMON_REPORT_TYPE_NONE;
+	for (i = 0; i < nr_slots; i++)
 		seqcount_init(&damon_report_queue.reports[i].seq);
-	}
+	/* Make the initialized slots visible before readers use the queue. */
+	smp_store_release(&damon_report_queue.size, nr_slots);
 
 	return 0;
 }
diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index 323bb0280404..69e1cf83c55b 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -2568,6 +2568,12 @@ static void damon_test_report_queue(struct kunit *test)
 	unsigned long first_at, last_at;
 	unsigned int i;
 
+	/* Uninitialized queue: submission fails, lookup is false. */
+	KUNIT_EXPECT_EQ(test, damon_submit_report_to(&queue, &report),
+			-EINVAL);
+	KUNIT_EXPECT_FALSE(test, damon_report_exist_in(&queue, report.type,
+			&first, 0));
+
 	queue.reports = kunit_kzalloc(test,
 			4 * sizeof(*queue.reports), GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, queue.reports);
