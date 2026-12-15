Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324230;
	b=1jMOXua3wMKJK7GYgvulOgRUZZ38WhqcRmRK2vqdm8oiRCK/l6nw0ZN7qOY9d5u2PtrV
	 UAY4jSRu7qYt1WHwW248T+CuUdn3z5erT/OVqsDHH1BWz+FW0fI0VjmbbgYPRzmui+tBs
	 6UUjJ10pgGrS+7WPU23COpYDZIWDutOb20Av2g4fnLJEwJ5PrCAURYkYzSbQUvbxg/zlD
	 kMHCsxunVVmd2fazkXGdFNXYGon5kxFpG5Zfp0cyIVgir+dS+Muy2mNrMW8Hun85hZe6D
	 uLFQldVZfPg+pERvb5QwJyNpRgN+unkfCBshLOFbdCjVFxZ/R6mY2SPtJBllhsOmzBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aWc9Xqnf3Ybq56/vI9WIxwZyJcaC77oKJOXv1+461tE=;
	b=lNCNti10Ncl0QZ2B2tVRioOJSt0h9kjv2HjmqKUQFa4A1Afxr/IJlar7WvOVDZ4VVoa3
	 fRcLOHR7t6Uepx3DrSkcu8C9W5MtWH08dqfyRwywfmv6btEhVwnAslpMw69YWhjnchu2o
	 VCwnGhpnGyrGCkIZXDXz2nD3pr0eju+cKWF9NmxmjOIbbgnBny2Wq+c5nLbRtPkX+ddhF
	 vASV9bqfv5zaH6aOxPH3aBHE73e6+lAFz857tUtNvucG2JTESY7zkG/AERdTEFh47di9z
	 sqAVGBeuIMxq4HcvVV9WZK2tc+JQKCeNNRcXxI8w2KdOetNMa/09nptmsPnOldJXJtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r6/x95w+";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9528606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9528606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6/x95w+
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f05b465cd1so3005525ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324229; x=1797929029; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aWc9Xqnf3Ybq56/vI9WIxwZyJcaC77oKJOXv1+461tE=;
        b=r6/x95w+Kkc/Xv91y7Q9EKoD71eSDzSAFZHGCqrsK2FrvPHlDxDgYhOkZrJz+ANMln
         URdGMWmWvmoRs8kdirIfxeDn6jYi+jQbRHAwBlblO0kbP+ZFvi9muwHpPAbClZ1dLDpy
         WXg9QLwMBSU11tfPHxfy11RcNzdu8t3GCDzfPorOVf+CxY+S5NIdiQoQgq1sQQastlrS
         XM9N1rn7hM6MoktsHwuBAkZ8Nb89aTgdZBg6BSYeF8zOmIXkavH8GacaxS/eVhjWKB2+
         gyrWVQYWAeikiTaWsAnRhZLMIqeTOIm6W1bOdCby2Gq7CW0lnrJPThfnerPLz9w++mW7
         YWng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324229; x=1797929029;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aWc9Xqnf3Ybq56/vI9WIxwZyJcaC77oKJOXv1+461tE=;
        b=s24drp0sdv4r1vkNDKdsJLWw2pW0EYysVgyF32DbceesnR5FdmksFrITkvY7BoWFDC
         F9IIQgpu5N+c8PJSRWdHVTlQGyzCP6dT+qgix3ChQJuS08hPlGfG664r6dOSCcBzqF6K
         kIeGhY+zHxXEVeF8c/RjKArN/FOTbYakB/RledViwyD7eral5qQXhwRo+22WuZQPmSNc
         s1BdwVDppytZuujS5yNU9FoD8DgE/fQSAJAHMDth46p4mE/0IZJja2Leaju3X/xPiMqw
         qRFYENERn5LMgLmYLMXJ2dkcnfPY+gKrhFInH290BRD9pDJSXcta1TBqKU5M2OI0qVOK
         J1EQ==
X-Forwarded-Encrypted: i=1; AL+hErE4bARa8O+82jWoGbV4jg1Iv5CeJwTlKMG6b7tOKeEVxzMeHjgAHSnBnG7YpuCYWIMlDHOO3AaGbKOJzI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA6cDiKpIc4749IwJzb+RGyP8sg9+J1GAMxpivdl+cTP1+Xkg3
	UF01ffws5EOKSQNN41RA6IVV3NX71u1Au0Tz+Phv3wFtoK7mpEOdZVq8
X-Gm-Gg: AZFdTZeX5+p/ge5b3StBxRX5TPsRRwklxk9U72H6NXuDdDtA3F83GrIwy9PyP/cmXsn
	mnJXxjXCQHBTz1i+X4eu662r8DLPUv6q66lCCvJqXhcXYJ6/q70GB46/xwaBXt4i4CNtc6M7jOf
	ifg6xr+ZFXF96qilNoHwlzdtLGCDLdYu7yPsXlk7AVEYCQws/Js43yQqUtmvndMbU5JM+xYCtL9
	2IqeEUqP4ftItVtjiUoHj70uiNZxczE9hU2ZXyhfyxF08sYtsk8sMcasaR7Jg6PDaVT0+8jBuMq
	UtgwvKRq3CxAAqTDpoiOrh3F9pUohfnUk65FGKvUeDjbgCTwyh08/5E0CbAuw1UfijAGxUMT54O
	iZ/BoEtxFR+p3orG3E7Eq5kcPuV13NRI3rryAGu52zRIiUxZXDSvLCskb+Lu2Ct5zoFeNOHwoZl
	gJ8g9QWvQ+xf4qeLnk3wjzaHT5Eh4XZq7ygF6AmcAwfwvKUNhlw6JTABRoNIIjajQ+n9z3W4nRv
	/rTs2Fae6xgDG3HIZaycIZTKiOqc/ItlIT/LKVl7mVLHXRVRjql50fjSp9/ZWNLSHiQLvPCOzlP
	+iHivvq1oi04/UrYiqHzetFXIS/TyIHxyQ==
X-Received: by 2002:a17:902:fd83:b0:2e9:9a19:c43 with SMTP id d9443c01a7336-2f5045b1fbamr12959825ad.15.1797324228909;
        Tue, 15 Dec 2026 00:43:48 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf9fafsm11622585ad.70.2026.12.15.00.43.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:43:48 -0800 (PST)
Date: Tue, 15 Dec 2026 16:43:43 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH 3/3] mtd: spinand: gigadevice: place GD5F1GM9 entries before
 GD5F1GM7
Message-ID: <ayD9v6FulR6A3dXo@gigadevice>
References: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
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
In-Reply-To: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>

GD5F1GM7 uses a 1-byte device ID (0x91 / 0x81), whereas GD5F1GM9 uses a
2-byte device ID sharing the same first byte (0x91 0x01 / 0x81 0x01).
Because spinand_match_and_init() matches table entries in order using
each entry's devid length, GD5F1GM7 shadowed GD5F1GM9 and prevented
continuous read from being enabled.

Move GD5F1GM9UExxG and GD5F1GM9RExxG before GD5F1GM7UExxG so the longer
2-byte IDs are matched first.

Fixes: 49b925421704 ("mtd: spinand: gigadevice: Add continuous read support")
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---
 drivers/mtd/nand/spi/gigadevice.c | 48 +++++++++++++++----------------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/drivers/mtd/nand/spi/gigadevice.c b/drivers/mtd/nand/spi/gigadevice.c
index b6c1590eb80f..78c19f2ca4d9 100644
--- a/drivers/mtd/nand/spi/gigadevice.c
+++ b/drivers/mtd/nand/spi/gigadevice.c
@@ -617,6 +617,30 @@ static const struct spinand_info gigadevice_spinand_table[] = {
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
 				     gd5fxgq5xexxg_ecc_get_status)),
+	SPINAND_INFO("GD5F1GM9UExxG",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x91, 0x01),
+		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
+		     NAND_ECCREQ(8, 512),
+		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
+							&write_cache_variants,
+							&update_cache_variants,
+							&cont_read_cache_variants_gm9),
+		     SPINAND_HAS_QE_BIT,
+		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
+				     gd5fxgm9_ecc_get_status),
+		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
+	SPINAND_INFO("GD5F1GM9RExxG",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x81, 0x01),
+		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
+		     NAND_ECCREQ(8, 512),
+		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
+							&write_cache_variants,
+							&update_cache_variants,
+							&cont_read_cache_variants_gm9),
+		     SPINAND_HAS_QE_BIT,
+		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
+				     gd5fxgm9_ecc_get_status),
+		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
 	SPINAND_INFO("GD5F1GM7UExxG",
 		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x91),
 		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
@@ -717,30 +741,6 @@ static const struct spinand_info gigadevice_spinand_table[] = {
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
 				     gd5fxgq4uexxg_ecc_get_status)),
-	SPINAND_INFO("GD5F1GM9UExxG",
-		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x91, 0x01),
-		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
-		     NAND_ECCREQ(8, 512),
-		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
-							&write_cache_variants,
-							&update_cache_variants,
-							&cont_read_cache_variants_gm9),
-		     SPINAND_HAS_QE_BIT,
-		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
-				     gd5fxgm9_ecc_get_status),
-		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
-	SPINAND_INFO("GD5F1GM9RExxG",
-		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x81, 0x01),
-		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
-		     NAND_ECCREQ(8, 512),
-		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
-							&write_cache_variants,
-							&update_cache_variants,
-							&cont_read_cache_variants_gm9),
-		     SPINAND_HAS_QE_BIT,
-		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
-				     gd5fxgm9_ecc_get_status),
-		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
 };
 
 static int gd5fxgm9_spinand_init(struct spinand_device *spinand)
-- 
2.34.1

