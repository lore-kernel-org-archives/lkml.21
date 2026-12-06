Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551162;
	b=3Z9RS1G93kNqwOCP4H0i0rnA/Qxf+1D7zUVvh54Fx0Q9Qyj/orDbytyVSiWogF/PfTVU
	 kgpLLD6vsOgJO1hnOqmJqMr4jxk3FQTE9t3C5Mx5JOSGW9nAtI9DQvYJtqCOXAO2IMVNy
	 NseKmZUZO4AlH3RYKZ4O6EeZPenE8aNOBl3b4wz7PyImkfN7fxkySixpQDavrKsLkb0xs
	 Hcp9E0Jh/XqhQ5UIxwmft4f7vcEmWrnqp20Q2I/+bVYFAID4ThJNSubqm9gX5tnIpwT5a
	 c7+m1pQlxNcf0k8rm7+0M7gfho7c/epKD0PcnY8b7WkqZDx8LjX0N4q8RA8QrHSs4AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jB4cOr/rUrjSlKgxlo+NxKMqmEDY7GTOwc7A9Z9PiQc=;
	b=2mYlv8cOD2RwIbWD+NzYPYp6sC6wAtPUS9aC+2QMZEXa0mHBQq3Qtda3rkegq2+wZuB4
	 7zWhWrJF8uP4HRAJTTHMKr9lPTtmRxXOHOAGz1Ja+0EpeTk/YDXTp9urzN8uVyAHqvefG
	 ap9q0d+x2gworl0g7yN4fH4H9MG5urccXJm+g/aDZANUhDc5kQzg2chYIRjhAc84kgY9O
	 5M4RWX89yCdDyjuW4zdZkq3aA5sAs/gvlMKt7Rdo/PbQDpO1LyQrwshlKYnV4lhpTgQjg
	 JGBf4MqNeCKjGeGMLOpOvNl43TnJQ5TjpXGrKSrl5tYgQz+W9RGnfhxqK5qWqNR3znQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QenLIGx+;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8417960A2611
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 09:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8417960A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QenLIGx+
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8629fc8ad64so1294833a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551160; x=1797155960; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jB4cOr/rUrjSlKgxlo+NxKMqmEDY7GTOwc7A9Z9PiQc=;
        b=QenLIGx+t8xYa6o7MlFusBPZAcqdWtHhYNhXgub6G0vj+bUeM1ooQPSenya1pMk7Lg
         +hr6pcYWi3ulNv5JrX3AWzhRpHG9KT5aeEsaJhgCCVmxBFxJPR5ma8PPIwlGKMGVfE6H
         hr8gOYRMYiaG2NUI/RrdeSNhw/Q/ldTcIZPZBmm7QEWblILXyZibCG0yHZg+gQlrBqvh
         cNEpgNspHb8qeACMIE7xW/j1ox2cr+yUEGHxn/fBANRW5aUDGYQ3o0Z06iyyArGj2CG8
         1y5RoGPrBLy46WPhiEMisUArU6d399/5wmHn8AJDSfO3xloUSqSbrysoJvMjF+6aIJm5
         sNCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551160; x=1797155960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jB4cOr/rUrjSlKgxlo+NxKMqmEDY7GTOwc7A9Z9PiQc=;
        b=b7qbJ5VNLD3gyfU5IDWM95tYLzjGdwbBICXKL4i3S7wqiyPA4CcxOyvFZfucwbmoEd
         qVVl8fWLYVCqkfr+C1acGL2Jw68PmPVLtUhtpbF4I7yqWf1TUD9cd6fITztpo8akBwho
         BbfK3jakA9AKGZ/q+xIbg+mYYsc5JH4u5SHffOohgvvLchkWqcdlYp5OGjrO1C36jstO
         GtLLJBvBRq1ZpjK7LVhydYYBfjQ+leOnx3u+mry0X2cgmYXrus2BNddYPg2s6HazmdsY
         TNivA8iMFoQpGtMBdSLZ7amtiHRor0dEZeUEpbwXheks5DWqPpy3vXGeJG6Y7qeOSPq7
         Iyog==
X-Forwarded-Encrypted: i=1; AL+hErHAWPcsRmYeM4208jvPwHalyCowPo4YbAvjgRpvIsDY/VoShqH35SoNnMp9f+tDxvsIzXhpPXrDJ3lzEUc=@vger.kernel.org
X-Gm-Message-State: APuU4Z81E3qYA12JOyYIZm0VKKw1m3UlH0gtpq4Mw9VToWH6Bx9Hgg93
	iHmPWVQiz5RHotLlGGqg74wqeMOIPRWI7zpAuwDisFPOsxJR1f1wNMEP
X-Gm-Gg: AZFdTZf4HOTx1jWpQ2jVGLjraBH0KYCHCbhx4mU5s7/G5Xx+lubY7aFID5cZvTybFha
	nLU+fTXwJ+kS81hmrlXMLdVRXDDa8Czgr6uaqbHTeIQ1zWrjuwwJd6woiMUuYeKfQ7eB+Pe8IM9
	qZ3XEsmfCnnBoR61RTIH8wUwDWfK9PjUdVOUDhq4xQPRioDWQNbW+LMI1cv/f3XDjaDcOI3ficL
	VLldr/0F9ROr355Ck3z71UwUTDcdk9WQKrhY9LlGujPZD0KBLpoR+WFHYx406lTLFV2k2gfJDQM
	A7Sq+goXIJn1PcFkZp1Gn7ZfyMA7yw6Zbr/UDqKSPfbR8iN51f6HDlXXddpwvGMU3iOObpF4cwx
	FFiF3ImUYIgvlrZkrccaR+EYtFWu4LkHeiz6cGvjMih7IZ6s+JWJ+p8QW3hqyytP3z/vH4ESp9X
	i9V6EfAE3iJg23G+41zAInQOUWLzE4VwPS7CP3br1Tgo1EZ+TIRUmP4ckYqqbCA9n6JhRJ+1Plg
	cycqOkkdz3IRayU9DbpwwZ56ZErCMVH3FDoJMLsmrGREr1Vu9ZtvepGdmxkATK7TQGDLAiGTimf
	LJEpTU/GW50QR6zrke7bZkFVyYP33HzTfedbOOOkXjRPHyESu2/MGfXt38FyRfucyR59KFtNPao
	FX/SMeb7haejpRcDpR47gIhJTAC3w+3YHkUw2bJ7bpSPDeJViOW+0ZxVgB4gbga1lNxVu0/EGaD
	7wcYae6zcCg5rrYhOoS9LFePQr+0mfdlaSwHAr1NSehMY2NQ3LCERav/M=
X-Received: by 2002:a05:6830:2302:b0:85a:e0c5:dc91 with SMTP id 46e09a7af769-863f8a1aacamr6604080a34.16.1796551160289;
        Sun, 06 Dec 2026 01:59:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:52 -0700
Subject: [PATCH v4 7/9] mtd: nand: check MEMWRITE alignment and raw mode
 before programming
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-7-5b23c7487d38@gmail.com>
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A MEMWRITE can program the first pages before a later chunk reaches
a misaligned NAND subpage or a member that cannot perform a raw write.
Checking the final chunk in its driver is too late to reject the
original request without changing flash.

Check raw NAND and OneNAND data alignment for each member before the
first write. Reject unsupported OneNAND modes with -EINVAL. On raw
NAND, preserve -ENOTSUPP for an unsupported raw data-page write;
spare-only writes use a separate operation.

For SPI-NAND, reject an effective raw write with -EOPNOTSUPP when the
active on-die ECC engine forbids disabling ECC. Use the same raw-mode
decision as the write path. Other ECC engines retain their own behavior.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/onenand/onenand_base.c | 24 +++++++++++++++---------
 drivers/mtd/nand/raw/nand_base.c        | 16 ++++++++++++++++
 drivers/mtd/nand/spi/core.c             | 19 +++++++++++++++----
 include/linux/mtd/mtd.h                 | 10 ++++++++++
 4 files changed, 56 insertions(+), 13 deletions(-)

diff --git a/drivers/mtd/nand/onenand/onenand_base.c b/drivers/mtd/nand/onenand/onenand_base.c
index 8f1f22d3bb19..ab772219786e 100644
--- a/drivers/mtd/nand/onenand/onenand_base.c
+++ b/drivers/mtd/nand/onenand/onenand_base.c
@@ -2028,6 +2028,17 @@ static int onenand_write_oob_nolock(struct mtd_info *mtd, loff_t to,
 	return ret;
 }
 
+static int onenand_check_oob_write(struct mtd_info *mtd, u64 to,
+				   struct mtd_oob_ops *ops, bool standalone_oob)
+{
+	if (ops->mode != MTD_OPS_PLACE_OOB && ops->mode != MTD_OPS_AUTO_OOB)
+		return -EINVAL;
+	if (!mtd_oob_write_subpage_aligned(mtd, to, ops))
+		return -EINVAL;
+
+	return 0;
+}
+
 /**
  * onenand_write_oob - [MTD Interface] NAND write data and/or out-of-band
  * @mtd:		MTD device structure
@@ -2039,15 +2050,9 @@ static int onenand_write_oob(struct mtd_info *mtd, loff_t to,
 {
 	int ret;
 
-	switch (ops->mode) {
-	case MTD_OPS_PLACE_OOB:
-	case MTD_OPS_AUTO_OOB:
-		break;
-	case MTD_OPS_RAW:
-		/* Not implemented yet */
-	default:
-		return -EINVAL;
-	}
+	ret = onenand_check_oob_write(mtd, to, ops, !ops->len);
+	if (ret)
+		return ret;
 
 	onenand_get_device(mtd, FL_WRITING);
 	if (ops->datbuf)
@@ -3903,6 +3908,7 @@ int onenand_scan(struct mtd_info *mtd, int maxchips)
 	mtd->_read_oob = onenand_read_oob;
 	mtd->_write_oob = onenand_write_oob;
 	mtd->master.oob_write_per_page = true;
+	mtd->master.check_oob_write = onenand_check_oob_write;
 	mtd->_panic_write = onenand_panic_write;
 #ifdef CONFIG_MTD_ONENAND_OTP
 	mtd->_get_fact_prot_info = onenand_get_fact_prot_info;
diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 29c2098f1514..c99377d58712 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -4465,6 +4465,21 @@ static int panic_nand_write(struct mtd_info *mtd, loff_t to, size_t len,
 	return ret;
 }
 
+static int nand_check_oob_write(struct mtd_info *mtd, u64 to,
+				struct mtd_oob_ops *ops, bool standalone_oob)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+
+	if (!mtd_oob_write_subpage_aligned(mtd, to, ops))
+		return -EINVAL;
+	/* Spare-only writes use write_oob_raw, not write_page_raw. */
+	if (ops->len && ops->mode == MTD_OPS_RAW &&
+	    chip->ecc.write_page_raw == nand_write_page_raw_notsupp)
+		return -ENOTSUPP;
+
+	return 0;
+}
+
 /**
  * nand_write_oob - [MTD Interface] NAND write data and/or out-of-band
  * @mtd: MTD device structure
@@ -6431,6 +6446,7 @@ static int nand_scan_tail(struct nand_chip *chip)
 	mtd->_read_oob = nand_read_oob;
 	mtd->_write_oob = nand_write_oob;
 	mtd->master.oob_write_per_page = true;
+	mtd->master.check_oob_write = nand_check_oob_write;
 	mtd->_sync = nand_sync;
 	mtd->_lock = nand_lock;
 	mtd->_unlock = nand_unlock;
diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index 75a012770f63..be3d4accf9de 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -1058,18 +1058,26 @@ static int spinand_mtd_read(struct mtd_info *mtd, loff_t from,
 	return ret ? ret : max_bitflips;
 }
 
+static bool spinand_write_is_raw(struct mtd_info *mtd, const struct mtd_oob_ops *ops)
+{
+	return ops->mode == MTD_OPS_RAW || !mtd->ooblayout;
+}
+
+static int spinand_check_oob_write(struct mtd_info *mtd, u64 to,
+				   struct mtd_oob_ops *ops, bool standalone_oob)
+{
+	return spinand_write_is_raw(mtd, ops) ? -EOPNOTSUPP : 0;
+}
+
 static int spinand_mtd_write(struct mtd_info *mtd, loff_t to,
 			     struct mtd_oob_ops *ops)
 {
 	struct spinand_device *spinand = mtd_to_spinand(mtd);
 	struct nand_device *nand = mtd_to_nanddev(mtd);
 	struct nand_io_iter iter;
-	bool disable_ecc = false;
+	bool disable_ecc = spinand_write_is_raw(mtd, ops);
 	int ret = 0;
 
-	if (ops->mode == MTD_OPS_RAW || !mtd->ooblayout)
-		disable_ecc = true;
-
 	mutex_lock(&spinand->lock);
 
 	nanddev_io_for_each_page(nand, NAND_PAGE_WRITE, to, ops, &iter) {
@@ -1983,6 +1991,9 @@ static int spinand_init(struct spinand_device *spinand)
 
 	mtd->_read_oob = spinand_mtd_read;
 	mtd->_write_oob = spinand_mtd_write;
+	if (nand->ecc.engine == &spinand_ondie_ecc_engine &&
+	    (spinand->flags & SPINAND_NO_RAW_ACCESS))
+		mtd->master.check_oob_write = spinand_check_oob_write;
 	mtd->_block_isbad = spinand_mtd_block_isbad;
 	mtd->_block_markbad = spinand_mtd_block_markbad;
 	mtd->_block_isreserved = spinand_mtd_block_isreserved;
diff --git a/include/linux/mtd/mtd.h b/include/linux/mtd/mtd.h
index e96feae8c82b..92b591c8873a 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -6,6 +6,7 @@
 #ifndef __MTD_MTD_H__
 #define __MTD_MTD_H__
 
+#include <linux/align.h>
 #include <linux/types.h>
 #include <linux/uio.h>
 #include <linux/list.h>
@@ -485,6 +486,15 @@ static inline u32 mtd_oobavail(struct mtd_info *mtd, struct mtd_oob_ops *ops)
 	return ops->mode == MTD_OPS_AUTO_OOB ? mtd->oobavail : mtd->oobsize;
 }
 
+static inline bool mtd_oob_write_subpage_aligned(struct mtd_info *mtd, u64 to,
+						 struct mtd_oob_ops *ops)
+{
+	unsigned int subpagesize = mtd->writesize >> mtd->subpage_sft;
+
+	return !ops->len || (IS_ALIGNED(to, subpagesize) &&
+			     IS_ALIGNED(ops->len, subpagesize));
+}
+
 static inline int mtd_max_bad_blocks(struct mtd_info *mtd,
 				     loff_t ofs, size_t len)
 {

-- 
2.53.0

