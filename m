Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446416;
	b=SEH8dIyX1lkG6EjSZw+o8Mh6NekvO98lCScni1bOfug0xctJu8RlTemjFC+EAoejQF1I
	 87K3Th9M7gOV7uAdqUW+yuKnJn9L2oUr23GUctmMWE2YSKsm08wV9SibqthNQ+dF1XnBW
	 zIHszXI8zrNN0DPTPdK0FSc3YgCt66Q/THdP6FVXFV5liMXS3N42b3bDdoFTMmkacRSxo
	 YF5nEaF6HtPe6azAj6KmL3kx1Un8+es+YnoEP4EeSHQD3SYprrVfE0+iM0QSplJBhqWh7
	 8EuAF81j0OiEigdrb8jeNhH+qXWemDQuilNKZaUB5gr2/gedgtDJdb/pIn1rxT7amxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PrWc3H924J7Qn8nVIQtVcIUTUTNU7TIg4Rp9kNbAkS4=;
	b=uIP15OxYwFy8VVc3mlwdwGmO7NEB+2KtdCL7KwgtcLF1K3nB0EfgvM7Pr2Wqj/nwA3gE
	 87bM7u/AkFEjYXFDHdlgb+nKThBv0BC8GXpwDTo/lUtaDT5lMEwPZTHSCP+jgyw84bble
	 OfPt/39odwoS7ZET8cMeWDSsPqTkf5swoMgI8ZtVoC9K+BnPblyjs+BiWQ9vpAfdlO3Iv
	 bNJg3Csg3zXCJ8XWQT+f7Pt3dz2NI3v0x0r857J7OyHbqXRjzTC3EgDfpA3vX3rlYmf/T
	 Q3mMwhjm+u8pxqfTpD7JePJUDoL/0v98ylU5HcUq5P7v7B8V+0na2Xg7YDKJUjirkOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7jnHad6;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE7B606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE7B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7jnHad6
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so19716545e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446414; x=1798051214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PrWc3H924J7Qn8nVIQtVcIUTUTNU7TIg4Rp9kNbAkS4=;
        b=x7jnHad6er+CRuEw+M3zB1Yq7A8UuTS38du0vA50odgfDyOXbxI+juGXE+44TOKCKg
         b3J6t2ay2fcNhVMtS4KU9O/XAEl6YmACurVQ1rT672YjzLq+ZB1buG4jL4/blXClTsrc
         ctYN8YYuI432u3q9GESPqaPYiQSBRhgfpL93NXMs9EBIxk7L+uv7yow5oF8AIkdoTc/K
         iYai9IpPAd9vjq1zMHtFlqGsaE8pxx+TB4rBsu1yHbHFs9PVaTiSaYiMU6w91QWGe0oO
         UPzEP4KyHIX6H5nSR1JI6sDN1DHpJBzJNVXbWtuWncKBc1EjnkIEkceQh6Sz2PCMcKiN
         b1Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446414; x=1798051214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PrWc3H924J7Qn8nVIQtVcIUTUTNU7TIg4Rp9kNbAkS4=;
        b=pfxq/ehUUoCkFa49kqyUWWeIcHEfpyB6YwCNtiGMnCbCABYjoQLqsjSg/L8tbya0Ec
         qt4g8r4gGKKY9m5p3zOiUktbf0WDNsSowuqgRe4LVVPR2eMpsZ1yYM/4c/un3nR85FPA
         sbwj2slX1PbWNGEhWnkisTrYZ4FDVHQ3DT2ss8AK6NoWnW0Mlfvk7kr+rvLMNXjgyGoW
         8chmz5v5+1f3XoDNUr6Ocx/dVnIN9ZoKO76nfoYzvK6EPaJn2aA+PJBMMJ2yuxm0x0c1
         7UCxmv4TZCgchf/6b/4NcmrDjCSihaAgFLNRPJQ7nyldtIwGPB7BBSwaY5/9WCQKqRsr
         iLRw==
X-Forwarded-Encrypted: i=1; AL+hErG937e68lhkc5GuZohfKNaxrJvHQPnDcBTVkqGVvQ3EI92KjDO/o/YKcDNCmXJodeP6hKqE1GiN6yU2P6g=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9mEv/Q39vGtuC+/TSCfyxNHrP+DixmHZ6dUntp5GFPBNHki/9
	RatSLYBJMrTlHG25pdFnDZ5h4P1NpU2a3uCyubUVWJh889Is610uF8oK
X-Gm-Gg: AZFdTZerlFr4basVLbVdZJm3/I8bLFXB5uaAtfES1GeiSFRZwlU+oMkUUK0BHsQp79S
	XWzvpgSVyIhOuDLoDX8j/A7vK9RDa+bln5WbB0RwV7X7EI/l7iW1M6CX2UyaGmt1IXMDnXeB+4Y
	yVwUDsijxjD+xT2jnmC7yRaNJ66iE8X19WREJ6QGZmORkQSS0qDNoJ5sqqFJ8fQl6aqqZmG2id5
	2fLcjwg+mBSAuw0wiPPWEMZp0ixrFbI2snJBRId6fuiDqfAt9xjKn0sB8oi+w1xdwEYwbuC5Xp9
	0LBHglq0uCRTkzJhAIiiBk3gQ2Nnv+kSHtLpFRgS24gJbOd+Yhmm/6BwIWghHhrW0z8MlglDKIe
	f92w7Q5M6gOUEbvbM7GncISZIuuueoSGFv5gz+opLXNx3HmUbNUyxfuhWRaZuayQRRCg0iAXLAw
	GoEpyq9IqEO6ep90No2ZI0AjP84ZvPRLYVZxvn9CYZTIv8GAa06hlNgZMPK7FR3upTT6IPlcAAz
	nBLeIbn+X7NmPT6Uh706buODzfHhwRzaz8DDY8aBdWpQTtnOW219LxKRuVJgHDbK3irzyZnP+Nm
	GVBBP/SWMC5w14t5GZ9j3i+CUNRjFrdbLvsuComPnAi7katl
X-Received: by 2002:a05:600c:1d07:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bd936bdbeamr68059225e9.19.1797446413994;
        Wed, 16 Dec 2026 10:40:13 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm8100461f8f.38.2026.12.16.10.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:40:13 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: yury.norov@gmail.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com
Cc: linux@rasmusvillemoes.dk,
	xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH v5 1/2] bitmap: add bitmap_empty_from() and bitmap_full_from()
Date: Wed, 16 Dec 2026 19:40:07 +0100
Message-ID: <20261216184008.10246-2-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216184008.10246-1-alessiomaroni0@gmail.com>
References: <20261216184008.10246-1-alessiomaroni0@gmail.com>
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

Add bitmap_empty_from() and bitmap_full_from() to check whether all
bits in a specified bitmap region are respectively clear or set.

Both helpers operate on the half-open interval [start, end), allowing
callers to check a subregion without manually adjusting the bitmap
pointer or implementing their own bit-search logic.

Use small_const_nbits() to select the constant-size fast path, with
GENMASK() to restrict the operation to the requested region. For
other cases, use find_next_bit() and find_next_zero_bit() to detect
whether a bit violates the expected state.

Treat empty regions as satisfying both conditions, preserving the
conventional bitmap semantics.

Extend test_bitmap_empty_full_from() to cover bitmap regions spanning
300 bits, including ranges beyond the first unsigned long and
non-word-aligned boundaries.

Exercise every non-empty interval in the bitmap and calculate the
expected results independently using test_bit(), avoiding an oracle
that relies on the helpers being tested.

Suggested-by: Yury Norov <yury.norov@gmail.com>
Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
---
 include/linux/bitmap.h | 47 ++++++++++++++++++++
 lib/test_bitmap.c      | 97 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 144 insertions(+)

diff --git a/include/linux/bitmap.h b/include/linux/bitmap.h
index 08de1467367e..6e146b2a01eb 100644
--- a/include/linux/bitmap.h
+++ b/include/linux/bitmap.h
@@ -62,6 +62,8 @@ struct device;
  *  bitmap_weight_from(src, start, end)         Hamming Weight starting from @start
  *  bitmap_set(dst, pos, nbits)                 Set specified bit area
  *  bitmap_clear(dst, pos, nbits)               Clear specified bit area
+ *  bitmap_empty_from(map, start, end)          Check if all bits in [start, end) are clear
+ *  bitmap_full_from(map, start, end)           Check if all bits in [start, end) are set
  *  bitmap_find_next_zero_area(buf, len, pos, n, mask)  Find bit free area
  *  bitmap_find_next_zero_area_off(buf, len, pos, n, mask, mask_off)  as above
  *  bitmap_shift_right(dst, src, n, nbits)      *dst = *src >> n
@@ -576,6 +578,51 @@ void bitmap_clear(unsigned long *map, unsigned int start, unsigned int nbits)
 		__bitmap_clear(map, start, nbits);
 }
 
+/**
+ * bitmap_empty_from - check if all bits in a region are clear
+ * @map: address to the bitmap memory region
+ * @start: bit offset of the region (inclusive)
+ * @end: end bit offset of the region (exclusive)
+ *
+ * Return: true if all bits in [@start, @end) are clear, false otherwise.
+ */
+static __always_inline
+bool bitmap_empty_from(const unsigned long *map, unsigned int start,
+		       unsigned int end)
+{
+	if (small_const_nbits(end)) {
+		if (unlikely(start >= end))
+			return true;
+
+		return !(*map & GENMASK(end - 1, start));
+	}
+
+	return find_next_bit(map, end, start) >= end;
+}
+
+/**
+ * bitmap_full_from - check if all bits in a region are set
+ * @map: address to the bitmap memory region
+ * @start: bit offset of the region (inclusive)
+ * @end: end bit offset of the region (exclusive)
+ *
+ * Return: true if all bits in [@start, @end) are set, false otherwise.
+ */
+static __always_inline
+bool bitmap_full_from(const unsigned long *map, unsigned int start,
+		      unsigned int end)
+{
+	if (small_const_nbits(end)) {
+		if (unlikely(start >= end))
+			return true;
+
+		return (*map & GENMASK(end - 1, start)) ==
+			GENMASK(end - 1, start);
+	}
+
+	return find_next_zero_bit(map, end, start) >= end;
+}
+
 static __always_inline
 void bitmap_shift_right(unsigned long *dst, const unsigned long *src,
 			unsigned int shift, unsigned int nbits)
diff --git a/lib/test_bitmap.c b/lib/test_bitmap.c
index ba09d057f47f..ecf25a62a7db 100644
--- a/lib/test_bitmap.c
+++ b/lib/test_bitmap.c
@@ -1541,6 +1541,11 @@ static void __init test_zero_nbits(void)
 	bitmap_xor(NULL, NULL, NULL, 0);
 	bitmap_zero(NULL, 0);
 
+	ret = bitmap_empty_from(NULL, 0, 0);
+	ret = bitmap_empty_from(NULL, 5, 5);
+	ret = bitmap_full_from(NULL, 0, 0);
+	ret = bitmap_full_from(NULL, 5, 5);
+
 	ret = bitmap_and(NULL, NULL, NULL, 0);
 	ret = bitmap_empty(NULL, 0);
 	ret = bitmap_equal(NULL, NULL, 0);
@@ -1570,6 +1575,97 @@ static void __init test_zero_nbits(void)
 	ret = find_random_bit(NULL, 0);
 }
 
+static void __init test_bitmap_empty_full_from(void)
+{
+	DECLARE_BITMAP(bmap, 300);
+	unsigned int start, end, bit;
+	bool expected_full, expected_empty;
+
+	bitmap_zero(bmap, 300);
+	expect_eq_uint(true, bitmap_empty_from(bmap, 0, BITS_PER_LONG));
+	expect_eq_uint(false, bitmap_full_from(bmap, 0, BITS_PER_LONG));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 8, BITS_PER_LONG));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 0, 1));
+	expect_eq_uint(true, bitmap_empty_from(bmap, BITS_PER_LONG - 1, BITS_PER_LONG));
+
+	bitmap_set(bmap, 0, BITS_PER_LONG);
+	expect_eq_uint(true, bitmap_full_from(bmap, 0, BITS_PER_LONG));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 0, BITS_PER_LONG));
+	expect_eq_uint(true, bitmap_full_from(bmap, 8, BITS_PER_LONG));
+	expect_eq_uint(true, bitmap_full_from(bmap, 0, 1));
+	expect_eq_uint(true, bitmap_full_from(bmap, BITS_PER_LONG - 1, BITS_PER_LONG));
+
+	bitmap_zero(bmap, 300);
+	bitmap_set(bmap, 0, 4);
+	bitmap_set(bmap, 12, 20);
+	expect_eq_uint(true, bitmap_empty_from(bmap, 4, 12));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 3, 12));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 4, 13));
+
+	bitmap_fill(bmap, 300);
+	bitmap_clear(bmap, 4, 8);
+	expect_eq_uint(false, bitmap_full_from(bmap, 4, 12));
+	expect_eq_uint(true, bitmap_full_from(bmap, 0, 4));
+	expect_eq_uint(true, bitmap_full_from(bmap, 12, 32));
+
+	bitmap_zero(bmap, 300);
+	bitmap_set(bmap, 3, 17);
+	bitmap_set(bmap, 60, 12);
+	bitmap_set(bmap, 128, BITS_PER_LONG);
+	bitmap_set(bmap, 255, 1);
+	bitmap_set(bmap, 299, 1);
+
+	expect_eq_uint(true, bitmap_full_from(bmap, 3, 4));
+	expect_eq_uint(false, bitmap_full_from(bmap, 2, 3));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 2, 3));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 3, 4));
+
+	/* Single-bit intervals beyond the first unsigned long */
+	expect_eq_uint(true, bitmap_empty_from(bmap, 127, 128));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 128, 129));
+	expect_eq_uint(false, bitmap_full_from(bmap, 127, 128));
+	expect_eq_uint(true, bitmap_full_from(bmap, 128, 129));
+	expect_eq_uint(true, bitmap_full_from(bmap, 255, 256));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 255, 256));
+	expect_eq_uint(true, bitmap_full_from(bmap, 299, 300));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 299, 300));
+
+	expect_eq_uint(true, bitmap_full_from(bmap, 3, 20));
+	expect_eq_uint(false, bitmap_full_from(bmap, 3, 21));
+	expect_eq_uint(false, bitmap_full_from(bmap, 2, 20));
+	expect_eq_uint(true, bitmap_full_from(bmap, 60, 72));
+	expect_eq_uint(false, bitmap_full_from(bmap, 59, 72));
+	expect_eq_uint(false, bitmap_full_from(bmap, 60, 73));
+	expect_eq_uint(true, bitmap_full_from(bmap, 128, 128 + BITS_PER_LONG));
+	expect_eq_uint(false, bitmap_full_from(bmap, 127, 128 + BITS_PER_LONG));
+	expect_eq_uint(false, bitmap_full_from(bmap, 128, 129 + BITS_PER_LONG));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 20, 60));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 72, 128));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 128 + BITS_PER_LONG, 255));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 128 + BITS_PER_LONG, 256));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 256, 299));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 256, 300));
+
+	for (start = 0; start < 300; start++) {
+		for (end = start + 1; end <= 300; end++) {
+			expected_full = true;
+			expected_empty = true;
+
+			for (bit = start; bit < end; bit++) {
+				if (!test_bit(bit, bmap))
+					expected_full = false;
+				else
+					expected_empty = false;
+			}
+
+			expect_eq_uint(expected_full,
+				       bitmap_full_from(bmap, start, end));
+			expect_eq_uint(expected_empty,
+				       bitmap_empty_from(bmap, start, end));
+		}
+	}
+}
+
 #undef TEST_BIT_LEN
 
 static void __init selftest(void)
@@ -1607,6 +1703,7 @@ static void __init selftest(void)
 	test_for_each_set_clump8();
 	test_for_each_set_bit_wrap();
 	test_bitmap_find_next_zero_area_off();
+	test_bitmap_empty_full_from();
 }
 
 KSTM_MODULE_LOADERS(test_bitmap);
-- 
2.56.1

