Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909502;
	b=nGoh0rn/4s1hGtAI3xSQL7tctf8GotnToHNgU4WvCz0z+ziQh/by/iKGEdLOP2sSv+NM
	 picZvabkL+0eL2Jmgm1CLsl3vRVQYDZm399UY16czjZJaNktagjyiUBOw1QnG3lv18FVZ
	 NetCwJRzAE7wDFV4HtOg69RdmLBWwodpKitT0ePQbVcqsyoai+Uk0RUt1KCxGpFHaNm3K
	 0WkFT22NWWci8ymWse1EAS1XjjAK5t7bxk3r5mFY/j28WrGOIifmtrTBWaF294j6MD3Id
	 18CR/IPgt/XX4KGFf+mIQE1/qIPuccwkoN+Sbe3nYnJdVIoUvxoIkdny3QalcFGcjtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909502;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6m1rY+s+kwP5Ru9/4WzaHy5DiftikEqIewHu0UbjqB8=;
	b=T1+u4NHS9iI3QavUdJNdB8j24WYAb3eayzkUoep4wsqrgdwtVxIKVZj0Y49IGnLiJMO2
	 EkQy6F4KYOICrieBvE7exW3gGZ2JIhdlyNR2b8tlDwqekn/tLJ4LmbwWe7oF21f4GU1dH
	 BNYcL8t+iaIVrrWVfIXTO8ZjQs95kDxnTfXDxJ1Jc3v7PkVZxdtPm2ICD1SvJiuTs6WrQ
	 mWxHsFwB6C2dYBaOe2jcYoVJcw1s2R50B/op2BPcwktrlSAQ7n3EI3qYfk8SzxR6uwycB
	 YNIuxZV31IP+8XooHJ+MlSg2RrD9fVXAfWyC259g19FmI/cIdLLiex9Vy1tGTWABASQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ct1A3j9F;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478D160A263B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 478D160A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ct1A3j9F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=6m1rY+s+kwP5Ru9/4WzaHy5DiftikEqIewHu0UbjqB8=; b=Ct1A3j9FPCnDZfmAgzQheKHOrG
	ct3n2N8R3X91IDHVcxW/xvLC4IF6VnFFcmTNNvXR3bwhDeo1AcmHuFsqPdW4817OxKgSJUcG+GvND
	QrtxMhYHkwV1OMXS0we1i1OC7SkVyJKYHlL9zyUVlfBQJ6gupKEVA3qVxu6vaSzZI1O/uhBRjwJrT
	/CpmmJStfXlimTgKueIssh2QipPfRf4nQv6QQjIWviMTfwz/t9voPPqz8lYqLRxu+GvBqD6U5jUa+
	ThcVbUpfsx8qA89MrhiCFpup9qVDBPC1HGvizYG4J5dau9IKS9AFXMDnEez1CV+DDEijVCNo5eifL
	GCYmmNJQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOL-00000009Ynu-2I71;
	Tue, 22 Dec 2026 03:18:21 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 41/45] maple_tree: add mas_replace_entry() for in-place replacement
Date: Mon, 21 Dec 2026 22:16:33 -0500
Message-ID: <20261222031645.121343-42-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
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

During fork, every surviving entry in the duplicated tree is replaced in
place with the new pointer without changing pivots, gaps, or marks.  Add
mas_replace_entry() to update the active slot or root pointer directly
without rewalking in mas_store().

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 include/linux/maple_tree.h |  1 +
 lib/maple_tree.c           | 35 +++++++++++++++++++++++++++++++++++
 lib/test_maple_tree.c      | 19 +++++++------------
 3 files changed, 43 insertions(+), 12 deletions(-)

diff --git a/include/linux/maple_tree.h b/include/linux/maple_tree.h
index f733bbbacada6..fb4a3b41301ca 100644
--- a/include/linux/maple_tree.h
+++ b/include/linux/maple_tree.h
@@ -564,6 +564,7 @@ struct ma_wr_state {
 
 void *mas_walk(struct ma_state *mas);
 void *mas_store(struct ma_state *mas, void *entry);
+void mas_replace_entry(struct ma_state *mas, void *entry);
 void *mas_erase(struct ma_state *mas);
 int mas_store_gfp(struct ma_state *mas, void *entry, gfp_t gfp);
 void mas_store_prealloc(struct ma_state *mas, void *entry);
diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index d89784927b232..847c5b385f5ff 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -5066,6 +5066,41 @@ void *mas_store(struct ma_state *mas, void *entry)
 }
 EXPORT_SYMBOL_GPL(mas_store);
 
+/**
+ * mas_replace_entry() - Replace an existing non-NULL entry in place.
+ * @mas: The maple state, positioned at the entry to replace.
+ * @entry: The new non-NULL entry to store.
+ *
+ * Replaces the non-NULL entry at @mas's current position without changing its
+ * range, gaps, or marks.  The caller must hold the write lock and have @mas
+ * positioned at the existing entry (e.g. from mas_find()).
+ */
+void mas_replace_entry(struct ma_state *mas, void *entry)
+{
+	void __rcu **slots;
+
+	mas_lock_check(mas);
+	trace_ma_write(TP_FCT, mas, 0, entry);
+	if (unlikely(mas_is_ptr(mas))) {
+#ifdef CONFIG_DEBUG_MAPLE_TREE
+		MAS_WARN_ON(mas, !entry || (((unsigned long)entry & 3) == 2));
+#endif
+		rcu_assign_pointer(mas->tree->ma_root, entry);
+		return;
+	}
+
+#ifdef CONFIG_DEBUG_MAPLE_TREE
+	MAS_WARN_ON(mas, !entry || !mas_is_active(mas) ||
+		    !mte_is_leaf(mas->node) || mas->offset > mas->end);
+#endif
+	slots = ma_slots(mas_mn(mas), mte_node_type(mas->node));
+#ifdef CONFIG_DEBUG_MAPLE_TREE
+	MAS_WARN_ON(mas, !mas_slot_locked(mas, slots, mas->offset));
+#endif
+	rcu_assign_pointer(slots[mas->offset], entry);
+}
+EXPORT_SYMBOL_GPL(mas_replace_entry);
+
 /**
  * mas_store_gfp() - Store a value into the tree.
  * @mas: The maple state
diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 0b157b3f30db1..21c24ab6473de 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -1998,7 +1998,7 @@ static noinline void __init check_forking_dontcopy(struct maple_tree *mt,
 {
 	struct maple_tree src, newmt;
 	struct rw_semaphore src_lock, newmt_lock;
-	void *val, *old;
+	void *val;
 	int i, ret;
 	MA_STATE(mas, &src, 0, 0);
 	MA_STATE(newmas, &newmt, 0, 0);
@@ -2024,9 +2024,7 @@ static noinline void __init check_forking_dontcopy(struct maple_tree *mt,
 			mas_pause(&newmas);
 			continue;
 		}
-		__mas_set_range(&newmas, i * 10, i * 10 + 5);
-		old = mas_store(&newmas, xa_mk_value(i + 1000));
-		MT_BUG_ON(&newmt, old != val);
+		mas_replace_entry(&newmas, xa_mk_value(i + 1000));
 	}
 	mas_destroy(&newmas);
 	mt_validate(&newmt);
@@ -2056,11 +2054,10 @@ static noinline void __init check_forking_dontcopy(struct maple_tree *mt,
 			__mas_set_range(&newmas, i * 10, i * 10 + 5);
 			ret = mas_store_gfp(&newmas, NULL, GFP_KERNEL);
 			MT_BUG_ON(&newmt, ret != 0);
+			mas_pause(&newmas);
 			continue;
 		}
-		__mas_set_range(&newmas, i * 10, i * 10 + 5);
-		old = mas_store(&newmas, xa_mk_value(i + 2000));
-		MT_BUG_ON(&newmt, old != val);
+		mas_replace_entry(&newmas, xa_mk_value(i + 2000));
 	}
 	mas_destroy(&newmas);
 	mt_validate(&newmt);
@@ -2111,8 +2108,7 @@ static noinline void __init check_forking_dontcopy(struct maple_tree *mt,
 			mas_pause(&newmas);
 			continue;
 		}
-		old = mas_store(&newmas, xa_mk_value(i + 500));
-		MT_BUG_ON(&newmt, old != val);
+		mas_replace_entry(&newmas, xa_mk_value(i + 500));
 	}
 	mas_destroy(&newmas);
 	mt_validate(&newmt);
@@ -2146,8 +2142,7 @@ static noinline void __init check_forking_dontcopy(struct maple_tree *mt,
 	mas_set(&newmas, 0);
 	mas_for_each(&newmas, val, ULONG_MAX) {
 		MT_BUG_ON(&newmt, val != xa_mk_value(7));
-		old = mas_store(&newmas, xa_mk_value(42));
-		MT_BUG_ON(&newmt, old != val);
+		mas_replace_entry(&newmas, xa_mk_value(42));
 	}
 	mas_destroy(&newmas);
 	mt_validate(&newmt);
@@ -2192,7 +2187,7 @@ static noinline void __init check_forking(void)
 
 	mas_set(&newmas, 0);
 	mas_for_each(&newmas, val, ULONG_MAX)
-		mas_store(&newmas, val);
+		mas_replace_entry(&newmas, val);
 
 	mas_destroy(&newmas);
 	mas_destroy(&mas);
-- 
2.47.3

