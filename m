Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473883;
	b=I+cxJLnpugoqCgZbcWCYWHpmt5G4EXyrvlmfhKpG5Z9UOaHg4hM2N+BB88uOdCxmkTUo
	 Vape5/E7dBRdlLCK1ACwr43422RK2Zth59bZxodJqrs1XdAtmoNHAjBvaxmIEcyNaQmIW
	 gmidXMvRjrqGRIhKXjg8fBWsHfeQZjPe7y7rHoudlREoTxrjBpkM22J+g4h8tBBh+D6dc
	 YP9fOaXn76HLaYYnI4wyDlBvc27rJfhCBT9w28s8nYbQP7ZZKv6H8gmtdVjTQZaWAUM7B
	 WIND/u5CCjgquwNRvbOxPw6Q7TgzPW/u+IYEpv73AxOaZgfUT222pX/3xieoXtmLrQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Pch+SoLmvNq1D6EF2ytknw1LnusdP44QuouWeCt9p+M=;
	b=qV69nWS4q3SviaBi2+dRFWUym+rf/z3ezy6E33lswv8vWYPRClM51qsLdtYFZZ05RXzi
	 EBb4/TtajXf0YIQ+03TFGxrE23lJ9/V+zhVMiTtBlp+W8FxX2CEs4VW6LzHMzskH6K+eF
	 afvcXPOg5/d89Rzb6SCEd6Qr50HUz/F1IBMruQmmRXUCSsdbirQUunNDxNN+88IsMPfiB
	 lUaZAA2izhhlPfJPvzEQ4kqUfdt+XFgsiAmpT+b0V9yrwjOwhOcm/CNi3a1QqRy+bSWQJ
	 O/V2kxO/S5bTsQrnNc/98bRhtMvpnYQe34TFaHPSwO/+i9DT+HnzmYzHf6B31BM32Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVyfExAz;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CAE606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46CAE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVyfExAz
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1ded16011so141658a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473882; x=1798078682; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pch+SoLmvNq1D6EF2ytknw1LnusdP44QuouWeCt9p+M=;
        b=iVyfExAz0dXhWCaHuB6FQU58/G55hEn3ePRNGjg3wetM0OmnCDl+vraOlXLeZz4PrK
         Zj96t53P00EW+8Dkj3qJ9uQBZnWxQW9XvK7Lyyx0a4Jj5PYGn0LBwThlDJXSmFoBmMOP
         10h7gBym+ceK6BpZ55KCVeK8KJpXjVe46PvznCAlVB1n7mANVe8sJXxiGz50LrtInG/6
         bNx+zU1n9PrxIW2aIroVZKTStJ0xrVqfXwX2ePU+50PBUa9LwlORawLaxAQRKpb2rL8K
         snkSSmRvhGjB3Zc0/up83Vknb1e6n/C0KrD7265yMEDObxZXt1XcgETleH3Zcm6Cd7yK
         Sivg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473882; x=1798078682;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pch+SoLmvNq1D6EF2ytknw1LnusdP44QuouWeCt9p+M=;
        b=OtNgJ0rcOGhBoNGp8Bl8GdPFXC+Sh8advlSd8e9jmTklLxocCPNkQB47hH69mu0QjO
         2lWpcfg5rQpnFf86xoVWJvxlokmZpWb3bkVKiLSvkZcwsVK35CZ8FiWjshZIf0VzD3lf
         jlJXQpWq9e54cOENSz5/UWVrIgTpORt68OfOxPd9kwdg25njeT8bV3xp6tSh06JAPBbk
         ByeUHZbphqCrCsFr3pwLeS91QQ3cHpwAl5yGNk71eTmI9i8KY9DMuA2MgFIMm5TvNSTm
         PtpTJooYrdIea4FUdA8bnwWMqoWxi6BPVKPpoK7gNy6yhEwV+PiWBYU3X+9Rt7KEF4hh
         igzg==
X-Forwarded-Encrypted: i=1; AL+hErHkAhOcgjiz/Q4iRj7e9xYjHyU0/YCkfgvAAHecRwvUbLY+htK7ebdSzBDnRTYLAlLAW+CdiiAHnPQ4/Bo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcxkOSt3BdybgnkpOVi/Fn5xYFWplNc6n1zVSjOWVzHr702pxp
	Qc/H29ORvtgRYnpDnV0owY2B0AdlY1FRva2AKWa4hBVddopBTfSsPWA2
X-Gm-Gg: AZFdTZfBWqFMn/7bWC3gyX4n2vzUcUy9gPKNbCr3mvI9vPYT4Pxbx03zrz+sUVnYdHV
	wM+l0pmCsgcaM8xHtjKRuKIUHDY1l06CTU9IbSfiybCBfZXJJB8Gv9hWncWbnLDA3efJHSR9ZUt
	leCyM6lbk06HiyUFSC/nqFSgKOtIDieyyDjMKo2p7INN8lThLz8U0nKrQjQ8KZB1UybuvKw29Qo
	EJiub2LPp/XSGWgCkG+p06GcfdUQ9qwCqfcPjTb7hhPn+5nvgdPwynjmUwsly7yRVbzx93dWxv5
	oWWnXFSIQjRne5rCk3Gzh78ODYQcKJ387uDexV8ku9MjcR4lthkh31CdTMhXZus7LI9O2SBdbxz
	niTXwPA163ng7CDpcrBnJ0ecWS1zkY0NaoTneUDPvXasrgI+CdQv0FG/BDDPIUCAR8XCoSsXAxx
	l7XiT2qIEFRtL0imcLHoqhPqLaUKWXwop2X04QfR7qIq4cGecjREUjx+TA300P6BCKn760rbnhE
	V8XVyneesV/wR5cS/0V9pxdDBHB0k+tJtwZasy87rqXK0h1GuIBQW6An1wxnKyJe/An/kTyHfBN
	p2Hvqm3nSw2R1eQBj3V4ayw0BRcJuq2UE56XROW1Li7WFReuQmFsAGg=
X-Received: by 2002:a17:90b:180c:b0:3b9:5ed3:f549 with SMTP id 98e67ed59e1d1-3b96fad3d25mr199249a91.5.1797473882403;
        Wed, 16 Dec 2026 18:18:02 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e318c3sm4175569a91.1.2026.12.16.18.17.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:18:01 -0800 (PST)
Date: Thu, 17 Dec 2026 10:17:57 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH v2 2/4] mtd: spinand: move continuous read op macros to
 spinand.h
Message-ID: <ayNGVWZEP0Wp1thK@gigadevice>
References: <52ac678e2bc94398abcee91d0fddbd4a@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <52ac678e2bc94398abcee91d0fddbd4a@gmail.com>

Other SPI NAND vendors such as GigaDevice share the exact same
continuous read from cache op pattern as Winbond (dropping the column
address on the wire while keeping a 1-byte zero address and reducing the
dummy byte count by 1 for SPI controller dirmap compatibility).

Move the WINBOND_CONT_READ_FROM_CACHE_*_OP macros from winbond.c into
include/linux/mtd/spinand.h as SPINAND_CONT_READ_FROM_CACHE_*_OP so they
can be reused across vendor drivers. No functional change intended.

Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---
 drivers/mtd/nand/spi/winbond.c | 176 +++++++--------------------------
 include/linux/mtd/spinand.h    | 106 ++++++++++++++++++++
 2 files changed, 141 insertions(+), 141 deletions(-)

diff --git a/drivers/mtd/nand/spi/winbond.c b/drivers/mtd/nand/spi/winbond.c
index 1f7f5c7c8224..899dad77668b 100644
--- a/drivers/mtd/nand/spi/winbond.c
+++ b/drivers/mtd/nand/spi/winbond.c
@@ -31,112 +31,6 @@
 #define W35N01JW_VCR_IO_MODE_OCTAL_DDR		0xC7
 #define W35N01JW_VCR_DUMMY_CLOCK_REG	0x01
 
-/*
- * Winbond chips ignore the address bytes during continuous reads, and
- * because the dummy cycles are enough they indicate dropping the
- * address cycles from the continuous read from cache variants. This is
- * very poorly supported by SPI controller drivers which are "wired" to
- * always at least provide the column. Keep using address cycles, but
- * reduce the number of dummy cycles accordingly.
- */
-#define WINBOND_CONT_READ_FROM_CACHE_1S_1S_1S_OP(ndummy, buf, len, freq) \
-	SPI_MEM_OP(SPI_MEM_OP_CMD(0x03, 1),				\
-		   SPI_MEM_OP_ADDR(1, 0, 1),				\
-		   SPI_MEM_OP_DUMMY(ndummy - 1, 1),			\
-		   SPI_MEM_OP_DATA_IN(len, buf, 1),			\
-		   SPI_MEM_OP_MAX_FREQ(freq))
-
-#define WINBOND_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(ndummy, buf, len, freq) \
-	SPI_MEM_OP(SPI_MEM_OP_CMD(0x0b, 1),				\
-		   SPI_MEM_OP_ADDR(1, 0, 1),				\
-		   SPI_MEM_OP_DUMMY(ndummy - 1, 1),			\
-		   SPI_MEM_OP_DATA_IN(len, buf, 1),			\
-		   SPI_MEM_OP_MAX_FREQ(freq))
-
-#define WINBOND_CONT_READ_FROM_CACHE_1S_1D_1D_OP(ndummy, buf, len, freq) \
-	SPI_MEM_OP(SPI_MEM_OP_CMD(0x0d, 1),				\
-		   SPI_MEM_DTR_OP_ADDR(2, 0, 1),			\
-		   SPI_MEM_DTR_OP_DUMMY(ndummy, 1),			\
-		   SPI_MEM_DTR_OP_DATA_IN(len, buf, 1),			\
-		   SPI_MEM_OP_MAX_FREQ(freq))
-
-#define WINBOND_CONT_READ_FROM_CACHE_1S_1S_2S_OP(ndummy, buf, len, freq) \
-	SPI_MEM_OP(SPI_MEM_OP_CMD(0x3b, 1),				\
-		   SPI_MEM_OP_ADDR(1, 0, 1),				\
-		   SPI_MEM_OP_DUMMY(ndummy - 1, 1),			\
-		   SPI_MEM_OP_DATA_IN(len, buf, 2),			\
-		   SPI_MEM_OP_MAX_FREQ(freq))
-
-#define WINBOND_CONT_READ_FROM_CACHE_1S_2S_2S_OP(ndummy, buf, len, freq) \
-	SPI_MEM_OP(SPI_MEM_OP_CMD(0xbb, 1),				\
-		   SPI_MEM_OP_ADDR(1, 0, 2),				\
-		   SPI_MEM_OP_DUMMY(ndummy - 1, 2),			\
-		   SPI_MEM_OP_DATA_IN(len, buf, 2),			\
-		   SPI_MEM_OP_MAX_FREQ(freq))
-
-#define WINBOND_CONT_READ_FROM_CACHE_1S_2D_2D_OP(ndummy, buf, len, freq) \
-	SPI_MEM_OP(SPI_MEM_OP_CMD(0xbd, 1),				\
-		   SPI_MEM_DTR_OP_ADDR(1, 0, 2),			\
-		   SPI_MEM_DTR_OP_DUMMY(ndummy - 1, 2),			\
-		   SPI_MEM_DTR_OP_DATA_IN(len, buf, 2),			\
-		   SPI_MEM_OP_MAX_FREQ(freq))
-
-#define WINBOND_CONT_READ_FROM_CACHE_1S_1S_4S_OP(ndummy, buf, len, freq) \
-	SPI_MEM_OP(SPI_MEM_OP_CMD(0x6b, 1),				\
-		   SPI_MEM_OP_ADDR(1, 0, 1),				\
-		   SPI_MEM_OP_DUMMY(ndummy - 1, 1),			\
-		   SPI_MEM_OP_DATA_IN(len, buf, 4),			\
-		   SPI_MEM_OP_MAX_FREQ(freq))
-
-#define WINBOND_CONT_READ_FROM_CACHE_1S_1D_4D_OP(ndummy, buf, len, freq) \
-	SPI_MEM_OP(SPI_MEM_OP_CMD(0x6d, 1),				\
-		   SPI_MEM_DTR_OP_ADDR(1, 0, 1),			\
-		   SPI_MEM_DTR_OP_DUMMY(ndummy - 1, 1),			\
-		   SPI_MEM_DTR_OP_DATA_IN(len, buf, 4),			\
-		   SPI_MEM_OP_MAX_FREQ(freq))
-
-#define WINBOND_CONT_READ_FROM_CACHE_1S_4S_4S_OP(ndummy, buf, len, freq) \
-	SPI_MEM_OP(SPI_MEM_OP_CMD(0xeb, 1),				\
-		   SPI_MEM_OP_ADDR(1, 0, 4),				\
-		   SPI_MEM_OP_DUMMY(ndummy - 1, 4),			\
-		   SPI_MEM_OP_DATA_IN(len, buf, 4),			\
-		   SPI_MEM_OP_MAX_FREQ(freq))
-
-#define WINBOND_CONT_READ_FROM_CACHE_1S_4D_4D_OP(ndummy, buf, len, freq) \
-	SPI_MEM_OP(SPI_MEM_OP_CMD(0xed, 1),				\
-		   SPI_MEM_DTR_OP_ADDR(1, 0, 4),			\
-		   SPI_MEM_DTR_OP_DUMMY(ndummy - 1, 4),			\
-		   SPI_MEM_DTR_OP_DATA_IN(len, buf, 4),			\
-		   SPI_MEM_OP_MAX_FREQ(freq))
-
-#define WINBOND_CONT_READ_FROM_CACHE_1S_1S_8S_OP(ndummy, buf, len, freq) \
-	SPI_MEM_OP(SPI_MEM_OP_CMD(0x8b, 1),				\
-		   SPI_MEM_OP_ADDR(1, 0, 1),				\
-		   SPI_MEM_OP_DUMMY(ndummy - 1, 1),			\
-		   SPI_MEM_OP_DATA_IN(len, buf, 8),			\
-		   SPI_MEM_OP_MAX_FREQ(freq))
-
-#define WINBOND_CONT_READ_FROM_CACHE_1S_1D_8D_OP(ndummy, buf, len, freq) \
-	SPI_MEM_OP(SPI_MEM_OP_CMD(0x9d, 1),				\
-		   SPI_MEM_DTR_OP_ADDR(1, 0, 1),			\
-		   SPI_MEM_DTR_OP_DUMMY(ndummy - 1, 1),			\
-		   SPI_MEM_DTR_OP_DATA_IN(len, buf, 8),			\
-		   SPI_MEM_OP_MAX_FREQ(freq))
-
-#define WINBOND_CONT_READ_FROM_CACHE_1S_8S_8S_OP(ndummy, buf, len, freq) \
-	SPI_MEM_OP(SPI_MEM_OP_CMD(0xcb, 1),				\
-		   SPI_MEM_OP_ADDR(1, 0, 8),				\
-		   SPI_MEM_OP_DUMMY(ndummy - 1, 8),			\
-		   SPI_MEM_OP_DATA_IN(len, buf, 8),			\
-		   SPI_MEM_OP_MAX_FREQ(freq))
-
-#define WINBOND_CONT_READ_FROM_CACHE_8D_8D_8D_OP(ndummy, buf, len, freq) \
-	SPI_MEM_OP(SPI_MEM_DTR_OP_RPT_CMD(0x9d, 8),			\
-		   SPI_MEM_DTR_OP_ADDR(2, 0, 8),			\
-		   SPI_MEM_DTR_OP_DUMMY(ndummy - 2, 8),			\
-		   SPI_MEM_DTR_OP_DATA_IN(len, buf, 8),			\
-		   SPI_MEM_OP_MAX_FREQ(freq))
-
 /*
  * "X2" in the core is equivalent to "dual output" in the datasheets,
  * "X4" in the core is equivalent to "quad output" in the datasheets.
@@ -158,17 +52,17 @@ static SPINAND_OP_VARIANTS(read_cache_octal_variants,
 		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 0));
 
 static SPINAND_OP_VARIANTS(cont_read_cache_octal_variants,
-		WINBOND_CONT_READ_FROM_CACHE_8D_8D_8D_OP(24, NULL, 0, 120 * HZ_PER_MHZ),
-		WINBOND_CONT_READ_FROM_CACHE_8D_8D_8D_OP(16, NULL, 0, 86 * HZ_PER_MHZ),
-		WINBOND_CONT_READ_FROM_CACHE_1S_1D_8D_OP(3, NULL, 0, 120 * HZ_PER_MHZ),
-		WINBOND_CONT_READ_FROM_CACHE_1S_1D_8D_OP(2, NULL, 0, 105 * HZ_PER_MHZ),
-		WINBOND_CONT_READ_FROM_CACHE_1S_8S_8S_OP(20, NULL, 0, 0),
-		WINBOND_CONT_READ_FROM_CACHE_1S_8S_8S_OP(16, NULL, 0, 162 * HZ_PER_MHZ),
-		WINBOND_CONT_READ_FROM_CACHE_1S_8S_8S_OP(12, NULL, 0, 124 * HZ_PER_MHZ),
-		WINBOND_CONT_READ_FROM_CACHE_1S_8S_8S_OP(8, NULL, 0, 86 * HZ_PER_MHZ),
-		WINBOND_CONT_READ_FROM_CACHE_1S_1S_8S_OP(2, NULL, 0, 0),
-		WINBOND_CONT_READ_FROM_CACHE_1S_1S_8S_OP(1, NULL, 0, 133 * HZ_PER_MHZ),
-		WINBOND_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(1, NULL, 0, 0));
+		SPINAND_CONT_READ_FROM_CACHE_8D_8D_8D_OP(24, NULL, 0, 120 * HZ_PER_MHZ),
+		SPINAND_CONT_READ_FROM_CACHE_8D_8D_8D_OP(16, NULL, 0, 86 * HZ_PER_MHZ),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1D_8D_OP(3, NULL, 0, 120 * HZ_PER_MHZ),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1D_8D_OP(2, NULL, 0, 105 * HZ_PER_MHZ),
+		SPINAND_CONT_READ_FROM_CACHE_1S_8S_8S_OP(20, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_8S_8S_OP(16, NULL, 0, 162 * HZ_PER_MHZ),
+		SPINAND_CONT_READ_FROM_CACHE_1S_8S_8S_OP(12, NULL, 0, 124 * HZ_PER_MHZ),
+		SPINAND_CONT_READ_FROM_CACHE_1S_8S_8S_OP(8, NULL, 0, 86 * HZ_PER_MHZ),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1S_8S_OP(2, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1S_8S_OP(1, NULL, 0, 133 * HZ_PER_MHZ),
+		SPINAND_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(1, NULL, 0, 0));
 
 static SPINAND_OP_VARIANTS(write_cache_octal_variants,
 		SPINAND_PROG_LOAD_8D_8D_8D_OP(true, 0, NULL, 0),
@@ -197,18 +91,18 @@ static SPINAND_OP_VARIANTS(read_cache_dual_quad_dtr_variants,
 		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 54 * HZ_PER_MHZ));
 
 static SPINAND_OP_VARIANTS(cont_read_cache_dual_quad_dtr_variants,
-		WINBOND_CONT_READ_FROM_CACHE_1S_4D_4D_OP(11, NULL, 0, 80 * HZ_PER_MHZ),
-		WINBOND_CONT_READ_FROM_CACHE_1S_1D_4D_OP(5, NULL, 0, 80 * HZ_PER_MHZ),
-		WINBOND_CONT_READ_FROM_CACHE_1S_4S_4S_OP(7, NULL, 0, 0),
-		WINBOND_CONT_READ_FROM_CACHE_1S_4S_4S_OP(6, NULL, 0, 104 * HZ_PER_MHZ),
-		WINBOND_CONT_READ_FROM_CACHE_1S_1S_4S_OP(4, NULL, 0, 0),
-		WINBOND_CONT_READ_FROM_CACHE_1S_2D_2D_OP(6, NULL, 0, 80 * HZ_PER_MHZ),
+		SPINAND_CONT_READ_FROM_CACHE_1S_4D_4D_OP(11, NULL, 0, 80 * HZ_PER_MHZ),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1D_4D_OP(5, NULL, 0, 80 * HZ_PER_MHZ),
+		SPINAND_CONT_READ_FROM_CACHE_1S_4S_4S_OP(7, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_4S_4S_OP(6, NULL, 0, 104 * HZ_PER_MHZ),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1S_4S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_2D_2D_OP(6, NULL, 0, 80 * HZ_PER_MHZ),
 		/* The 1S_1D_2D variant would require 4.5 dummy bytes, this is not possible */
-		WINBOND_CONT_READ_FROM_CACHE_1S_2S_2S_OP(5, NULL, 0, 0),
-		WINBOND_CONT_READ_FROM_CACHE_1S_2S_2S_OP(4, NULL, 0, 104 * HZ_PER_MHZ),
-		WINBOND_CONT_READ_FROM_CACHE_1S_1S_2S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_2S_2S_OP(5, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_2S_2S_OP(4, NULL, 0, 104 * HZ_PER_MHZ),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1S_2S_OP(4, NULL, 0, 0),
 		/* The 1S_1D_1D variant would require 4.5 dummy bytes, this is not possible */
-		WINBOND_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(4, NULL, 0, 0));
+		SPINAND_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(4, NULL, 0, 0));
 
 /*
  * Unlike the other devices, W25NxxLV/LW capable chips have an absolute maximum
@@ -227,15 +121,15 @@ static SPINAND_OP_VARIANTS(w25nxxlv_read_cache_variants,
 		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 0));
 
 static SPINAND_OP_VARIANTS(w25nxxlv_cont_read_cache_variants,
-		WINBOND_CONT_READ_FROM_CACHE_1S_4D_4D_OP(11, NULL, 0, 66 * HZ_PER_MHZ),
-		WINBOND_CONT_READ_FROM_CACHE_1S_1D_4D_OP(5, NULL, 0, 66 * HZ_PER_MHZ),
-		WINBOND_CONT_READ_FROM_CACHE_1S_4S_4S_OP(6, NULL, 0, 0),
-		WINBOND_CONT_READ_FROM_CACHE_1S_1S_4S_OP(4, NULL, 0, 0),
-		WINBOND_CONT_READ_FROM_CACHE_1S_2S_2S_OP(4, NULL, 0, 0),
-		WINBOND_CONT_READ_FROM_CACHE_1S_1S_2S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_4D_4D_OP(11, NULL, 0, 66 * HZ_PER_MHZ),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1D_4D_OP(5, NULL, 0, 66 * HZ_PER_MHZ),
+		SPINAND_CONT_READ_FROM_CACHE_1S_4S_4S_OP(6, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1S_4S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_2S_2S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1S_2S_OP(4, NULL, 0, 0),
 		/* The 1S_1D_1D variant would require 4.5 dummy bytes, this is not possible */
-		WINBOND_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(4, NULL, 0, 0),
-		WINBOND_CONT_READ_FROM_CACHE_1S_1S_1S_OP(3, NULL, 0, 0));
+		SPINAND_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1S_1S_OP(3, NULL, 0, 0));
 
 static SPINAND_OP_VARIANTS(read_cache_variants,
 		SPINAND_PAGE_READ_FROM_CACHE_1S_4S_4S_OP(0, 2, NULL, 0, 0),
@@ -246,12 +140,12 @@ static SPINAND_OP_VARIANTS(read_cache_variants,
 		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 0));
 
 static SPINAND_OP_VARIANTS(cont_read_cache_variants,
-		WINBOND_CONT_READ_FROM_CACHE_1S_4S_4S_OP(6, NULL, 0, 0),
-		WINBOND_CONT_READ_FROM_CACHE_1S_1S_4S_OP(4, NULL, 0, 0),
-		WINBOND_CONT_READ_FROM_CACHE_1S_2S_2S_OP(4, NULL, 0, 0),
-		WINBOND_CONT_READ_FROM_CACHE_1S_1S_2S_OP(4, NULL, 0, 0),
-		WINBOND_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(4, NULL, 0, 0),
-		WINBOND_CONT_READ_FROM_CACHE_1S_1S_1S_OP(3, NULL, 0, 0));
+		SPINAND_CONT_READ_FROM_CACHE_1S_4S_4S_OP(6, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1S_4S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_2S_2S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1S_2S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1S_1S_OP(3, NULL, 0, 0));
 
 static SPINAND_OP_VARIANTS(write_cache_variants,
 		SPINAND_PROG_LOAD_1S_1S_4S_OP(true, 0, NULL, 0),
diff --git a/include/linux/mtd/spinand.h b/include/linux/mtd/spinand.h
index 90d98964c79b..1e421d624618 100644
--- a/include/linux/mtd/spinand.h
+++ b/include/linux/mtd/spinand.h
@@ -208,6 +208,105 @@
 		   SPI_MEM_DTR_OP_DATA_IN(len, buf, 8),			\
 		   SPI_MEM_OP_MAX_FREQ(freq))
 
+/*
+ * Some SPI NAND chips ignore the address bytes during continuous reads, and
+ * because the dummy cycles are enough they indicate dropping the address
+ * cycles from the continuous read from cache variants. This is very poorly
+ * supported by SPI controller drivers which are "wired" to always at least
+ * provide the column. Keep using address cycles, but reduce the number of
+ * dummy cycles accordingly.
+ */
+#define SPINAND_CONT_READ_FROM_CACHE_1S_1S_1S_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x03, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 1),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 1),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define SPINAND_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x0b, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 1),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 1),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define SPINAND_CONT_READ_FROM_CACHE_1S_1D_1D_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x0d, 1),				\
+		   SPI_MEM_DTR_OP_ADDR(2, 0, 1),			\
+		   SPI_MEM_DTR_OP_DUMMY(ndummy, 1),			\
+		   SPI_MEM_DTR_OP_DATA_IN(len, buf, 1),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define SPINAND_CONT_READ_FROM_CACHE_1S_1S_2S_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x3b, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 1),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 2),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define SPINAND_CONT_READ_FROM_CACHE_1S_2S_2S_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0xbb, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 2),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 2),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 2),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define SPINAND_CONT_READ_FROM_CACHE_1S_2D_2D_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0xbd, 1),				\
+		   SPI_MEM_DTR_OP_ADDR(1, 0, 2),			\
+		   SPI_MEM_DTR_OP_DUMMY((ndummy) - 1, 2),		\
+		   SPI_MEM_DTR_OP_DATA_IN(len, buf, 2),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define SPINAND_CONT_READ_FROM_CACHE_1S_1S_4S_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x6b, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 1),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 4),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define SPINAND_CONT_READ_FROM_CACHE_1S_1D_4D_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x6d, 1),				\
+		   SPI_MEM_DTR_OP_ADDR(1, 0, 1),			\
+		   SPI_MEM_DTR_OP_DUMMY((ndummy) - 1, 1),		\
+		   SPI_MEM_DTR_OP_DATA_IN(len, buf, 4),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define SPINAND_CONT_READ_FROM_CACHE_1S_4S_4S_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0xeb, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 4),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 4),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 4),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define SPINAND_CONT_READ_FROM_CACHE_1S_4D_4D_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0xed, 1),				\
+		   SPI_MEM_DTR_OP_ADDR(1, 0, 4),			\
+		   SPI_MEM_DTR_OP_DUMMY((ndummy) - 1, 4),		\
+		   SPI_MEM_DTR_OP_DATA_IN(len, buf, 4),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define SPINAND_CONT_READ_FROM_CACHE_1S_1S_8S_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x8b, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 1),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 8),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define SPINAND_CONT_READ_FROM_CACHE_1S_1D_8D_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x9d, 1),				\
+		   SPI_MEM_DTR_OP_ADDR(1, 0, 1),			\
+		   SPI_MEM_DTR_OP_DUMMY((ndummy) - 1, 1),		\
+		   SPI_MEM_DTR_OP_DATA_IN(len, buf, 8),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define SPINAND_CONT_READ_FROM_CACHE_1S_8S_8S_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0xcb, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 8),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 8),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 8),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
 #define SPINAND_PROG_EXEC_1S_1S_0_OP(addr)				\
 	SPI_MEM_OP(SPI_MEM_OP_CMD(0x10, 1),				\
 		   SPI_MEM_OP_ADDR(3, addr, 1),				\
@@ -303,6 +402,13 @@
 		   SPI_MEM_DTR_OP_DATA_IN(len, buf, 8),			\
 		   SPI_MEM_OP_MAX_FREQ(freq))
 
+#define SPINAND_CONT_READ_FROM_CACHE_8D_8D_8D_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_DTR_OP_RPT_CMD(0x9d, 8),			\
+		   SPI_MEM_DTR_OP_ADDR(2, 0, 8),			\
+		   SPI_MEM_DTR_OP_DUMMY((ndummy) - 2, 8),		\
+		   SPI_MEM_DTR_OP_DATA_IN(len, buf, 8),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
 #define SPINAND_PROG_EXEC_8D_8D_0_OP(addr)				\
 	SPI_MEM_OP(SPI_MEM_DTR_OP_RPT_CMD(0x10, 8),			\
 		   SPI_MEM_DTR_OP_ADDR(2, addr, 8),			\
-- 
2.34.1

