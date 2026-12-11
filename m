Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007204;
	b=ILN1thLfhtxoN9r1Dm9WLOgXhZkOS8tZeu1ZuFa6zLnOsr6a2SDyoIRe/65OtQcHdzX6
	 n05tiGPdt4irXYjb6og6ZYDjV9Yx4TSZzHJILioHzdgPy6x+mzKJBgLsrptpWXuNzIKhl
	 9nLKicIRJtwToux3MZaeklkygMuK/oL+DQvBb2GkGhj8gISW2z4EZvZAJV1jv6lP9P245
	 L7J0nNbSKyQcCiEZpbkOcL4TZvRcbLePjML7WkfaT42ffDrISp+9rDbHnStl5lR1Al8Wb
	 hfr9kpEf005DpgQAwKAic9ikVKxUnLEYHAX8o+BOz+a+JpuNrAk+UTH2PV6Fi06gkxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bdKXjDQWGYunhbY8VMW8W+GxglVXHbM8oRn8mdhQVfM=;
	b=xe6uHxXuSHtKyVFZJg56xl0pODe2lB9r+6s4UA3jG+3Mv4yECY0JBBAR9NKQE0SN7XJc
	 sko6zVDtpfKnD8Ls+y3RXnbgWED/pM6Z2HgV7aBrWcPjJSKOSo5DvbeB87KvMGldwrYYD
	 bD8EEcjfDjhAqYesmJNdghl9k4fdqSZWKtq2vE1Mx1kbsWWXTXj6OcwRRlKCV6IvEuEK5
	 RL5RbRJnKIM8Kvpk5gcoBjfihvFkT8KBHb0Jxp0mJm0i4mvvgnE9hTlSsBGdb6uuekJ8I
	 vc5qrT/+HuxqhHHrSbeEPgg3hX7GbCz3czY861RlEsOMHz4m9GATwpGdLwGgbdsj82A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRN2vvFt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849A5606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRN2vvFt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D51BF1F01568;
	Fri, 11 Dec 2026 16:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007204;
	bh=bdKXjDQWGYunhbY8VMW8W+GxglVXHbM8oRn8mdhQVfM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QRN2vvFt6JgvY4juXIsS6KALTo/LB2plh3/gHf/ziKYcsRoiM86pHL+tLGN/Hcs3R
	 AdDdiVOcIQB7gQhWpsJCdMXRtGq33ifnkRpGu++cJaAknXD6TyZ5P6XFs5cqkYD4Io
	 j0c4VwjzByv6ps6eCZ9y9v+7X3EwQWuVJqHPpespiXc76GBiKg6ooq4PwFNyEm2pLY
	 YegA8hun6lFwotCw7ji0YnuV4kwP8/aYh2nAlPt8hIdO0DilQQ2jtNnCpo+SuLkrNh
	 RaWKzspM5p6rqLudrme9IeiLML9xy7us2T849gUTfbxxPRRBEx9JuWLVwgp8x/z29E
	 KGVpiaQN7s88A==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [RFC PATCH 05/10] mm: zsmalloc: unify size class lookup helpers
Date: Fri, 11 Dec 2026 16:39:49 +0000
Message-ID: <20261211163954.2782889-6-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
References: <20261211163954.2782889-1-yosry@kernel.org>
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

Now that the ZS_OBJ_CLASS_BITS and !ZS_OBJ_CLASS_BITS implementations of
obj_class_get_and_lock() have the same structure, factor the class-index
lookup locking and resolution into helpers and unify
obj_class_get_and_lock() into a single implementation.

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zsmalloc.c | 67 +++++++++++++++++++++++++++++----------------------
 1 file changed, 38 insertions(+), 29 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 3abfd5947ead3..6dd84aa7d2735 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -1408,37 +1408,48 @@ static unsigned int obj_to_class_idx(unsigned long obj)
 #endif
 
 /*
- * Resolve @handle to its zspage / size_class and acquire class->lock.
- *
- * When class_idx is encoded in obj (ZS_OBJ_CLASS_BITS > 0), it is
- * invariant under page migration, so the handle can be read locklessly
- * to pick the size_class.  Once class->lock is held migration is
- * blocked and the handle is re-read to obtain a stable PFN.
- *
- * Otherwise (32-bit, or 64-bit fallback paths like UML where the
- * encoding is disabled), fall back to pool->lock for the lookup.
+ * Resolve an object's immutable size class index.  When class_idx is
+ * encoded in obj, this is lockless; otherwise pool->lock must be held
+ * across the lookup so page migration/compaction cannot move the zpdesc.
  */
 #if ZS_OBJ_CLASS_BITS > 0
-static inline void obj_class_get_and_lock(struct zs_pool *pool,
-					  const struct zs_handle *handle,
-					  unsigned long *objp,
-					  struct zspage **zspagep,
-					  struct size_class **classp)
-	__acquires(&(*classp)->lock)
+static inline void zs_class_lookup_lock(struct zs_pool *pool) {}
+
+static inline void zs_class_lookup_unlock(struct zs_pool *pool) {}
+
+static inline unsigned int zs_obj_class_idx(unsigned long obj)
+{
+	return obj_to_class_idx(obj);
+}
+#else
+static inline void zs_class_lookup_lock(struct zs_pool *pool)
+	__acquires_shared(&pool->lock)
+{
+	read_lock(&pool->lock);
+}
+
+static inline void zs_class_lookup_unlock(struct zs_pool *pool)
+	__releases_shared(&pool->lock)
+{
+	read_unlock(&pool->lock);
+}
+
+static inline unsigned int zs_obj_class_idx(unsigned long obj)
 {
 	struct zpdesc *f_zpdesc;
-	unsigned long obj;
 
-	obj = handle_to_obj(handle);
-	*classp = pool->size_class[obj_to_class_idx(obj)];
-	spin_lock(&(*classp)->lock);
-	/* Re-read under class->lock: PFN is now stable vs migration. */
-	obj = handle_to_obj(handle);
 	obj_to_zpdesc(obj, &f_zpdesc);
-	*zspagep = get_zspage(f_zpdesc);
-	*objp = obj;
+	return get_zspage(f_zpdesc)->class;
 }
-#else
+#endif
+
+/*
+ * Resolve @handle to its zspage / size_class and acquire class->lock.
+ *
+ * class_idx is invariant across compaction and page migration, so once
+ * it is resolved we can acquire class->lock and re-read @handle to
+ * obtain a stable PFN and zspage.
+ */
 static inline void obj_class_get_and_lock(struct zs_pool *pool,
 					  const struct zs_handle *handle,
 					  unsigned long *objp,
@@ -1449,11 +1460,10 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 	struct zpdesc *f_zpdesc;
 	unsigned long obj;
 
-	read_lock(&pool->lock);
+	zs_class_lookup_lock(pool);
 	obj = handle_to_obj(handle);
-	obj_to_zpdesc(obj, &f_zpdesc);
-	*classp = zspage_class(pool, get_zspage(f_zpdesc));
-	read_unlock(&pool->lock);
+	*classp = pool->size_class[zs_obj_class_idx(obj)];
+	zs_class_lookup_unlock(pool);
 
 	spin_lock(&(*classp)->lock);
 	/* Re-read under class->lock: PFN is now stable vs migration. */
@@ -1462,7 +1472,6 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 	*zspagep = get_zspage(f_zpdesc);
 	*objp = obj;
 }
-#endif
 
 void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 {
-- 
2.56.1.987.g2ec0ab4260-goog

