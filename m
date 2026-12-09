Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800095;
	b=4msITfRrGaln5PXT11HZ2o5qNu2jBQEESMVi9t8h51NiNSjvPlodbQfYMlNhF5bJPRdZ
	 nJ2eenVptednl8tOUoe6Lw8bLtPNe8lroyjfamVGnggKYHzxWp7+pTecJe/6V0fyE8U7l
	 DyCjTuriK52m6SYjrUqDN/nLae1TGwZj/kjzLq3n/AZH09PdNQLyNeb7wblRfFZHkeL6o
	 uEx8dKowkE5j58ekOQl8b56fajXlemickXMlMVCQiWsA+M1hEWQhWL1htC82vFG2xHpa+
	 4C6VAvpz8PSz1WkcZbCwfeNGr9+xDV0QU8Kne2NHf6ejhHDzcdAiD+h9ME8dRVhsUgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LqUvHdq/CHwb9kC2QQtR8pg3T2f6r8Lz67bDR3eLwsY=;
	b=ypTjRzv1YfvG1RJWvXKOINDOD/NcfqJZxtct5NxnRtMozp6vWHnP28wIYaKvWJPgZQlH
	 lhpHnHKZMOW+MA92bizWYvkz3YS+vFewVow/STA08+dv76p7q/8vaGl4a1NnnOHFLMgmP
	 GFa78pVufM6JmhLb8swVWvdPYdDNDejkyW6iVg/t+6nA6Gxik4ttmAiDxgIg9ptV0wtKl
	 tu6QBVrK5TwGhPibWok8xxKCxsm0hmZnJ4CsPSsuIpGvaKk8h5UjUDIRULLQPKM8DgZX2
	 EUiU37/VG4JHyneeyHL5fHjmLKkHR1q1wGSBMH8brO67q8INEoOst4WRb88vf0TJzQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlPuDify;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19246606A688
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19246606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlPuDify
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8629ef8613aso242047a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800094; x=1797404894; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LqUvHdq/CHwb9kC2QQtR8pg3T2f6r8Lz67bDR3eLwsY=;
        b=jlPuDifyjeFE+0atNB26u7Me9qdOlZtGZamKRQgcsr14egP022Hro58RdjXLkLm+aE
         EmSUx7VQ0oMt1rGNBbu8oQ4QgKbuv+zZyeSp2QHgS8HQZC4w6+kv2uAu5akNHmg+YB5I
         PQbVp3l/Ayer0l5N0AfBIiM72zuXmYtYWfxu7L6vIVh7pYFxKU7kWy8c5IR9icsndiTy
         pn3HczCY7fIsZswCDsTd4n5JRVBS4PooqxYDDfOi7bX78fBUwYWDb8reepAgqgRjXzKx
         1ebR8dAoIphBSaa3AqTsAFJJNhT1H5Cegg6baY9dKeXBaXb1nJFrEakKLwZCgHCP0CNp
         rpbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800094; x=1797404894;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LqUvHdq/CHwb9kC2QQtR8pg3T2f6r8Lz67bDR3eLwsY=;
        b=0+RgP9CoxeQQd1iqXvTrxoA/hx3C1MHgepsOAfnxALpBHftCRx9HsqTFnrVFSadot5
         6+wBrpaEaT2qE6UbTJJU8agIEzWDBcd0Ld06A82UUPTwS8dJ7tcF5HzjJd48rK3eXUp0
         WfZpqTDain+4vO2Mn2uqyBUs2ojnNVimP+k+0YDDaFrIBgL22w481ZyXbIprmNfKPOWO
         /oo9pV1ABdHQq9FivTbLSTIRmrfTcssGxN0idzsgOC6L7FKXgERITeSQJIkikrQvvcjm
         KrAD5cdB4/iyVMa8BL4pE9ajlB9fqvit2sQUqYNWjX+GegO7rwTLPms4PaYjYHCrcf6T
         fugw==
X-Forwarded-Encrypted: i=1; AL+hErHV78aJeepCH0JWBveSSGy+CU16OHC107+wxyAvHYAg2OY9AKDgfPu3t6U4Xy2pWJs+q026YjF/RUhqciY=@vger.kernel.org
X-Gm-Message-State: APuU4Z85+19fdqNQ1cq3oC5g9f9MO9NxMty+NzFFg34Hngrz4rIqlyMK
	SympYHgocuds0Yf0Adg0149DTVkO020KrIuQPzPm7oLu4UmOBbGOIFzK
X-Gm-Gg: AZFdTZed4xcxoNt8VtadA8cmhXWAvep4ZimNddeYE1ZmqyiklQU2QtoEwfwvFsSpM3D
	0ECTMt6SIrW/TVJtRrUkqLTWLZq3OZeCPDInfXswYIqXV59Q5+AGtRxkgfMiDnpS3e5QKSMUjiA
	YGNM8J/ssmhHtu+FnwMJMt1gkNcCUkEw9rRuRqB5dl8rbPjZbhnskg2u986YYtVT2Sq4YJHeF0G
	hlGmthaPAJMRqKIa1khADkeirZIOIyJntrO9gAe0a3sCoyVZnLP+1JCnI4+kYkQgtCXIptq7ed+
	0U7Es5vSsRThYNiyKKzkOgbrqpw7O/9DliN9WTSGyC8cPiOM9x+mvInhlLrscY+FHxtJb1YQyA0
	XdzJTCDHZ8t0Oss1pADcQ75FTCMdxTutafWuSH9ClIAVaA2cN2DwdWPgfd7Gx4cKnRcf9ZEuyw8
	i40Ge+g20/fH2ZUkfxlp5zSXf2cg5X7OrCrFIBgqgzmUT0um4NnkVVuF2SChFAMDl0zA0uyC3nj
	O7A2O2+KKGRtySTZU+8pl1S/8+3HDAVvyBT/w1+a3Y735CZ+3ibq+eKiIETVjtU7zgblnYcH8hY
	tuED30/D4wqcXpfZRHI/EmmoYkLUfSSOxxQ7rfr8AFfMRr1facR4J2f43PirTR6RP7OpP2RwnHV
	ym465bb34+qV3HETWP4TaN3+QREzcPsrLF4fsayJyLZ0JdvDFhsGjh5oAqnRGewQenIOTeM3nu1
	Xp9s01K7y7MhjfxA8FW9HZNGxzJlJKn5eQlMF8I2bplw730z5Ljy0Yzys=
X-Received: by 2002:a05:6830:3e03:b0:862:b15e:243a with SMTP id 46e09a7af769-8643c3b02a7mr1285522a34.17.1796800094012;
        Tue, 08 Dec 2026 23:08:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9987f6sm1565149a34.25.2026.12.08.23.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:08:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 00:08:04 -0700
Subject: [PATCH v5 2/2] mtdchar: advance OOB-only requests past the pages
 they transfer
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v5-2-bc0f54822071@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

An OOB-only MEMREAD of more than erasesize bytes returns the spare areas
of its first pages again in place of later ones. Where OOB-only writes
can span pages, as on SPI-NAND, an OOB-only MEMWRITE of that size
programs its first pages again and never writes the spare areas of
later pages. Both ioctls report success.

The ioctls split a request into chunks of at most erasesize bytes per
buffer and advance the flash offset by the data bytes each chunk
transfers. An OOB-only request transfers no data, so every chunk starts
at the same page. With 2048-byte pages and 64 spare bytes, both 128 KiB
chunks of a 256 KiB MTD_OPS_RAW request at offset 0 cover pages 0-2047,
and pages 2048-4095 are never accessed.

Advance OOB-only requests by the pages whose spare areas each chunk
transferred, and end every chunk except the last on a page boundary, so
that the next chunk starts at the following page. MEMREAD advances a
private offset, so the start it returns to userspace still counts only
the data bytes.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 39 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index ad8d5cdb79e7..d8deb43aa27e 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -646,6 +646,7 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 			.datbuf = datbuf,
 			.oobbuf = oobbuf,
 		};
+		u32 oob_per_page = mtd_oobavail(mtd, &ops);
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized writes so that
@@ -665,6 +666,15 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		 */
 		adjust_oob_length(mtd, req.start, &ops);
 
+		/*
+		 * An OOB-only write advances by the pages whose OOB it wrote,
+		 * so end one that does not complete the request on a page
+		 * boundary. Leave modes without OOB bytes for mtd_write_oob()
+		 * to reject.
+		 */
+		if (!usr_data && ops.ooblen < req.ooblen && oob_per_page)
+			ops.ooblen = rounddown(ops.ooblen, oob_per_page);
+
 		if (copy_from_user(datbuf, usr_data, ops.len) ||
 		    copy_from_user(oobbuf, usr_oob, ops.ooblen)) {
 			ret = -EFAULT;
@@ -675,7 +685,10 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
-		req.start += ops.retlen;
+		if (usr_data)
+			req.start += ops.retlen;
+		else
+			req.start += (u64)(ops.oobretlen / oob_per_page) * mtd->writesize;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
@@ -699,7 +712,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	size_t datbuf_len, oobbuf_len;
 	size_t orig_len, orig_ooblen;
 	int ret = 0;
-	u64 end;
+	u64 end, from;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
@@ -749,6 +762,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
+	from = req.start;
 	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
 		struct mtd_req_stats stats = {};
 		struct mtd_oob_ops ops = {
@@ -759,6 +773,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			.oobbuf = oobbuf,
 			.stats = &stats,
 		};
+		u32 oob_per_page = mtd_oobavail(mtd, &ops);
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized reads so that the
@@ -768,12 +783,21 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		 * multiple mtd_read_oob() calls to be completed.
 		 */
 		if (ops.len == mtd->erasesize)
-			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
+			ops.len -= mtd_mod_by_ws(from + ops.len, mtd);
 
 		if (ops.len < req.len)
-			adjust_oob_length(mtd, req.start, &ops);
+			adjust_oob_length(mtd, from, &ops);
+
+		/*
+		 * An OOB-only read advances by the pages whose OOB it read,
+		 * so end one that does not complete the request on a page
+		 * boundary. Leave modes without OOB bytes for mtd_read_oob()
+		 * to reject.
+		 */
+		if (!usr_data && ops.ooblen < req.ooblen && oob_per_page)
+			ops.ooblen = rounddown(ops.ooblen, oob_per_page);
 
-		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
+		ret = mtd_read_oob(mtd, (loff_t)from, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=
 			stats.uncorrectable_errors;
@@ -790,6 +814,11 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			break;
 		}
 
+		if (usr_data)
+			from += ops.retlen;
+		else
+			from += (u64)(ops.oobretlen / oob_per_page) * mtd->writesize;
+
 		req.start += ops.retlen;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;

-- 
2.53.0

