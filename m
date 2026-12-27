Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798366257;
	b=WeT5P5mpzKWIPg2AQob5x+x9xCVhZwK1XTigyRwHkPnBzJYDJ0CJiYJrF+byjLskCj0l
	 XQq3hhADa5f8x9YDUZe85JVVNXxkO9V7n9y9Zt7ud2cKJS95MTSDQlXhexiYu7oJ7jgz/
	 /Ex9DSKO1I9oPe7gy05mXJYgTAJjW1ohI9vJ15QK8eJgHwzzSWC8DLe9NpfjPjIink9Qz
	 Z8n4Kg5pz0g6ai0SeUjAx0jrsgtgPtV3gPWTzcDdISPQLsabZdPZuMCndvDKdLN7dQnFT
	 5weHME5F2mGph7os1CjgfN0IVRUyJJWaK47YqYxbEcLAPjXe+sU42KP8jyue9KGXsxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H3IMUVZsOK0j5QjLEw1e4d5N565hldGO6/8wG5QsEvk=;
	b=Mxdszbh7A15INmLRmKbA0d+KFdB4Iji1EgHYMUsWt1eCBXRFr/89yziRYzzitlKzUnWK
	 f0sloy1obi9dTpucGrfOHQ3+MtaQG8LV+aYM4Ep0XtqfOOPrEoGLq34Q+2DpVQobvcOsB
	 7TJmsH9MZhWrIALR8cvDDoJhvq7GjR6GiprVseiVNDUhpcmbdioqQ3rneSMEZUbKmJbGQ
	 wEH0dkhKh9aVly4lrCvdSztL1g0FwPbIt2FOzKjslk+f/lWPCzIcxooNmH0bweUIaP5eT
	 fHsZb6oGyQQRfVRtBIa6ZS4HoDHNe0cl2UDfXBvPd2wwYfVs1jUvgBTDaBX0sxACqXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7gpjHQG;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7923D606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7923D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7gpjHQG
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f79ad9e321so24335435ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798366257; x=1798971057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H3IMUVZsOK0j5QjLEw1e4d5N565hldGO6/8wG5QsEvk=;
        b=o7gpjHQGFBVKCi1e/PUO0kcf9gwRABh8ouumYpUOEJ5g78EtmBKHVwPk36yCDdl0OU
         1yTTywK+MllaQ3ldIQkFP3d5dkwwjf7OgvF78zDUtyXEzYCLtWwnSc/PqLU3M3xmX3je
         VvBZ2Er/7ikkCQKQ+pfdbSRQ1PZ7tsFESmK51+3hV+/9TZiByw/u1VSA/9YdyVoH1sqx
         kDMes6XXhNfOJoVQe6hDBVXW5Td+uoL0LZzcfQqDQ6yCIpkPngFFoyefH08k9Z4oYOBn
         cpOBSXyp+D1Iwov2YGckjrSL+7PAOqQ70bE6DIEErtf3nqtl4rBrhgUglYaC8GZPoTQo
         fOVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798366257; x=1798971057;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H3IMUVZsOK0j5QjLEw1e4d5N565hldGO6/8wG5QsEvk=;
        b=tFTqEX2j2EvYHjons1COdxTk5F5JRI5u4lYxaT4ChH6PD8ARpttuUYYK/hj15c8sf9
         yJRwrEQuCGHwD9wM5xLAIbitN+OodvsYNDwp6aLI4wgbkCc2OOyAFWoSGarUPuSt4NdP
         8q/CqQAAjXLBwaUsM/tyMGw21yyCLR0zBw3LCwP9akkO1GM2WTKKegMCQl+rqcDTocMg
         DLSaeQOmXG4FffE+wYeLPFxJGMr/okM/8Pll3e/kCl8qn4QKPQTocdeuZ2TqybxRGmX5
         JqqOSNLTpRArmnTYE8lITuCYfdDQT/UZgoFOWrHKvmzXn+aEn5S1P93fV5t7QJWOjFCi
         Mdng==
X-Forwarded-Encrypted: i=1; AL+hErHH4+YjjU2+X+p7FpOcT1POKgde0A1US65LuKZQDUwfrw9ALXo+m6MB+ZKwD3P8Fq9oaYOIg9KxZoByHFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE20k0SOF9e+4fREAI8hqZiA1yFMEb/lC+ATE8ZLay7PcBIreSu
	e2uEZ+QQOGTscnRQQMH023wIkN/UTkS/NQzxUDm72Jo5WZm/QCn86wcx
X-Gm-Gg: AZFdTZejeQ6ITmNLbgB0RaZpstYvxzemAcvWYwezNpkQDGzfK8VHwf13O1z6EmAWOap
	cMEqNZgnHePYot2Qv9mke+x9IxV9fpTXFuM4hP5MOHTnjegTL8ZS95FXx7w75jBRLgGyWu1/U0I
	LqIDd70GhlcEqATUKx6JiI2LfxJKc56K9AGQMQ5OT0Q/aj/0KmXaW+npSGQ65bxfj87WGBvDGvy
	4tEe0K7vwAu39HbLjWUZGRdh1p/I4KAuu9aDWXjUUxsDbAtCQbfmS1b5dS0pYphiL5HwXc5G0bL
	8KOy1Fh6l3hXcXdiUDQjslFWIVJuaiKCywmHeH3WioexnyQgayDK+voSgkF+hAfBIWnP/bNAZ8T
	ARY9N5xlYi61QktzPikVK3Hk9aaXhKRmd4BfKkZoGMzkiXIJDAO/bGHE1ovlnal5lbO1yOEcF/B
	HX8PDUZzLtAJ+C9oe3CMJawz63e9CI04+jJWRJ4w6tqjFFn9nwY3xJHsM/i0XjNCJOmz3bSVMzL
	yuAXJL0WstXMOI1pUhQT/kRqTDCyiW0kWWjLk47U9IxL+D4htu+CeSxVu1Gk73HGSLPL9EneehQ
	H4puID5unxc+JmV4qPI7psf4lyW4pRsHO3ufHwDIhwC36WArSKZHxSp/eAiOyfdL
X-Received: by 2002:a17:90a:510:b0:3bb:ea0f:656e with SMTP id 98e67ed59e1d1-3bbea0f73a3mr7971050a91.39.1798366256569;
        Sun, 27 Dec 2026 02:10:56 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm2773923a91.4.2026.12.27.02.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:10:56 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mm: annotate data race on compound_info in folio_flags helpers
Date: Sun, 27 Dec 2026 18:10:45 +0800
Message-ID: <20261227101045.1829312-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When CONFIG_DEBUG_VM_PGFLAGS is enabled, const_folio_flags() and
folio_flags() verify that callers did not pass a tail page by reading
the low bit of page->compound_info:

	VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);

In struct page, compound_info shares the same union word with
folio->lru.next.  Memory reclaim and LRU helpers such as
lru_gen_del_folio(), shrink_folio_list(), and move_folios_to_lru()
update folio->lru.next via list_del() and list_add().

Other threads holding a folio reference or lock may access folio flags
without holding lruvec->lru_lock.  They call const_folio_flags() or
folio_flags() and read page->compound_info without synchronization
against concurrent LRU list updates.

For every valid non-tail folio, bit 0 of that word stays clear.  This
race cannot trigger a false assertion or corrupt memory, but the
unmarked read causes many KCSAN data-race reports.

Annotate the page->compound_info reads in const_folio_flags() and
folio_flags() with data_race() to silence KCSAN reports caused by
list_del() or list_add().

Fixes: 4de22b2a6a74 ("mm: open-code PageTail in folio_flags() and const_folio_flags()")
Cc: stable@vger.kernel.org
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
This patch fixes the issue
"KCSAN: data-race in lru_gen_del_folio / mapping_seek_hole_data",
which was found by our modified syzkaller.  The reproducer and kernel
console output are available at:
https://drive.google.com/drive/folders/15BJVHinsNifRrgti88DQRbzxOBBRlaXW?usp=sharing

 include/linux/page-flags.h | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index 0da1f1ec2e23..5a3e2bf256f2 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -342,7 +342,11 @@ static const unsigned long *const_folio_flags(const struct folio *folio,
 {
 	const struct page *page = &folio->page;
 
-	VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);
+	/*
+	 * compound_info shares storage with folio->lru.next, which LRU paths
+	 * update concurrently. Bit 0 stays clear for all non-tail pages.
+	 */
+	VM_BUG_ON_PGFLAGS(data_race(page->compound_info) & 1, page);
 	VM_BUG_ON_PGFLAGS(n > 0 && !test_bit(PG_head, &page->flags.f), page);
 	return &page[n].flags.f;
 }
@@ -351,7 +355,8 @@ static unsigned long *folio_flags(struct folio *folio, unsigned n)
 {
 	struct page *page = &folio->page;
 
-	VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);
+	/* See const_folio_flags() for why data_race() is safe here. */
+	VM_BUG_ON_PGFLAGS(data_race(page->compound_info) & 1, page);
 	VM_BUG_ON_PGFLAGS(n > 0 && !test_bit(PG_head, &page->flags.f), page);
 	return &page[n].flags.f;
 }

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0
