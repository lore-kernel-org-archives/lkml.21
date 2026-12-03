Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292866;
	b=yuRaqQy6IKu688JsA7Wqa7EAZSKgiuBnA1JItJt2vohuYzvf+4xWH2RsrAV/AmrCPIaA
	 kwrLeWCUc0MiRl3/5xRbbBuVM3am6/bC2qhKBvV/6v4WQCWjEABtwEYcVWDOiggpidPVg
	 YFMHEPTWyPuiDP4pHMW0oHtdwZcaZyE56fnVsRty58AttaXZ7HM8J/7qsuZiu4BgY1puG
	 6Pzu3MVp4KgRuTf4omJ9AAnn1EGF/FUxjUrB56I3CaUtgxYFMG0DF0iz8IL4HZmxU1t5m
	 RY+tgZ9+UxUEJm7rF2CNjpzqI5lnwkZzIQf6WpsQem/rJ16Wl8Jrlq/lcPnWx2szg0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
	b=hHCwITTgH5ua+VfcCmgtiHDVQPaWJ7/fWvuVJYmyZNzaKSq8RRWVE/xxOBGnx1X1rGD4
	 wcR7T9nH2RE75JvRNr+PamPRuHZArMs8M2cZaFt3ciKTeT8sVAt1RFIqPR/U+/1ZaqgUW
	 jaQRGfYbNxvmQBF/OKM/EAZ9+7bTVJVje8mkJVvkLGImqpUSjttI5/nNiskwj0MKbsu8z
	 KatkYLYawtTuajwrD3bNWDgHo0k7n5UsCRztcthzgK7SaBSbSY8hFX/CKEy8TOAYX6+vu
	 gOEMWehP3lS5QeHhp/E8VE/qQ4GH7RksYWNu24dkGTa1UQf/RiG6rDNOl93NnMz9cag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Z7m75k1L;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A878606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A878606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Z7m75k1L
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so447531eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796292865; x=1796897665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=Z7m75k1LJPKa5lzYyFjkAXzAwu3zNgLd+fwCDv2RkRyCsHIwDkRypBunfSX+EApFg/
         x6/UZiFBMajWVyWbOXQBkDVVnIOxFzYgfv82xFQVcfOu8KN0rYDB4dcp8KLELJ8cObD2
         CrHxzW0iwQz13rYxzSFVFR9RXb68G4bnf55xk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292865; x=1796897665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=ZNqWZQBeqIy9Z9bOx8EiTM9pVnYpWN8G5ZcKQrGWlCl+RV4LOPuUL7eQO4dD85s5V2
         yyYuVFuIhh77h0mTMGTtXksdsyfe/yHK95fRRA3Brvg6u+4pN/bcbrDDkmf1SYL1AmeE
         AA5j/7JBh8H2FbUKNn5JE+ePS93g17ZVe7cvBr01z3s7CzISaSSQ5TwEQLnxQSmuAASB
         MFZIJCyWCvbwV5iHpGWAcy8ws/NOiTz96iK/22dEqMN+BxNbLFg/eRkL4TNrtKhbKoML
         Hr6hxgz4k4qwiof/95CVZA7dxtwT9V/e3yOtOVoGiAGhXRprAUlvRl/+TukOoM/9Z+1K
         yheg==
X-Forwarded-Encrypted: i=1; AL+hErEubH1fpgE6J/qSSUmnpxgb/hrexrw6kMC2p51JoauVNVSwQ+WGK3Bi2lFT533RukrteNAsfwkKEzbBKXU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ao3UCKPYj9jx/cA9IuVzulvJts4rAh7vosZs55tJCOPWqi5bX
	3t77nPwVCGd+3L5tzomHpaDoDVM18YH55UVNauof88AoPVdKkgw/VY6m5Cdv2TlUJA==
X-Gm-Gg: AZFdTZcm7kDO+w/jxrV54x+ZxKnnafVSLKsjmZ5RnaZ6Gwf8gWGLtrGDnTQ+sQVdZ/E
	K7kIKHOdOOWX/N/VVdOtJeBy2voosAhe7zBCZbqZP6uwr2zQoVLnG3TN9qAcDR/RDJSTeKW4i80
	o4vc47e1wrKKubqPRNxRZ1aVbfcXx9ExkagQolE0n6L4qLvrN4ZgfYfz9cNEEB7z0ZcRA2YlX2D
	yyx77o/Cc5bfCZM69a/nkhYg1QjzUYr8WXB4wcQ+uzWWkzlVbA9ZxouZfq/mpX8rrQ74m7gZU5U
	MacU732kx7mZcoGvhNL26rmyHb0FJonFsv6SbRob76CplQ3hTaAiI9uudMMs/u3TuAERBLf2ISs
	DS4883QKsHmZnsnTRROIVodkz42d9q/IHYhHRBhutF5cLaTA+aVwjToa49RzavNQCGwGFRRf64f
	czi2h9Bh1k0gre6HDxXJMJwJD9I4gv//r/y67dQKf0Dkt0+gQtjLrzUVn2ICxUXi/shE36xiMYo
	lti7yRY6v7RAJGuK7yDoWxZCbFZCc17MMMUkalVqB0rpnbDO0XBwLBQpmy6eXcnauPCL+Q1Kb43
	IpyR3r4w3y0tOJrUq7XyZpuCZQEwhmm8wf0jQLd5olV6QZtYXCIIYFdXGOw2+WMAJd/86RQ2pt2
	u+InPo9r99f3dUnhaEDBklNz5LEH+x2bPkE8dvH0=
X-Received: by 2002:a05:693c:414d:20b0:386:9f89:aa80 with SMTP id 5a478bee46e88-3869f89aee3mr37800688eec.0.1796292864799;
        Thu, 03 Dec 2026 02:14:24 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm142897056eec.21.2026.12.03.02.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:14:24 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Chris Wiseman <chriswiseman@google.com>
Subject: [RFC PATCH 2/4] zsmalloc: introduce lockless zs_class_can_compact()
Date: Thu,  3 Dec 2026 19:13:35 +0900
Message-ID: <20261203101411.3609533-3-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261203101411.3609533-1-senozhatsky@chromium.org>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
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

__zs_compact() always takes pool->lock for writing and class->lock
before checking if a class can be compacted, which can be expensive
and slow if the locks are contended.

Introduce an optimistic lockless fast path and check
zs_class_can_compact() locklessly at the start of __zs_compact()
before taking the locks; once locked, the loop checks it again
with exact counts.

x86_64 QEMU/KVM (8 vCPUs, LZ4 zram, 64 MiB across 64 size-class
buckets, medians across interleaved boots):

                                            before    after
  No-op compact (2000 calls)               9.50 us  6.01 us (-36.8%)
  Partial frag (4/64 buckets, 50 rounds)  11.75 us  8.68 us (-26.1%)
  Contended compact + 4 I/O threads       10.27 us  6.40 us (-37.7%)
  Contended concurrent I/O p99             4.57 us  4.40 us  (-3.7%)

Suggested-by: Nhat Pham <nphamcs@gmail.com>
Suggested-by: Chris Wiseman <chriswiseman@google.com>
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 mm/zsmalloc.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index e4a359fcfaa8..6e4caf264330 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -535,18 +535,27 @@ static struct size_class *lookup_size_class(struct zs_pool *pool, size_t size)
 static inline void class_stat_add(struct size_class *class, int type,
 				  unsigned long cnt)
 {
-	class->stats.objs[type] += cnt;
+	WRITE_ONCE(class->stats.objs[type], class->stats.objs[type] + cnt);
 }
 
 static inline void class_stat_sub(struct size_class *class, int type,
 				  unsigned long cnt)
 {
-	class->stats.objs[type] -= cnt;
+	WRITE_ONCE(class->stats.objs[type], class->stats.objs[type] - cnt);
 }
 
 static inline unsigned long class_stat_read(struct size_class *class, int type)
 {
-	return class->stats.objs[type];
+	return READ_ONCE(class->stats.objs[type]);
+}
+
+static inline bool zs_class_can_compact(struct size_class *class)
+{
+	unsigned long obj_allocated = class_stat_read(class, ZS_OBJS_ALLOCATED);
+	unsigned long obj_used = class_stat_read(class, ZS_OBJS_INUSE);
+
+	return obj_allocated > obj_used &&
+	       obj_allocated - obj_used >= class->objs_per_zspage;
 }
 
 static void __init zs_stat_init(void)
@@ -1999,6 +2008,9 @@ static unsigned long zs_can_compact(struct size_class *class)
 		return 0;
 
 	obj_wasted = obj_allocated - obj_used;
+	if (obj_wasted < class->objs_per_zspage)
+		return 0;
+
 	obj_wasted /= class->objs_per_zspage;
 
 	return obj_wasted * class->pages_per_zspage;
@@ -2011,6 +2023,14 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	struct zspage *dst_zspage = NULL;
 	unsigned long pages_freed = 0;
 
+	/*
+	 * Fast lockless check to avoid taking pool->lock and class->lock
+	 * for classes that have no compactable pages.  The exact counts
+	 * are re-checked under locks below.
+	 */
+	if (!zs_class_can_compact(class))
+		return 0;
+
 	/*
 	 * Protect against races between zpage migration and zs_free() /
 	 * zs_rebind_handle() (only when ZS_OBJ_CLASS_BITS does not apply),
@@ -2018,7 +2038,7 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	 */
 	write_lock(&pool->lock);
 	spin_lock(&class->lock);
-	while (zs_can_compact(class)) {
+	while (zs_class_can_compact(class)) {
 		int fg;
 
 		if (!dst_zspage) {
-- 
2.56.1.987.g2ec0ab4260-goog

