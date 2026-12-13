Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142421;
	b=1679KHRjUXwkSgDttJGC6nEDAAHbBhcPj2BRwzth+0BmYY8cRE4UFH4zUZXBejlOpKoq
	 hvtKKeUFIl598mHd2zgTpYmzakewSf4tP5WtVOhDawYkb8nCoCRM2RDNCG/wEekS1pqFE
	 hBU06hK+BG2OeRHI3I9IW9VDuTRmOlES0bgnDyZJm5f/kBUVqG3BWNa3xtolnlSp6exrE
	 zYzB6TB0IFpMX04/G4x8ambkN9EwtJQkQhnwz/SJnr4GawOFSdsNEIxexbE7WmypOOUbd
	 K9rojx0jkt609uhQTlz6bhsXQ1XfWPbAeMU+MZGLDIEefRChrcWw9Gq8m1Lyh9c/isw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=jf953KlSNWJVqoRHyLS1X0Lq/PWUpR1sMUyC8blcO/I=;
	b=z2s881JdszC524FvYirNNdlmOoQ1sz9Hej3HzMZ41WyfBJgqIV1PJepExK08rRff9l4k
	 Hua1RQuVArart4Pxhz6l8u0HPL8ktrcHn1qCj9bQ3njDeHS+HO0ObPYFuCj0/ge8CoV7k
	 TqLGI5T48f0yaWm79zdsrdBlUSinX0RHq6+NEUuyHV9sUZK7DIJdpUNtNPMw/ZhWJ3eCG
	 r8+QDeeKGyz9JAPzO2ElvJYg/qDWgHUqOlKIzlvsHWakJtZDmAUHqeQvUshpmLP/1mPiT
	 fj2l0M5Z9UtENgTl3v42JosmPpbcGtGESmr3CNplP72C1a9wdTA+gI6MIdrH4646WSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyvNDMX0;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A77B606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A77B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyvNDMX0
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b4ab53a966so271725a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142420; x=1797747220; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jf953KlSNWJVqoRHyLS1X0Lq/PWUpR1sMUyC8blcO/I=;
        b=zyvNDMX0ZEZtXAJzmRKR+ro2hIQ+xYSOXB2NkJf3HZgKW5ltLSCkdzTpmff5zjCKmE
         LiLhCDZTMq6qNqRrkqeowYihbRM3Y3fewjnC7rwjTeagKM3e5QAD5B76m++eISqjT5Hw
         xUqYZxP//UuzOb3kBV0xXWPzKsujW6RCOovtjt12l/N/6wAETztN4Cgn1CwYm6+VGwz1
         bvww7IjbXldrcLCUTfTo8R1CpD2J2r5eclOhYmPQPz6PQEKJLplv63NTnqNLaCMINMTX
         xzjCC3gnvHm0e5s4iu0pwMRK6S0Ap+sASymZQo+ArROFgB8XQ3CAIvTkgLyn4jfq8ocJ
         xVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142420; x=1797747220;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jf953KlSNWJVqoRHyLS1X0Lq/PWUpR1sMUyC8blcO/I=;
        b=unUThR3pr6PZSzY5z7JtkXVbY/+x/7vM8nN57B+NumFHWv3op/WcncdP6lwUVq+F/n
         tOAJ6vHoZ5oME3lLp0AEet9Mhhxbq/585eSmiyEOAL7mt0cf9lTgDFbsXx48ytwhIwKO
         t435cke7V68vLPJaTjXYAJrgNyK6S8Lha3AfzlSeeyiBnMFf81a3sqlQvhUHgYAhU7+L
         mqn3A3xbvctX3AbKwt6oTwSjqlvy2vXZEAW/HiF/tMJTTh66F8fLnUon6gfJhM4bwhDm
         moDFexUooG+i1gNMsTFQBx7W68snXbwnorK7uf2jziIoOUbfYOcNVEp3lF+qPi/6Nplg
         9CBA==
X-Forwarded-Encrypted: i=1; AL+hErEITntg99S32kIxP6wYf8Nf9oO9//ULBdQPYtVKCMiyhfBM/5lj6FBbz8IXxRSpiuJs31L7a84vbw98wrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4WWhPVUIG7qgH7qrSE1BRtyBe1TbEDmpgEDqPkdVSbQNhGEdZ
	+Q3GmX8moNXKT6tl1/VmrSVqLC1OqFBnAVK47j8R5j/uGG7oLpOVD+Bch9sHuw==
X-Gm-Gg: AZFdTZcL0MlwtGe41lWO1V6Qa3YZP6T3K7IA6+QDHmVeJW68q2lyum1dcIysb7zVy7t
	8c7ubAozvwJBboFjswKV6tkH/iD2cVQowuLVh8SJhOKpSKqWDo5DS9neEqfq6cbE5O4uMBPbJKh
	vmdFTVmnUiWyZaotiaXbO1rMM7fApul8tka0AxjdL3woQVdt2URJpIokoJEMz4/koeNOFE4OadX
	Lwt33gx2bT1k7j2H1KNnT3KaRq8HpxO9LT593jCi95ayPKzeae0/rg/Xiv3xSEXqBV7lnNrVHRn
	txHipccnM7qUJ7rBjwTvU9ZBiorDwMi4w/UYutjTTBURa9xEJl6xYsZ80GPPtL5H9lyu/4F/EDw
	R6T5WP8kn/cvRbR8cj2vUKR6zo1xVFN2crsZVS20X8716ET70T5At7qv/zUJB1vXxqsFmEpQ4NV
	zIpFXsabm33tyt8T+AIjy/n3Ir5G35qMR9c6fJE+SiJlIj4rohhhFWzO/S9hnZ9gOC4Vuy+fH17
	wgJ6m3OlMGJgWYymlFO15DzeqAh9UqSVnSBI0vOkiwBlypgKV5FvTY/xmTTHWlf+NuvILge0+lq
	RnQa8VT1m8KYIR2XBEDwmwV/zyQEaYukP5dgCvXYMDZKqWVgiPuHwP+PlA==
X-Received: by 2002:a17:90b:558f:b0:3b7:e58d:8cad with SMTP id 98e67ed59e1d1-3b8dcd9b5cfmr4957790a91.1.1797142420298;
        Sat, 12 Dec 2026 22:13:40 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c58d9sm10740915a91.15.2026.12.12.22.13.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:13:39 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Sun, 13 Dec 2026 15:13:36 +0900
Subject: [PATCH v3] mm/zswap: make zswap_pools xarray lock IRQ-safe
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
Message-Id: <20261213-zswap-pools-xa-irq-v3-1-ae34b0074e4f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNTQ6CMBBA4as0s2aMLT+lrLyHcVHKCJOAxdYgS
 ri7gZUr3b7F9xaIFJgiVGKBQBNH9jeoRJoIcJ29tYTcQCVAHVUhlVT4jk874uh9H3G2yOGOpi5
 JZ87khjQkAsZAV5539HxJBHQcHz689sckt/qTmyRKTAtZ5yrTTarVqR0s9wfnB9i4Sf0nFEp0V
 NrMlLXRRn8T67p+ABnSrz/3AAAA
X-Change-ID: 20261212-zswap-pools-xa-irq-9b8e74c959e7
To: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Jianyue Wu <wujianyue000@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797142418; l=5176;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=+PSxJFInkhpM1n9Jq28RQuptbfIdVaNdz1Bqm0MFEXk=;
 b=5vtA8waWVOr7Ue7g6KRqqinS2cD9nfKDrS8es/BLDWTCgDwQu2goTTvUVnd7TDN1wmYnBlmg4
 ALmToTQy1lLDHWjo5KWwrqFh6gLle8IFlAtrCuXRz9iH/zJ1PzSdRm+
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
Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize layer")
Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help analyze the report and draft the
patch and commit message; all changes were reviewed, verified (W=1 build
and ARCH=um lockdep test), and signed off by the submitter.
---
Changes in v3:
- Point Fixes: tag to 2732acda82c9 ("mm, swap: use swap cache as the swap
  in synchronize layer"), since __zswap_pool_empty() already used
  spin_lock_bh() before the xarray conversion (reported by Sashiko).
- Link to v2: https://lore.kernel.org/r/20261212-zswap-pools-xa-irq-v2-1-ce8a498b9797@gmail.com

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

