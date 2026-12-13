Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181105;
	b=1DJSonI9cg7n1r7bifSDLnKEjEnMgzr72Z5DzkxRudiFuKbzUz+fL3nP+lr0EcXrLm8S
	 LUvgbgbVDlqg4p0wN2sSJRDeot0YkFplkUbyTFgkVMznuQoVJ23Gm18PjFgYAZmbBi/l5
	 lRaZmN4G8yIXivExZ8wavQ4LEiudblvrywDkflnMNAci7YWwWzFg/79hoD+0WcAde0RZP
	 jpqmZ3Jr+z7iKv8eL4NS59Lyz9DOWkQIR2tPFz26r9Aqq+T1TcOC1YeAdHqfE0KwF/dPc
	 ZTr7APz9rFV0lgPl3kUgZVn5ArcdlXJIquElYKJgFrI3fAlPgWvL1CJEieU8/i/MREA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SiTcVuRvIjqDWeCTNQWvA+1wn0vqWkOAGnJWb0r7SNw=;
	b=iXYIeOAgohNZlxN4QgCR0dnE12UiJi6fjKbGB0GzGqI8RIxAvSvzsOt1Ea/MlWvhQtQh
	 uayK07aVWiSGdnM9Hdw+AL21OXf1bhDvgFv5KqO3bn8uHBNAMxAmWzVbSgaQiAr59u+Kv
	 qZ7jJkKrSidF/is57iPWwvKwag1iMy/6MxwuKsCvTg2AtOIvkqXrl2JdrOhnfIECCxGzj
	 Rs6d0Jl3DIbCSaebtPZzyl4BhSFPQs9UsCy+Ek6bXqrP0GpbsWiONsYXOwdarupQx0YjY
	 QIRZk2acCcLXjKNHH6YycsWWmsAI+xZwnhVzxyE1pNIFRp+fpoa97SByaxVdpz+Wkbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVu0mSXn;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D396606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D396606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVu0mSXn
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso27200215e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181103; x=1797785903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SiTcVuRvIjqDWeCTNQWvA+1wn0vqWkOAGnJWb0r7SNw=;
        b=AVu0mSXnS7pkdw3x0kJYT3v46blMXu+ONsOV2zAoepz/IPyLrotxSONq0s3E/3wLc1
         Fzv5uu9/4+zSSKAvaGsS+GYKf39GdX5hcMoVZv1AcXb0TdSDK1kUb+FyouTRHWGeUuID
         1aQiYu2d2ZuVaBPHBlRYK1fNgErwrxQ4QaXbGo2Aersrq5MkBahS9egn9GGBsMFgRSji
         N7pv+RG6SMNmMfzty5/Vlg5EKRVlALxfjMVkwDdSrBGZN1GpD67SPRJusqk3bnNZ6411
         KgWni5QGp4p3K4KGdsev5bWrJxdXHQCJl2InE5QwCCUduD5P3Jwp8mAVUjT/BjiGOX9M
         YSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181103; x=1797785903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SiTcVuRvIjqDWeCTNQWvA+1wn0vqWkOAGnJWb0r7SNw=;
        b=NP3M8wGhQ/ZjJnpMr4K4MOVSCa2Hp5gAhFgEsAa7kMBgepA/k1IJ7XSlrQ7O5KqS76
         +qOsDwRihXRHmSfxqVaz93xG6DvqL76qJSEPidYKFycPi5MdSBwPnY4aUevJPflH2AsH
         ojZiYtVId8V5hrxCeZxRWslzRguzfOy5As0OZVXfgLnzSNVFCd4tz6l9Ed+j1DEJhp6l
         cW65lDo0K6KnvsdnSjIU86CibwRQLgIytNnoUQoOlRjnLey7FdypvW1fe3OFCPpEhsGN
         f7C3sqdmvhhoKKNerRyKC+8cnWYdKwevxVB85BPIla1P/4P11bU/l6lxANiDScv5/mEw
         lKcw==
X-Forwarded-Encrypted: i=1; AL+hErGx69vgSU1gUgYFdHol5EP4V1aNuNIkGuwW6digtu3LwFfSG6Z41ZyNt/3/iI+zhgWWRsdVTVSzlkqS9ow=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cHKaZVtG3Gz+vZnF5FsWfxgx0g3VXZzdbZ6sRMY9UbROcvzZb
	0xPyjLHcw+Ah1CIAEhKdR/jkkgsu/YqrNTUxwHP1XYPahLDizULgo11k
X-Gm-Gg: AZFdTZfPnK6URrhU1w4KttKZvu9b6/Z0Xbo+QN28PttAAEwg+k/6r7IkXAesSwDoNBG
	TVY1iP/jtcaOv/lBzkKFMAJfKUVE8aZV+ErRssIpmv7ICeBXEIdn0xdB8HeQOWHIRfUMbgI6zN0
	ci1/n+wuyeq/Whi+/q1xvHOwbErSccgI+T0Q+i3XPzqfRrTRmZiAhLygDv6HicOaQMnPXLM5c99
	dkDFuCRTcn6XQtUwxVuZWpTYNfZTwaZRcIz7la/M8tH41BRa9GsgDENLhFIxQqxytfE4uy/G9I0
	mvRFQ7DqbgyucIKlKXEYo79oTr4iG1X+MEr7qsrTZZILq0Aj5OUGi2g0XhCU2/ywpFAvu0VWLj9
	yG+I9WOWGGA56gVQwoXXlvBy9SLOfovsQbLB94/iVRCak5hLOL1qbcxVY/1FRW/YFRVivmbKtsh
	laz15nYyhnGYdySX+DFEyBQQTgSz4c59KLXpUlCo26SdPZYUH4RQFoVF+48hXVChQf1oZSduypa
	PK6Ujd1uyqC7DiE3/zTRe5kwWjib3QI+4XcrC5dNXBgrPDRkcb2ORv2pafC4twwtuQlAUNf1egx
	xy5ZjG2IEx5lyKo1z0YyvuOtQH8=
X-Received: by 2002:a05:600c:1d29:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bc3686d34emr84223815e9.6.1797181103359;
        Sun, 13 Dec 2026 08:58:23 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aebf83sm192797585e9.4.2026.12.13.08.58.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:58:22 -0800 (PST)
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
Subject: [PATCH v4 1/2] bitmap: add bitmap_empty_from() and bitmap_full_from()
Date: Sun, 13 Dec 2026 17:58:17 +0100
Message-ID: <20261213165818.8642-2-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213165818.8642-1-alessiomaroni0@gmail.com>
References: <20261213165818.8642-1-alessiomaroni0@gmail.com>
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

Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
---
 include/linux/bitmap.h | 51 +++++++++++++++++++++++
 lib/test_bitmap.c      | 92 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 143 insertions(+)

diff --git a/include/linux/bitmap.h b/include/linux/bitmap.h
index 08de1467367e..22e163260edf 100644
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
@@ -576,6 +578,55 @@ void bitmap_clear(unsigned long *map, unsigned int start, unsigned int nbits)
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
+	if (unlikely(start >= end))
+		return true;
+
+	if (small_const_nbits(end))
+		return !(*map & GENMASK(end - 1, start));
+
+	if (end - start == 1)
+		return !test_bit(start, map);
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
+	if (unlikely(start >= end))
+		return true;
+
+	if (small_const_nbits(end))
+		return (*map & GENMASK(end - 1, start)) ==
+		       GENMASK(end - 1, start);
+
+	if (end - start == 1)
+		return test_bit(start, map);
+
+	return find_next_zero_bit(map, end, start) >= end;
+}
+
 static __always_inline
 void bitmap_shift_right(unsigned long *dst, const unsigned long *src,
 			unsigned int shift, unsigned int nbits)
diff --git a/lib/test_bitmap.c b/lib/test_bitmap.c
index ba09d057f47f..e4329b19e998 100644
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
@@ -1570,6 +1575,92 @@ static void __init test_zero_nbits(void)
 	ret = find_random_bit(NULL, 0);
 }
 
+static void __init test_bitmap_empty_full_from(void)
+{
+	DECLARE_BITMAP(bmap, 256);
+	unsigned int start, end, bit;
+	bool expected_full, expected_empty;
+
+	bitmap_zero(bmap, 256);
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
+	bitmap_zero(bmap, 256);
+	bitmap_set(bmap, 0, 4);
+	bitmap_set(bmap, 12, 20);
+	expect_eq_uint(true, bitmap_empty_from(bmap, 4, 12));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 3, 12));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 4, 13));
+
+	bitmap_fill(bmap, 256);
+	bitmap_clear(bmap, 4, 8);
+	expect_eq_uint(false, bitmap_full_from(bmap, 4, 12));
+	expect_eq_uint(true, bitmap_full_from(bmap, 0, 4));
+	expect_eq_uint(true, bitmap_full_from(bmap, 12, 32));
+
+	bitmap_zero(bmap, 256);
+	bitmap_set(bmap, 3, 17);
+	bitmap_set(bmap, 60, 12);
+	bitmap_set(bmap, 128, BITS_PER_LONG);
+	bitmap_set(bmap, 255, 1);
+
+	expect_eq_uint(true, bitmap_full_from(bmap, 3, 4));
+	expect_eq_uint(false, bitmap_full_from(bmap, 2, 3));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 2, 3));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 3, 4));
+
+	/* Single-bit fast paths: end > BITS_PER_LONG */
+	expect_eq_uint(true, bitmap_empty_from(bmap, 127, 128));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 128, 129));
+	expect_eq_uint(false, bitmap_full_from(bmap, 127, 128));
+	expect_eq_uint(true, bitmap_full_from(bmap, 128, 129));
+	expect_eq_uint(true, bitmap_full_from(bmap, 255, 256));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 255, 256));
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
+
+	for (start = 0; start <= 256; start++) {
+		for (end = start; end <= 256; end++) {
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
@@ -1607,6 +1698,7 @@ static void __init selftest(void)
 	test_for_each_set_clump8();
 	test_for_each_set_bit_wrap();
 	test_bitmap_find_next_zero_area_off();
+	test_bitmap_empty_full_from();
 }
 
 KSTM_MODULE_LOADERS(test_bitmap);
-- 
2.56.1

