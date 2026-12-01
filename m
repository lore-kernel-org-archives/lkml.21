Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103452;
	b=UubPAEW6D19UTOKc/rXOCcIDP35Fe6yI7ZfriPDW5uGeazncyrEO37aOEbHM+DLZLxWk
	 iKnLIssQiTWb2Al4GjCmn3JZUTOJV0FVEpdWNRwhFjdo0bds6qZJDOpKpqklmeV2zoxFg
	 YsV7UHOOJvKB8k3rasr5HuZ7+5rxyNzJwBo5foQPXLFQtZaExXpAOMGfjpqdHAxDeDhk0
	 xUk5bBXdcd8uu60vvn8G8r4yiDr0Jjnde1hObbrolY+Qa/p8tB28C6CIKbqJuAKbbg8j4
	 ixj/ipb6Fj8CzmcKuCmaWTZ77PLrLt/jUNTUbiax8P6tJOsq4w+3uCcdRXti50cqbVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QLZsy5fgvQq6I8m/oBwq/qlOxMxDl7sG1jdOXiVmGDY=;
	b=oqPo6uopcQ7coNWd7uW1y28/9z+4DgI/5lyyeNQzcRQtZM+GR1D+PRsEe3z4F0DXLc6h
	 RZ09lycNpubDKCUQb95/kf8yegBEC5n5N92FkBWRSL03gdKheaM9jQA97x/M4INixhDwu
	 5pB/BJgfhi9veUW/HnnDMQf4bitTqiHqwCBN/ZkVX0gjS+6vEFIElMY/yDFzTBthJ8AeX
	 nuHvfsdsmzrjd+SYFPtNv8c2ZBXfpy9x6kl558Co50PQddljkP4xJkicc1jmg4EPuBKJy
	 s5Ku/uxqiLzENSnlUuYdc8NCZ3PkU6ZE7XrnuSTPqJx/Ss1geT3jKOwvzrDJgsDNkIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtIe4f+E;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C2A606A6A1
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C2A606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtIe4f+E
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5adf7eacdso15958c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103451; x=1796708251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLZsy5fgvQq6I8m/oBwq/qlOxMxDl7sG1jdOXiVmGDY=;
        b=FtIe4f+EjA9UQd/UQGjZsAA5OOR4IKU29YU/aIfsDtm4GxymjZn8v8ZbRfOjtCQsRP
         tnN8HlSDUuxXFTHKofS2rcKRd6vkqFiuchWHn92BN/zwueedNEePECQAxMgoOghdoqCS
         B0mQ6lp8ZrQBeBfN4Gz2mDvHBqcR5TmK5cLSnsxHwv5UEaGOuJ9mJSufj6vqmmK3jIUG
         UoM8i+V0dlBpzFAQTMHuZjwm9mLExvxb8gzWwYrfbHhBmpWaWO666bn7GEZ2LhSdVzov
         cA3uhNEYryhYXoLWUkEXZCT+t6BclmyceGrHP7e6s7ewZQqG4NCXIsjCi5cuQGAyOT05
         b4hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103451; x=1796708251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QLZsy5fgvQq6I8m/oBwq/qlOxMxDl7sG1jdOXiVmGDY=;
        b=ylvUwnGFhqCiks3uf6JzpMBTAqXfD9ANmvhxMgU+rsZ3AgX/6i2kwSoN8UDzQSue+Q
         XWa/YNBnBVI3qyCAgMaaPgGJPyDt6aJ0X/ENFfL3aJWIiA90oN0x0Grx7j65CdTSS5VO
         3b1pLJLBLNEqtAzApRgEmo94y8c0pwQ0BwY8U8u566le0SsVVdW/1odO+oR480M/Eont
         p7gzqvUBubxk1iCiegn9+8xOnvCW55gXY/4f+YGA6Q53fmmZo9Bw2SC8XcKXPes0ZHeV
         2PSwtsbkDYN+94ScT9zL1XJjpiCnosrrOxcrcrKxItyFP/95ylozn/j5Ymx1pHQXsJSt
         tQTA==
X-Forwarded-Encrypted: i=1; AL+hErHBycZZOqYAlxlqiAzSNApBxBZ8C/FibMTaVBqi7QABATt2qLMgDhBN2UiBhqJnE0fAhnYqJHWYtXfwVOQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gxxaTyA3CiMfHdlememkywuF3g4A/xInAzeKRrjgJ5+/ZUQIW
	p4dFmNkJgwCex9IQP1rV0G/5Lgs93EPLEKOwKcs2QbpRJyyVK4pPVb1x
X-Gm-Gg: AZFdTZdX/XFamfHGp0SECmL74SxldmPnbLBd7FslWkDUaoJxY/IfJ7PwDZVBfO9Lh7F
	dB+uvdoIsWquBrnQg+d73oQKV0e+VcEq/bQKlOWVAO6fr60O+NkizMXHHFhZKKNwWEdBl2TIxWe
	SKpTU3hi/vxBV+e7+yhBEwrrEx5c7P/4sjDRElchY2vIHU4axGlLcOA8iYWIemEf/eEQwKoNN10
	RdZqWJRwA3/sd8cohR4vtEtRR3f+eZRQcyAD18mjysCWPRnaEm0LyVNgNCVDz/CI/GMBcb8NevX
	LpRmu3zN7D1XyVJo8tF8lstib41d+ghFxR/n6rv7Bp1arJxe9Z0w6VlC+qi0o/craHcc/u5rBZS
	FIgRYSkpWzJhL2e/mX/xYuZtiQe9KKCgdrcQOdNPCPJzRdpRYsbIO6k58ehONoYnIMITeO7+Kxj
	nWhXY106F33Mbi73FEHTQN7fG7iTFJZiYEBqXw9fnNTpyG46hW6/1JXXWVego7zJ0SQvM32jX3A
	mqweEkR3rdMw9TQ0Z82DGR19mbqA+2NxtkX70bv/S+59e3p0OEzay7HaJLvqpO5hq1XiR/6M5gJ
	2Vln0PwO/xT2gRnGGKDt6rAGp9GkRTHe8ltFz3GXvM0=
X-Received: by 2002:a05:701b:260e:b0:1a9:c52f:655c with SMTP id a92af1059eb24-1b556900476mr40020517c88.36.1796103451056;
        Mon, 30 Nov 2026 21:37:31 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm81183292c88.1.2026.11.30.21.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:37:30 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: [PATCH v5 6/9] mm: zswap: Obtain folio's wb_enabled status once in zswap_store().
Date: Mon, 30 Nov 2026 21:37:08 -0800
Message-Id: <20261201053711.8090-7-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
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

Instead of querying mem_cgroup_zswap_writeback_enabled() in each call to
zswap_compress() for large folios, obtain the folio memcg's writeback
enabled status once in zswap_store(), and pass it to zswap_store_page(),
which passes it to zswap_compress(), thus eliminating redundant
computes.

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index cdca497ef8db..c0c00696599b 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -890,7 +890,8 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 }
 
 static bool zswap_compress(struct folio *folio, long index,
-			   struct zswap_entry *entry, struct zswap_pool *pool)
+			   struct zswap_entry *entry, struct zswap_pool *pool,
+			   bool wb_enabled)
 {
 	struct zswap_comp_ctx *comp_ctx;
 	struct scatterlist input, output;
@@ -942,12 +943,8 @@ static bool zswap_compress(struct folio *folio, long index,
 	 * to the active LRU list in the case.
 	 */
 	if (comp_ret) {
-		rcu_read_lock();
-		if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
-			rcu_read_unlock();
+		if (!wb_enabled)
 			goto unlock;
-		}
-		rcu_read_unlock();
 		comp_ret = 0;
 		dlen = PAGE_SIZE;
 		dst = kmap_local_folio(folio, index * PAGE_SIZE);
@@ -1532,7 +1529,8 @@ static void shrink_worker(struct work_struct *w)
 
 static bool zswap_store_page(struct folio *folio, long index,
 			     struct obj_cgroup *objcg,
-			     struct zswap_pool *pool)
+			     struct zswap_pool *pool,
+			     bool wb_enabled)
 {
 	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
 	struct zswap_entry *entry, *old;
@@ -1545,7 +1543,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 		return false;
 	}
 
-	if (!zswap_compress(folio, index, entry, pool))
+	if (!zswap_compress(folio, index, entry, pool, wb_enabled))
 		goto compress_failed;
 
 	/*
@@ -1624,6 +1622,7 @@ bool zswap_store(struct folio *folio)
 	struct mem_cgroup *memcg = NULL;
 	struct zswap_pool *pool;
 	bool ret = false;
+	bool wb_enabled;
 	long index;
 
 	VM_WARN_ON_ONCE(!folio_test_locked(folio));
@@ -1658,8 +1657,12 @@ bool zswap_store(struct folio *folio)
 		mem_cgroup_put(memcg);
 	}
 
+	rcu_read_lock();
+	wb_enabled = mem_cgroup_zswap_writeback_enabled(folio_memcg(folio));
+	rcu_read_unlock();
+
 	for (index = 0; index < nr_pages; ++index) {
-		if (!zswap_store_page(folio, index, objcg, pool))
+		if (!zswap_store_page(folio, index, objcg, pool, wb_enabled))
 			goto put_pool;
 	}
 
-- 
2.39.5

