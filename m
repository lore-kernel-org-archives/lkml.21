Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565149;
	b=mYJf5Og6FAnRXYeSGmcQ0DPaEQxCgTwD/fZCqn0hjavw8WA+tGiK8hSKxGFG94LExIxJ
	 hSnmqeW6XNAKvIz6exCsjN4S+8atfwx2aCKeZLg7/3IzwsW8p46vPddOlVfXjalcGmqbV
	 0LrD5lFO2UNOespNnc8g8s5JsrmwJYKhrAH8m7purLXdD0BbCuZsBsgEvcaRn7TbpNRWA
	 eFEHQ4VF6ow86G0Rat9MBGWLtN+ChxjyeUR3zzyQaUlA1xQjuuMtsdfBSfGHAPWU9X+BF
	 YDdQlfEpy4TlepIE/6GiqTdc7qGvpBOcXr3qb6U29uD9ttFGfdyWnFMvQR8tbFuWm7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6wkT0x9NYf/ojfC917zm6MQ6BO69fxIed3ckhMozK1U=;
	b=hwxKEyuS80wiRdA22B85Klh3bERmPmRoRnofUk40fZAbMWOfo7aNO8xBoWbUXwa5QVPj
	 piylJNT1WUu/rARgZOAsYvXhvJMkEz1s7sju/rovyqwGXc2K8PY12hhDANjMLU8QItP8n
	 os9cGXH7yASaFS33VLlD4pUo0XNf5Z0vSYyANKwx/LvNwB5zjYlijSUv7YpUl60CsEZw9
	 NoaY09rxeGjqQZtlyOvCISVCK85zaYc5QuiJ1TD3RsfLAeZB9o9PoEW9EJKVWtZ3DTtL0
	 NgQ8XgTr6c/0vsCb4Lxkp4K91J+QlPeleAgTJIBAWBhDdhzWwNw05r/pFr9dTXpV6bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C143PRH2;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C709D606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C709D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C143PRH2
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso24623825e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565147; x=1797169947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6wkT0x9NYf/ojfC917zm6MQ6BO69fxIed3ckhMozK1U=;
        b=C143PRH2sNz3UOdHiiVt32vlysQMpAHTMZ8m9GSx6P3E+NHaUxwcganTllosQ9HZoC
         q95ZJUnKlFUpJ2FXI7Zr536ZiO07fHfw/SAGR1Qwsur4OOo8VSP8lnBf/RMwbkJO9XOp
         +oILciPQakj3ave8xCN5F4FnIZFmebsh0TuAR0pMC1UDjM93sbxlwWmC/BMKVw07Z7IW
         EAMtc9Pmbqxg07mEoHYMHbA5Ufkjgr0JBcy2lSr5z1/EsNVgKrCy9kbML7jT6JA8HDJs
         4N8vJsOGL1KtVMrk0lIs9RCdXlHBivQbXbE+/o/VbzQKkxX1bWfcF0+0l1710ZGwAiKv
         h7PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565147; x=1797169947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6wkT0x9NYf/ojfC917zm6MQ6BO69fxIed3ckhMozK1U=;
        b=dh54CeqPzOnM+tsAcrrN6Jo3JeUIK8jywnmRGJdTAMTC2p3HZHq5/1EiBEvogkxEM/
         oKJgm5c5EJtP+2xzCdjrpmekLJwOqmOWkR8Vz8PDVKFb8k+XUQU+Gv6j67osGLRQH0YS
         /pv28DFZ4sImzYpkaaH0Nl1L1jz3DZMvuleAaueIU4rEnQuP+fT5zJolzCSdv9jlmvAe
         cxz21/Apv7Jof2zP8tMfWG7qHCx0sqxo/0YfYzrxkGUQkciyanrEThGdBpIkr9UaQ/E1
         3JOcB856ks+qSVW6r/874vVml1DsZuFhRY1wW0SjmfbdQ+aKVzSLl6/4KjnMvVqjULXe
         u4wA==
X-Forwarded-Encrypted: i=1; AL+hErFI5HmC+cAiQ4Tv7xuCIOXJSvsx3Sb/BKhHzxCEbKF2uAh6OKNiWCIsQ8ELugQtQs9+WNc1mefFiJuX7YU=@vger.kernel.org
X-Gm-Message-State: APuU4Z83Gf5X43l1BzQB2fNxjimePZ9GoWxGbUQ3tBaOplEuZjDCLQHU
	kxY00D3iGdtofO13LXUAKmfUMS6qzHh+QfFmuPQFi6setbhSMLESCjRn
X-Gm-Gg: AZFdTZcVMSKVqO5in1M3OWOCTOq8r5+V2DnUs6z3x1xvbqNM1Aaro1tPImm/vQEEV0O
	f4cDIopCXzA8voXw0Mj773f5Lb3T6YHVyOsB+KPlYoj0nEgocgUrKRjlEkJvttOf+Ed2E4VSTyF
	aRsYJXV7JB6joEmX50QieKwdOgIZHSMBfGQh9UOsprYSN0S3u2EeBl2ogb4KE2mJeyOG+2iWDzR
	CNjQfTEbjyY/kF6uqq2kr3Mm+t2TsnBqyRzHkJVQ+yqi66BTwaKlnKXl+imhkRcHiIamzd6/Quc
	G+w0VSxAKjfdt7MPaYEQ9dhYbsW9H6Zfp53vXS2Uxs3w/Gwbp+2JLXMpQL01pDMNKqwXXJyPMwT
	FGe2ghMUlXrgBeHqQ4o7EUSRlWf0GZzJNdN1S2ydcrDvt8DSiVW9gCuFyuhfqq4qzG8aBcz+dwN
	ukt4YoJhBwY3BL+bhwlDKGfM0TzolzYawKWOH9+5Y/TPi+0Jf75WItLVb4dYqjCJneh8HqAhv7Y
	zNRXHkn/8Dj17o25JZS1vyEwE5+COmrZUtSMS5oYIhGIktE6QKrUwoZQwxtspq5osHsfr0GqBOQ
	uIeTSCSnU15jzK/+MAIOe1r8fEryUmvzjF2IIJ4fZ0Vzqxti
X-Received: by 2002:a05:600c:8b13:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bbeb8cde5dmr160158915e9.26.1796565147076;
        Sun, 06 Dec 2026 05:52:27 -0800 (PST)
Received: from fedora ([2a0e:424:154a:0:edd7:fad2:eec4:4c5b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm17132693f8f.20.2026.12.06.05.52.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:52:26 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: Yury Norov <yury.norov@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	"Michael S . Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH 1/2] bitmap: add bitmap_all_set() and bitmap_all_clear()
Date: Sun,  6 Dec 2026 14:52:19 +0100
Message-ID: <20261206135220.153130-2-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206135220.153130-1-alessiomaroni0@gmail.com>
References: <20261206135220.153130-1-alessiomaroni0@gmail.com>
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
 include/linux/bitmap.h | 47 ++++++++++++++++++++++++++++++++++++++++++
 lib/test_bitmap.c      | 38 ++++++++++++++++++++++++++++++++++
 2 files changed, 85 insertions(+)

diff --git a/include/linux/bitmap.h b/include/linux/bitmap.h
index 08de1467367e..bc6eff615f27 100644
--- a/include/linux/bitmap.h
+++ b/include/linux/bitmap.h
@@ -576,6 +576,53 @@ void bitmap_clear(unsigned long *map, unsigned int start, unsigned int nbits)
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
index ba09d057f47f..5b64aa420005 100644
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
@@ -1570,6 +1572,40 @@ static void __init test_zero_nbits(void)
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
+	expect_eq_uint(true, bitmap_all_set(bmap, 3, 17));
+	expect_eq_uint(false, bitmap_all_set(bmap, 3, 18));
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
@@ -1607,6 +1643,8 @@ static void __init selftest(void)
 	test_for_each_set_clump8();
 	test_for_each_set_bit_wrap();
 	test_bitmap_find_next_zero_area_off();
+	test_zero_nbits();
+	test_bitmap_all_set_clear();
 }
 
 KSTM_MODULE_LOADERS(test_bitmap);
-- 
2.56.1

