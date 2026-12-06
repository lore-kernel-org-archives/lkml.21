Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541050;
	b=B18n9xYLJRHYmHINDfq0BZGKS8GqycnaID/XGRrmN+QpwUvogQRX6REJJeDIOYntp7B+
	 pKu6aOAgusZAZaD/DGekftO/PqUl9rCupZoqdyOhO/6QNSFenFy3RM8JsvYjjNVg9Ddc5
	 W20H2/X7Ci/5oUKk3nNLpAYvGLhFiiRrFZOfSd692+pz5cADDGJPyCP7sevQJHWxpvU50
	 sg38GOrUZE3JgM7Rdn5GjX5pbtI7pszR+Yxim4+uN+MalRIPpVYv9e+X18LncOjoz1iSM
	 sYtlHrXKm+td5wzaHyd6zzsIGIvo/Vr9a3T8b5IJwIogD9evQ2DkpLoYue3SVF4gUJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IV2ree8FicoCivp8ZFL9NG6uw+eG1oqtYO5QeT4XHv8=;
	b=1lKtJwGfKd0MZEXHZ+ViyD59exzaS0ZZALZP34Zl2NNH+IjELy7nHIk9LM2BxJGDIt+F
	 1T4GwkYlUOwTxx3Dktl+18KjikYAi0Ih2JoCnRVXzLHhJGNqQd1BlgfX41F2Awg34W0Jq
	 bqLxKZqNzXFEsgXRYehmo71dXu5oM/RjdNS7orcyvzyB6sy4VmkgfMsnBb//97S/nQbLw
	 b3Qj9/nV+4UTNfJCKR10QZmV8w9hqTXkp0XCBWzyHBmfILzCV5BoZ8qTWodxGjla6CPyE
	 +ymGdVPZAd0WkJPAgJdGZafeKwUZgDdQtXKbrgVWbbcu75ALuqCZv2mkkwM5+FGKCwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SqBoznc/";
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82592606A33F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82592606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqBoznc/
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-845788309b4so1026304a34.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541049; x=1797145849; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IV2ree8FicoCivp8ZFL9NG6uw+eG1oqtYO5QeT4XHv8=;
        b=SqBoznc/CTuvdy9Kvs0HnOKqLJmsuazdtwIt9iXe4djI1i7g+WhaeO/LvmUNEgbVtj
         jHsQigA8LW6/i8tORRW87EYe3o5KbHcumjv+E41BllSBRWWUy9xsy92C6azSTK/+5p4r
         ApXwRzmJ44HUWqRXQo7XVSKZ+6RQe6NP7LBWtIAAYGkL46KblRQJcskMSyFbjaKku/A9
         4A5CXOOxBV/Bp9cL52m6RZ3r3QSfNIJ9SXnE2KBZBsTGgsUvCFkfR0VYxGdcPDkUQX+T
         H9zu2Weuig823xGuhgoJxMUIZ815oBCypC9oZ1mIKmUPg4IqVEpJ64qW/+mMCD12sR50
         Ic9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541049; x=1797145849;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IV2ree8FicoCivp8ZFL9NG6uw+eG1oqtYO5QeT4XHv8=;
        b=VZuTaNTZDS2BfgCKUo0r76FVdG21De6rwFhDCDiVW5wLPet4JeeAndj0DpxNFFFKRy
         kqis4ejPaaGrfFIrtWz8Cmq6M1Y18bqHQAc7EaFfyEMKEM3ezivtp2O6ADmmlELeL0fE
         4XW//x2i8EKkSb4cp61sVx6BZ1YZ1XJRWN+FG9XRXTKTNUUrCfGI5SA3ti4gTasoKwpN
         ylWlxdczIkz2v0qU8dG75LLztep5JF0ONwrDzz5wbHVtCiQAzy/fjaFMlahpVHVQRLSr
         Ih67puxNc63dymdlSpnzKQlJKUJELhSE6ZnHaUYuRv6isPooMs8qnkBkaM1RLnuURM5t
         gGjg==
X-Forwarded-Encrypted: i=1; AL+hErEOAJu5vqk/BCYq/s3T0BAnZ0GnA4rGMs2NNWkPZ6WMm3/qyNRyTYJ450JlKausGPXx6ra6l4aKSI6BXGg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xafGSmX7/yyzewAbi4omRIjVYX9dwV3NxkoQd4VRUHSXrKIwt
	DZBQNpYA31vHZ51TROpyqsdRruKlZNu8+SNlIEJnTiT9IipuadHJWGkU
X-Gm-Gg: AZFdTZfMGeYU+OGKwUDWdxZIna8gmUrzytjAUCslj8iblbIr5uP8IvDZ3HrDAuOOD3/
	tTH/CvoFO5GA+fJ0/K/cKlnXAXDrGFmpOrvQ0hoH1lwn2tZS4imVLHhwf2CA8rcKngHnz9nTh55
	rrdOuOLf11FxvKXOdneYXKgYJyhQmc2kJEuJbNRuk7iyZsvFjc5hRt505uvzlAPpjVRsQovx73c
	8haBcwjFrbcNCJidFfDTnzRP2Pp+4Mghvid1FZlOlgZmNbKoY49u2mDs3FLplI6y9XR4mQgaD0C
	hS8OzmyrDihRfJfJKUuRR8X+kqLiZNe9NO204I5m8zMvuoQMrZxyxPhOHMe+M9urK8BO9CeCn1r
	Z6oKzDfHe0K+qB3SvXx4//joyR9nGiE0dIk0QkxnnUXn2W5epM017YTUpDCjkIFJm1fS+EZmuZI
	XMrQ/G88dWxvmbr82OjxaDlrav82nqz1rKpPmuaFv2eoVZuC6/5dE0vuKQoax7qPeOBmSWPmA4W
	ZdEMlszZV4AgwXngj0dO7QIqiKgDCpPR78KFqBZH2ZK0VSnacprgWc9WiJnl9Tf4xsBPVTuJcU3
	jzGgDsH0vQmTCS2DMKjQptx2v54J0B8JASi8rKG6qsujHdim2FgvSkHoO6c0Z9IiL0o64Otnn4q
	HJX0va5QnVu3PfjKBVpKriyhpkHmfR8BaP/ei1hBsddoorDKIq0t4xD5/Cf4sOzEQlOUtSVpI3b
	tNWenSMlzTmtOvN30OmsOQw7uXu3Ag5LRod2CCH91iQYC960j1HupZ2w==
X-Received: by 2002:a05:6830:6412:b0:845:8d86:9f7a with SMTP id 46e09a7af769-863f898bf2amr7436103a34.10.1796541049576;
        Sat, 05 Dec 2026 23:10:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 00:10:37 -0700
Subject: [PATCH v2 4/5] mtd: docg3: return the requested spare bytes in the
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
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-4-3b0c523d750c@gmail.com>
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
index c9fdd84353d7..aa43f4b9862b 100644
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
@@ -1319,8 +1338,7 @@ static bool doc_oob_write_valid(struct mtd_info *mtd, u64 to, struct mtd_oob_ops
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

