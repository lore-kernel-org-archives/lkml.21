Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449781;
	b=TLozmu7arpiloVRnKGKUyVeO9nt2stu05WmxGEQWqyrhJFGm5MQ2cmEsPrwn/8bPqs55
	 +bQfRv0tN9oYwMs8tNOSfFe/xUv/5YWVxk0IHrZ5mhJ4omF2XRN9rN8qSO5IzBCGU8tdN
	 5JYQ7vCJnJtrTZdXg0hn2MMZBof/3UznFBC5qVl/EtJdRHNYNez9WrTdn9qLojPzvxQLk
	 i5qSmEl2wkY41BBPAHMnykh9lwUsN+pBY4GL0nHIgldhMTW5/AFlzuCsPc3JICN/0Onuf
	 vCFecmvocZ5Ti12IMeWnjRoUlIGQdh0Zm8J5CYtIQaTcGkcjvDWMmWosDYklsJdf71A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=G5EFJsMPXbxpt+gBkuW0tfzKEPntQlgHApOhU+vX4KA=;
	b=ESFNW1jZVcfzbLnnE8Cbg+XxS36ob04tTdc4SOSeC0XJGigjmX7fdlLJZo/GdxZvXlWy
	 MiSSTgIiw3Zrl0MsI3hHH8DSPDCjq6PqSe+hjv8wxonAXI0mWD9RvqGxPzuZ+DXPOAFve
	 c5H811o+9wHHboUeNkmf9NgTbcGfPY9ULyIuIpRi2k5KwaGpYts5EtjuXS1OjXqgVw/2K
	 gYli4QjpshDWkyI0gz7Hsa9ZetHwCFq+CZG6MLmbL5D0vs2vUN2M64WQ87mzphcj0SFmE
	 KtjqgrO1Bec5JBv2/2+56qIWHM+LSl6VSGso9xrfkdcW8QPxq3U05+oNL0gNJRGI1PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNPp0UXv;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E1B606A339
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 05:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E1B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNPp0UXv
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-862bb0a189aso701906a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 21:49:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449780; x=1797054580; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5EFJsMPXbxpt+gBkuW0tfzKEPntQlgHApOhU+vX4KA=;
        b=nNPp0UXv3RbOxgV7uycITEN8CCsU8DvxwVfa8JpCbL78Qj1a0EbI0Ah2gFMqxYcLsT
         eEke2VtcEp/2CHS/5X10ILYO5fieCxbBO6pEMl1m7Y89EJDB20W/1/J7oVVCvO7t/pdf
         zBA1mJeNI4PQY5GezXB83tpz8w+Mi2FE0wyLIxM1CEi3AYHKC7weRd6RC/SE4hfInA4G
         DP43/mSXksshjH2iH5EN/o0fYffayWQzyCy4ox1cFue4ZJcnC/lSL/8zsnZYj2D3dD/p
         4zzi1D+KLEDxRuzlTDwceYQdR0LauB79oYsUDisqR2kYH6upczyOaXmzgh0Cq3Bu1X83
         LEVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449780; x=1797054580;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5EFJsMPXbxpt+gBkuW0tfzKEPntQlgHApOhU+vX4KA=;
        b=gEOhXRHzpnj6NFdXoWaKfsa/K1VGa7SXT/SdEU+kjauCCgVHtpS+StdkLwS4YTF/Vl
         Oxi0+mM309feT0B9R7FKkcrSWsZLoBGPvYxuRu0des7jFsPopQQLufTBPCSWhFFLxOqe
         eJf8e3S1eLCJc7akcEbOXxmJRwt+SmVEkQpoE69/lnS5EJ6nCuGGEgNi46wMh0T/MqO3
         f+Fi/7sQ+rhE2iLh22lmdmBmkPvvI9CJEMrpgnbpqpLkZgTCh+DLBaAMcuVR2H981BGV
         oNHexVSCDoMnP1lNjDulOZclChIL7yPBC9Tj9XPcuxW5Lfb8vTmr2gL7+ed+GvRy+z5M
         dPWg==
X-Forwarded-Encrypted: i=1; AL+hErFqhD8LNCCDDJSXKG41yAvlskgCWrAYvPgjhaZM8H0NrJMpFI/4cTn+z+6DVkchOHq8wskaPbTwTDj/bP0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9To1ULzVXidQTshIpUdseHJQXpB2Y6Wb81AvT09OVkNWXTQVQ5
	Mof5fx64h51NgR2g/sdd0hySYzCtDKgiMCM5UxVw9giHiMr78lg2cycz
X-Gm-Gg: AZFdTZe2fsm/nuLV3r/oKwmns+S5LwgFw+WPr1qwBFih+ZaPGvXIhFnYq91KLCLGMPu
	GVoi5IDVbcHZ4fzywIgu4+JVN4vNni+DHQWjnkPBwPx4YLiqf5SvFOHph+iFVDIiXwecgUgcjv0
	7n36LcU3ee3+q0QUQLuIGXFXmflz+GF4USVZT9XKNd3IYu/J0eT98WVTzKTgkr90baxAsOqTqve
	A5fuAL+4T+etRAXib3tdkgQvW6nQp5eSx03bNh0rAzS3Py1WPzYu8zNszHmluFK5cZbIRHzpEsU
	LeJqTQxQezLUn/g5mwaGox8n0v/A7SGnQHO1vAskMSeQVC95KlAWQ7UyLO3RLXio88+gy2Ehtfk
	vplffdFcXxGqjgP3mqJMihnnqK6CLJRbzG+zTiig4jPV1Erp5xtNtiKew2/5fDDRJE18dMQud26
	JYxQ4Nrk9GkLYjObYYdMsWfFcBkddE6hVMr9NfsAx0TY24qLxf3G8onNBzybpI0Zoq31Tsb5nxz
	JBWqN8p2aq4kXaLEXUpnnyhIwVRXqBJq1UTU31WnqwxNyUoM9LUsXdlxPqSyE5GIehupHCS63ad
	tc7Rjy9b7PR6XB0xBgj6mD94T7Dej1KE05Dnuj9fKezKTof3dla5r/8drrga6YsVGFzZ1a6fcrp
	vihHapyPchgXN0/SNFIynASrVB2odt4ISFDMuyVHn4DyP5kF7L1sKVRIQ7yJitAGpJqV+uO0gAd
	UZJeOCdr9E35lgzPN3vM7Tk+oa6HeiSHBBzHWXcvaWEi5r6KWwAGHkfsQ=
X-Received: by 2002:a05:6830:2705:b0:862:a48e:24d7 with SMTP id 46e09a7af769-863f8a15c5dmr5030126a34.23.1796449779632;
        Fri, 04 Dec 2026 21:49:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm3931160a34.21.2026.12.04.21.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:49:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 22:49:30 -0700
Subject: [PATCH 4/5] mtd: docg3: return the requested spare bytes in the
 selected OOB mode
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
Message-Id: <20261204-submit-docg3-oob-fixes-v1-v1-4-ea0bf6c535ca@gmail.com>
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

An AUTO read of eight bytes should return the seven page-information
bytes and the final free byte. DiskOnChip G3 instead requires reads in
multiples of 16 and copies physical spare bytes, including ECC. PLACE
reads also apply the spare offset to the destination instead of the page.

Read the physical spare area into a local buffer. Keep the chip's read
and drain phases, including the NOPs issued by an empty phase. Copy
AUTO bytes from the free regions and PLACE or RAW bytes from the
requested physical offset. Apply the offset only to the first page and
reject unknown modes before accessing the chip.

Fixes: efa2ca73a7bc ("mtd: Add DiskOnChip G3 support")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 52 ++++++++++++++++++++++++++++++---------------
 1 file changed, 35 insertions(+), 17 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index 5c1d667c8f8b..c00693aba84a 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -852,6 +852,12 @@ static void calc_block_sector(loff_t from, int *block0, int *block1, int *page,
 		*ofs = 0;
 }
 
+static bool doc_oob_mode_valid(unsigned int mode)
+{
+	return mode == MTD_OPS_PLACE_OOB || mode == MTD_OPS_AUTO_OOB ||
+	       mode == MTD_OPS_RAW;
+}
+
 /**
  * doc_read_oob - Read out of band bytes from flash
  * @mtd: the device
@@ -871,6 +877,7 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 	u8 *oobbuf = ops->oobbuf;
 	u8 *buf = ops->datbuf;
 	size_t len, ooblen, nbdata, nboob;
+	unsigned int ooboffs = ops->ooboffs, oobavail = mtd_oobavail(mtd, ops);
 	u8 oob[DOC_LAYOUT_OOB_SIZE] __aligned(2);
 	u8 hwecc[DOC_ECC_BCH_SIZE], eccconf1;
 	struct mtd_ecc_stats old_stats;
@@ -885,12 +892,9 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 	else
 		ooblen = 0;
 
-	if (oobbuf && ops->mode == MTD_OPS_PLACE_OOB)
-		oobbuf += ops->ooboffs;
-
 	doc_dbg("doc_read_oob(from=%lld, mode=%d, data=(%p:%zu), oob=(%p:%zu))\n",
 		from, ops->mode, buf, len, oobbuf, ooblen);
-	if (ooblen % DOC_LAYOUT_OOB_SIZE)
+	if (!doc_oob_mode_valid(ops->mode) || (ooblen && ooboffs >= oobavail))
 		return -EINVAL;
 
 	ops->oobretlen = 0;
@@ -900,10 +904,12 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 	mutex_lock(&docg3->cascade->lock);
 	old_stats = mtd->ecc_stats;
 	while (ret >= 0 && (len > 0 || ooblen > 0)) {
+		unsigned int spare_len;
+
 		calc_block_sector(from - skip, &block0, &block1, &page, &ofs,
 			docg3->reliable);
 		nbdata = min_t(size_t, len, DOC_LAYOUT_PAGE_SIZE - skip);
-		nboob = min_t(size_t, ooblen, (size_t)DOC_LAYOUT_OOB_SIZE);
+		nboob = min_t(size_t, ooblen, oobavail - ooboffs);
 		ret = doc_read_page_prepare(docg3, block0, block1, page, ofs);
 		if (ret < 0)
 			goto out;
@@ -919,16 +925,16 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 		doc_read_page_getbytes(docg3,
 				       DOC_LAYOUT_PAGE_SIZE - nbdata - skip,
 				       NULL, 0, (skip + nbdata) % 2);
-		ret = doc_read_page_getbytes(docg3, nboob, oob, 0, 0);
-		if (ret < nboob)
-			goto err_in_read;
-		doc_read_page_getbytes(docg3, DOC_LAYOUT_OOB_SIZE - nboob,
-				       oob + nboob, 0, nboob % 2);
+		/* Both spare-area phases issue NOPs, even if one is empty. */
+		spare_len = nboob ? sizeof(oob) : 0;
+		doc_read_page_getbytes(docg3, spare_len, oob, 0, 0);
+		doc_read_page_getbytes(docg3, sizeof(oob) - spare_len,
+				       oob + spare_len, 0, 0);
 
 		doc_get_bch_hw_ecc(docg3, hwecc);
 		eccconf1 = doc_register_readb(docg3, DOC_ECCCONF1);
 
-		if (nboob >= DOC_LAYOUT_OOB_SIZE) {
+		if (nboob) {
 			doc_dbg("OOB - INFO: %*phC\n", 7, oob);
 			doc_dbg("OOB - HAMMING: %02x\n", oob[7]);
 			doc_dbg("OOB - BCH_ECC: %*phC\n", 7, oob + 8);
@@ -958,15 +964,28 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			}
 		}
 
-		if (nboob)
-			memcpy(oobbuf, oob, nboob);
+		if (nboob && ops->mode == MTD_OPS_AUTO_OOB) {
+			int err;
+
+			err = mtd_ooblayout_get_databytes(mtd, oobbuf, oob,
+							  ooboffs, nboob);
+			if (err) {
+				ret = err;
+				goto err_in_read;
+			}
+		} else if (nboob) {
+			memcpy(oobbuf, oob + ooboffs, nboob);
+		}
 		doc_read_page_finish(docg3);
 		ops->retlen += nbdata;
 		ops->oobretlen += nboob;
-		buf += nbdata;
-		oobbuf += nboob;
+		if (nbdata)
+			buf += nbdata;
+		if (nboob)
+			oobbuf += nboob;
 		len -= nbdata;
 		ooblen -= nboob;
+		ooboffs = 0;
 		from += DOC_LAYOUT_PAGE_SIZE;
 		skip = 0;
 	}
@@ -1316,8 +1335,7 @@ static bool doc_oob_write_valid(struct mtd_info *mtd, u64 to, struct mtd_oob_ops
 {
 	u32 avail = mtd_oobavail(mtd, ops);
 
-	if (ops->mode != MTD_OPS_PLACE_OOB && ops->mode != MTD_OPS_AUTO_OOB &&
-	    ops->mode != MTD_OPS_RAW)
+	if (!doc_oob_mode_valid(ops->mode))
 		return false;
 	if (to % DOC_LAYOUT_PAGE_SIZE || ops->len % DOC_LAYOUT_PAGE_SIZE ||
 	    (ops->ooblen && (ops->ooboffs || ops->ooblen % avail)))

-- 
2.53.0

