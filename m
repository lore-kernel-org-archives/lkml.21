Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835651;
	b=16AKNpTT2sTt7HJnKoJ/sRU0QCy2ev8CvulWzPS1JnGAeDBJzRSMMWzIEhjJJaM0nVFc
	 b26ydypVsiagt+kIXqWh5ZChxyTAgqtoEHLkQJKP+EaSmoCdRYyvPlkr09aAgCOEBn49G
	 b/eEKfJiros0Ohg4NtmeUcWHOBwc30yXXMZy0s3kYpo+RH3tq0w0ithyZ92j4fPJ3DqYU
	 9KMfZlaXBFVv/+3EeItNV6MactR3EpJ3RECREsHWYXDxAxLn2dUQ4RaslJAGO6Djs0Pd9
	 eunWLsF5K3imHipg41vNEEqxpwba0tZ/VQTZa/ZG9BoOvlxpUIwKoLaX7x1IuPaPXtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VX3MsHhqWpiU6tK9Pq5yoUxlteCU3Xlwmyp22EXV7rQ=;
	b=fmVENQOOkh8kIwNvSZa0k8K91BUx65pBA+NsaRfehQ5XYqE4QzMWlNXRjtP3B7csOkWq
	 lYLzAefPMvhvQcQ40VuVdhwEa6UKXnX24jPA/ff4TAoP0ABPXiRxG41Lk3Mu07L9knp+F
	 mKrf+d0SIGs5qnzrKYY6AO//RwWTfitAdflqb+Z+fBuYS4EYjTnXRfm/ZfyEpot9xlZRz
	 Hg8J/cYwtZlRl2x/7zzD8JrxOlnI/a6opEyNzr5zDAtrt9H6O96gaeHaMNgLO3sn6Jpz0
	 n0K6CKCfhvHPZruL/MmaYDUq8gnvPDfDXhW2QH8a/6fLvoYxRp+WQQwnFlCiB1mnFeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f6e1XyL9;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C83606A6B9
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C83606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f6e1XyL9
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3425098ae4bso49376eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835649; x=1797440449; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VX3MsHhqWpiU6tK9Pq5yoUxlteCU3Xlwmyp22EXV7rQ=;
        b=f6e1XyL9TI0oXA3/bYfv3P5xL6+x5Qc5VtO3WKxOp2Mzrri/1YW2QCzIiHuivBrrjU
         s6jB5WmynXqOebmPUqkLDTLqhMqlhR0rPA+qfo0bMidZHgDtBof0TSk/x6F8/uAM1N5T
         meJpk4BS7J+aWrMzKr3c0QINhvDXS1cSJbZ8BLcP4lp+MXGYOSjN/LXtqjawX2snujME
         3AFaWwJixiKIHu8Y28eXtqNeKdRTc5n2059opx7BvxfDF8Vdtj37vKaJgqqRYpyquaOk
         17KcL2nkGIzOt5Ng3z1SwAjvxmk9nZlrpYi/0UYstK6pz37yeDlAptgNyMeOpzPQdlAt
         uiiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835649; x=1797440449;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VX3MsHhqWpiU6tK9Pq5yoUxlteCU3Xlwmyp22EXV7rQ=;
        b=GVkZ7svWbf4kMNX7UpleIwQGzMwLpYIsIHLqSsw6N1evOTA80ZHl2CQPrXA5HI423v
         2rocUAXfatm5kHNwcC435TsBHk7UApWryqmJ9sHwkH8Db62Guth8TZ5+/nyHT01W3Wc/
         ZrPfSqsJXu/9Ts+rTkuG0LUP1BiHqG49iAqf62UCxYdMct5JAsMDZpgcBevYKmmI95Wr
         wP+FdqZEu2QZZi//Ls794vA1Gqk/l+OyZ8WgyTkGMJig1jW3w30s6aI+3MqQcufs6t8/
         ymc8xj7ypDwick/lyVogvimPOGOKW6DuT13DTtbw/oKoTupo0PP/rau4pF1J1k0vTTAW
         ue2g==
X-Forwarded-Encrypted: i=1; AL+hErGP6SfPgeCZfyzrH7pcQTL7Uza4Od4o7kq1cUNNn5r/3M+16LiVopMLaXQ9lkZD8a5qyJomf4u2R7PPpwM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NSL5rlMjxaTb731j8+Lo5XJHSHX93djeDRj2iP98grEhxi0zm
	UOexhdBW+2QBfYADl2NSkcznRUDZzZIiGVdSDPZx/nYQMtApL/cZC86xDeAYRlI56QLUnyZVQKw
	DPxfoQfIfl+tRh8EDMsZKIA==
X-Received: from dlbvg1.prod.google.com ([2002:a05:7022:7f01:b0:1b5:39fb:c6a3])
 (user=nilayvaish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:996:b0:17a:a3d4:8b17 with SMTP id a92af1059eb24-1b606e3e63cmr78567c88.12.1796835649034;
 Wed, 09 Dec 2026 09:00:49 -0800 (PST)
Date: Wed,  9 Dec 2026 08:59:08 -0800
In-Reply-To: <20261209165908.2656293-1-nilayvaish@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209165908.2656293-1-nilayvaish@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209165908.2656293-3-nilayvaish@google.com>
Subject: [PATCH v3 2/2] null_blk: stop storing the page index in page->private
From: Nilay Vaish <nilayvaish@google.com>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@infradead.org>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Nilay Vaish <nilayvaish@google.com>
Content-Type: text/plain; charset="UTF-8"

Each backing page records its own index in page->private. The index was
only needed because radix_tree_gang_lookup() returns entries without
their indices. The XArray iteration provides the index, and every other
user already has it at hand.

Take the index from the iteration when flushing the cache, pass it to
null_flush_cache_page(), and drop the copy kept in the page together
with the sanity checks that compared it with the lookup index.

null_blk no longer uses page->private.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Signed-off-by: Nilay Vaish <nilayvaish@google.com>
---

Notes:
    These patches were written with the help of an AI coding assistant (Gemini).

 drivers/block/null_blk/main.c | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index ad7c920cd29f..3d3efcb36d0d 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -958,8 +958,6 @@ static struct nullb_page *__null_lookup_page(struct nullb *nullb,
 
 	xa = is_cache ? &nullb->dev->cache : &nullb->dev->data;
 	t_page = xa_load(xa, idx);
-	WARN_ON(t_page && t_page->page->private != idx);
-
 	if (t_page && (for_write || test_bit(sector_bit, t_page->bitmap)))
 		return t_page;
 
@@ -1003,12 +1001,10 @@ static struct nullb_page *null_insert_page(struct nullb *nullb,
 		goto out_freepage;
 
 	spin_lock_irq(&nullb->lock);
-	t_page->page->private = idx;
 	cur = xa_load(xa, idx);
 	if (cur) {
 		/* Somebody else inserted a page while the lock was dropped. */
 		null_free_page(t_page);
-		WARN_ON(cur->page->private != idx);
 		return cur;
 	}
 	if (xa_is_err(xa_store(xa, idx, t_page, GFP_ATOMIC))) {
@@ -1026,17 +1022,16 @@ static struct nullb_page *null_insert_page(struct nullb *nullb,
 	return null_lookup_page(nullb, sector, true, ignore_cache);
 }
 
-static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page)
+static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page,
+				 unsigned long idx)
 {
 	int i;
 	unsigned int offset;
-	u64 idx;
 	struct nullb_page *t_page;
 	void *dst, *src;
 
-	idx = c_page->page->private;
-
-	t_page = null_insert_page(nullb, idx << PAGE_SECTORS_SHIFT, true);
+	t_page = null_insert_page(nullb, (sector_t)idx << PAGE_SECTORS_SHIFT,
+				  true);
 
 	__clear_bit(NULLB_PAGE_LOCK, c_page->bitmap);
 	if (test_bit(NULLB_PAGE_FREE, c_page->bitmap)) {
@@ -1079,6 +1074,7 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 	XA_STATE(xas, &nullb->dev->cache, 0);
 	int i, err, nr_pages;
 	struct nullb_page *c_pages[FREE_BATCH], *c_page;
+	unsigned long c_idx[FREE_BATCH];
 	unsigned long flushed = 0, one_round;
 
 again:
@@ -1092,8 +1088,9 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 	xas_for_each(&xas, c_page, ULONG_MAX) {
 		if (xas_retry(&xas, c_page))
 			continue;
-		c_pages[nr_pages++] = c_page;
-		if (nr_pages == FREE_BATCH)
+		c_pages[nr_pages] = c_page;
+		c_idx[nr_pages] = xas.xa_index;
+		if (++nr_pages == FREE_BATCH)
 			break;
 	}
 	rcu_read_unlock();
@@ -1102,7 +1099,7 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 	 * avoid race, we don't allow page free
 	 */
 	for (i = 0; i < nr_pages; i++) {
-		nullb->cache_flush_pos = c_pages[i]->page->private;
+		nullb->cache_flush_pos = c_idx[i];
 		/*
 		 * We found the page which is being flushed to disk by other
 		 * threads
@@ -1117,7 +1114,7 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 	for (i = 0; i < nr_pages; i++) {
 		if (c_pages[i] == NULL)
 			continue;
-		err = null_flush_cache_page(nullb, c_pages[i]);
+		err = null_flush_cache_page(nullb, c_pages[i], c_idx[i]);
 		if (err)
 			return err;
 		one_round++;
-- 
2.56.1.987.g2ec0ab4260-goog

