Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541209;
	b=PxtvbnguOTBeQ3d25kA2thff2CIWGm9icTdFTS7oDdoHS6JWppwm0jI/G6zd8smYyBuz
	 2aG0iZpUVEWDFNekRwaZ9acikfWA4bD+2R2CErgN8JY0X+D1Ag0Td1NdYx3spYTsI01dA
	 Gq91296B+xLkDxKI0ToMBuJ24yLurhlvFqR9zhw6jgoAHRj+9ob8lM7TlDDBfVIajzjHo
	 GgGddWIqPHr00z6rJfKP/gBaWvMBk8P9vb6gRaDrXVJRHARTku/iPsl72oPwSlzfrdZni
	 wydMQfqXnHBJGEUPHCK8MTzL1pf0W/qWodH88Vq32tznnb8686V4mJBnIY7dSdhpGEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1+ED/hKuyH9WmDJODHCVVTyH1d4MmwZCkZ6TzSBzNB0=;
	b=ey+egCZYiKlkbFyCfO8mpY5a94jvuur41Q1SMnFH1+CoEBjqaf/CJUSBwNyOp3YiNcw3
	 qryFmI8bX5nEmUWfa7q6AsPwqM3c0j/4P3+icdSVRGVIZ8LqGpXTKNXM00k4e2Z3Ijj4A
	 l27n/kwy0fv58sPxQigw45T/e5iWMwykShtmWJrAMcyIhL58w86vupX9K47h8/EhPV7x6
	 T8S/Rqsm9EOxChF62lTlHOi6p0n/bNkdp8mwNKLtviYAeTnbBo8zGrSnId1f2dCwokXWX
	 w59KmkovkKoWbXa59LMFXp9gWSE1oLhY55ZSOkh6+wTLbuxvIhN0lov8Z39XUkMjXjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfyBupyA;
	arc=none smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88796606A682
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88796606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfyBupyA
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b7eaa6aad2so2258587b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541207; x=1798146007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1+ED/hKuyH9WmDJODHCVVTyH1d4MmwZCkZ6TzSBzNB0=;
        b=yfyBupyAWcypIK3gUpdqhVgGLaMTm9/3arX8NcndaNT48cQh2lHWjZU4k3hdHtFPGK
         nnevhi7MywEyrMVhi5roXqpYHhN6eEUzjUUqeVF7QJuhWId/OFpK9KZPSEobAzHdMdW1
         gxbmr80Kc1l9yuWar81RSxVCTkHIB2oInhBoKhY1CFC3M5RsJd89vmMkAl1D5tBaDLTb
         0kpRZzBT89OyM3UwIxf3hZ4WjTeJARE8zMAR/Bjkp6VNWGPN9viLeTfKKH9+g5qaV+nq
         Ah+FT+TklD/IuTaRn6J/2CGnVr1IMWwY+XbgLDrDN9yCUinjHRKaP0tBEX5kcjo7QvCi
         Q5hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541207; x=1798146007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1+ED/hKuyH9WmDJODHCVVTyH1d4MmwZCkZ6TzSBzNB0=;
        b=SLuOcgiL5MO2mMB24CHq76E6QqKbVkUwTMxNxM9JqXVfdhXZ05D9ndmoL3oMdG00M2
         c7CI8z3WKgcu0mNH44TJC11pLoIpI+c9es6W1jeylDyPqQ+65C6y2dGp63CAqKD5UZuI
         beUdwwNB/28F56G5pYAlc6MFgu/z0G2PcE+50u4DsiuwYzZFqqJ0jxqrru5lbxtuIt1M
         GclgXbudSTAZugHRs+SVMzsDhcbi2JKQudlSiZ4upNaNVyub/1a81JGbiJeoh0vNI72V
         nlD5JZbU91kLJyvsE9btjuCPSHEH9yh7K3A4ziP1wCnRLTIzvV66n20MlberPjT0CSan
         8LjQ==
X-Forwarded-Encrypted: i=1; AL+hErFFSMwmiG7Nfo+2EWZHyYwbK06hCuh+gIFr7nH04ePm7+o+PbF226h2QoJR7wqcMat7IqJtnFCOHvyxtaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjsxjkZj1XP5gxg2prEbGS/mG0k7dpZ/g2zMImQs2mmXr9CL9L
	v4JdYIRmdzbL9kINKrp3nAFO4g567KJ0Di0KaWGab3roPrt0BI2Emb4=
X-Gm-Gg: AZFdTZdMvd9+2Bcvwz+PuGmVTFbxei44uJFJNWuf9OIqnjFbM0clQZ5O4aaNLNnHj2x
	fifCrg2xr2nsatDmdNypXG+UIVuDi8BjZWEzUUT1BghZ2dHcutxjoNBYGM8IFk6aryj7497bZa+
	gYe1XA/M6ofOFHkP4oknfOE0IrX4n7CLMXfnkNHzcffkvcXmYCGz+WI86ShPpLUKPVwZjndiKtN
	bmgXlE6ev9BalOVghtkVr4CcPhG6PN9E/PIszqyIBi8+URdOskOtH2kQ2UKD1G0XzVv+3ff9Qfs
	ojWphrI2F7ysVO1kmk+fWbQoA7mwGAI6afAmw5cSyBthZvYMw60sTqXfzQusHQxUgSh1b7PB1po
	hczyLn/w1UQs4QxwVJzrL5yAtOEqCz2X31FCNzHLH877GEarIRr4kCIGmOL558ADVGGFdigGn7q
	1+USZTJ0oFWwNPKxILZwhgvnNpNSsT5j9Lx2OZ/Df/mCFD3Rp5n8ZJISD651VRfxhvV7vAbn90b
	m0Mw5xRXdckfYVeh/zNIfnyE7AgZip9mlgRLuM37VYyzw6WUSPWjjLisi3aBs2+lVhxoPkegAf8
	F2v/vrr+JuYWL+f2vbq4L8YPTptrPIXd5ABWTY0PMTZ7gxf4BV4fS/cuz2KydkH7lB42ddLlnFu
	atuCDyItrzF9xPry4Eg==
X-Received: by 2002:a05:690c:c148:b0:8b2:e4cf:c399 with SMTP id 00721157ae682-8b7d89ceb0bmr9669717b3.18.1797541207639;
        Thu, 17 Dec 2026 13:00:07 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:07 -0800 (PST)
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
Subject: [RFC PATCH v5 1/6] mm/damon/core: publish report queue slot before advancing tail
Date: Thu, 17 Dec 2026 12:59:57 -0800
Message-ID: <20261217210002.42911-2-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217210002.42911-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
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

damon_submit_report() stamps report->jiffies before acquiring
queue->lock and increments queue->tail before writing the slot, while
damon_report_exist() walks backwards without a lock and reads the slot
fields after read_seqcount_retry().  Once the ring wraps, a concurrent
reader can start on the oldest slot being overwritten and stop early on
the stale timestamp, or observe torn fields if the slot is recycled.

Stamp report->jiffies inside the queue->lock critical section, write the
slot inside raw_write_seqcount_begin/end(), and advance queue->tail
with atomic_set_release() after the write completes.  In
damon_report_exist(), read queue->tail with atomic_read_acquire() and
snapshot the slot fields into locals before read_seqcount_retry().

Also return early when queue->size is zero so callers cannot divide by
zero before queue initialization.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/core.c | 45 +++++++++++++++++++++++++++++++++------------
 1 file changed, 33 insertions(+), 12 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index f0506aa22b28..911d7737c7b5 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2710,21 +2710,34 @@ int damon_submit_report(struct damon_report *report)
 	struct damon_report_queue *queue;
 	struct damon_report *dst_report;
 	int lock_old_val;
-	unsigned int tail;
+	unsigned int slot, next_tail;
 
 	queue = &damon_report_queue;
-	report->jiffies = jiffies;
+	if (!queue->size)
+		return -EINVAL;
+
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
+	if (slot >= queue->size)
+		slot = 0;
+	next_tail = slot + 1;
+	if (next_tail >= queue->size)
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
@@ -2744,12 +2757,18 @@ bool damon_report_exist(enum damon_report_type report_type,
 {
 	struct damon_report_queue *queue;
 	unsigned int idx, nr_read, seq;
-	struct damon_report *report;
 	bool found = false;
 
 	queue = &damon_report_queue;
-	idx = atomic_read(&queue->tail) % queue->size;
+	if (!queue->size)
+		return false;
+
+	idx = (unsigned int)atomic_read_acquire(&queue->tail) % queue->size;
 	for (nr_read = 0; nr_read < queue->size; nr_read++) {
+		enum damon_report_type r_type;
+		struct damon_addr_range r_range;
+		unsigned long r_jiffies;
+
 		if (idx)
 			idx--;
 		else
@@ -2757,18 +2776,20 @@ bool damon_report_exist(enum damon_report_type report_type,
 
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
+				r_range.end <= addr_range->start)
 			continue;
 		found = true;
 		break;
-- 
2.54.0 (Apple Git-157)

