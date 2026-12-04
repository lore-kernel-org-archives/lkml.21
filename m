Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424112;
	b=H8QkNG60gA93NhtXXONOsLnqaaDkqAxeIuSrSVYGvceSfZfLZbJOV3xpryANzvXdpse2
	 wajoD6qB+4+bVMvPO/8xLivtxiNX+ALGg+0MsusPjSLbe2FHTxYcpAcaw2HHsl9qO4hE/
	 Kwmt/w+NgFMikcovovJNRkUmzjo8fXltB64Mw8dwcUf8GEtTZrCow0SMlWIFs0HCsrSkS
	 a8+uVx+fpZdbEK3Ub4aSGXa3Xq2UpwDZrtDtEFOhPO6jGwRfCQj0lPJ8EgjXB+wm8I3pB
	 QrvjJ93eJ4ATYTdSBhSNcLgSKp6WRbFKxxp6cpNxtO6TJJLXrGoMM5U/2FO+kq0VW7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xNZN4HN0iarz8uiHWLWlVZj+K8LaQpc5Il8O8NMbuXc=;
	b=keLa6ie1pUb4SVap+4b9NbzUymRABHJDMkTUx01gZhQrYVlrAEzMWPELLnwuxsRWLp4B
	 1mSifWsJTNr3JOkY8acBP9KeuEEc88Y7X5+x9O9CLeRhTVqwcwrOmHFBKqV1UG5LkAWF2
	 Z0jJcQ72hxvOkJufMIsiAI4sJN7ys8LPsFTsU0/CCn+/2CcbRnfhXl/3ESXp3YEcdRAOC
	 Lqq5IjTgqFzUgpzWUaDOtdYPTfwVHJDzpd/NinZowkhHdACLXSE6PWC5lFrPW4bbiwpbQ
	 fOnTD+O5RUOhIO2FJFc7MX94chkwRqnnzwDY+01l6/ZkL9yOtB1vxn4E9fCkoypUZFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxbHodKe;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DFF606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DFF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxbHodKe
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-53dbe9b8d6eso1416372b6e.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796424111; x=1797028911; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xNZN4HN0iarz8uiHWLWlVZj+K8LaQpc5Il8O8NMbuXc=;
        b=mxbHodKejYNMGzWNlJ3vrdeNDLiTrUogMHDypt452uA06G9sb4Pu8SeMGbZZmEbqPo
         SY6foKgzmMraq+QzHbIiDBWjeEFHP5kNRf79g9DF/+uq4LEv0YE1cvYOxnNYt7ddKOie
         QnSvus/oWLYAARmKbBcmBaHvlto0sSAamoOCLwAkAqfMDIJSqRWImqFlQ02danHp+jyq
         wQZTEl4oVBKPhh1q1N5PdcSWN2T66F5kQ6UPBygKX3DUnowHO/HfPlRTSjmL+ea1zgXD
         bjG2zzAqHtXJkLz43nzN1QHuNBdEwVjqTF9iagAj9ezT6YCChxSvu+Sglq/zS2Yd3TkC
         PPog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424111; x=1797028911;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xNZN4HN0iarz8uiHWLWlVZj+K8LaQpc5Il8O8NMbuXc=;
        b=Vl+rscF0x+R7fOmKVA9hTdhDGx3W9TrtPCeus4dg6+5+/i6V/TzZlGiCb46ZPs/BjB
         /lclz+Py5B3ztmSf3cqihCRiwQecE714eRQAmcHDRNFronTHgurm8R4CPMivDZ7jq88Z
         fA3Henp2MV09lCzN+wuQCEzK6Hr9R13rkv+o46b6aGgOVzddgbLVoc2zhH5uhscMpQhq
         6wAmQLWeELzVcoGcEbyVjMMU3wA1v9D7NlJgMMHaHPYhIfON4o/XsIl5l0kK5Y9HnBAH
         B33BmEt50xHtRRP8KmgsqA4jdl70hHPrlhqLz7x0WJ0iujYgacy+EkIHq1RZEjMtvZSv
         h4sw==
X-Forwarded-Encrypted: i=1; AL+hErHJZprQI9QC5eWhFHqCWLU5JdGAclV/OMbp62F2DzN0zRvep+TtWEy00BeQzmMAbq7euHPFHxcmSKOX3Yg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sa65JjjFM6/7H6bo81SEsMQcdbm1sPaP+VHWPl+tQCaqv2/fR
	fUn898iw80MSVzoma3Ciy1TAfSFlizF03nsLzdo7+XfFU0N0WcnLpGLj
X-Gm-Gg: AZFdTZc4yjrDuv/qOi9ckGaPE4gv+UkfuklzlPJOiB8w/BM19P6OUtzSIMdRz1BnF3+
	zgiCnV5aIgBok2xJLcpEt3KGAlYhTgzrzV4MTrZscv1o3MeG8CZLhZoOp2Fx53c8FjyLsYH9Gk5
	Zv5cyBgVqYj9tdqGTLREAQqN3Gn+Ge8PSdXSHGBOTOEQCUh5Id1K1W0nhzZ4wgBN6YTf41ntgvI
	Hfc3kfZjwz0W/jEkzzJRzVEPeGD7pjeicmtDje6+ynFN5XuuNwq5u5yPMk/44ybLeSwEslHQZsu
	rvZcZ4xLVBkUj+NBF/n0DFB52PA6zJAGbKFwa9LMxQyyI9ZNTBbpfnb29Xwt2e3j/qsTvvgN0ny
	x/G0kBJaTSQ2Nj+euyh1/+bMjnfKElrXYxtodelVHddfe+eSjcDEQwrd+URy/flg4T9feVY3flk
	+DIMJvwAH/9nQAM3j1O5TuIK9gvcAuxvIoZvy7/Ir7ACFYdwIkEKsJfGOTeJSF8VZly1/1eKYf/
	tF9M/mX5pSrc4T8hkrEWyu3lO4ATSFMoF70ZCF0S3XzYi932GHNasbnc9T2R/rZAp7U0w93LK/5
	a2rwR89Aj2UVShY2uyMzIicULC+1diB8yUNRlqILi5gvxigNypder7Hc0tJBcoArXgCJFfZaXpJ
	JzDJeuKWyh3gr37eB1OmEF6DrocJzWNow25aTcHi/X9g+Xi8JNGs/TbKjcYsUzOFjC3CxpP4aTO
	r92nqJ9BC0t4VnlYbonvzQtNj8+cbPlmM+Rh3Ois0+wckrdif4gn1Emdg=
X-Received: by 2002:a05:6808:15a9:b0:544:9281:a3a9 with SMTP id 5614622812f47-57f2078706cmr2467211b6e.19.1796424111292;
        Fri, 04 Dec 2026 14:41:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a7d01sm2535699b6e.8.2026.12.04.14.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:41:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 15:28:01 -0700
Subject: [PATCH v4 1/2] mtd: rawnand: serialize OTP operations in the core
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
Message-Id: <20261204-submit-rawnand-operation-locking-v1-v4-1-8478be1637dd@gmail.com>
References: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
In-Reply-To: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Kyle Roeschley <kyle.roeschley@ni.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

OTP operations on Macronix MX30LFxG18AC chips switch the device into a
dedicated mode before reading or programming pages. Their protection-
register MTD callbacks bypass the raw NAND read/write wrappers. A
concurrent NAND operation can therefore access the device while OTP
mode is active, and OTP access can bypass the normal wait for a
suspended chip.

Add OTP callbacks to nand_chip_ops and route raw NAND protection-
register requests through core wrappers. The wrappers hold the chip and
controller locks around each callback, so normal NAND I/O cannot
interleave with OTP access. If the chip is suspended, OTP access waits
for nand_resume() to clear the suspended flag.
Device-specific callbacks retain target selection and OTP mode handling.

Fixes: e87161321a40 ("mtd: rawnand: macronix: OTP access for MX30LFxG18AC")
Cc: stable@vger.kernel.org
Cc: Arseniy Krasnov <AVKrasnov@sberdevices.ru>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/nand_base.c     | 106 +++++++++++++++++++++++++++++++++++
 drivers/mtd/nand/raw/nand_macronix.c |  32 +++++------
 include/linux/mtd/rawnand.h          |  24 ++++++++
 3 files changed, 145 insertions(+), 17 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 58dbcb004a62..5c877e2536e4 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -6180,6 +6180,98 @@ static const struct nand_ops rawnand_ops = {
 	.isbad = rawnand_isbad,
 };
 
+static int nand_get_fact_prot_info(struct mtd_info *mtd, size_t len,
+				   size_t *retlen, struct otp_info *buf)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+	int ret;
+
+	nand_get_device(chip);
+	ret = chip->ops.get_fact_prot_info(chip, len, retlen, buf);
+	nand_release_device(chip);
+
+	return ret;
+}
+
+static int nand_read_fact_prot_reg(struct mtd_info *mtd, loff_t from,
+				   size_t len, size_t *retlen, u_char *buf)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+	int ret;
+
+	nand_get_device(chip);
+	ret = chip->ops.read_fact_prot_reg(chip, from, len, retlen, buf);
+	nand_release_device(chip);
+
+	return ret;
+}
+
+static int nand_get_user_prot_info(struct mtd_info *mtd, size_t len,
+				   size_t *retlen, struct otp_info *buf)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+	int ret;
+
+	nand_get_device(chip);
+	ret = chip->ops.get_user_prot_info(chip, len, retlen, buf);
+	nand_release_device(chip);
+
+	return ret;
+}
+
+static int nand_read_user_prot_reg(struct mtd_info *mtd, loff_t from,
+				   size_t len, size_t *retlen, u_char *buf)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+	int ret;
+
+	nand_get_device(chip);
+	ret = chip->ops.read_user_prot_reg(chip, from, len, retlen, buf);
+	nand_release_device(chip);
+
+	return ret;
+}
+
+static int nand_write_user_prot_reg(struct mtd_info *mtd, loff_t to,
+				    size_t len, size_t *retlen,
+				    const u_char *buf)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+	int ret;
+
+	nand_get_device(chip);
+	ret = chip->ops.write_user_prot_reg(chip, to, len, retlen, buf);
+	nand_release_device(chip);
+
+	return ret;
+}
+
+static int nand_lock_user_prot_reg(struct mtd_info *mtd, loff_t from,
+				   size_t len)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+	int ret;
+
+	nand_get_device(chip);
+	ret = chip->ops.lock_user_prot_reg(chip, from, len);
+	nand_release_device(chip);
+
+	return ret;
+}
+
+static int nand_erase_user_prot_reg(struct mtd_info *mtd, loff_t from,
+				    size_t len)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+	int ret;
+
+	nand_get_device(chip);
+	ret = chip->ops.erase_user_prot_reg(chip, from, len);
+	nand_release_device(chip);
+
+	return ret;
+}
+
 /**
  * nand_scan_tail - Scan for the NAND device
  * @chip: NAND chip object
@@ -6443,6 +6535,20 @@ static int nand_scan_tail(struct nand_chip *chip)
 	mtd->_block_isbad = nand_block_isbad;
 	mtd->_block_markbad = nand_block_markbad;
 	mtd->_max_bad_blocks = nanddev_mtd_max_bad_blocks;
+	if (chip->ops.get_fact_prot_info)
+		mtd->_get_fact_prot_info = nand_get_fact_prot_info;
+	if (chip->ops.read_fact_prot_reg)
+		mtd->_read_fact_prot_reg = nand_read_fact_prot_reg;
+	if (chip->ops.get_user_prot_info)
+		mtd->_get_user_prot_info = nand_get_user_prot_info;
+	if (chip->ops.read_user_prot_reg)
+		mtd->_read_user_prot_reg = nand_read_user_prot_reg;
+	if (chip->ops.write_user_prot_reg)
+		mtd->_write_user_prot_reg = nand_write_user_prot_reg;
+	if (chip->ops.lock_user_prot_reg)
+		mtd->_lock_user_prot_reg = nand_lock_user_prot_reg;
+	if (chip->ops.erase_user_prot_reg)
+		mtd->_erase_user_prot_reg = nand_erase_user_prot_reg;
 
 	/*
 	 * Initialize bitflip_threshold to its default prior scan_bbt() call.
diff --git a/drivers/mtd/nand/raw/nand_macronix.c b/drivers/mtd/nand/raw/nand_macronix.c
index 16847f28b19d..30e42594daec 100644
--- a/drivers/mtd/nand/raw/nand_macronix.c
+++ b/drivers/mtd/nand/raw/nand_macronix.c
@@ -326,7 +326,7 @@ static void macronix_nand_deep_power_down_support(struct nand_chip *chip)
 	chip->ops.resume = mxic_nand_resume;
 }
 
-static int macronix_30lfxg18ac_get_otp_info(struct mtd_info *mtd, size_t len,
+static int macronix_30lfxg18ac_get_otp_info(struct nand_chip *nand, size_t len,
 					    size_t *retlen,
 					    struct otp_info *buf)
 {
@@ -368,18 +368,16 @@ static int macronix_30lfxg18ac_otp_disable(struct nand_chip *nand)
 				 feature_buf);
 }
 
-static int __macronix_30lfxg18ac_rw_otp(struct mtd_info *mtd,
+static int __macronix_30lfxg18ac_rw_otp(struct nand_chip *nand,
 					loff_t offs_in_flash,
 					size_t len, size_t *retlen,
 					u_char *buf, bool write)
 {
-	struct nand_chip *nand;
 	size_t bytes_handled;
 	off_t offs_in_page;
 	u64 page;
 	int ret, cleanup_ret;
 
-	nand = mtd_to_nand(mtd);
 	nand_select_target(nand, 0);
 
 	ret = macronix_30lfxg18ac_otp_enable(nand);
@@ -418,11 +416,13 @@ static int __macronix_30lfxg18ac_rw_otp(struct mtd_info *mtd,
 
 out_otp:
 	if (ret)
-		dev_err(&mtd->dev, "failed to perform OTP IO: %i\n", ret);
+		dev_err(&nand_to_mtd(nand)->dev,
+			"failed to perform OTP IO: %i\n", ret);
 
 	cleanup_ret = macronix_30lfxg18ac_otp_disable(nand);
 	if (cleanup_ret)
-		dev_err(&mtd->dev, "failed to leave OTP mode after %s\n",
+		dev_err(&nand_to_mtd(nand)->dev,
+			"failed to leave OTP mode after %s\n",
 			write ? "write" : "read");
 
 	nand_deselect_target(nand);
@@ -430,22 +430,22 @@ static int __macronix_30lfxg18ac_rw_otp(struct mtd_info *mtd,
 	return ret ? ret : cleanup_ret;
 }
 
-static int macronix_30lfxg18ac_write_otp(struct mtd_info *mtd, loff_t to,
+static int macronix_30lfxg18ac_write_otp(struct nand_chip *nand, loff_t to,
 					 size_t len, size_t *rlen,
 					 const u_char *buf)
 {
-	return __macronix_30lfxg18ac_rw_otp(mtd, to, len, rlen, (u_char *)buf,
+	return __macronix_30lfxg18ac_rw_otp(nand, to, len, rlen, (u_char *)buf,
 					    true);
 }
 
-static int macronix_30lfxg18ac_read_otp(struct mtd_info *mtd, loff_t from,
+static int macronix_30lfxg18ac_read_otp(struct nand_chip *nand, loff_t from,
 					size_t len, size_t *rlen,
 					u_char *buf)
 {
-	return __macronix_30lfxg18ac_rw_otp(mtd, from, len, rlen, buf, false);
+	return __macronix_30lfxg18ac_rw_otp(nand, from, len, rlen, buf, false);
 }
 
-static int macronix_30lfxg18ac_lock_otp(struct mtd_info *mtd, loff_t from,
+static int macronix_30lfxg18ac_lock_otp(struct nand_chip *nand, loff_t from,
 					size_t len)
 {
 	/* See comment in 'macronix_30lfxg18ac_get_otp_info()'. */
@@ -459,7 +459,6 @@ static void macronix_nand_setup_otp(struct nand_chip *chip)
 		"MX30LF2G18AC",
 		"MX30LF4G18AC",
 	};
-	struct mtd_info *mtd;
 
 	if (match_string(supported_otp_models,
 			 ARRAY_SIZE(supported_otp_models),
@@ -474,11 +473,10 @@ static void macronix_nand_setup_otp(struct nand_chip *chip)
 	bitmap_set(chip->parameters.set_feature_list,
 		   ONFI_FEATURE_ADDR_30LFXG18AC_OTP, 1);
 
-	mtd = nand_to_mtd(chip);
-	mtd->_get_user_prot_info = macronix_30lfxg18ac_get_otp_info;
-	mtd->_read_user_prot_reg = macronix_30lfxg18ac_read_otp;
-	mtd->_write_user_prot_reg = macronix_30lfxg18ac_write_otp;
-	mtd->_lock_user_prot_reg = macronix_30lfxg18ac_lock_otp;
+	chip->ops.get_user_prot_info = macronix_30lfxg18ac_get_otp_info;
+	chip->ops.read_user_prot_reg = macronix_30lfxg18ac_read_otp;
+	chip->ops.write_user_prot_reg = macronix_30lfxg18ac_write_otp;
+	chip->ops.lock_user_prot_reg = macronix_30lfxg18ac_lock_otp;
 }
 
 static int macronix_nand_init(struct nand_chip *chip)
diff --git a/include/linux/mtd/rawnand.h b/include/linux/mtd/rawnand.h
index 43fefff02025..b08aaadf133c 100644
--- a/include/linux/mtd/rawnand.h
+++ b/include/linux/mtd/rawnand.h
@@ -1191,6 +1191,16 @@ struct nand_legacy {
  * @unlock_area: Unlock operation
  * @setup_read_retry: Set the read-retry mode (mostly needed for MLC NANDs)
  * @choose_interface_config: Choose the best interface configuration
+ * @get_fact_prot_info: Get information about the factory protection area
+ * @read_fact_prot_reg: Read the factory protection area
+ * @get_user_prot_info: Get information about the user protection area
+ * @read_user_prot_reg: Read the user protection area
+ * @write_user_prot_reg: Write the user protection area
+ * @lock_user_prot_reg: Lock the user protection area
+ * @erase_user_prot_reg: Erase the user protection area
+ *
+ * Protection-register callbacks are called with the chip and controller
+ * locked. They select and deselect the target as required.
  */
 struct nand_chip_ops {
 	int (*suspend)(struct nand_chip *chip);
@@ -1200,6 +1210,20 @@ struct nand_chip_ops {
 	int (*setup_read_retry)(struct nand_chip *chip, int retry_mode);
 	int (*choose_interface_config)(struct nand_chip *chip,
 				       struct nand_interface_config *iface);
+	int (*get_fact_prot_info)(struct nand_chip *chip, size_t len,
+				  size_t *retlen, struct otp_info *buf);
+	int (*read_fact_prot_reg)(struct nand_chip *chip, loff_t from,
+				  size_t len, size_t *retlen, u_char *buf);
+	int (*get_user_prot_info)(struct nand_chip *chip, size_t len,
+				  size_t *retlen, struct otp_info *buf);
+	int (*read_user_prot_reg)(struct nand_chip *chip, loff_t from,
+				  size_t len, size_t *retlen, u_char *buf);
+	int (*write_user_prot_reg)(struct nand_chip *chip, loff_t to,
+				   size_t len, size_t *retlen, const u_char *buf);
+	int (*lock_user_prot_reg)(struct nand_chip *chip, loff_t from,
+				  size_t len);
+	int (*erase_user_prot_reg)(struct nand_chip *chip, loff_t from,
+				   size_t len);
 };
 
 /**

-- 
2.53.0

