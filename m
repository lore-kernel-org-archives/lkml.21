Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473840;
	b=qp+OQumtIGIzSfGEHAIhP1P9E7NPZot4CI0dDKNtwqRzzVk9o4/LrqqHRjxv9HV61U4C
	 GzCTqzNDthkuRCyQ8gzRGfOPYpd9CJcBn0AMkk1dG7PQGlXsSh8DSieBu4sQKJES/NQRk
	 onY/hrWfnssR8h7mhj34az9gY+JtNXv+V3RFTIk70FFSnvMgWXpAX7nOjxmnRulPbQhiT
	 XzQXzA1TCR1m3+A3WwG25450YKr5IYu+EzeYFRjje0e4UNrybEw+pnyqrLmfBzCax75eX
	 t4ZHsHL11WPC7XK4px0gHmU8obPwvn0wVFufkPajc+YTQaYmNopopb8dQdzvuKa71Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WA2SFcDDWF9PKpqHyHDGOXCUhFfdVx8omt+C3n5U/I8=;
	b=scs8t9P/IJHsOICbb1jwqNEn9qpSHGMKFzcg0IxSwqBCalCG/LiaS00xsHIZaQNsoJug
	 qHhGLaZzqiCK5UzQD4Wbm9AM7+3fVEaCV//SjQPRqjgqQF0ZiTt36iV7pQA3AIcdzyerk
	 d+N0l508twGzaSacLMvSNyeTgXSUJgAKC474taFLz7oe7VYME+xckHtXVNDCJVmt34i4j
	 p7GdISbXDoqLoyQ70Oz3hzXKfctgsSwVvO/jTGQS5PwrXXg3JSQHf4Z43AH4Do5ShsrZ8
	 NeFue47A39V/HVtpE2SL5VHxvpIhuH/Uacj8n+NMcVhY6cQ/WXV6B/JsEXlvMuLveLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=naW36M4q;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B89B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B89B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=naW36M4q
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso108372a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473839; x=1798078639; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WA2SFcDDWF9PKpqHyHDGOXCUhFfdVx8omt+C3n5U/I8=;
        b=naW36M4q2s7ABIIp8s5t9h28igWb55E4tEs3XLeJ8UuCF2i4pTmGDKwGkkyVXH8JGI
         uJoo/ZMzCz76OonHZ5kW4e0HlujYtkCItdFyp9JQqquW2T7Oc9cRMSquSt3F8m2i6/p5
         P/wNQaisSxsf11veAanKdTLu9/GyxPjjZM6VTaAPAT+vAGkFvH1SUqXGHwq28pSbdnwS
         CQ4j0BoqxfoecJ/qJYUZm8nDLvRqaX4z8SCIgaQtal1AORT4ioPuthup4yYrsjPyalwv
         hYT3PN0ta4NNXMSqWe8d+ymKiXmB5O0RDPALz9mr2Cd5VU9TUrlcmM4WE0dfj7i/srRr
         aT2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473839; x=1798078639;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WA2SFcDDWF9PKpqHyHDGOXCUhFfdVx8omt+C3n5U/I8=;
        b=IZeYLpLLpfJyx4XAn95EUpSXUHkiZsQ3KdpwMegVO4uX0u4HCF70pi79o2wdv3flv/
         cycLofInFJkDkM0LjC5zRXtaPeWtG4N/MKdmjuvgxSj2QhTyoZlfdtM8sMaaFaCFE40E
         jlcLnP3NAJujHDL8CYTfqyZd+oqCuQDe+MjlHAyWWR6ut4L4yPqmP1lefvqTXBFWSK0k
         9x1tBeUtgsKJTYCtqDwXxx0b2JFGytHxjs+no2XuViCNk2knnEYJtqCV3c1vBk5iLftS
         m2nj2LuoicuWLM3R9sPAvOO+jM2h+zvjftkHdfJQgYtqlhcanjrTiUMu/b4Jmxj97Fsc
         bgZw==
X-Forwarded-Encrypted: i=1; AL+hErEKfWUQDt4ui+4Uu7oItnyD+3Ta3uwiw26LEJM9hFJSOJpVBx2eVfatdIQOrqrIUOYdLiU+2vYji0QeA2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA7qF0+PD+OUnicaVmP01BXByy+oAQPKqe7ay2NWfzvRDOKH3A
	V5M1VXZNXZ/dCXD7ok/plT2ChjgM8ea/VvtNrCBXZQPepfEVeoUjr6NV
X-Gm-Gg: AZFdTZekjIccGDkhpZFBPW3oIRH9aX+gRdlf48wSSNSi5u0D8hJr+5TX2xgJMkZYx7P
	S6qTk13AVJUEo31zVvMjtK1q3DFLiVK2I0BXA88uynetNPzb7k0V7lo/0s/Qt20HhTy1EBWSmFe
	GXTQ6wsfHdRZFvEFk97yxxx5gAbeEws24udNiUQvivfy71Hst/YgmCC9akRH0Yeke6xt8uP236U
	P5j5bQVJ0hkQr/YCoZGINPboPVvdjIhUsGlDdUR4Yk/uSXCfrpfau7IUC+DH7IZTu/SFa8c+wuU
	5PoeKcRVlbsRKnh2y6cxStWN3T2NXvlR2C6VdEV10LxdOJMEXw56srllYhYQtLTyctSpj5XhnrM
	gRZbN+3nOOQhDp//PcqhtbqXZooN/m8pStVpy7wF/EU5Pf55HMZ7HcWIHrQQjfJKsKhmIB7ztMg
	Ve/+0f0GrmknKPxUfLtn3fu4GZlsk+eYfXaq/e8Hk5/qnHrNq6wmCYi+0MRINxggLY98ARYUIHA
	MFQBRHqSzuMcwet6YH6NE53D4T7noQjKEeOAfa6nZaQiTfijVw6RQ3YLz1g1p/xq0rR0q09uOh8
	PDWZaDJM+0PYBMFjj3FdsOtWZGgZ3OJecyk18x676aRmsgQEwmozAdU=
X-Received: by 2002:a17:90b:39ab:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b970238f93mr152163a91.31.1797473839268;
        Wed, 16 Dec 2026 18:17:19 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aefd74asm4215032a91.4.2026.12.16.18.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:17:18 -0800 (PST)
Date: Thu, 17 Dec 2026 10:17:14 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH v2 1/4] mtd: spinand: gigadevice: fix GD5F1GM9 ECC status
 handling
Message-ID: <ayNGKnRGmC2vAy2T@gigadevice>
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

On GD5F1GM9, status register C0h only reflects the ECC status of the
last page read, while the upper nibble of command 7Ch reports the
accumulated maximum ECC status across all pages in a continuous read.
Filtering on C0h first silently misses errors on earlier pages when the
last page has no bitflips.

In addition, the 4-bit value returned by 7Ch is an encoded status
(ECCS1, ECCS0, ECCSE1, ECCSE0) rather than a raw bitflip count
(00xx=0, 0100=1..4, 0101..0111=5..7, 11xx=8, 10xx=uncorrectable).
Treating it as a raw count misreported uncorrectable errors as 8
corrected bitflips.

Always query 7Ch in continuous read mode and decode the 4-bit ECC
status code according to the datasheet.

Fixes: 49b925421704 ("mtd: spinand: gigadevice: Add continuous read support")
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---
 drivers/mtd/nand/spi/gigadevice.c | 54 ++++++++++++++++++++++++++-----
 1 file changed, 46 insertions(+), 8 deletions(-)

diff --git a/drivers/mtd/nand/spi/gigadevice.c b/drivers/mtd/nand/spi/gigadevice.c
index 990f2d271d78..ed0243abac98 100644
--- a/drivers/mtd/nand/spi/gigadevice.c
+++ b/drivers/mtd/nand/spi/gigadevice.c
@@ -32,6 +32,12 @@
 #define GD_ECCSR_LAST_PAGE(eccsr)	FIELD_GET(GENMASK(3, 0), eccsr)
 #define GD_ECCSR_ACCUMULATED(eccsr)	FIELD_GET(GENMASK(7, 4), eccsr)
 
+#define GD_ECCSR_STATUS_MASK		GENMASK(3, 2)
+#define GD_ECCSR_NO_BITFLIPS		0
+#define GD_ECCSR_1_7_BITFLIPS		1
+#define GD_ECCSR_UNCOR_ERROR		2
+#define GD_ECCSR_8_BITFLIPS		3
+
 struct gigadevice_priv {
 	bool continuous_read;
 };
@@ -97,12 +103,48 @@ static int gd5fxgm9_get_eccsr(struct spinand_device *spinand, u8 *eccsr)
 	return 0;
 }
 
+static int gd5fxgm9_decode_eccsr(u8 eccsr)
+{
+	switch (FIELD_GET(GD_ECCSR_STATUS_MASK, eccsr)) {
+	case GD_ECCSR_NO_BITFLIPS:
+		return 0;
+
+	case GD_ECCSR_1_7_BITFLIPS:
+		/*
+		 * 4..7 bits are flipped (1..4 cannot be distinguished, so
+		 * 0100b reports the maximum of 4).
+		 */
+		return eccsr;
+
+	case GD_ECCSR_8_BITFLIPS:
+		return 8;
+
+	case GD_ECCSR_UNCOR_ERROR:
+		return -EBADMSG;
+
+	default:
+		return -EINVAL;
+	}
+}
+
 static int gd5fxgm9_ecc_get_status(struct spinand_device *spinand, u8 status)
 {
-	struct nand_device *nand = spinand_to_nand(spinand);
-	u8 eccsr;
+	struct gigadevice_priv *priv = spinand->priv;
 	int ret;
 
+	/*
+	 * In continuous read mode, status register C0h only reflects the last
+	 * page read. Always query 7Ch to get the accumulated max ECC status
+	 * across all pages read in the continuous transfer.
+	 */
+	if (priv->continuous_read) {
+		ret = gd5fxgm9_get_eccsr(spinand, spinand->scratchbuf);
+		if (ret)
+			return ret;
+
+		return gd5fxgm9_decode_eccsr(*spinand->scratchbuf);
+	}
+
 	switch (status & STATUS_ECC_MASK) {
 	case STATUS_ECC_NO_BITFLIPS:
 		return 0;
@@ -110,13 +152,9 @@ static int gd5fxgm9_ecc_get_status(struct spinand_device *spinand, u8 status)
 	case GD5FXGQ4XA_STATUS_ECC_1_7_BITFLIPS:
 		ret = gd5fxgm9_get_eccsr(spinand, spinand->scratchbuf);
 		if (ret)
-			return nanddev_get_ecc_conf(nand)->strength;
-
-		eccsr = *spinand->scratchbuf;
-		if (WARN_ON(!eccsr || eccsr > nanddev_get_ecc_conf(nand)->strength))
-			return nanddev_get_ecc_conf(nand)->strength;
+			return ret;
 
-		return eccsr;
+		return gd5fxgm9_decode_eccsr(*spinand->scratchbuf);
 
 	case GD5FXGQ4XA_STATUS_ECC_8_BITFLIPS:
 		return 8;
-- 
2.34.1

