Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324221;
	b=Dd23udH4/G7d31NPnSKn1T3fiMiVXQwVTxLhptRUn35G2Z+m0LWDSRmv+ED7/RZ0CC6Q
	 SFRr0kHerkTyk2VqxTH4LilDz/JmZxPVPZsnEPx8GJcLBZdcd1Y/t1xRL5oLkXrECQqje
	 d6cUeLx3IyQrDT5/CM5UL0SVFB5pKKY4DqfykiFeHaUQ67OoRLNZA0Y2jcnWzqp144N9p
	 LEh9Nrsk1o/5S7U/JH/dXft0Gp9JaQScay8Ze71BZdLxoVA0hlE+YwOauzjd/NEIDYI5b
	 8UdWF818oJpTDMy63zyk29H3Mb6f3R3a4cJvB4o2coy4tehVzhJt9AZVuguiJf5rohg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HNydJ9vvpgWCAzo4tKP5vXohmqCjKvYdQRsaiZQUrRI=;
	b=Wcd2NiQlQbbCTQqmcWDP3Q1NCH31+5XApJJ0yCJRiuKT46xiRsUx5PM6IzHsLZbCB1bC
	 4rjHZ88fNB6goE+uR6iAgvfkbVgOT2N9nK1qBdCqd5ez5Q6iu6HqATA4ml3Wq52RtJ4Ud
	 JszfrKlyl2ZElhqrKXOSfwO0kAMm6TBZpn36kW1yi5UzyAvgeSOc/c+H1FXZkA8+k/pJZ
	 0FWrv4lwLTZSI48gVsg6INF2G8Rx16mtjVEmX62Bf8g/KywlvNCypzt/LY08KYMC6FfX5
	 LH1HYv91db4BK8g2EBtoV4rnneHjkszPD5T8+dLXOOPmrtceGYJ7b5K6/H4pKw1J7Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPdOpD1t;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29BB606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C29BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPdOpD1t
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso3815435ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324220; x=1797929020; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HNydJ9vvpgWCAzo4tKP5vXohmqCjKvYdQRsaiZQUrRI=;
        b=iPdOpD1tomexJfhl/HaEb7dBOOuqDhB3s6P3z6d48gYj/pAMdyFK0pY/NvaY4I8tn3
         ELLVMlWo8H9YiToMreKYuYt39CiaYfgPbYf327jZOD9oddLqiGS5DaKC0NH3n7e5ghIo
         HKwpNRODd/Bp+Ndao87dyBvHpMxzqPtGCt3/gsrNQAuHYNeu5ZSEnvTU50JiJqauY0Gw
         DWyYT+yEWsh7nBzgT4LcKqnG9uC4CJmLbo4BEXDoWqja+XuYULA9bTAxTx/m4pN+U0Fl
         bpTRTWZh61eQ+6LjFBxlNf3yUUWuYAXGCWourkZxvhJ/AndeyOnhyr71dV5clTOMVTbo
         tStA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324220; x=1797929020;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNydJ9vvpgWCAzo4tKP5vXohmqCjKvYdQRsaiZQUrRI=;
        b=ywrDKZQ5k1KEWz4kinbCocz+pa0mPoqmAnvDO5iVu8MoJHwlX7rxHQGey/VkMoZu39
         ak2jE+MfTjkv4yi29EbTb67+/Lv+U6rKOK5YLdbf6cByU+c3vEcLGlHs1rBcqMBUNxg3
         dbjNpaZ0q5i9EfYYVJWT0urz5SqNmAvYSr3ov6Lu4bsiQiM1mzG/f4fxpNiMbof9arQ9
         1OxbA9sS7xXYUo9y5SNuua2QzDMlvnZ1SeFI88VKRhDKcXpn6WH5dElhazyjte9CfIgu
         Om7tC4mDNyzPl05sQx03W+K2YTFwEdIxYXEcjel5hiBYqzMsGrRnt5vo/Efs6PVCWZjE
         Wn8w==
X-Forwarded-Encrypted: i=1; AL+hErF9yLNhBCqhKAFf4bXzw8P5X0wkf8SD0ct0gMnaju9gMzGG3Bymb79JGd9RkD37oVMtLTWBhLoaxiiOokw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGluz3yAc/xHxzQY+O1uOzlM4NA2NKiT+U2+BhVQjLGLUhRE+rw
	r8SZnK6ZAbvx6yjaMzcS0mBbGGLeNQcIwUkN6PgrO0lu6PiN870rBS5I
X-Gm-Gg: AZFdTZcnb4mjkvE/rCB4l9UsV4bFnIiI4uB/QYdl88EKGOPeSHmmaaEqUXfMkcLgeW4
	g0AuXTCN2uqs689xa1XMdJGeuECwGkd9vOcxHeWVLpQLmUBFKzDsFykvFXM9ZYLP5cTu8xd1f3K
	S+uXAErLO1VCgqZSAxdkOBBY6kXwHuYxB001TPa8Fz8WbjYz+yrtB8E1RGfJVWsmVbWZpThO4ho
	RRRNhQE35Yhc+L3B/3OXug8jGY9cL3Wg3QKZkXfyan+7tckj43B0KdHGuLD+P3zomLa3XGo1X7X
	1zxYi1lkaMEKuX3E7KX4zP+0/Nmbzl9wMcVJENRwI/SHAzoS1mJwuhGI1DGQwfsmoBOdjYLkQAf
	rYQzDFpnM6SHeQ2CKvD+tFfx1PYnbkCNo/qzKjMveYHDKuehmxYkmwgbHJ9X72CmpZ+NL4luqWh
	vUTtjhSgCKx7ms7K1+Wdqm534Y/KBLb/bgyerCzYI3U56O2VkgXu6vVYRoIFHopj1XUOAGGQH/C
	tZmA57vMqMHNjEY8RlTFfg1i6YSjc4dXBcYwXogxcQOy8zsY/lN/x5wLijjt2Zr4HCToh+9c1kv
	/iLYRKAAUfwRIrtg32RSTe+UBGcp4c26KxM=
X-Received: by 2002:a17:903:388f:b0:2ed:1fba:e5eb with SMTP id d9443c01a7336-2f504168c3emr11259225ad.27.1797324219994;
        Tue, 15 Dec 2026 00:43:39 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc41f3sm11841575ad.59.2026.12.15.00.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:43:39 -0800 (PST)
Date: Tue, 15 Dec 2026 16:43:34 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH 2/3] mtd: spinand: gigadevice: add continuous read op
 variants for GD5F1GM9
Message-ID: <ayD9ts3u/ake83gl@gigadevice>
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

In Continuous Read Mode 1 (NR=0, CRDC=0, default), GD5F1GM9 drops the
column address and requires extra dummy cycles compared to normal read
(3 bytes for 0x03, 4 bytes for 0x0b/0x3b/0x6b/0xbb, 6 bytes for 0xeb).
Reusing the normal read template sent only 8 clocks for 0xeb instead of
12, causing a 2-byte data shift during quad continuous reads.

Add dedicated Mode 1 continuous read cache op variants (keeping a 1-byte
zero address and reducing the dummy byte count by 1 for SPI controller
dirmap compatibility), wire them via SPINAND_INFO_OP_VARIANTS_WITH_CONT(),
and drop the unused GD_FEATURE_CRDC macro.

Fixes: 49b925421704 ("mtd: spinand: gigadevice: Add continuous read support")
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---
 drivers/mtd/nand/spi/gigadevice.c | 75 +++++++++++++++++++++++++++----
 1 file changed, 66 insertions(+), 9 deletions(-)

diff --git a/drivers/mtd/nand/spi/gigadevice.c b/drivers/mtd/nand/spi/gigadevice.c
index ed0243abac98..b6c1590eb80f 100644
--- a/drivers/mtd/nand/spi/gigadevice.c
+++ b/drivers/mtd/nand/spi/gigadevice.c
@@ -26,7 +26,6 @@
 
 /* Feature bit definitions */
 #define GD_FEATURE_NR	BIT(3)	/* Normal Read(1=normal,0=continuous) */
-#define GD_FEATURE_CRDC	BIT(2)	/* Continuous Read Dummy */
 
 /* ECC status extraction helpers */
 #define GD_ECCSR_LAST_PAGE(eccsr)	FIELD_GET(GENMASK(3, 0), eccsr)
@@ -38,6 +37,54 @@
 #define GD_ECCSR_UNCOR_ERROR		2
 #define GD_ECCSR_8_BITFLIPS		3
 
+/*
+ * In Continuous Read Mode 1 (NR=0, CRDC=0), GD5F1GM9 ignores the column
+ * address and treats all bytes after the opcode as dummy cycles. Keep a
+ * 1-byte zero address and reduce the dummy byte count by 1 so SPI controllers
+ * that require an address phase in dirmap ops can still issue the transfer.
+ */
+#define GD_CONT_READ_FROM_CACHE_1S_1S_1S_OP(ndummy, buf, len, freq)	\
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x03, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 1),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 1),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define GD_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x0b, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 1),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 1),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define GD_CONT_READ_FROM_CACHE_1S_1S_2S_OP(ndummy, buf, len, freq)	\
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x3b, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 1),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 2),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define GD_CONT_READ_FROM_CACHE_1S_2S_2S_OP(ndummy, buf, len, freq)	\
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0xbb, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 2),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 2),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 2),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define GD_CONT_READ_FROM_CACHE_1S_1S_4S_OP(ndummy, buf, len, freq)	\
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x6b, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 1),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 4),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define GD_CONT_READ_FROM_CACHE_1S_4S_4S_OP(ndummy, buf, len, freq)	\
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0xeb, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 4),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 4),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 4),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
 struct gigadevice_priv {
 	bool continuous_read;
 };
@@ -74,6 +121,14 @@ static SPINAND_OP_VARIANTS(read_cache_variants_2gq5,
 		SPINAND_PAGE_READ_FROM_CACHE_FAST_1S_1S_1S_OP(0, 1, NULL, 0, 0),
 		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 0));
 
+static SPINAND_OP_VARIANTS(cont_read_cache_variants_gm9,
+		GD_CONT_READ_FROM_CACHE_1S_4S_4S_OP(6, NULL, 0, 0),
+		GD_CONT_READ_FROM_CACHE_1S_1S_4S_OP(4, NULL, 0, 0),
+		GD_CONT_READ_FROM_CACHE_1S_2S_2S_OP(4, NULL, 0, 0),
+		GD_CONT_READ_FROM_CACHE_1S_1S_2S_OP(4, NULL, 0, 0),
+		GD_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(4, NULL, 0, 0),
+		GD_CONT_READ_FROM_CACHE_1S_1S_1S_OP(3, NULL, 0, 0));
+
 static SPINAND_OP_VARIANTS(write_cache_variants,
 		SPINAND_PROG_LOAD_1S_1S_4S_OP(true, 0, NULL, 0),
 		SPINAND_PROG_LOAD_1S_1S_1S_OP(true, 0, NULL, 0));
@@ -666,24 +721,26 @@ static const struct spinand_info gigadevice_spinand_table[] = {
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
-			SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
+		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
 	SPINAND_INFO("GD5F1GM9RExxG",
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
-			SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
+		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
 };
 
 static int gd5fxgm9_spinand_init(struct spinand_device *spinand)
-- 
2.34.1

