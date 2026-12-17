Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474210;
	b=A5/Ohaq3Cm0N3QplBsujg3nz9AKG10iN9A9IT1UxvR5FI9ikRiwdvndgWBk+m3Q72xAW
	 kmVPIs53Wg6mp8riOCkkJNk3jEWlryyK8c9Ka8yDGsY7vyiSey/0u9wIM8+xIjZdJMrt7
	 ojSF379ySKNvF5IJ0JwsV8+Soi/NUsJYU/o314nm3SFxOOJxHh0HOXdM+1/MxWDDqEEeE
	 1mufuUFrhUSnLd8icEZYd4/7lFjP/It7ik2UIQ5TXYE1qd+3/cAT87OdwF17Vod696SIA
	 qpQSh2P9nQXAFCtlJ6ikcRiLHp0KAmt4Ur1KhbzfQ2Wkc0KuzDZXtWn0uphAc9Ni3gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MgAHLreJ3Wvyhk5ZzTa+dUzIUdM+t5TEUfzE0kQ5qXw=;
	b=QoLBJbp7V6YyFyR5NM4kqRZ9pitJMRHWnh6GR5qBd2iJgckTusTsChqsjJ8PqbExQnEH
	 QSvvwVBi4iUEBBciTGwUfx2b3aCbcLl03MXTU3GuuRlHJevDsys5I+It8K2fU+c7/Igbb
	 z4IteRSZOBLDsuSV99Dnf8JDbH3BpFjzo341fp94D64X47q0P0aIekgJ9qS88qbe7HGFY
	 HBSoy9T+tSzWzPwG3NEWSxBLWJVfWl6P/cPuQKfpsB2IpKiV8uuNfQMb0xllvsErXtz0x
	 MhYoOhLXOW+Jxm/7OTy57qtuyaDfXhfc5b39MDRWPX2bj7diyCwMJZ/OFkDW9MfghfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzMHUCNX;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF5B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzMHUCNX
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04f61282dso1207655ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474209; x=1798079009; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MgAHLreJ3Wvyhk5ZzTa+dUzIUdM+t5TEUfzE0kQ5qXw=;
        b=LzMHUCNXBVYtDJZ6XPEMt6qjXvzmhjMxy1dzE1byay5UGpgUytM8gUBJACCGY+ozAS
         A/zyZ/07bTl71ukARARpms32Gh+DVFCCgMe39VGDp7dyeZXoKUqD7/3F6jSf7VGL7arD
         iDtLQll4wwl6VT2xFDt9eekph0ChX4EnGlu+Lcv1b5/3gILz3b3ZOqckbpSusNTgckXy
         72Dp4GP3IRpCbby0wpeVMk8ubv3GtVaX6xItRXwXz/Zl9sSvy8mTBabf0c6xmIEeG+Wm
         u4CLbxHNcXvV9EyrF59kBdm8nM5iC2kKRlXxhPxAvLGB9u4YvCOzTbjGcjAic658tCnT
         yKLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474209; x=1798079009;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MgAHLreJ3Wvyhk5ZzTa+dUzIUdM+t5TEUfzE0kQ5qXw=;
        b=fP18P+F0DVgiKTaqOCEkxO1KCR7mGLGN5v+YrRPN9jbBTRWhHkfWyesiCKHQMQ6dqs
         xQv0jvDfoETx5eta4aAkdpCBPLcNMKm3VB/00jDOqzA/T85yCDuIHlUUHSh30LZOK34H
         LD9DNCuOfO1lCMtv6LvRsjqBbthExrHbySUc+lFwsuRt0dVPxYwhIh4xmAL8yRAF+e9I
         8ee+4GpYEiDurzQOGJLIBkVcClFFbN/BINWPqWdJ8w0bkvmKq/93UPlj8Vkjmdn9spdt
         p57i4JyyKIEWvc8E+OTS0y51sF087IEP9zrdTp3Ey/47mF8IIRxISx+L7Cn7afy+4Lfp
         01DQ==
X-Forwarded-Encrypted: i=1; AL+hErF13a4ubbj1arolyAhHFe9KXMQ5xgL/zKY9WIJN7eSStqEtmrQPPpOWJ88+Si2M5J2Vf1tOrUu0RZUZ6pU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1lQLEMj0WBytuUI7BvRZfR0m51gTDFQ6rN39nXNsWQLEXq6w+
	7Wa3gmZdPwNrYEp3C1vZf8aIfjTCEHSXL2TsuaUV5hBvVoylxR+kLiNJ
X-Gm-Gg: AZFdTZewZxyuyOMKgd/8Ue37NBXDzBKmaKpGr8fnJifcahxiI7M1vzFj2ljZ4mElBsC
	zvsMBXvsw6txXUpAj5ERG5ekgc+R5QqShOa7EfkKy+mToZ2pcjdQwWtt7XQVY+/l2wjdQM4DKsh
	V1nEr9OsJ02z7YxibPNsK0PFRsvWlvaTH/VNkC5fMBrw28snwckumArNkbBfuxQF+FcWqTRFrla
	pjCfeYdkw4bHZ0rOopvj6WwOszzh/hWIob9JQfVb8HtGZ22zUJ4T0zT+A8hbOcg5qj4dGPScQt+
	DdIsRKWb1U7Dy6tMgiVjYXf16U52dhyX+V7ZdQQzq6R7JAvk60ptSswxS31M6ZZNZ4mvw3ImCAH
	Ez2W1HfUvnmGGmjRoImVdpTP9uUJTfYSQBGzj3kn2QEzfS7+LfJxuHbUc3KGghKUOGsPGMEktDO
	rOBNJ8W+iiB2cx/L2JTTb72BI4AGIO76GonkX50OHqhly0mDwdcWocBy93Wu790Og2OqRV/BO/M
	aN4jMGAf25cazzAGfYuT261wOmOy4p1Cbm9TvtIqLdmmtSIXNykaW2vv3SKeWZMropyO0sKxjvh
	gEegRfgRZ/BHmf1lBXOowm4BMpF0hjAHA9mc7/YkK/OqMGUBdqTdQUM=
X-Received: by 2002:a17:902:f789:b0:2e9:84f2:3738 with SMTP id d9443c01a7336-2f5488df80emr4184135ad.6.1797474209451;
        Wed, 16 Dec 2026 18:23:29 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm61132095ad.9.2026.12.16.18.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:23:29 -0800 (PST)
Date: Thu, 17 Dec 2026 10:23:23 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH v2 4/4] mtd: spinand: gigadevice: place GD5F1GM9 entries
 before GD5F1GM7
Message-ID: <ayNHm+CRl9BZtAYa@gigadevice>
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

GD5F1GM7 uses a 1-byte device ID (0x91 / 0x81), whereas GD5F1GM9 uses a
2-byte device ID sharing the same first byte (0x91 0x01 / 0x81 0x01).
Because spinand_match_and_init() matches table entries in order using
each entry's devid length, GD5F1GM7 shadowed GD5F1GM9 and prevented
continuous read from being enabled.

Move GD5F1GM9UExxG and GD5F1GM9RExxG before GD5F1GM7UExxG so the longer
2-byte IDs are matched first, and add a comment noting why the ordering
matters.

Fixes: fdfb040d0bc5 ("mtd: spinand: gigadevice: Add support for GD5F1GM9 chips")
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---
 drivers/mtd/nand/spi/gigadevice.c | 49 ++++++++++++++++---------------
 1 file changed, 25 insertions(+), 24 deletions(-)

diff --git a/drivers/mtd/nand/spi/gigadevice.c b/drivers/mtd/nand/spi/gigadevice.c
index c38b08b31c3a..fe2f3be21fd2 100644
--- a/drivers/mtd/nand/spi/gigadevice.c
+++ b/drivers/mtd/nand/spi/gigadevice.c
@@ -568,6 +568,31 @@ static const struct spinand_info gigadevice_spinand_table[] = {
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
 				     gd5fxgq5xexxg_ecc_get_status)),
+	/* Keep 2-byte devid GD5F1GM9 entries before 1-byte devid GD5F1GM7 */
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
@@ -668,30 +693,6 @@ static const struct spinand_info gigadevice_spinand_table[] = {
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
-			SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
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
-			SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
 };
 
 static int gd5fxgm9_spinand_init(struct spinand_device *spinand)
-- 
2.34.1

