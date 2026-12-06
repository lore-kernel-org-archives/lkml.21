Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541046;
	b=xDNRsmMSFV1RZIXLDBDvkg8PqRpsXSzvS2c6ng6HwO6zwscwo952iLdTYC3lnhHPTsC9
	 aKqcW5IjT8AgzdudJ5NXe9YhCTDa/E1FqMz7uhsWXiObJpkVCWTnEK1BvXpRzyOtPfl4a
	 r1hhjf2AbLirujk/Ebjh7kN1EBf0WpPgMIbsvGEpIeD/rwHpcuvioAysA9S/sS4o9PDP4
	 zxhfghvQbFiIltRpt21adTb6qf1ulDex3lFiLXxSl/k3azqvntL7iTfIr7iIHj36+KLIZ
	 gBbW8Sbz/lTdef2xL3JzevDAdRT1ysMI3yZnTzsPTy3n81y+G6fBfzvSSG6nNWBchpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/6ihg1TKmXCFa6yUzw0WTRzuFjlB3QJX/xyAH/bMcJs=;
	b=aWtlWaTewb1eAxQLVJzV4mJem2t+szjO4AgnNnkrtiZRcrZvGPAwhPyMeFS21470r5Nj
	 IBEBpmY2In6jNNwuWpEBY4lXnILZQ5zVnOdo7478aUmYUwWA4IQYWXFoEXviq7KUXIuxn
	 RSV7bXz2c2o4LVQklSziIIYSrR03fljST5PGk88Z3u8N//3Whz4IVIBdQt9/8Bepd7EKf
	 CmcPKjZ/O+rR6I4DBpRIpKNwbf2bccAlgqG01VxpUlxjT0fKHRcWl/rL/RP89eSJubhqn
	 Us3JwfVPNl47RwO6GrBQM+q+N2J0Hzp78cpwbMlFRC4FUtQOlsNOBF/fCXqIlxNAxrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aV/z2c+o";
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41229606A335
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41229606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aV/z2c+o
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-862df509ccbso1493044a34.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541045; x=1797145845; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6ihg1TKmXCFa6yUzw0WTRzuFjlB3QJX/xyAH/bMcJs=;
        b=aV/z2c+orFHlSUmlh6wfCcTIbMx3r1zfCowmN1fjUDJzeQvxuxkMegBjm6fWvZRxaV
         fISdb9ZarxYEVPD2sIFzLYERovr8dU9F9tSEzNl+4y9ONeMZWQ+odNFki4yx75xa17O0
         Wl4puMto6iUdhUFd4rK2HjkIaOTGCxwggT0tBROzOAYNVkF1mcXa89bltdBw7rlOhtBR
         GK/KiEIqHewV2i27E6JoK0PqJfVPgLm6fTcLdyHnmDObylu3oEp/AksbpDVpW5iJ7Yzj
         JwQywhoovBrrCWfWc0PEaWfvrOEVzI0jBxjTPiMfTHud40R4Sy3OwsjatCMngxkAMM+f
         wzyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541045; x=1797145845;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6ihg1TKmXCFa6yUzw0WTRzuFjlB3QJX/xyAH/bMcJs=;
        b=eus5w/DcncKW5E20l0mX1d1RENFrXyTgH8oQbBFW8dP2qE0VczZEe0iO4tDikorUcW
         qhjLCbF8eMQo3ICz3YCgRj972F9j6bjhdkq5MbY/DgcnQWVDHrAj4T7bqm+xf5/ARuBI
         K06SzxurQK/TVhgX2/gEIlhMcRpvUi2DMGFfgc8tqXqHKlSXFDg6VgZl1Yram6HbzbN8
         PKIxGQ/MrpBWc672z+s3/ZbhFi1v8GSOkF95IM4bITE+3B8E1O2TQfQy1wUKkYZfVJRo
         NrfiS6B9w/Rz3yIWoheUpxI3DvlpZ68miQBAGuA3A30zDHAKiOi/H2s4YxnHDLpJqc1w
         zSOQ==
X-Forwarded-Encrypted: i=1; AL+hErGIH+hg8nVbDksZ8IsH8hjZ7UnOBE4s6HABSb/UVAsUPHCggIuDxhXCRUDPXnu/a9RIqwEEuP+gyHt7iRg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OxvGRWTifIpNfrhfzIwZrYprS1BOmw/X7TyfSt00Ujondn8W0
	y10jdxJzUlugJWV9Md4S7g2vpNq2gnJHCepdwQJ4JxsLQXhqzdUKEzls
X-Gm-Gg: AZFdTZdBEBMGE/W5f/rnH8opozcxJwAZKO+yAx0PLgdjmSblB9c2FpjtnuuiC15uBbA
	Q+x5W8xlwfesOjF//ZP6DbqSVaRj1WUooiQ/MMcBqRUhzx+IUXMJs8i6y5gF1/eZ4vL2SpLVDiJ
	W4tsS2JdtP0cmljU3tMllJlZhx+3ylRext7GdG0Cv/b0Svk8uXf0LCOmKeQpWwCPwrw43oKZJfs
	tK5KNs1SCGvpQkZo+8CnRQCTe2Uj3WicUSzcRRhFiuakCO8n8OoPRqeV924LaAnowNo9flbZH8a
	VyJNI8hLA0Yz50ixIAk6B9RFY5iulwNk9sCmbp66NGGpddQ29+cYmOtpNCGfiC4czV/kWgi+hHp
	Go1UH9yQpCdOTp+Ust51zKGFKATxkv5v8432ruS5xrRxqIUxJDjjvAhUrFnAPg64kL2z4uqdAh/
	qbUCGeE24RfWMKL3mlr1jT+NDvD7/6jYr73cgBn8+itPQlluJA+ny1Q/rxlOJSmOUsJhzmzjk+P
	dyPKf6xf52oPt215mHoEQIzzhG3Szs16lZfkUrG+xsRG3LdVxZhOXvYB6TiPv9xlx6NtDE/QWCd
	2UgokYGybdOWk+RYqBE9p6AN6QOsKQTvcNBrEgBzVMOPgZATA5lyloYEh49wL2X79hIOowPDO2k
	S8RiqCyPcP5ZcS4iGr+siEpkRzwUeX/XEPdjdIpFvqGtF/fGJGxcR+ZS9QTFovpNkpQC407gKKM
	oP9kH1y30jNYd4t3WQgn4OKkBniI4JA7yv5G2eKLgr63HGkCBBZLsC1Ut7bJaSTHzn25TQKb9AF
	f4=
X-Received: by 2002:a05:6830:6f09:b0:80c:d30f:97d with SMTP id 46e09a7af769-863f8a4d9bfmr6234270a34.30.1796541045257;
        Sat, 05 Dec 2026 23:10:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 00:10:34 -0700
Subject: [PATCH v2 1/5] mtd: docg3: check whole-page OOB writes in the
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
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-1-3b0c523d750c@gmail.com>
References: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
In-Reply-To: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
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

Use staged spare bytes only when no OOB buffer was supplied. MEMWRITE
keeps its OOB buffer across chunks, so later data pages with no spare
bytes use the normal zero-filled spare area and the requested ECC mode.

Fixes: fb50b58e488d ("mtd: docg3: add write functions")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 119 ++++++++++++++------------------------------
 1 file changed, 36 insertions(+), 83 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index 1f0b1b0f4a83..b72b2eab5a9a 100644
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
@@ -1386,57 +1367,29 @@ static int doc_write_oob(struct mtd_info *mtd, loff_t ofs,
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
 		memset(oob, 0, sizeof(oob));
-		if (ofs == docg3->oob_write_ofs)
+		if (!ops->oobbuf && ofs == docg3->oob_write_ofs)
 			memcpy(oob, docg3->oob_write_buf, DOC_LAYOUT_OOB_SIZE);
 		else if (ooblen > 0 && ops->mode == MTD_OPS_AUTO_OOB)
 			doc_fill_autooob(oob, oobbuf);

-- 
2.53.0

