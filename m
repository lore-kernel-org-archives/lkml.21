Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474164;
	b=awhZDKp+qaJaCCJCiPwkNcKDCZlmKUBgtprLBaTPd5vHZeFThqrbsCh2g4BJ/ZXJ7e7p
	 hwkpVCw97rTQi4QiNpJtTl/hlgN3mi/aervYDbNkkqgMzDzuATNELIkDiGmQ9BaDU+x5Z
	 n0MmNz05QpsArkJVS2VqwdbHjGTp9CjD/soyTod3EvAyX9FW0JziiO0MgonN6/pz73O/2
	 xl0P9s+B9DfxHwCQDKPP/a3bL8ADMilJEyA0a3EvRxM4Qlj2CECB90BCzH0nVWg2uBLyR
	 GnNugSAbrwb/Sa2oOAg/CrsZSipMmcgOYqTdOapALDzuCejVy7Q9K3rdI+u1f2AhVjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=czBAsM8iEW3lco8/FH++VZIbZPDuoh/g8Lel9TTcEto=;
	b=nwpO9pNsche/UpFCSIqv+x1mZ7rkwaJDqffgXADiH33GX8eD6D2sIpuhdqX3XNFWpM4x
	 r8Fqce1ZWVPRVoQ08A44XCDixSQ/UOQcFacMym+8SV7Uiks2W42RyD87xR3kitnJoJeFl
	 uWosdSU1eyQj5yXodRccRdog1pJqkT8m4RuYGEcuOarjma7+cpX5n/oBhfMoyg9I0LdHi
	 r1NDuXpEJN+2T0/53SRG17Bd2T4xfVI7HxsGpT4/e4SAS2/1fPZN595YAui5joCylKBZJ
	 GEMpA9COJSrRexKoe0bbq/rba6aHiuh8J9trufcOay2HH4+9NrQG3m1w+K+i50hCjCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+0IPawE;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1525A606A326
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1525A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+0IPawE
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so116661a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474163; x=1798078963; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=czBAsM8iEW3lco8/FH++VZIbZPDuoh/g8Lel9TTcEto=;
        b=X+0IPawENm7Yjslav3J3e/w87WXXcuSq+VIa2vNSutdq+WCeC5Xpx/gGaIFRduXtdR
         WfoR0r9cux4aKEWp8m/UsLnIKrmCb+ZJl7eeERLKAAxUjkEDfDPPoRXJBoN8jP12Ux35
         /dHozOwg5TZSI5mFHL4HmhBqsVTfE2s2JeupKo4zi5T5vV/ANSajvZvfLQT252KBaIhB
         gbw1+LAO2VEXtD/jBo7CLE8+gx8zjT/1Q/g7OjpjLf3JrsgRTFMtvfserrcanz11RpdK
         pEUItE8IKoqn8klFy1yNQFwF2uyVb3TsogDMEBLehtQ/hZdtee+UzzuK+aRqOjL+ZtO2
         MuDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474163; x=1798078963;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=czBAsM8iEW3lco8/FH++VZIbZPDuoh/g8Lel9TTcEto=;
        b=0ZoQ57cLfU4A5+OLHzwhQd2ERwJkiFR5Tcl9/SeU6Afaih/JpIPstO11O1kERM5nJs
         zJUV6xNFeSaosPx9lqW3lsS+9dr/VwWqsk5HPPGhWAo41b1G4uCPZWLxASWMAReVCc0I
         XUuW1OMxVv35zyRlXFqe9g2i2Z3SDt3ZomBD4hvWLXOwQcBzK90HJBrkqevZ1GXq1YkL
         PMw/jeLBKbNfZUxMNZvCe1avHLyf/cbAPrpTWjXEbFN9+EXKStC72TXarc+jbTJ+u6ri
         +S8CiETkJQfEvxkkeiezWU4p6d6j8eDM4J0FQtONF2H8ppJuotAEqSRnU9xPwatXvEfO
         M+hw==
X-Forwarded-Encrypted: i=1; AL+hErHBDDnvlIb84R924gJ5enk57sEmyrrXAo8RItPXxgCfe5TLVkXbjWixecehBsW7kPy3R5pMpi4fVzq9UJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGytiIqx1mzbAgeR1hbv1aJB/KBMeTVxdRjCyc7OzGUk/3Lmepi
	M+MT5H1ZyOuz8atSWTJJYhaSnUHZS/lqRcKNWud3r8luhWoEVUVQsspB
X-Gm-Gg: AZFdTZfShag/J8cIxIYGp/f7K80qWO7nvnB50Ovq31WbSZt3Hd84Ea3xzmFIvE03oFR
	/ONPuA3itqPmBlNPDT0RAP6/1im7h6xKeOfcteYOA2oimul5GAQsT1kV8ba4V6tvLvnKDogjjCL
	N0mFY10Ngty3Ncw7II/8VNXigrJmJZWvnDf1jUpzJYHzeNiIszvhIhmpqLmfk4FqQwkrXAGSlJ1
	FFYJnBX7uNLIlBHrnvn6M1zMNQ2af5DhYd8kPrTVH4nDCpiqSqt+X4Asi85i31h5ftUg/LnByk9
	VjvcDXDtzlDqAonBmBzTHHa6pBjXlLLuo2wgNWA52vttR2m+3758IHejwlIm5YkfqhwtH/6JrAY
	2VKEYy6UImx4fpxVeN2LUjBhSXK5WD7KwMGC2udjOeBZcldKnPbHb8i7gOc8dVqZjacitQwKrVJ
	LLYFCMlBZi0lkgHfjNQ28s5yJkBwoM1wZAZNMmLmpMt/47GsSteyBUVC2P8TBRoEfu5SSYVlA5k
	oT8HKrB7ls2TxLe3PrP+hmSwrQRJf1wiLsZFZKnrckV/3k8H64wI8Mfa47KDn960IM3Yqy2YCID
	vHSsDTNlcOedn97UMxWmvfsTeZTrXC6IIKFvAv0drbDzJ9x/fsk7Se8=
X-Received: by 2002:a05:6a20:2583:b0:423:6335:4f6a with SMTP id adf61e73a8af0-429e63c4790mr533744637.10.1797474163432;
        Wed, 16 Dec 2026 18:22:43 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e688cb96sm2827647a12.20.2026.12.16.18.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:22:43 -0800 (PST)
Date: Thu, 17 Dec 2026 10:22:36 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH v2 3/4] mtd: spinand: gigadevice: add continuous read op
 variants for GD5F1GM9
Message-ID: <ayNHbPE3pHKzSIED@gigadevice>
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

In Continuous Read Mode 1 (NR=0, CRDC=0, default), GD5F1GM9 drops the
column address and requires extra dummy cycles compared to normal read
(4 bytes for 0x0b/0x3b/0x6b/0xbb, 6 bytes for 0xeb). Reusing the normal
read template sent only 8 clocks for 0xeb instead of 12, causing a
2-byte data shift during quad continuous reads.

Add Mode 1 continuous read cache op variants using the shared
SPINAND_CONT_READ_FROM_CACHE_*_OP macros, wire them via
SPINAND_INFO_OP_VARIANTS_WITH_CONT(), and drop the unused
GD_FEATURE_CRDC macro (note: on GD5F1GM9 CRDC resides in register 0x60
bit 2, not 0xB0 where bit 2 is reserved).

Fixes: 49b925421704 ("mtd: spinand: gigadevice: Add continuous read support")
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---
 drivers/mtd/nand/spi/gigadevice.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/mtd/nand/spi/gigadevice.c b/drivers/mtd/nand/spi/gigadevice.c
index ed0243abac98..c38b08b31c3a 100644
--- a/drivers/mtd/nand/spi/gigadevice.c
+++ b/drivers/mtd/nand/spi/gigadevice.c
@@ -26,7 +26,6 @@
 
 /* Feature bit definitions */
 #define GD_FEATURE_NR	BIT(3)	/* Normal Read(1=normal,0=continuous) */
-#define GD_FEATURE_CRDC	BIT(2)	/* Continuous Read Dummy */
 
 /* ECC status extraction helpers */
 #define GD_ECCSR_LAST_PAGE(eccsr)	FIELD_GET(GENMASK(3, 0), eccsr)
@@ -74,6 +73,13 @@ static SPINAND_OP_VARIANTS(read_cache_variants_2gq5,
 		SPINAND_PAGE_READ_FROM_CACHE_FAST_1S_1S_1S_OP(0, 1, NULL, 0, 0),
 		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 0));
 
+static SPINAND_OP_VARIANTS(cont_read_cache_variants_gm9,
+		SPINAND_CONT_READ_FROM_CACHE_1S_4S_4S_OP(6, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1S_4S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_2S_2S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1S_2S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(4, NULL, 0, 0));
+
 static SPINAND_OP_VARIANTS(write_cache_variants,
 		SPINAND_PROG_LOAD_1S_1S_4S_OP(true, 0, NULL, 0),
 		SPINAND_PROG_LOAD_1S_1S_1S_OP(true, 0, NULL, 0));
@@ -666,9 +672,10 @@ static const struct spinand_info gigadevice_spinand_table[] = {
 		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x91, 0x01),
 		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
 		     NAND_ECCREQ(8, 512),
-		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants_1gq5,
-					      &write_cache_variants,
-					      &update_cache_variants),
+		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
+							&write_cache_variants,
+							&update_cache_variants,
+							&cont_read_cache_variants_gm9),
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
 				     gd5fxgm9_ecc_get_status),
@@ -677,9 +684,10 @@ static const struct spinand_info gigadevice_spinand_table[] = {
 		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x81, 0x01),
 		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
 		     NAND_ECCREQ(8, 512),
-		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants_1gq5,
-					      &write_cache_variants,
-					      &update_cache_variants),
+		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
+							&write_cache_variants,
+							&update_cache_variants,
+							&cont_read_cache_variants_gm9),
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
 				     gd5fxgm9_ecc_get_status),
-- 
2.34.1

