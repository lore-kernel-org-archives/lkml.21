Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449777;
	b=k81okUk/wtlexILStAKpcgLooC6BhCl2Qt3xvKrTLqxmeZ1BkF/JfCrKLSpLl90oosx+
	 kW6xaFN12umE36HkV7XcTFAY1XlOreZFMeX/w0s9c6RTQCbDQvmLVHPHSsinfCNF6kLlL
	 Uc1CxnA9vz3JBACpqPIKInM53MNUKfBiOvhBqJNARC6Y1SEHAtEOhNAJGkRtXP+Iagra+
	 wrGmrswACwI2cU4LRjAJqzNy8S0gsrF+epSVKobCPeafH52GAnYfKxX7CwjDPcFk2FH57
	 s+N9Jwi6aGRKywjFcgfhZrKjpizvaC0VpJ2hpdhZWnoY2Yve4Bqjgy+hQ5ydcQEnu+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UOhi69jd8BaOTTRO/E3rxQ+KbdDbRXiUs2TfqSkS9XM=;
	b=Z5I6DVlEZqfld9TWvJprx2t7ZAJnTIpe3CetlRwpxD6dI+MH4USK3GmY/sckPJrVvnTI
	 8L4YuRKq9hgacWvDEqHikmXsnijTGa/ABPULex8hdEJ5ZWy2gbHr5HiOkqB8blKUPosAT
	 JciBNdN5aaLXcURrgOWn2HtaH5uqX2b7H/DCk37PkT6z94yOQ8+lpk9XbZdZvzANDd0U/
	 OHBd0hf9oa5Pvg54GUzNj/Hl2FiwblcFEyLmN0tmhVANuHoExjWGZEEeHrUneKBaZ3uAY
	 trQSHClT3FSf3Tn4HFM/cEfEnHD7xiOnyI9xKjLf1fZ8kvtfCIFYUVK2BLvDvaj9aAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rt8DF9ch;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA05A606A333
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 05:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA05A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rt8DF9ch
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-843b6f8e2c7so2475980a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 21:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449776; x=1797054576; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOhi69jd8BaOTTRO/E3rxQ+KbdDbRXiUs2TfqSkS9XM=;
        b=rt8DF9chGUicK8RzZ3mhwRP+TNBVuCIEfnFxpIpy/WapLu7nKryjTDvoIjBSSzMzkU
         uCBGQFY7nTdnbAY2uhlcViO3sBP10pZDlYuaM3eZOSU147wAD9Pg0rWrkF+PrZqKJ2G+
         S0SagF6FPrd2yiSmXDnjtoeJlxzAniS+Jm8VdOP7L0dUSYyKgNNQNP5HtM3adt5Fakoy
         uDPHLi49yR2fI289b9u08kl+BItsS/+DFIP2AoAOUBlodJCG5d20ot2ys4NezJjJuVsK
         Ohvn1zAh6mNrv8xMshea7QUH56zDQLWt7GFNEs3SGrfCFk75pE3034adl1mZOKoi+kvE
         8/pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449776; x=1797054576;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOhi69jd8BaOTTRO/E3rxQ+KbdDbRXiUs2TfqSkS9XM=;
        b=DTKOl+PaJa49KI7zkneYUGqcj4J1ZHH2Hunu0vwGualtavqkfzSrJnrclAcjTXXigv
         gEVloKPJ593jLqz/pUf4ct4e0pZgG0B2ENuEZsXHfc7ycFtCf5795UPh/hXVQqtMGiNA
         gmsysB+iIn2Awgkw97lW+Km+ZR6UGjzBlRwheZ76TjOh7DI3gFrIFEIdk5YS4q2y4XQ1
         7xM1s1yCDdbcQ9HOLD1w+AZdiLrrUUe3yh86XA25CkiZaqqxgd5aBooROU3jiutDIS3G
         /drPBNsS2aQGxBqLlxh2OIx0pyTlo6IpMBczBs0xKMaih/KuCm/SGp6oMPqOZDTOrTNX
         q2nw==
X-Forwarded-Encrypted: i=1; AL+hErFMPsc0Gox3KDLDL0sgzfWOVNlOCFeq/Z/2/CwetMaBo5elMdcvkko/UAyTinuSGs4bBLI1m5QA5zZdEHc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YVKKj+8GIehNBPrPfuLJyfuh3C8g/YEBaqPM75YZW6v18BoGp
	jc/cYoq0ehetYYsyb6Fp5Tyffp1PYvufaalcXby5KEr/pmo6OgCRiBXI
X-Gm-Gg: AZFdTZcD0xyrYpABZF9SO2mg07rfDEyuUCyIymdw0jyeeUbh1qHc3FHF98lyjBHpwNG
	xK0t8cznIBIuvVeS7MiPtlNZXBJJf0MzVA3ziXvN7P2Da+LfcuPtuoQW2U3KOLQrw9JipHFdict
	cuA7IyXLrl86+1vE5BbH5szVeXpfAXm1Jtuu2KGkwJZ1JkOJLfO/ALbkiExfUIn1M+yQl4uMftN
	KxFR7DmjEAafc4RXcKqe4LReDTUlq48nUWHNP9YOP3d/SbVqMCUeBlcRfjvFFJaxFOP92mJEI3n
	G1djn+pMIutLEwt/JvWDWhVkyenTC2GWMwktomD5C9deY9dOC7pKbGdQJMq4O5JDlbyP6GfPrOX
	ctHBCdCgJIHlpAODHQW2UqdnGHrOUs+QnSpjDxULs/Hj+0OcyfejYPnHhr9Vg0lGedyb0FKOLRM
	XNWkf3jywnzzjp7fj7CnYu0YqR0fyuOw1aG/+FHl5kFPA997izeDqnLk+IO7ADI9otTXTFfKumJ
	Ls0f4cRsC73IBha2y9iWAOulze5FHo3HA/tSOn4rPR1mG7VLXd5evovCirfkoTsftLOMI6Yb19c
	2ke2bTLlxUV3Gw1HbGPx6Snqtin2uyEaaJ4zK4ONgWvIm/h2oVoPGDAFGFSt6knuT5mzxbbkmNA
	IWyaiPxhw90swwCd3/Z9TcXjbyGUG/VE3M6vm9S4I3ygUVF507pkDzPh3lxtfR4y0qg7Q2wHkTx
	IoxPFyw17nePccVf5mDvgovUZG3qu9PsJQ289k+OdH30A674Ru8eEm3t0=
X-Received: by 2002:a05:6830:680f:b0:862:bda5:b88b with SMTP id 46e09a7af769-863f89ba341mr5277615a34.21.1796449775915;
        Fri, 04 Dec 2026 21:49:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm3931160a34.21.2026.12.04.21.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:49:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 22:49:27 -0700
Subject: [PATCH 1/5] mtd: docg3: check whole-page OOB writes in the
 selected mode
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
Message-Id: <20261204-submit-docg3-oob-fixes-v1-v1-1-ea0bf6c535ca@gmail.com>
References: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
In-Reply-To: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
To: Robert Jarzmik <robert.jarzmik@free.fr>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Ivan Djelic <ivan.djelic@parrot.com>, 
 David Woodhouse <David.Woodhouse@intel.com>, 
 Mike Dunn <mikedunn@newsguy.com>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

DiskOnChip G3 has eight free bytes in its 16-byte spare area. An
OOB-only AUTO write of all eight bytes fails. A 16-byte request
succeeds, but the driver stages and reports only the first eight bytes.

Require one page's worth of spare bytes in the selected mode for a
staged write. MEMWRITE supplies the data and OOB lengths separately:
two data pages can have spare bytes for only the first. Require a data
page for each supplied spare area, not a spare area for every data
page. Reject partial spare areas and nonzero spare offsets instead of
using the offset to index the caller's buffer.

Fixes: fb50b58e488d ("mtd: docg3: add write functions")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 117 +++++++++++++-------------------------------
 1 file changed, 35 insertions(+), 82 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index 1f0b1b0f4a83..9617b1ebba0f 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -1288,30 +1288,6 @@ static int doc_write_page(struct docg3 *docg3, loff_t to, const u_char *buf,
 	return ret;
 }
 
-/**
- * doc_guess_autoecc - Guess autoecc mode from mbd_oob_ops
- * @ops: the oob operations
- *
- * Returns 0 or 1 if success, -EINVAL if invalid oob mode
- */
-static int doc_guess_autoecc(struct mtd_oob_ops *ops)
-{
-	int autoecc;
-
-	switch (ops->mode) {
-	case MTD_OPS_PLACE_OOB:
-	case MTD_OPS_AUTO_OOB:
-		autoecc = 1;
-		break;
-	case MTD_OPS_RAW:
-		autoecc = 0;
-		break;
-	default:
-		autoecc = -EINVAL;
-	}
-	return autoecc;
-}
-
 /**
  * doc_fill_autooob - Fill a 16 bytes OOB from 8 non-ECC bytes
  * @dst: the target 16 bytes OOB buffer
@@ -1324,9 +1300,26 @@ static void doc_fill_autooob(u8 *dst, u8 *oobsrc)
 	dst[DOC_LAYOUT_OOB_UNUSED_OFS] = oobsrc[DOC_LAYOUT_OOB_PAGEINFO_SZ];
 }
 
+static bool doc_oob_write_valid(struct mtd_info *mtd, u64 to, struct mtd_oob_ops *ops)
+{
+	u32 avail = mtd_oobavail(mtd, ops);
+
+	if (ops->mode != MTD_OPS_PLACE_OOB && ops->mode != MTD_OPS_AUTO_OOB &&
+	    ops->mode != MTD_OPS_RAW)
+		return false;
+	if (to % DOC_LAYOUT_PAGE_SIZE || ops->len % DOC_LAYOUT_PAGE_SIZE ||
+	    (ops->ooblen && (ops->ooboffs || ops->ooblen % avail)))
+		return false;
+
+	if (!ops->len)
+		return ops->ooblen == avail;
+
+	return ops->ooblen / avail <= ops->len / DOC_LAYOUT_PAGE_SIZE;
+}
+
 /**
  * doc_backup_oob - Backup OOB into docg3 structure
- * @docg3: the device
+ * @mtd: flash device
  * @to: the page offset in the chip
  * @ops: the OOB size and buffer
  *
@@ -1338,30 +1331,18 @@ static void doc_fill_autooob(u8 *dst, u8 *oobsrc)
  *
  * The only reliable way would be for userland to call doc_write_oob() with both
  * the page data _and_ the OOB area.
- *
- * Returns 0 if success, -EINVAL if ops content invalid
  */
-static int doc_backup_oob(struct docg3 *docg3, loff_t to,
-			  struct mtd_oob_ops *ops)
+static void doc_backup_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops)
 {
-	int ooblen = ops->ooblen, autoecc;
-
-	if (ooblen != DOC_LAYOUT_OOB_SIZE)
-		return -EINVAL;
-	autoecc = doc_guess_autoecc(ops);
-	if (autoecc < 0)
-		return autoecc;
+	struct docg3 *docg3 = mtd->priv;
 
 	docg3->oob_write_ofs = to;
-	docg3->oob_autoecc = autoecc;
-	if (ops->mode == MTD_OPS_AUTO_OOB) {
+	docg3->oob_autoecc = ops->mode != MTD_OPS_RAW;
+	if (ops->mode == MTD_OPS_AUTO_OOB)
 		doc_fill_autooob(docg3->oob_write_buf, ops->oobbuf);
-		ops->oobretlen = 8;
-	} else {
+	else
 		memcpy(docg3->oob_write_buf, ops->oobbuf, DOC_LAYOUT_OOB_SIZE);
-		ops->oobretlen = DOC_LAYOUT_OOB_SIZE;
-	}
-	return 0;
+	ops->oobretlen = ops->ooblen;
 }
 
 /**
@@ -1372,12 +1353,12 @@ static int doc_backup_oob(struct docg3 *docg3, loff_t to,
  * @ops: the mtd oob structure
  *
  * Either write OOB data into a temporary buffer, for the subsequent write
- * page. The provided OOB should be 16 bytes long. If a data buffer is provided
- * as well, issue the page write.
+ * page. An OOB-only write supplies one page in the selected mode. If a data
+ * buffer is provided as well, issue the page write.
  * Or provide data without OOB, and then a all zeroed OOB will be used (ECC will
  * still be filled in if asked for).
  *
- * Returns 0 is successful, EINVAL if length is not 14 bytes
+ * Returns 0 on success or a negative error code.
  */
 static int doc_write_oob(struct mtd_info *mtd, loff_t ofs,
 			 struct mtd_oob_ops *ops)
@@ -1386,52 +1367,24 @@ static int doc_write_oob(struct mtd_info *mtd, loff_t ofs,
 	int ret, autoecc, oobdelta;
 	u8 *oobbuf = ops->oobbuf;
 	u8 *buf = ops->datbuf;
-	size_t len, ooblen;
+	size_t len = ops->len, ooblen = ops->ooblen;
 	u8 oob[DOC_LAYOUT_OOB_SIZE];
 
-	if (buf)
-		len = ops->len;
-	else
-		len = 0;
-	if (oobbuf)
-		ooblen = ops->ooblen;
-	else
-		ooblen = 0;
-
-	if (oobbuf && ops->mode == MTD_OPS_PLACE_OOB)
-		oobbuf += ops->ooboffs;
-
 	doc_dbg("doc_write_oob(from=%lld, mode=%d, data=(%p:%zu), oob=(%p:%zu))\n",
 		ofs, ops->mode, buf, len, oobbuf, ooblen);
-	switch (ops->mode) {
-	case MTD_OPS_PLACE_OOB:
-	case MTD_OPS_RAW:
-		oobdelta = mtd->oobsize;
-		break;
-	case MTD_OPS_AUTO_OOB:
-		oobdelta = mtd->oobavail;
-		break;
-	default:
-		return -EINVAL;
-	}
-	if ((len % DOC_LAYOUT_PAGE_SIZE) || (ooblen % oobdelta) ||
-	    (ofs % DOC_LAYOUT_PAGE_SIZE))
-		return -EINVAL;
-	if (len && ooblen &&
-	    (len / DOC_LAYOUT_PAGE_SIZE) != (ooblen / oobdelta))
+	if (!doc_oob_write_valid(mtd, ofs, ops))
 		return -EINVAL;
 
 	ops->oobretlen = 0;
 	ops->retlen = 0;
 	ret = 0;
-	if (len == 0 && ooblen == 0)
-		return -EINVAL;
-	if (len == 0 && ooblen > 0)
-		return doc_backup_oob(docg3, ofs, ops);
+	if (!len) {
+		doc_backup_oob(mtd, ofs, ops);
+		return 0;
+	}
 
-	autoecc = doc_guess_autoecc(ops);
-	if (autoecc < 0)
-		return autoecc;
+	oobdelta = mtd_oobavail(mtd, ops);
+	autoecc = ops->mode != MTD_OPS_RAW;
 
 	mutex_lock(&docg3->cascade->lock);
 	while (!ret && len > 0) {

-- 
2.53.0

