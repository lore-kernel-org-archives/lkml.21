Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687375;
	b=FXtPkf1GEXPWSadUUutuSNMXArwpFIR/Nhv653wi271wJVEKrrubY9Nv1rthrAzyDxZw
	 VwdB9KcZGiW82kdHNRU9aJLH9PCmxwJYRHlv3VPE+N1UABYJnBHQCk/VbOr1iw8xatq6e
	 TLRgIJ099maDAOHbntA+rGwiIJmv42N/ROni/sFXDGNs7dsv7XRr3D+0nAQ46FhmuLRUz
	 RSQpo0oZPJ8xyrbF1+8hLKb8ydcshcHLIYUCi/J4q9+2uWiDWIXSpRofv//etF5bzC5HD
	 uoPxk1gOQFaW208zVNMt6MisSpOp+EFdl8jyeSFb3RP37asQhANAHtifvDcvwP4pL8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iV/EsN951nGgXDbqkBlYnNy23UbhMVcnxuoDKkNar8g=;
	b=EsGHJPlSmr6NJkAjWAPDz53KmgWo6+Qlk3z8kJullhhaFvTvfwl1FmQqZvSdawWpe6qp
	 rw/gXdJKmf96uwVsARm9gRE47bVmlb8Iq65L+N3tfPv41Mzu0mtaV8t+SuvQAmmAD81BW
	 fjNaLSGPjm9y0YAmaDt2CpEqJa1P7aflOcxviKvm64ciK5ttmJn6e/IONhSv2NL+BfoBm
	 fU+wdt/2tRh2VkUy7ECh9QYYqSLikrDwb/HJVSAgzZz2Wr0gy5b9UCMlF/0uAVEBffdS5
	 j2mvrhemmog+SaS6TgTIy9SWfBoPUxSfgMaNrjjdo3ivnUdw3AUlbtEPg4HFUfNTQwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6R6Pm04;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E02606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E02606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6R6Pm04
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so3870552a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:36:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687373; x=1798292173; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iV/EsN951nGgXDbqkBlYnNy23UbhMVcnxuoDKkNar8g=;
        b=i6R6Pm04XdNHEV77OAiVWH/mlYlWhTZAcb3Oaqmm3tFqhETfLfPT/9kzHKMxZz1zz/
         VfC4Ok9b0bK7sRGdCeQAI3+6/INC3otFzKkfnU0E+n1chMVqvPSIHr/Jjvz7IFadwgiE
         YwScWa6WzEbHLt6TySqyzEIhDFt7TEYtGccaHlnxUoz3fh1AB3K4x8DsNN148gAniCwq
         2aXjstK00kaQO64OWsQhzQ6ixDq2/Na266VzkNhNOl3GRIE4z6HEQiSCVXVG+unzKFoO
         udBh4Ir+1BBm9pCFV3YhF0mc6ccSTTgWmIJeazETKyjn/tKXAuDM0F0izL8/x9hBDO9x
         BsNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687373; x=1798292173;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iV/EsN951nGgXDbqkBlYnNy23UbhMVcnxuoDKkNar8g=;
        b=umysEWPDI4FaqPIDPrivCXhhizr6d9fgdpxozr/ml7YTkIpgv3pi8fuGG/FBAP7G9g
         AXNkpisFyM6glz9DzC+qTXxp/98iZR8mrPWz8DytyLHe3ypobRJHYgXlu/JXc9rhc1v3
         E5Mf+DXOc8s3IMcwy0QYFw7BWpirpX6S4+G9icEb6h1AyWTxE+QIlIhkYEcO8dr/hND/
         Wo4FdpomlACVRwNalpljh0hPnAopAbb7q/I5cJJxc5hV2fDcvc4PUgWGjiKdZj64G6EG
         i60HL3wj9TB08fO4vPAX3ahsobF2Lq5wOCu8LrzeGKcF388SIYDIF7mvEkunIP5uf0Qw
         eS/w==
X-Forwarded-Encrypted: i=1; AL+hErEGaUHVcB5m0fKPlMrpGWkr8ZjpLmQPczj0s83H3MbeNftoSYdrxlCDmLLQlo5DZirBmGtwWTC11QYlzwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7yc2L3/yTNLcuEIaZee3+XfY0hMVEAx8xgw0+NcFRmUs+KtL+
	CcFyt47D1KXn+ADF/56u6ES2G/9Yj/igIQAXg6qxQPLvWoYp5iWYnkBG
X-Gm-Gg: AZFdTZcywl0txtPj/bnDGS8gqLVluzmTo/KDC7mpygoojCjBDkpzQclj4mY2p0oI5FZ
	Zn/7w5v2MYEonvKQ0IUZFi7hxB9K+g7Pm/sK5SL5UBx84egpRY/LAVU1u4xDO7uOXefRuIUq5ek
	k89EbZA/WS2xrNdqQJ0YpUwAtwT7UghyqyvU7JXUxpf8FmWIE2mupaV1Zlc37kxhmkSFSrqVgP+
	JLz4k977Uaee9CLvcPTKqX55UrupmmAI3H6iTKpEs1FrNdGF4UDDmGC8/lBoHdf1qcqE5fZGyem
	/LOAJswEGiVQ5us3Jw8PrlKLk938AdNN0tygDAFiWhdIkHOJMkdtFs3x41Kcv0h9CiBuBXLxO+m
	89/GdICaeVC0EU/BnqVXqkboV3sKBJ6UVsalO6I/+p/mV1khJ/4W+9hw2yndFkk9+k0nz6NUbR4
	uDW2q2LImHtN85nMAtQeS6BncNHSwOZD8qgElayMijUyBBWknXFJ3JtLta2szyNVMDmXqYNsPm6
	coWJJ7XQFh2IiOR/ZnFoja7SqB90aHRTKuzraNa0BKHJMxBe00++4t4/NDb56ZqjtAR2dUuHpA8
	wTUX5u0pleJmVOAW6Q9Besg0d1MZq1QZdJLLJ01mwW8RolQAeSR6PQX2VA==
X-Received: by 2002:a05:6402:50cf:b0:6c5:6fb5:8829 with SMTP id 4fb4d7f45d1cf-6ce64493efamr591618a12.9.1797687373496;
        Sat, 19 Dec 2026 05:36:13 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.230])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f608b1sm438887a12.13.2026.12.19.05.36.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:36:13 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	guoren@kernel.org,
	qingfang.deng@linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] riscv: errata: use the T-Head cache operations on the C908
Date: Sat, 19 Dec 2026 13:36:01 +0000
Message-ID: <20261219133601.1600094-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The C908 implements Zicbom, so the kernel uses cbo.clean and friends for
devices that do not snoop the caches. But on this core the data of a
clean can still be on its way to the memory after a fence, and even
after the write to a device register that follows it. The device then
reads what was in the memory before.

On a Siflower SF21H8898 about one of 140,000 packets sent by the CPU
left the Ethernet port with 16 to 200 bytes of old memory contents.

In floods of 200-byte packets, with this between dma_map_single() and
the write of the descriptor:

  nothing     23 bad packets of 3.4 million
  dma_wmb()   13 of 1.4 million
  mb()         8 of 1.4 million
  th.sync.s    0 of 2.0 million

The cache operations for the older T-Head cores end with th.sync.s. The
C908 has the same instructions, so use these operations there too. They
take precedence over the Zicbom ones. With this patch there was no bad
packet in 3.5 million.

An AI assistant (Claude) helped to find the bug, write the patch and
test it.

Suggested-by: Qingfang Deng <qingfang.deng@linux.dev>
Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
---
v2:
- use the existing T-Head cache operations instead of a new erratum that
  adds th.sync.s after the Zicbom ones, as suggested by Qingfang Deng.
- v1: https://lore.kernel.org/linux-riscv/20261218194613.2895424-1-matjss3346@gmail.com/

I found this with IPsec: the bad packets failed the integrity check, and
a capture showed old plaintext, or parts of older packets, where the
ciphertext should be.

Tested on 6.18.68 on a Banana Pi BPI-RV2, with CONFIG_RISCV_ISA_ZICBOM
enabled too. The speed of NAT and IPsec did not change. On for-next I
only built it, because the SoC is not supported in mainline. I have no
other board with a C908 (such as the K230) and no errata document from
T-Head, so the description is based on the tests.

 arch/riscv/errata/thead/errata.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/errata/thead/errata.c b/arch/riscv/errata/thead/errata.c
index 6f1c683f0ec0..9b28e8f7a3a2 100644
--- a/arch/riscv/errata/thead/errata.c
+++ b/arch/riscv/errata/thead/errata.c
@@ -24,6 +24,8 @@
 #define CSR_TH_SXSTATUS		0x5c0
 #define SXSTATUS_MAEE		_AC(0x200000, UL)
 
+#define THEAD_C908_ARCH_ID	0x8000000009140d00UL
+
 static bool errata_probe_mae(unsigned int stage,
 			     unsigned long arch_id, unsigned long impid)
 {
@@ -112,7 +114,11 @@ static bool errata_probe_cmo(unsigned int stage,
 	if (!IS_ENABLED(CONFIG_ERRATA_THEAD_CMO))
 		return false;
 
-	if (arch_id != 0 || impid != 0)
+	/*
+	 * The C908 also has Zicbom, but a fence does not wait until the data
+	 * of a cache clean has reached the memory. th.sync.s does.
+	 */
+	if (arch_id != THEAD_C908_ARCH_ID && (arch_id != 0 || impid != 0))
 		return false;
 
 	if (stage == RISCV_ALTERNATIVES_EARLY_BOOT)
-- 
2.47.3

