Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425333;
	b=ovYA/ihgeTGj3T8M/mM0YFI/xNUNOvOC646555v3TxLrn3TR5UK/PeLIRCIeAem5A773
	 lVnuiWM+061itolMZJ8vEYpSZv3DpSUfLrk67Qa9KcYW5PGJ3Xe8qHIPUZAQVg5/n2Pzg
	 ATd6YhmFMDu1r7a87rb6ztJ6BO/JhsOr0onHhJ6L2AaPkSAe/uim5RhQdqFVlhgBIfv84
	 Hyn0+owF3I6PG/WymWiUFDJmagmeD/4l9fdRnEBtECB0Z0fQPedNFLbpWlQOKxwue6EqD
	 59jR5V+IXbKe2edCnsaPpWz9m1yaOv0KHobsNRy1pt3NsihAS0NMhJfl9DK6rFD7mOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kqDsz6EmTXxdXIR+OBhaPb9Xes0uqNZc5DffNYMgpsc=;
	b=JVfZvxzAIdbZj+GR+xc7kh3BxAeuqA5Umnl0bowKgqNuVlLrUHLcWpFKzm2O0l9Z5Dv+
	 qPxzY24yBRT78HvwHfNBEBpHvUsSVXA1IXXyYp53qpp+/L2GkNCP57Utgm+c6go+9Ys1z
	 MD2ykoWr8aoCHjGtH4eDOMMK9wgZbh60WSBpY98MUoD0bFeI3b6PCSJdkVhfzyPhYZe51
	 BLBIoG3cJ9ECqv84cMTVskTgsYBfcwUuOpb+aLXA700a9853vlGdWX8Oa/ds8j8ERNwnh
	 245LVUuYEMzUVBoub3wrthEV/OPb638TRXg4ZX3cutFYGZFfX9oIXdpV+nhxaURG+PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOuvAS7o;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3ED606A680
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D3ED606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOuvAS7o
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71ad1db7e31so1572233eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425330; x=1797030130; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqDsz6EmTXxdXIR+OBhaPb9Xes0uqNZc5DffNYMgpsc=;
        b=yOuvAS7o9sZwKm6eWjN9CHc2IjR2L51i0ESpYWLLQX81ikqcWmtF4usxMxXYAQplu2
         zQiAi/0fVwA8dnaerAkD2SeyvXgAdlcemcga+OlHyH+HKS1TyveRj4KWnKupcqkAvly9
         B3pNQ5p8pv+dxDydcbdkazOlLoSEwYYnLfSKbsjFKQZZggWJioWIeWSjyJnBLCu6nzs/
         aNTPpiMLXaxVdUbk41Y4R+Ltlt3gIFxvPliHq59A/odamBdj+sgbPRBUavy5/F++fYOI
         ErQuMqRQxCyUsQlHgzEHKlYufNiY9M51SnabkuOR8JUjy0ZbVeGE2TPd9q/RW5HF6tTD
         9jGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425330; x=1797030130;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kqDsz6EmTXxdXIR+OBhaPb9Xes0uqNZc5DffNYMgpsc=;
        b=YZ8gHrZyCLKfOUpoXVEoEEN73DW573fi22wqQgF8sgBYiiKWRPftM1MDnc4mxKSYGO
         r1TfjTFs0Q24HzD2f71wSvkxuyjb96kfPaIjdvzLq+N+EeZQeB8xOQTXtOVaUYCpzNX8
         Lhl7lgoknospapIx3YZ1OO48PmTi//u5jAOnNd+6/Rjlq4JDoP0qBNNZw+Ke4sJQW3xI
         dDe3xYMok3NKoh+jll5mIq9RBp57UeFRT/6K/OfmT43fqMVmLR8c1EyY9CB3nPhG6odg
         fEu/v5WbSs4vVdsCxcAxAETmTuViSo6aATd5VlSve2ICwTthv3AlHta8GQkILNJHGHiZ
         vXrw==
X-Forwarded-Encrypted: i=1; AL+hErGFHd5/cOviKDp3b0fYmt+shvvzuhEZgbPAJzHfuwka2GIF+MeRcoioBButCzYebhxRqwx49QyipqXUuzE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+9+i7FmVRc53S1mph/AdzB4q2GktcalL9SgVkrp7lPQR4Dhf7
	MNyAb+E4NzeZz5OD4mAVkO//1LgerzyzJXHTNV70cFi7LypFXXcmwlap
X-Gm-Gg: AZFdTZcMD3fMxaWgj1vzvHAcrYudLm8Ztgpa7bF64t3FVS3RF5zH4maAOuCHLKF0Lsy
	pRFv6GHD0b2OV7G0zCBjd4ksaT37wiPigelogpk8WRotT6eFssOt28uMR/hRcPgAgNqFsyzSONM
	0KkA3Ry+AgRwXWgsIS5KLI8MWTHHB8JAajSMKY8Fx/zg+zdReYoBWXYrGb2qLU/ABWg0a1kOpgU
	+sErs1bXslOy1eJW01nrtrqCN6CQp6CBuW4ftZfR+0sKDzrTOfC5NJLd2dTgRWfxFBc3f6qpJp9
	UcRIz4vv1KxLnbImEctOn/FyUm/6D/3VIJ7iVdQ7uH0daJc4rDnfqIf8Gtf5p+NYpRS03N0f84t
	LL0n4GSJTaoGPI+y1Wwxg7b/fU0JLdfO3D0zcJymni6cS7F2QbtvE7Zy2Da7NDkeznmVv7NSytR
	57P8k474BKPvVTL1LS/NPvrJLmxMCwdjcwu0TjNhh6Ul8X4kK8cP21MuxXUEw90oHVkaWJ1EtcV
	bwqkwO/a7q9lwl1xDsD1pgSTsXbLzJCxLDcyAk9x2UodI0U7icl1Sq807y6V8wJE/hCkHBTx0BP
	TL31mI2xXPfJTJaRH++Wk6gvoF4N82rRNFu8RWaXcV++r5gJiDCMs2r6FQAeM36V6ykpDEdWJCl
	isYFRsjkL5qZwStZsRQeFMBgbw7anrGL2+qKLcpkXMH5381fAJMtkIaFKbQukop+7fFtG51hOJm
	B8u6Omj1vdHNpsImKqBph/FJ8u0VyPOhseRp8lNxlekvgfkiQuEBCvjA==
X-Received: by 2002:a05:6820:2904:b0:71a:ee96:b2dd with SMTP id 006d021491bc7-71bdf734501mr5517305eaf.51.1796425329543;
        Fri, 04 Dec 2026 15:02:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3651726eaf.3.2026.12.04.15.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:02:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 16:02:00 -0700
Subject: [PATCH v3 3/4] mtdchar: keep OOB chunks aligned with their data
 pages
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
Message-Id: <20261204-submit-mtdchar-page-chunking-v1-v3-3-2f36958a6e8d@gmail.com>
References: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
In-Reply-To: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

MEMREAD and MEMWRITE advance the flash address by the data bytes
transferred. OOB-only operations transfer no data, so another buffer-sized
chunk starts at the same address and repeats pages.

Advance OOB-only requests by the number of pages transferred. Round
non-final OOB chunks down to whole pages so the next call starts at the
next page, rather than repeating a partially consumed page. Allow the
buffer to hold at least one page of OOB and reject requests when the
selected mode has no OOB capacity.

When OOB is the limiting buffer, also cap the data chunk to those same
pages. Otherwise a combined request can exhaust its data before all OOB
has been transferred.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 53 +++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 47 insertions(+), 6 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 25c59cc7f097..454ec3ec0c98 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -589,6 +589,30 @@ static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 	ops->ooblen = min_t(u64, ops->ooblen, pages * oob_per_page);
 }
 
+static int mtdchar_adjust_io_lengths(struct mtd_info *mtd, uint64_t start,
+				     struct mtd_oob_ops *ops, uint64_t remaining_oob)
+{
+	u32 oob_per_page = mtd_oobavail(mtd, ops);
+	u64 len;
+
+	if (!ops->ooblen)
+		return 0;
+	if (!oob_per_page)
+		return -EINVAL;
+
+	if (ops->ooblen < remaining_oob) {
+		/* Keep a page's OOB together when another chunk follows. */
+		ops->ooblen = rounddown(ops->ooblen, oob_per_page);
+		if (ops->len) {
+			len = (u64)(ops->ooblen / oob_per_page) * mtd->writesize;
+			len -= mtd_mod_by_ws(start, mtd);
+			ops->len = min_t(u64, ops->len, len);
+		}
+	}
+
+	return 0;
+}
+
 static noinline_for_stack int
 mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 {
@@ -628,7 +652,8 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 			return -ENOMEM;
 	}
 
-	oobbuf_len = min_t(size_t, req.ooblen, mtd->erasesize);
+	oobbuf_len = min_t(size_t, req.ooblen,
+			   max(mtd->erasesize, mtd->oobsize));
 	if (oobbuf_len > 0) {
 		oobbuf = kvmalloc(oobbuf_len, GFP_KERNEL);
 		if (!oobbuf) {
@@ -648,13 +673,17 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized writes so that
-		 * the write ends on an eraseblock boundary.  This is necessary
+		 * the write ends on a page boundary.  This is necessary
 		 * for adjust_oob_length() to properly handle non-page-aligned
 		 * writes.
 		 */
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		ret = mtdchar_adjust_io_lengths(mtd, req.start, &ops, req.ooblen);
+		if (ret)
+			break;
+
 		/*
 		 * For writes which are not OOB-only, adjust the amount of OOB
 		 * data written according to the number of data pages written.
@@ -674,7 +703,11 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
-		req.start += ops.retlen;
+		if (usr_data)
+			req.start += ops.retlen;
+		else
+			req.start += (u64)(ops.oobretlen / mtd_oobavail(mtd, &ops)) *
+				     mtd->writesize;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
@@ -739,7 +772,8 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
-	oobbuf_len = min_t(size_t, req.ooblen, mtd->erasesize);
+	oobbuf_len = min_t(size_t, req.ooblen,
+			   max(mtd->erasesize, mtd->oobsize));
 	if (oobbuf_len > 0) {
 		oobbuf = kvmalloc(oobbuf_len, GFP_KERNEL);
 		if (!oobbuf) {
@@ -761,7 +795,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized reads so that the
-		 * read ends on an eraseblock boundary.  This is necessary in
+		 * read ends on a page boundary.  This is necessary in
 		 * order to prevent OOB data for some pages from being
 		 * duplicated in the output of non-page-aligned reads requiring
 		 * multiple mtd_read_oob() calls to be completed.
@@ -769,6 +803,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		ret = mtdchar_adjust_io_lengths(mtd, req.start, &ops, req.ooblen);
+		if (ret)
+			break;
 		if (ops.len < req.len)
 			adjust_oob_length(mtd, req.start, &ops);
 
@@ -789,7 +826,11 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			break;
 		}
 
-		req.start += ops.retlen;
+		if (usr_data)
+			req.start += ops.retlen;
+		else
+			req.start += (u64)(ops.oobretlen / mtd_oobavail(mtd, &ops)) *
+				     mtd->writesize;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 

-- 
2.53.0

