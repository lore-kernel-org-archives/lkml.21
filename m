Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541048;
	b=X12Y7DuHgKTlmkI7pS7k79oSnq/3fvkpyoQf6iwM+p4IWkW84nQk9LIlNcFNFzJ9FxAi
	 4d/NvWoZfb+sF6RZ4KHdmDh7ql/VS2SnivUD9uSkpZAhmE8Nfwau/+9bn8LvPqzJiTixG
	 q9icU99sqIDblRzVUOWeZHCRRSdBWzEHd8jfv59CZCH1K9kj2F0YkNsOv2biGIMzYy26s
	 rn9Ldfhxyq/lwrBcnEn7MjWEfZfKJd8jDEy0qpOrMSwKvq0gBNIBbAOLQQ8q61EXAwoQL
	 CoPy5aRMRqnBVh+eP4+nYLwDxGmGlldl2PWo7PPywsXeLGv8U72N41qi70IYgIuHXlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DzYCK0e6DQ6lofgpYs1k7qFDreSzd/lNbpWNeFSvRMA=;
	b=ruPXt3yYCne5+hX+VdR8l+DjRMaGv8EJgf39RboVSpIkYaIKv9sv10+RMTDsDZFGa9q4
	 g+FMB1ROTSNSWnm2I03y46LJC4ikprS3OpzuOOQuTWtmFivBy2XjnQCI1jAWntQHx8rWO
	 IEkNSTX6/XZVB0LpKBR8cVtkQYxfI3mWFhnlpZQwGXRcBFuGqovMK3ZJG2PAIZbTjXnYA
	 Q72W/7p1J64Kog2ZL71SbN1WfC7l2T4585TXvqaLiC90CO/zVNKhCBXLvld5aNgVcQR+W
	 aADdXLZj//vGj3yDyJ5GQk7nC7HideoxnI/ESCyQaBzroQECYxIZ8Vtk3eNtTHC02cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGOPNqS9;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5129606A338
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5129606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGOPNqS9
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71ad1db7e31so2196790eaf.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541046; x=1797145846; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DzYCK0e6DQ6lofgpYs1k7qFDreSzd/lNbpWNeFSvRMA=;
        b=BGOPNqS9DbHV5/nknX+K2+pkU8mk4mzIk5mEI4OlEJHaEEHgV2xBOMqEQqGFkeYAYC
         EbIvWyeNQhbOKzpmPsdHl/IqNu7+CIUnXRizYJ1I5sEB740mgkytCqkYGvh88KWJLSGt
         pCpi3RKlJlrpuR8vBEf8YLUVnv2a5eAdT/Yb8hHNNTrFslwo8BDfxaqk0Zl+qwbHL64T
         dPdElCR5KofZ4wVMM1alSFj2+8xeLmSIzd1a4S5bfYJefIiumMafhbqWh96J/4hjNVLX
         OHh/j3FR52eCGydIPncpwoA6zQ8DIrekgPC+RaiB76xTJC8BYVJn9DsjmWcXGeesi2b/
         wNKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541046; x=1797145846;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DzYCK0e6DQ6lofgpYs1k7qFDreSzd/lNbpWNeFSvRMA=;
        b=yjYmgumFpSNnT2iv4QcaM2/0UBDJwFeUcXQz6ditvTBw5I4On3avg4A22BpXjDt76A
         yHKh5V3HH1ttr6wg+m9oXNsFqAsUjkR7RqQbgM67ytic0Q3G4QJZ+jzEF/1UVo9ZMF6S
         fZ2AzUgeQrQyYUkWTsZzafgvn/DMQSpxnAaB2GRnSI+oAN1g8i/f7ORkIvXTxSlrPpEm
         AwO0Qs/b/7JSuRrVOC98HayF/oEyi7Hnlw1C9coQph+XTZ1RoKX+Vuy1FRi+Cbr+iSZB
         CG2fVfZF+QeecWTIvBBqaghSQdMxtqVc0K/0rH+f0fflAnYYpWEYBDtx/CItD4fOLpAg
         hOew==
X-Forwarded-Encrypted: i=1; AL+hErHLEBQAofP/chVFKyT6HxP51+/3g0YA7CYd08rvDYRnCQwgMqY1IeH9t13bq4zuMkqNABLQNR6bVzCyQcw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YDBJJ5DewKe0P61So2YOZ3vn+0XYNA0sGoo1VmLC5uxQIhKV1
	/BY4p2TDxCCo7yiFNRMvoozXxnv/KEawVRlTI/kmJMbkDaTpfbZ1bcnx
X-Gm-Gg: AZFdTZe9G+k1MpbLoh74szIfTFIw7EWS3tnWCLcQyxofxiJlyiKy9EWPEQdJofTn6qS
	RGs5fZzGNvuUypces6scEe1lDtKd8sWDAU1LJdltBmYQblvSErTDpdBEx/Cznqlou30X246hPkp
	T4d3k0MKkHtDy06fbnYvKw1Z2T0ospYkQZc4nfWyHeXQkxS0SXSfHziQdb0falh1dkxKp56L5kA
	40/FQlHOAkKnxLM8CD1St/MAXexd8+7eBPnr4B1IJTOF1vLQsHg80k4bd3maFfEEd1NxJ2LSYPN
	I3IP0SZWG3X2flHgSnrtAs6FCTJtTGNH4DL9AJCd2sGwSJehCUdN4JF+ciktVjN0BkcncGgJGFl
	/ZXhZ5nhd9NkYuRasYkmPhUQbub7BxYsaNbHUdHdZ8EnB+OqZvYn29H/9/1yDSaKwphYwPLtRCB
	/gT8QH4H4nr3wzpmzN1FB6GsTmwJgqU+NQ7uvweOfScCjMVwW1ONF2B1E9WWObmhTVoVx284pEJ
	gexBScFSbqrQdaAmCNRHWP92y0u3acEMboy6isOC1wUuHMjs8hjLj0FUZ+HjWaHsPSjW6GffZuy
	3yef5zJ1A7dnClgDgyd2YukkrZ/I6yFDrztWJZy54iW3qUIhP7cmghZDRaHfjTKGWCFCj6MZoHx
	e43xFSS/IWcF9mgJSf1JwLg34XGQuw0vWIBek49QC3902DXdyqxzh0E1KlsENB1rPeGUKY66Eso
	VJtYLTdnhWyvygR4lchY+P0VJv8gB9KR2Zn5qiOrUO3rFQnb6L4dPuI3Jbhzt/inEnMUGa+jvp2
	Qg=
X-Received: by 2002:a05:6820:1809:b0:70b:8cd5:8925 with SMTP id 006d021491bc7-71bdf63f75amr7079618eaf.12.1796541046528;
        Sat, 05 Dec 2026 23:10:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 00:10:35 -0700
Subject: [PATCH v2 2/5] mtd: docg3: invalidate staged OOB on page write and
 block erase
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
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-2-3b0c523d750c@gmail.com>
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

A data-only write can reuse spare bytes from a page's previous program,
even after its block pair has been erased. The slot also starts out
looking valid for page zero, and a concurrent spare-only write can
replace its contents while the page is being programmed.

Start with an empty slot. Hold the cascade lock while staging or using
the spare bytes and their ECC mode. Retire the slot after a successful
program of the matching page and count only pages actually programmed.

Invalidate the slot when issuing the erase command for its block pair.
A timeout or a failure on one plane does not establish that both blocks
are unchanged. If the reset fails before the command, or the erase never
reaches that pair, keep the staged bytes.

Fixes: fb50b58e488d ("mtd: docg3: add write functions")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 65 ++++++++++++++++++++++++++++-----------------
 1 file changed, 41 insertions(+), 24 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index b72b2eab5a9a..06de6d43fe32 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -1133,13 +1133,15 @@ static int doc_write_erase_wait_status(struct docg3 *docg3)
  * @docg3: the device
  * @block0: the first block to erase (leftmost plane)
  * @block1: the second block to erase (rightmost plane)
+ * @clear_oob: whether the staged spare bytes belong to this block pair
  *
  * Erase both blocks, and return operation status
  *
  * Returns 0 if erase successful, -EIO if erase issue, -ETIMEOUT if chip not
  * ready for too long
  */
-static int doc_erase_block(struct docg3 *docg3, int block0, int block1)
+static int doc_erase_block(struct docg3 *docg3, int block0, int block1,
+			   bool clear_oob)
 {
 	int ret, sector;
 
@@ -1159,6 +1161,8 @@ static int doc_erase_block(struct docg3 *docg3, int block0, int block1)
 	doc_setup_addr_sector(docg3, sector);
 	doc_delay(docg3, 1);
 
+	if (clear_oob)
+		docg3->oob_write_ofs = -1;
 	doc_flash_command(docg3, DOC_CMD_ERASECYCLE2);
 	doc_delay(docg3, 2);
 
@@ -1186,6 +1190,7 @@ static int doc_erase(struct mtd_info *mtd, struct erase_info *info)
 	struct docg3 *docg3 = mtd->priv;
 	uint64_t len;
 	int block0, block1, page, ret = 0, ofs = 0;
+	int staged_block = -1;
 
 	doc_dbg("doc_erase(from=%lld, len=%lld\n", info->addr, info->len);
 
@@ -1194,13 +1199,19 @@ static int doc_erase(struct mtd_info *mtd, struct erase_info *info)
 	if (info->addr + info->len > mtd->size || page || ofs)
 		return -EINVAL;
 
+	mutex_lock(&docg3->cascade->lock);
+	if (docg3->oob_write_ofs >= 0)
+		calc_block_sector(docg3->oob_write_ofs, &staged_block, &block1,
+				  &page, &ofs, docg3->reliable);
 	calc_block_sector(info->addr, &block0, &block1, &page, &ofs,
 			  docg3->reliable);
-	mutex_lock(&docg3->cascade->lock);
 	doc_set_device_id(docg3, docg3->device_id);
 	doc_set_reliable_mode(docg3);
-	for (len = info->len; !ret && len > 0; len -= mtd->erasesize) {
-		ret = doc_erase_block(docg3, block0, block1);
+	for (len = info->len; len > 0; len -= mtd->erasesize) {
+		ret = doc_erase_block(docg3, block0, block1,
+				      block0 == staged_block);
+		if (ret)
+			break;
 		block0 += 2;
 		block1 += 2;
 	}
@@ -1323,25 +1334,23 @@ static bool doc_oob_write_valid(struct mtd_info *mtd, u64 to, struct mtd_oob_ops
  * @to: the page offset in the chip
  * @ops: the OOB size and buffer
  *
- * As the docg3 should write a page with its OOB in one pass, and some userland
- * applications do write_oob() to setup the OOB and then write(), store the OOB
- * into a temporary storage. This is very dangerous, as 2 concurrent
- * applications could store an OOB, and then write their pages (which will
- * result into one having its OOB corrupted).
- *
- * The only reliable way would be for userland to call doc_write_oob() with both
- * the page data _and_ the OOB area.
+ * Some applications supply spare bytes before writing the page data.
+ * Another spare-only write can replace those bytes between the two calls.
+ * Callers that need the data and OOB to stay together can supply both in
+ * one write.
  */
 static void doc_backup_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops)
 {
 	struct docg3 *docg3 = mtd->priv;
 
+	mutex_lock(&docg3->cascade->lock);
 	docg3->oob_write_ofs = to;
 	docg3->oob_autoecc = ops->mode != MTD_OPS_RAW;
 	if (ops->mode == MTD_OPS_AUTO_OOB)
 		doc_fill_autooob(docg3->oob_write_buf, ops->oobbuf);
 	else
 		memcpy(docg3->oob_write_buf, ops->oobbuf, DOC_LAYOUT_OOB_SIZE);
+	mutex_unlock(&docg3->cascade->lock);
 	ops->oobretlen = ops->ooblen;
 }
 
@@ -1352,11 +1361,10 @@ static void doc_backup_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *
  *       size
  * @ops: the mtd oob structure
  *
- * Either write OOB data into a temporary buffer, for the subsequent write
- * page. An OOB-only write supplies one page in the selected mode. If a data
- * buffer is provided as well, issue the page write.
- * Or provide data without OOB, and then a all zeroed OOB will be used (ECC will
- * still be filled in if asked for).
+ * An OOB-only write stages one page's spare bytes. Use them only for a
+ * matching write without an OOB buffer. MEMWRITE retains its OOB buffer
+ * in later chunks after the last spare byte; those pages use a zero-filled
+ * spare area and the requested ECC mode.
  *
  * Returns 0 on success or a negative error code.
  */
@@ -1387,15 +1395,23 @@ static int doc_write_oob(struct mtd_info *mtd, loff_t ofs,
 	autoecc = ops->mode != MTD_OPS_RAW;
 
 	mutex_lock(&docg3->cascade->lock);
-	while (!ret && len > 0) {
+	while (len > 0) {
+		int page_autoecc = autoecc;
+
 		memset(oob, 0, sizeof(oob));
-		if (!ops->oobbuf && ofs == docg3->oob_write_ofs)
-			memcpy(oob, docg3->oob_write_buf, DOC_LAYOUT_OOB_SIZE);
-		else if (ooblen > 0 && ops->mode == MTD_OPS_AUTO_OOB)
+		if (!ops->oobbuf && ofs == docg3->oob_write_ofs) {
+			memcpy(oob, docg3->oob_write_buf, sizeof(oob));
+			page_autoecc = docg3->oob_autoecc;
+		} else if (ooblen && ops->mode == MTD_OPS_AUTO_OOB) {
 			doc_fill_autooob(oob, oobbuf);
-		else if (ooblen > 0)
-			memcpy(oob, oobbuf, DOC_LAYOUT_OOB_SIZE);
-		ret = doc_write_page(docg3, ofs, buf, oob, autoecc);
+		} else if (ooblen) {
+			memcpy(oob, oobbuf, sizeof(oob));
+		}
+		ret = doc_write_page(docg3, ofs, buf, oob, page_autoecc);
+		if (ret)
+			break;
+		if (ofs == docg3->oob_write_ofs)
+			docg3->oob_write_ofs = -1;
 
 		ofs += DOC_LAYOUT_PAGE_SIZE;
 		len -= DOC_LAYOUT_PAGE_SIZE;
@@ -1730,6 +1746,7 @@ static int __init doc_set_driver_info(int chip_id, struct mtd_info *mtd)
 	if (docg3->reliable == 2)
 		mtd->erasesize /= 2;
 	mtd->writebufsize = mtd->writesize = DOC_LAYOUT_PAGE_SIZE;
+	docg3->oob_write_ofs = -1;
 	mtd->oobsize = DOC_LAYOUT_OOB_SIZE;
 	mtd->_erase = doc_erase;
 	mtd->_read_oob = doc_read_oob;

-- 
2.53.0

