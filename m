Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575020;
	b=I2Lda57ChCY2QVxqgq1OqP3UY4pM+6CyZ1yQ9+U48JUGjAWxWwv1qGlJCMJzl9syua/o
	 y3zUdqfwWQO4y2Sogya3d29ptLQESxhZBaf0rr9Zan5tCBIuziYpMvwJXuzDuUK8mLYlP
	 0/xs098opLL8anWGx2PpuFVF68bVdEq2MT1PMxuPBzmFQpeBHCJHDjDWIrfMfA7Y7XZXw
	 7IKZYjqK35DaDEkkbmwCicEkDrmbFZXEGZUwu90FWu1XXJXBCO8SEpx//rKC6wdtj/YDZ
	 o9oFlRc5f0Ze/o9DS/PJb3CxYnU6mt28qSK0dNd70yhHhQf4K62dk0qC0zkqqZRuCuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rnazjlCCh9voLhQy96HrCf74HTVG2w6Vie101oMzeyo=;
	b=GzJl8Mzqhn0Khw0QVHMKcfJbJm8AvjkVSXfVe3LyZbKyav6/Kw57/7mP/61WYnbY3FhF
	 GFWN8GdUi/a8ghDwG9MscrcpebQ3A6IPw8sjMqqA5MYtypHZFwLjwuI36SrRXeK0UMxlr
	 Yp+vbriVKf8JhGMcNZvCg1okeA+wEHFoViFZ1wYAYTADjFwkGyj62fFuf4ZGRKhmUx6uy
	 jPGX1nDGOahI5IFjSuyU9cTfAdlXfAfCQx4VqoKw18NrrooEoYhtO7diQLwH9RTg13TBf
	 F2dD9PTU9MEjbAPrM07RV76gpRViTJLyR/ElhnHlgWNkfCCFiHWfxTMbkqVfGiIRV6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="M2+8Ie/R";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02B5606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B02B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2+8Ie/R
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so15170865e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575018; x=1797179818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rnazjlCCh9voLhQy96HrCf74HTVG2w6Vie101oMzeyo=;
        b=M2+8Ie/REZDZVaSLC6O2edwb9oxGUGkV7VvxY/0cYfZcypqYR4rhnYHHmvFsYkSMmA
         srB6hdCb14ImaKzqR9wR9k/QaZx/hVn3ghMmkXxRPDH2uRu8U7GqJAPbZ+RnW1N9TpvG
         NteQW372brzpLZ9cVo5FAy9Lj+8iuSvsE/8G/vZ3K0uP51alaJUNoywbzfZxhocW7EV4
         GG2J0JBzf8/h9uQqu8wbFWsl8BmixkCktqYEVVzjE27HuOEL6S+GFYOUI1gxUrclLVu/
         84gU/FcW6eMPYPBsyFTRjWNN0JsL3lVNF0AnxhxfRES9DWCZlMRaTUq0gg8hEtHVFDI3
         NKag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575018; x=1797179818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rnazjlCCh9voLhQy96HrCf74HTVG2w6Vie101oMzeyo=;
        b=Z6oaW7g4Fou2wMl7A/gVkE4CH54g6m/VIP5SrlyyuLVaaK4Yoa/K4+024Z4cpbbBn4
         bKqlZHtTebQvpmWsRrIHBOpgDeUztYFFeYQ2VVvPbyBvfpX+c4ZhbuclnR7IWxLpwQ4k
         ZS+JJr8p3pKcw5tzsDgRtNjRp9Eo94dZjjcA1ssB+x5MKZkWB6CC4buxgs7dYJ2T1ogE
         SAHyGeC37vsvPsEM9nirTOvm69934o29qR/3/aTy67K4aryY1CcR5kYhityr+5cRYV33
         jMOoyLq5SJi41Pm5zis6D1fSDZ6u5cDaju9bi8F4bhS0i954WLP2FY/yKYV/xOmtD5eC
         AV1g==
X-Forwarded-Encrypted: i=1; AL+hErHiaTclIjKroKTGrvwoW4BFYrugRzW/dPsvb9on6SdxFMJch+NCzWuM33yi2bKt8MfcSh94tBK2RNyL9e8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MZqp1WhlvuLyFbDt6NYhLqMhvI+g1iwMdTjQWj3gzHWxGRq4u
	XxVsyJP0wHUAyaI6tQ304wmhTNCXpBGtrDdHxzQnnNlvoc51Ux3gSbjT
X-Gm-Gg: AZFdTZdtdNe7i3r+0LJErKNATlt9dhkjRkyvxZKDV0XxAYG9iJ88TFJp4sz6UuYLmfd
	XvzWQHpJmSJMu5kxEJ+Lchus87XaDMAXfbwxJZZMrcrrX9VCpF+n1OyOjXhYZojZVGLLLwj3Yt3
	0ofKoqnRmRVuEyFJQOElpBCVu1VuLQipxF/cPLmwHr8gUDsgsmoIoQPX1OSRQ7oCnWZYies9Kgi
	F3DLq71NwZ1B6qu2lO5qauQZ/K7vhlnHSGXfZfPy9BuDVRx+qyookMC/PEc9JeQwGfGWFJLD9n2
	rzyIKzHLKqQ6qOuV+b+MQWDcoTPSrhgAavXB1X+y2r3jXmvfFh89FNXHH8eI3OHb2vKqXyMaTpV
	JYgnXLzwbvUUG+oNreBpTzIBDJeb8yMIi51BXWByoIkEv1Tn38Z7ah6QRgLYoCdOJOryNjvtXyv
	mQafctP08PhJwZOx7li3KdTlEY2tY5IxDsAP0NDO7nI1q25Ar4YTG/Omg2OOGVWdDWMZs8eL7QX
	8JJzQlCSawjkBrX1QTRtIgTT615JKf/AEpIjT6vzaNd6oNsqwv5mHMQh5rTi5JMPsTTA4LbLI8R
	s6JU2yN1Xxn8aXcEa4069MzALk8=
X-Received: by 2002:a05:600c:1da5:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbeb6edf23mr196052215e9.2.1796575017948;
        Sun, 06 Dec 2026 08:36:57 -0800 (PST)
Received: from fedora ([2a0e:424:154a:0:edd7:fad2:eec4:4c5b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm543103115e9.11.2026.12.06.08.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:36:57 -0800 (PST)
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
Subject: [PATCH v2 1/2] bitmap: add bitmap_all_set() and bitmap_all_clear()
Date: Sun,  6 Dec 2026 17:36:40 +0100
Message-ID: <20261206163641.430682-2-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206163641.430682-1-alessiomaroni0@gmail.com>
References: <20261206163641.430682-1-alessiomaroni0@gmail.com>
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

Add bitmap_all_set() and bitmap_all_clear() helpers to check whether
all bits in an arbitrary [start, start + nbits) range are set or
clear, generalizing bitmap_full() and bitmap_empty() with the same
(map, start, nbits) signature style as bitmap_set() and bitmap_clear().

Include compile-time fast paths for zero, single-bit, and small
single-word ranges, falling back to find_next_zero_bit() and
find_next_bit() otherwise. Add corresponding test cases in
lib/test_bitmap.c.

Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
---
 include/linux/bitmap.h | 49 ++++++++++++++++++++++++++++++++++++++++++
 lib/test_bitmap.c      | 42 ++++++++++++++++++++++++++++++++++++
 2 files changed, 91 insertions(+)

diff --git a/include/linux/bitmap.h b/include/linux/bitmap.h
index 08de1467367e..feec00b0957c 100644
--- a/include/linux/bitmap.h
+++ b/include/linux/bitmap.h
@@ -61,6 +61,8 @@ struct device;
  *  bitmap_weight_andnot(src1, src2, nbits)     Hamming Weight of andnot'ed bitmap
  *  bitmap_weight_from(src, start, end)         Hamming Weight starting from @start
  *  bitmap_set(dst, pos, nbits)                 Set specified bit area
+ *  bitmap_all_set(src, pos, nbits)             Check if specified bit area is all set
+ *  bitmap_all_clear(src, pos, nbits)           Check if specified bit area is all clear
  *  bitmap_clear(dst, pos, nbits)               Clear specified bit area
  *  bitmap_find_next_zero_area(buf, len, pos, n, mask)  Find bit free area
  *  bitmap_find_next_zero_area_off(buf, len, pos, n, mask, mask_off)  as above
@@ -576,6 +578,53 @@ void bitmap_clear(unsigned long *map, unsigned int start, unsigned int nbits)
 		__bitmap_clear(map, start, nbits);
 }
 
+/**
+ * bitmap_all_set - check if all bits in a region are set
+ * @map: address to the bitmap memory region
+ * @start: bit offset of the region
+ * @nbits: number of bits to check
+ *
+ * Return: true if all @nbits bits starting at @start are set,
+ * false otherwise.
+ */
+static __always_inline
+bool bitmap_all_set(const unsigned long *map, unsigned int start,
+		    unsigned int nbits)
+{
+	if (unlikely(!nbits))
+		return true;
+	if (__builtin_constant_p(nbits) && nbits == 1)
+		return test_bit(start, map);
+	if (small_const_nbits(start + nbits))
+		return (*map & GENMASK(start + nbits - 1, start)) ==
+		       GENMASK(start + nbits - 1, start);
+
+	return find_next_zero_bit(map, start + nbits, start) >= start + nbits;
+}
+
+/**
+ * bitmap_all_clear - check if all bits in a region are clear
+ * @map: address to the bitmap memory region
+ * @start: bit offset of the region
+ * @nbits: number of bits to check
+ *
+ * Return: true if all @nbits bits starting at @start are clear,
+ * false otherwise.
+ */
+static __always_inline
+bool bitmap_all_clear(const unsigned long *map, unsigned int start,
+		      unsigned int nbits)
+{
+	if (unlikely(!nbits))
+		return true;
+	if (__builtin_constant_p(nbits) && nbits == 1)
+		return !test_bit(start, map);
+	if (small_const_nbits(start + nbits))
+		return !(*map & GENMASK(start + nbits - 1, start));
+
+	return find_next_bit(map, start + nbits, start) >= start + nbits;
+}
+
 static __always_inline
 void bitmap_shift_right(unsigned long *dst, const unsigned long *src,
 			unsigned int shift, unsigned int nbits)
diff --git a/lib/test_bitmap.c b/lib/test_bitmap.c
index ba09d057f47f..b696166d38b5 100644
--- a/lib/test_bitmap.c
+++ b/lib/test_bitmap.c
@@ -1541,6 +1541,8 @@ static void __init test_zero_nbits(void)
 	bitmap_xor(NULL, NULL, NULL, 0);
 	bitmap_zero(NULL, 0);
 
+	ret = bitmap_all_clear(NULL, 0, 0);
+	ret = bitmap_all_set(NULL, 0, 0);
 	ret = bitmap_and(NULL, NULL, NULL, 0);
 	ret = bitmap_empty(NULL, 0);
 	ret = bitmap_equal(NULL, NULL, 0);
@@ -1570,6 +1572,45 @@ static void __init test_zero_nbits(void)
 	ret = find_random_bit(NULL, 0);
 }
 
+static void __init test_bitmap_all_set_clear(void)
+{
+	DECLARE_BITMAP(bmap, 256);
+	unsigned int start, nbits;
+	bool expected_set, expected_clear;
+
+	bitmap_zero(bmap, 256);
+	bitmap_set(bmap, 3, 17);
+	bitmap_set(bmap, 60, 12);
+	bitmap_set(bmap, 128, 64);
+
+	expect_eq_uint(true, bitmap_all_set(bmap, 3, 0));
+	expect_eq_uint(true, bitmap_all_clear(bmap, 3, 0));
+	expect_eq_uint(true, bitmap_all_set(bmap, 3, 1));
+	expect_eq_uint(false, bitmap_all_set(bmap, 2, 1));
+	expect_eq_uint(true, bitmap_all_clear(bmap, 2, 1));
+	expect_eq_uint(false, bitmap_all_clear(bmap, 3, 1));
+	expect_eq_uint(true, bitmap_all_set(bmap, 3, 17));
+	expect_eq_uint(false, bitmap_all_set(bmap, 3, 18));
+	expect_eq_uint(true, bitmap_all_clear(bmap, 20, 10));
+	expect_eq_uint(false, bitmap_all_clear(bmap, 0, 4));
+	expect_eq_uint(true, bitmap_all_clear(bmap, 72, 20));
+	expect_eq_uint(false, bitmap_all_clear(bmap, 120, 16));
+
+	for (start = 0; start < 200; start++) {
+		for (nbits = 0; nbits <= 256 - start; nbits++) {
+			expected_set = find_next_zero_bit(bmap, start + nbits,
+							  start) >= start + nbits;
+			expected_clear = find_next_bit(bmap, start + nbits,
+						       start) >= start + nbits;
+
+			expect_eq_uint(expected_set,
+				       bitmap_all_set(bmap, start, nbits));
+			expect_eq_uint(expected_clear,
+				       bitmap_all_clear(bmap, start, nbits));
+		}
+	}
+}
+
 #undef TEST_BIT_LEN
 
 static void __init selftest(void)
@@ -1607,6 +1648,7 @@ static void __init selftest(void)
 	test_for_each_set_clump8();
 	test_for_each_set_bit_wrap();
 	test_bitmap_find_next_zero_area_off();
+	test_bitmap_all_set_clear();
 }
 
 KSTM_MODULE_LOADERS(test_bitmap);
-- 
2.56.1

