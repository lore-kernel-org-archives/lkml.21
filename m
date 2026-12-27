Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394629;
	b=PPkrZ0vQtUdN5daZLLSyaZE2+8W5h1GPmP+yUpHON0iJLlxox+EBpaZinr7KFeaDNMeS
	 imgSzR7uskBdEqTlFi/BI4GjELC5h5+TbydgbHFSTRsudigg4J2+6OdhDU9aKHE1DaufN
	 0vB0yQ69uvOj+eulj2rxShRwtZB72w5lQhkYeBR1QMUOI7HkKZlNMUS+mk6Wq6tAcrm51
	 UHFsbklkhDxppPAU6AekCpWLsm3Yhv/GVNUoDMosspKSTpgY2ewb2kxcFSuI/v6s1LiPe
	 cMqrly+WXaI/eOBjNh8SJSG41YRD+/FBIwmcqq3M9fttVeztx90fyoSU8wmc+glXwyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1/yFAkGkxZNAgTIL57OXRZI1FsD46LjNoaIEnl5N82A=;
	b=z9MkzJHb3zS8/2tfcH1UFKXhG45tq7WdjWYD5ACLwAgunC+eRhdDqdGJ9sVYkBX7dXhF
	 7pZmjop3WBykBQ8vX92BxozId4f5dFuDhv8xTuYsA658YNn5IEciMLeyBJJ27o8q8ITP0
	 1VM8r9SLnaUJlaw0LAgkcpemTa2p/GWM4cXj8pEJ7hln04gtxbSRBGreOcLzbss0PVRuv
	 pEg4RIqaM4f7Fl0Q/+CEmL4y8ooRftdV3rmXvaXVxp4GWOT5EmhneleDGCUEwN8ENmqq2
	 Yygz6tke5rP8taoXJmZIuHSby2ya06eRtcMmCVTKtb+eVrLMrjkxUmlaP9lB0+8tF7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOKJ5ew3;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B49606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOKJ5ew3
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so33742285e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394627; x=1798999427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/yFAkGkxZNAgTIL57OXRZI1FsD46LjNoaIEnl5N82A=;
        b=dOKJ5ew3/5RJwNzN3OOL0THgYgtnTueC/0+UDjAdgOcoGPMjSxPwGHwi+aauRavdGN
         N7zhZNJrSszjs/qouzqoglsH2H6zeD2Ld6iu6lkGBFl2JUrnx0oNNJr457I9CwwjZYbC
         IHMDPAYO522pbHicUy4lb2bXgTWQ1Q6RavQqjHeL5n9GwJc7Mmf+nxX3QcJBVgBVz07O
         veXdvkOgl6tAd1U/zH3QDetI+CYlPmY1hIE2e2aYJz9ddTPM0PBuwAVl9VjQH3UocxA+
         olpzr33h3ErGLSeRIAyNFIhFZGr4ujXCAfCTypiBZNrJLQsKq2ozqoE9I7LTIpearhtq
         upXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394627; x=1798999427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/yFAkGkxZNAgTIL57OXRZI1FsD46LjNoaIEnl5N82A=;
        b=06KIzylqwi9HTVg5e9BpV0EoY9FKHBMHJfdTOkEAlJM0ZqGyfhzO69Tg30Jt7nVEvc
         C3Q76DK7pScbVkOTtJmrg6Z+i9MH+Oa8Itlsq4uYEfP8MZzTdBu7xvceOljkGBVv0N9r
         3/UmB7TJOEvoVNpGxCzdmZrd2N/R0mV4E+R2tLGknt76CBFduCux16mfbHKBRt4eXGHA
         nkr0+YrE0F8CkqJvkhw3BNCpCSL/DayDt6RI8pEPIWv343GfrFhUeUoyP6TKsdO0BaXP
         4VAtBXxefl47o8HHdOOC8hItqeMVx6LzIdZd3HT1jkCNfKPpcC1Jmq9wUeEqelyfKfrn
         FjRQ==
X-Gm-Message-State: AB4q+uFqkvq/ZDNrjVOi3LxQpQpWaW6l2LAMu8OtlmtJ7lFSKCyNIAJ7
	jn9QAN3hiawmXuyGUH8hcEHL26npqn/G7BoORyicAuEReKKuMBNBT0tM
X-Gm-Gg: AZFdTZd8CQPtrpLhrDH+GxYhLCdawmQtZ/NoX7+c0hzYkiYYOoDmlBxUs3Cwwwk9zQ7
	Z/rJ2Z8DCKdfAZc263eQPn1Hpa7nbdUMXlD1UL5xWaS8ouuPQJQ3ID+ruXKIq21awA3dcultBXV
	8n4A8SCcax7gcShAMFlLIn131Nl4ujTwiAkDqtegGP+8Yw8D7FruS85kQHtZerQ/HaEbwWpRTwO
	l3PUiY740kjO9UyvifXgW87NG6BV7K3BQDqR/OiGlo2WzJf+bwc3l4vQ1mLc5YfV+DzKi7/XocR
	gDh/r4K42O2Z2dopvdBPrCsm4klpiq05dKN6w9SNho8BNKem/jAJ/gV3FUY/m2aGG0laOVHFVKb
	+suZVYw3Lz71KIPUFfcLWfqvTnLX29c2GpCsTKjqUjQ338/7s+UyRtKNz58jg9bH1UzXMyKgnml
	9q9Xc1E9yy5bgLt8fRmDaTsdA7EdcVh9FbEULmYjWCDtJ4zqHJK/4FRntNS+bjyJGwem+8K32tt
	QYCs/oCfZaPjp94yWsCHZbcQlzJiBCyzni/Tg9uGYnckW3ko64zr12Sgz8XtIiS/DtaexfflZ09
	ugeBcRGDZ3JVZtsufscwsX7uk2gqF38Liy+ELen+/LRp57Uc
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdcf8aaeb5mr301349895e9.12.1798394626946;
        Sun, 27 Dec 2026 10:03:46 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm353897325e9.2.2026.12.27.10.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:03:46 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: yury.norov@gmail.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	mst@redhat.com,
	jasowang@redhat.com,
	eperezma@redhat.com
Cc: linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH v6 1/2] bitmap: add bitmap_empty_from() and bitmap_full_from()
Date: Sun, 27 Dec 2026 19:03:43 +0100
Message-ID: <20261227180344.65232-2-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227180344.65232-1-alessiomaroni0@gmail.com>
References: <20261227180344.65232-1-alessiomaroni0@gmail.com>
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

Remove tests for empty intervals, as start >= end is a caller error.
Keep exhaustive coverage of non-empty intervals.

Suggested-by: Yury Norov <yury.norov@gmail.com>
Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
---
 include/linux/bitmap.h | 39 ++++++++++++++++++
 lib/test_bitmap.c      | 92 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 131 insertions(+)

diff --git a/include/linux/bitmap.h b/include/linux/bitmap.h
index 08de1467367e..c1c1a7cdd7ce 100644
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
@@ -576,6 +578,43 @@ void bitmap_clear(unsigned long *map, unsigned int start, unsigned int nbits)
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
+	if (small_const_nbits(end) && start < end)
+		return !(*map & GENMASK(end - 1, start));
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
+	if (small_const_nbits(end) && start < end)
+		return (*map & GENMASK(end - 1, start)) ==
+			GENMASK(end - 1, start);
+
+	return find_next_zero_bit(map, end, start) >= end;
+}
+
 static __always_inline
 void bitmap_shift_right(unsigned long *dst, const unsigned long *src,
 			unsigned int shift, unsigned int nbits)
diff --git a/lib/test_bitmap.c b/lib/test_bitmap.c
index ba09d057f47f..2808fbbe53d2 100644
--- a/lib/test_bitmap.c
+++ b/lib/test_bitmap.c
@@ -1570,6 +1570,97 @@ static void __init test_zero_nbits(void)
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
@@ -1607,6 +1698,7 @@ static void __init selftest(void)
 	test_for_each_set_clump8();
 	test_for_each_set_bit_wrap();
 	test_bitmap_find_next_zero_area_off();
+	test_bitmap_empty_full_from();
 }
 
 KSTM_MODULE_LOADERS(test_bitmap);
-- 
2.98.0

