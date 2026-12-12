Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043252;
	b=Q0ubOYbuZV3oth6e7wkMzPJymLYXJ/Cxb3GFEIFMUGiJ3YOaO6tboXDlVUuyeqGPKCtf
	 bejrPBiA7tQdgi4JzaaVZJlQmD26IAlDvXXMY72Evlpg8av/wYWlbLmiut2kc3XmbzRYn
	 fIlRE2lHRgXQtFFXvunBaojaWAkN53CXBA6qCE39LF+NLVpxW5ALlXbJWvEVPcFaXQTCJ
	 NO0Lf0JSUpdOzW1sfwwBT1Uqf4PFioBpE5azou8/G1V4VUL+DA0qmIffqnAuSKP0FHVCA
	 QGqO0L8ZQauKxHcG2tYYbxUzychNUNx7eIM9w7r5sgXLEPWEociZMn259hKgy//7TVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Uk1d4Km/M8Za+zWibnU9RSv92CJQNUJb07dOq860v/Q=;
	b=KXp4uRoMPDeUKfSiHfBH052R3MxoNQtwfuYR/sxhS9eU6y2MywhehSyPhHhc0KbWxtSl
	 PE6mPseCGP/v/X5XdO4J5FD2YHU6S/DNtDtEkVKzkPtoWW/veuHAMfjzyj5hEDadQMCCe
	 0Li0VHtWUtz/14kmcg3FqvEVgimMFYZpWryypA6+utqNOF06HRJbhTioNwGnm29YUn3qb
	 ScpLxVfl/KQBndFDV0zveeE/430odcknzhy/pqH6XHWq4UQQQIjKJueZgRS9+MC06/6S2
	 NpMBTPq5iNNW6MrSQnLg9RZrCTWx7BXKs2t41t5HPNzdJqrpVpWpMxaXVBtWYqIGDpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eofMJFKJ;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B02606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eofMJFKJ
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f45de3b78eso5041325ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797043251; x=1797648051; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Uk1d4Km/M8Za+zWibnU9RSv92CJQNUJb07dOq860v/Q=;
        b=eofMJFKJI41ChUVnJbNFf90cIet0bPpwfPS5a+vwlTMvRYaP7tYTaXjZJRdfNKDDe2
         dWyMv6OoqTik2KG16wXr68ABhQh4jJdtIorI3oJGbAPicS0bVcKhWj8kvKyEsnjXogXd
         FBNgeMZ50k4CTmvBq+d3iBrbyZmBYdhNnqOcXvYy5ukG+eExOE9J6/hbFH+Vybt/N0ts
         kddgGZ6+OhaqCYUenk3o8y6PBoPPxuxFr7ryA76zkBexEs8awfpnyYTcsqRds7LKM3Wr
         IeTClztUslpz5GJAEa+knOcWZwg66sb3x3y00EoI4jrJZ9lYKj1Q1T+71gcO1TrMUzsx
         hFCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797043251; x=1797648051;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Uk1d4Km/M8Za+zWibnU9RSv92CJQNUJb07dOq860v/Q=;
        b=Tti6xPa4BfsQ3yACVDwG1DiiECA9ibJssAFC1GqZdJfBZ2reEcH8Xcq2fsWXXwHake
         /A+iuQyxepBgWO0FUbHVUdIYBAE86TuvAvpiXDlJaCPMlDDqViAast5FC/oQEQaq0PpO
         ktdvZPwV8/XUWY9zuEUAEhzk7tdaTvqfJ/GXPwk03KgOYN3eme06t9e33L2ZN7UZUIQh
         9FnYtjvPGea7jZDv9xBEe7/FIhiYSlfSdTdGoqvEiOzsOvt2lSHA9vKx30J9NNZHpSm9
         DqAuDuh92y9AfhVBKbzYPwInrhPQs8f5z8NZpqGsMDxiYKVvRvLGHXIpXxuC0amb8EtN
         5GMQ==
X-Forwarded-Encrypted: i=1; AL+hErFLKXOpaj/0MYpbMAM2k9zJg85df7IvOhH2fap6+Z+ioLwuSWAZWH4ddDBgzcRn53dL1vdVDugiB40Zpjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKHiRCEDgAoZxqB1mkSloXidotM/b4r9qPrs8YNyv3kysnugvx
	CleQiJzAcnjmv9YdNIYwaEsyEeSrrTFArIfkndALKWNGn6G+VozrSgpT
X-Gm-Gg: AZFdTZcdOyyJkLLH9pLwRI2ikxPN7SlQt2NoY2nspqbd9JRXGJZEQP/w3wKNbz8hCFR
	cwTI2X+47lvY3QEQPVnCtNoEKiPo1umRjmJJLJgOzEUI0cz4ILvmG6s64/hqYPYvMwMTkKLH5eW
	Pplpdbdjk5nF2hNKFXbvLoHvzcs73bgWKr16G4VpOmROibSao+QU+TwmsxqL8ldZLEec5Ff8mMs
	IMqL4tSC+Y0hBKNj3nSv36rsTMywKBkTQqCAmWVpstO7d9oasIDfOiOlv6VZFFtNyyD8sIXIr6m
	050r7WbA8Avn0MZ6qg8V/HZq5w7NPyi5Bi+os+SgFlXBAwI205EBKYg77PBuA5/zCO6kFS4QQ0h
	pZsolJTxVmL/WhGgOksD08O/P9rFATahb1QtsOZPof+BE3FCC/KL8KEVfBlglDVjoSVgUYggdXj
	Ywifmo07/jJB+txrGBGEZIetdAaoXU87tmZ696thjxAltzrWe33GhqI85nCU7zyxGQyMkDIqsFb
	YlHN/OKU9+wFer6+mRfhmN1okrPFjyyCuJ5BH9NT+NMulluYc191X2wEVuwykQTyus3/IZAmAi8
	ZkC8wUCmOEHyDv14DtoVEWD9UBr49/W6yPSO
X-Received: by 2002:a17:903:234e:b0:2ef:da10:beaa with SMTP id d9443c01a7336-2f49a7d9e2emr18876995ad.1.1797043250871;
        Fri, 11 Dec 2026 18:40:50 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ae52asm29953675ad.66.2026.12.11.18.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:40:50 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Sat, 12 Dec 2026 11:40:46 +0900
Subject: [PATCH v2] mm/zswap: make zswap_pools xarray lock IRQ-safe
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-zswap-pools-xa-irq-v2-1-ce8a498b9797@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NTQ6CMBBA4as0s2aMHX4qXXkPw6LACJMAxdYgS
 ri7kQO4fYvvbRA5CEewaoPAi0TxE1hFiYKmd1PHKC1YBXSmQpMm/MSXm3H2foi4OpTwwLK+sMm
 aMi/ZQKJgDnyX9UBvVaKgl/j04X08Fv2rf7lFo8a00HVOmWlTQ9dudDKcGj9Cte/7Fy/PvWm0A
 AAA
X-Change-ID: 20261212-zswap-pools-xa-irq-9b8e74c959e7
To: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Jianyue Wu <wujianyue000@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797043249; l=4856;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=fFLS8jVmsYb+bd8K3xJA5niHUm58NIv1HjHSMJ4cVzI=;
 b=6QYAzCl7U81rsrKAZLC/dNccuyszS8YWbvZNavmFfYrdZzR20wOOrwCQRuMdIrOkO9sVdyMO8
 68EHwDZhItTBO52/X/zqLtv2yGvoKG43gdTtql4eTi0FEsE6mXPRiat
X-Developer-Key: i=nogunix@gmail.com; a=ed25519;
 pk=NgtNsZ+zeVmdqlocewi1nv2/pD3VYxk5S++pnPHKDf8=

zswap_pools is currently initialized with XA_FLAGS_LOCK_BH and updated
via xa_alloc_bh() and xa_erase_bh(), assuming __zswap_pool_empty() only
runs in softirq or process context.

However, when zswap_invalidate() is invoked from __remove_mapping() ->
__swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
swap_range_free(), the caller holds swap_cluster_info::lock via
swap_cluster_get_and_lock_irq() with hardirqs disabled.  If
zswap_entry_free() drops the last reference to a decommissioned pool in
this path, percpu_ref_put() invokes __zswap_pool_empty() synchronously
with hardirqs disabled.  Calling xa_erase_bh() then invokes
spin_unlock_bh() -> __local_bh_enable_ip(), triggering
lockdep_assert_irqs_enabled() in kernel/softirq.c.

Convert zswap_pools to XA_FLAGS_LOCK_IRQ, use xa_alloc_irq() in
zswap_pool_create(), and use xa_lock_irqsave() / __xa_erase() /
xa_unlock_irqrestore() in __zswap_pool_empty() so erasing preserves the
caller's IRQ state.

Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8c0d16449ca24f4c9d82
Fixes: 6ff57b96ab6b ("mm/zswap: replace the zswap_pools list with an allocating xarray")
Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help analyze the report and draft the
patch and commit message; all changes were reviewed, verified (W=1 build
and ARCH=um lockdep test), and signed off by the submitter.
---
Changes in v2:
- Fix typo in Closes: URL (appspotmail.com -> appspot.com).
- Link to v1: https://lore.kernel.org/r/20261212-zswap-pools-xa-irq-v1-1-361b5247d372@gmail.com
---
 mm/zswap.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index ae19e301fced..c36503ad8aa0 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -163,13 +163,14 @@ struct zswap_pool {
 
 /*
  * Live pools keyed by id (1..ZSWAP_MAX_POOL_ID).  XA_FLAGS_ALLOC1 keeps id 0
- * reserved so it is never handed to a live pool.  XA_FLAGS_LOCK_BH makes the
- * xa_lock softirq-safe: it is taken from __zswap_pool_empty(), which runs from
- * a percpu_ref release callback in softirq context.
+ * reserved so it is never handed to a live pool.  XA_FLAGS_LOCK_IRQ makes the
+ * xa_lock IRQ-safe: it is taken from __zswap_pool_empty(), which can run from
+ * percpu_ref_put() in hardirq-disabled context (e.g., zswap_invalidate() under
+ * swap_cluster_info::lock) as well as softirq context.
  */
 #define ZSWAP_FIRST_POOL_ID 1
 #define ZSWAP_MAX_POOL_ID U8_MAX
-static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_BH);
+static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_IRQ);
 static struct zswap_pool __rcu *zswap_current_pool;
 
 /* Global LRU lists shared by all zswap pools. */
@@ -347,12 +348,12 @@ static struct zswap_pool *zswap_pool_create(char *compressor)
 
 	/*
 	 * Publish only after the pool is fully built, so lockless walkers
-	 * never see a half-initialized pool.  The _bh variant pairs with the
-	 * softirq-context xa_lock taken in __zswap_pool_empty().
+	 * never see a half-initialized pool.  The _irq variant pairs with the
+	 * IRQ-safe xa_lock taken in __zswap_pool_empty().
 	 */
-	ret = xa_alloc_bh(&zswap_pools, &id, pool,
-			  XA_LIMIT(ZSWAP_FIRST_POOL_ID, ZSWAP_MAX_POOL_ID),
-			  GFP_KERNEL);
+	ret = xa_alloc_irq(&zswap_pools, &id, pool,
+			   XA_LIMIT(ZSWAP_FIRST_POOL_ID, ZSWAP_MAX_POOL_ID),
+			   GFP_KERNEL);
 	if (ret) {
 		if (ret == -EBUSY)
 			pr_err("cannot allocate pool id (max %d live pools)\n",
@@ -436,12 +437,15 @@ static void __zswap_pool_release(struct work_struct *work)
 static void __zswap_pool_empty(struct percpu_ref *ref)
 {
 	struct zswap_pool *pool;
+	unsigned long flags;
 
 	pool = container_of(ref, typeof(*pool), ref);
 
 	WARN_ON(pool == rcu_access_pointer(zswap_current_pool));
 
-	xa_erase_bh(&zswap_pools, pool->idx);
+	xa_lock_irqsave(&zswap_pools, flags);
+	__xa_erase(&zswap_pools, pool->idx);
+	xa_unlock_irqrestore(&zswap_pools, flags);
 
 	INIT_RCU_WORK(&pool->release_rwork, __zswap_pool_release);
 	queue_rcu_work(system_percpu_wq, &pool->release_rwork);
@@ -499,7 +503,7 @@ static struct zswap_pool *zswap_pool_find_get(char *compressor)
 	unsigned long id;
 
 	/*
-	 * __zswap_pool_empty() can erase from zswap_pools in softirq while we
+	 * __zswap_pool_empty() can erase from zswap_pools concurrently while we
 	 * walk.  rcu_read_lock() keeps the walk consistent and each pool alive
 	 * across tryget().  xa_for_each()'s own RCU does not span the loop body.
 	 */

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261212-zswap-pools-xa-irq-9b8e74c959e7

Best regards,
-- 
Masaharu Noguchi <nogunix@gmail.com>

