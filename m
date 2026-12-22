Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909492;
	b=gQ4tXunZpjwlm7QRPi6rePueGgzoZv9yv/u0rWkY3RQb1iryAXyMOC9qzsyuB/4mM/sE
	 7ZzueITapu6pZzFJ5FTMPoDHfWkcwP7ovgt5bLqFHjHFJAh7O0gLu0RWxzEBhlTwnAtcJ
	 3g2my3STgdO60oHhGuw1ywxUL864sD1x2V4jE5f58oyZ2fWt3Ikb0HGfyLXpz4WZNkHnq
	 X2yqttGiKkAguLWe+Co67EYfxH+gg3ob9KegwqiLRLkO1ySzFrirZM48ZJDMwKTnxo4A6
	 BS+AKfLIwND6BprA5QXYpPV2ohg5Qf/MYU+mWcOl+EN69+yev5MGaqHb94ycGt5+P/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909492;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P5oyAH3YB3NYbnSn3OYtPSGNZn2AQxiYMHApRO3sOPA=;
	b=ZFTi4tyKQIVM8H6Xp39VHwRM4TW/kBehuwoN3jG5qfp++8Oca0lm9Y97Z9bUbYLEVe9g
	 1m0m+5c1d6mQ3I+7cdPtrQgH74o5Gdhr1kV85tDztyRj4BZNlHK0eeYXVobnbb5drEMxW
	 BdJD1lFrm7OGowjoOm4STKZVgZm/pROBYX5OB5M14f6okW3JDTZ8mxt7SmDtY/hfhz2HC
	 3vM51ifZGWexMurSHEQs0wkGHa6eXpBtCFfbM2MrtXvyXQOqFnnQLzGWGIrrIhhr5QYF1
	 Borere4r2PU2iOKltGFdVCGVGIn+eRSeTLftwOFQm18pllFgFnnsGcKCRq2CKoTH1Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=npk+Vf5w;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEC4606A680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EEC4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=npk+Vf5w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=P5oyAH3YB3NYbnSn3OYtPSGNZn2AQxiYMHApRO3sOPA=; b=npk+Vf5wR0iQvCAv1c7MUpaChk
	AgPXyxqoV05Ce+TB5sDDfegtVaU1ZUfeVmQvDuTNnn3Tp9WWJvhQrYot2Y+Ag0/3QMiRzLr77L7NO
	dUHuY32CX4R3hX5+tCX4oYNP+8/YJH8YieC40T7YiXunHPoui0/c3RRE7sPZlBgDwUCuHpYrpQNaa
	aEYFv/NusgGmNjTqQfGSgLiFWyU3goMVYpE8uhNU3ZIvY8FisS1VbG+Qprfm4diB/ULNFNwos9T8I
	myqFaLzXFC9WuvYPWpktUMYoxttAeMBSlgow+KZ6+5MWN4eJp5igu4/cqq/MIJIDp4hj/Jh2H+vSq
	4eJ1UCfg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOB-00000009Yk7-29m8;
	Tue, 22 Dec 2026 03:18:11 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Wei Yang <richard.weiyang@gmail.com>
Subject: [PATCH 36/45] maple_tree: fix ma_overflow and ma_underflow state setup
Date: Mon, 21 Dec 2026 22:16:28 -0500
Message-ID: <20261222031645.121343-37-liam@infradead.org>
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

mas_next_setup() skipped mas_walk() when ma_overflow fell back to ma_start,
leaving mas->node NULL or pointing at an internal node.
mas_find_rev_setup() forced ma_active unconditionally on overflow or
underflow instead of using mas_may_activate() and skipped walking on
overflow.

Walk when falling back to ma_start on overflow/underflow, and fix the
inclusive boundary checks so single-index entries at min/max are visited.

Fixes: 12f1d7931283 ("maple_tree: fix status setup on restore to active")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 37 +++++++++++++++++++++++++++++++------
 1 file changed, 31 insertions(+), 6 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 965089267babf..4949428eb8155 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -5197,7 +5197,8 @@ static bool mas_next_setup(struct ma_state *mas, unsigned long max,
 {
 	bool was_none = mas_is_none(mas);
 
-	if (unlikely(mas->last >= max)) {
+	/* Callers must not pass an error state (mas_is_err()). */
+	if (unlikely(mas->status != ma_underflow && mas->last >= max)) {
 		mas->status = ma_overflow;
 		return true;
 	}
@@ -5216,13 +5217,23 @@ static bool mas_next_setup(struct ma_state *mas, unsigned long max,
 	case ma_overflow:
 		/* Overflowed before, but the max changed */
 		mas_may_activate(mas);
+		if (mas_is_start(mas))
+			mas_walk(mas);
 		break;
 	case ma_underflow:
 		/* The user expects the mas to be one before where it is */
+		if (unlikely(mas->index > max)) {
+			mas->status = ma_overflow;
+			return true;
+		}
 		mas_may_activate(mas);
 		*entry = mas_walk(mas);
 		if (*entry)
 			return true;
+		if (unlikely(mas->last >= max)) {
+			mas->status = ma_overflow;
+			return true;
+		}
 		break;
 	case ma_root:
 		break;
@@ -5341,7 +5352,8 @@ static inline void mas_rev_root_ptr(struct ma_state *mas, unsigned long min,
 
 static bool mas_prev_setup(struct ma_state *mas, unsigned long min, void **entry)
 {
-	if (unlikely(mas->index <= min)) {
+	/* Callers must not pass an error state (mas_is_err()). */
+	if (unlikely(mas->status != ma_overflow && mas->index <= min)) {
 		mas->status = ma_underflow;
 		return true;
 	}
@@ -5362,10 +5374,18 @@ static bool mas_prev_setup(struct ma_state *mas, unsigned long min, void **entry
 		break;
 	case ma_overflow:
 		/* User expects mas to be one after where it is */
+		if (unlikely(mas->last < min)) {
+			mas->status = ma_underflow;
+			return true;
+		}
 		mas_may_activate(mas);
 		*entry = mas_walk(mas);
 		if (*entry)
 			return true;
+		if (unlikely(mas->index <= min)) {
+			mas->status = ma_underflow;
+			return true;
+		}
 		break;
 	case ma_root:
 		break;
@@ -5519,7 +5539,7 @@ static __always_inline bool mas_find_setup(struct ma_state *mas, unsigned long m
 		break;
 	case ma_underflow:
 		/* mas is pointing at entry before unable to go lower */
-		if (unlikely(mas->index >= max)) {
+		if (unlikely(mas->index > max)) {
 			mas->status = ma_overflow;
 			return true;
 		}
@@ -5660,18 +5680,23 @@ static bool mas_find_rev_setup(struct ma_state *mas, unsigned long min,
 		mas->status = ma_start;
 		break;
 	case ma_overflow: /* user expects the mas to be one after where it is */
-		if (unlikely(mas->index <= min)) {
+		if (unlikely(mas->last < min)) {
 			mas->status = ma_underflow;
 			return true;
 		}
 
-		mas->status = ma_active;
+		mas_may_activate(mas);
+		*entry = mas_walk(mas);
+		if (*entry)
+			return true;
 		break;
 	case ma_underflow: /* user expects the mas to be one before where it is */
 		if (unlikely(mas->index <= min))
 			return true;
 
-		mas->status = ma_active;
+		mas_may_activate(mas);
+		if (mas_is_start(mas))
+			mas_walk(mas);
 		break;
 	case ma_root:
 		break;
-- 
2.47.3

