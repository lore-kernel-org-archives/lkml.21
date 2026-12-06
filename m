Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551159;
	b=d8uUkdcl2UpC7QcrA4lCGoRBVsYfRODNmUauM8WOseKNrFgt9aDaS7YdAOkxYLxksFk1
	 T7O6e7766W74aLf1ZosdiqMRcKEenkZhUcIswcX1qu7EU3zW3l2ouJ164unB+NdCSGToq
	 mRFvK/+St9+32ydH7ilgKa+tMzma+NGsxqDlJS/Mmyueb3ArpRgr+zy/yOKLFo6n/YE0X
	 EBNIbQH9iBDuM+M98v9Tw8GcyajnGCDlvlyH2tMaMLQSmk2m4gZaBtzFv8sQPoaR/wxbn
	 h1D5ZU9oTm3D6hRhZaigAuYgDKCsvM2dteeF4FDPMgIlk8mPzs8DHX54Whw6fr2Axpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UQITcRQs1Sikxs7YjmLjObix7000ODQ6FmhJSRaOK5s=;
	b=I/UecGE8m+XSmCaKp0Xe3ldV3peDMmsPTFiRegyg1FcE92wNzk5WKDsLVNm8zA06TFQZ
	 BhZAKbXgM30usrVqb5pWCcMOGjVPnQmi90XYUOfjSX0nPhJbMmi0MjuVzejoG9kRBmQZ0
	 pkNYKafXqctcK7LP4kTYC+O65l244Iq9VvamB+Fenr3/Zk3zzDUfYeLjRz+RSqby147mA
	 J6C2jCnwCJKDH3sPQEPMq0Bui+Tc+yMCeTy5zCe54eX6guldbmz3e9Pk4wro6gu7U9loC
	 U0puefHmqTWZqDMXpuWWI7UY7MfwiZC0RNIABjRA9LpU9SGL+/zfJ+IfbrfBMPKg09A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sX6w4Q+1;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2F6606A69F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 09:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2F6606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sX6w4Q+1
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8633b750a19so1297706a34.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551156; x=1797155956; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQITcRQs1Sikxs7YjmLjObix7000ODQ6FmhJSRaOK5s=;
        b=sX6w4Q+1EZuAWbw5vUOCf0segqWw0ZIb0wu/0NsWosmi7A4G1NEFbpWPMDz6HPksva
         0eNsHzUpa13+JcEdRjRo3/Uwgfv7gv6Q/TuMQfAjoTjfruX1PbjDT39QP7CRCeWRmKk0
         WVO1roGoD+jtwwEGJ4RPUcLpNNay4wIBvUaZRq262LXh3DlC6S0MC9/hHJtiP/mJr6fB
         cfo3DQx6SGiZ1PGYiu/71qHyYfTHE5Mr20iNtbmh+gptF3Vyo7UpJbW3/Oe5vefGd04y
         oGzQgxLLbux3ZL6J70rSQhUrbUPS8snnH7/G4eVG1pjMUom7qeV+QoS65Pe7KKMO3dOh
         kP4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551156; x=1797155956;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQITcRQs1Sikxs7YjmLjObix7000ODQ6FmhJSRaOK5s=;
        b=U66snQSKFbcQF9ZLDIv8d1UPJ0kBpde3hM5aKeijFL/rLonVKNMVF0uG32fWFUdIJu
         IviBBPMGnTCbLFvZL3PQ0AvxXsYKNMTT7AVl+pLedfs1zXwXjJbLyEk9sni49NoI7Wyz
         Cho/ixNwlQ6SykUgFNzaHS3gosd1iO9uBBQ+ychJkPVgOAiGabL3zuKQx8FSpakHvcRw
         ZQq6pxSxzVPDQGBr/fwHypoexq7C5I/yYrHZm01MYN08M+OUGvZOJm3SlCVA9JOPtZkl
         YTcUpAyC5xo1U7InHhebEhDuK/NlG/OAASZVJ9ZrSC/p2UcU441oMjAHEj9RFrWOF4HS
         mv+Q==
X-Forwarded-Encrypted: i=1; AL+hErFGr4vc4bmxvJslPuVnLj/x88pimts9eA96Uc5+r/mpPZ5yIjX0gQpr0jLBHOD32LBP6aGYj6VIfu6AH5c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lFMawBvVtDFsXV30rw6ti7hwiuZB3s+81cs8Rxna7QEJnrYjE
	tFgdcPOtZGc2p+BDWWYI7VJqrdTawVPOiJCyo80dEXCuX7pdnObXmsap
X-Gm-Gg: AZFdTZc+oOd4f/rVXI5GoFT0YnR89xjC3U7lZSGnIujEnQOyeA0QYguEdGLm/AnyROe
	u1K+MVsbcfmv64oH7ieuMV8vD2r4ZmyBDM5W6Y5cwO2SfSd9uspZMLT3BcAuw/UXo/VDW9OfRSL
	1iqB7ZKacFNnNRRDHmX+rf3BlsDIvpBEz4Pg00UN9jhgzSBVXXUuNdz1YvXVUwYYgolPoVQAjdo
	AEDaR0gSyWdjY2av/fEtLM0eY+U1Di4AgNVQppmKiFhJOPSIaHXZha3oTKO5Zhu0ouDVp7gpbtX
	5rnDfcFTmoR5CTpzjxzWJW/34GAJbxZzAdTitcOkr45Fm9BJPUzq0F2SvVZgcNKE/Wo3U5HB0MN
	Lp2vowTHmwkExuEhu47hueK5wec36yru3iuLRM2z6vpx0JLvjiBxBq5CcBJjnHtqRfc0yRpsV0t
	VrGgVUHSN0sMDVe3SeREsj8MdmQpHjRIPjUXp/WdSrjT+NyAcHI1Z5g6SA3gp/pQTjnu2UJCcjt
	/VP6Rm5mvRxDXJw2MD2jWIG6EgqBYDmFwk7n1lsTefjBswVU+91CJJ4pD4lUzSzb1ZneiLUbBa7
	iuHDaTy0ZZKpICj2PLqdcSkEGaEwrIoXmQeq0aDkzQ+NqML3JMjiAHYAgiLvZUvpeVqsUBV5qms
	KqduKvi0hbDcYrBpG10R2M37oZfNeUslYLuSwTJ/G4A/Dj7p/8+ep9j/sRWY7QwGo8Q8vb/pU1x
	HAKrJUe/X4hMFn13wRpgwuO53I6eQUC56UPBjNzlgKdmwy6hrAUfl2yC0=
X-Received: by 2002:a05:6830:448e:b0:823:e626:2764 with SMTP id 46e09a7af769-863f89a1b5emr6653802a34.5.1796551156445;
        Sun, 06 Dec 2026 01:59:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:49 -0700
Subject: [PATCH v4 4/9] mtdchar: check each member before splitting
 MEMWRITE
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
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-4-5b23c7487d38@gmail.com>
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

A MEMWRITE can program a writable member before reaching a read-only
one and returning -EROFS. On DiskOnChip G3, a partial last spare area
can likewise fail after an earlier page has been programmed. An OOB-only
call on that device stages spare bytes for a separate data write; it
cannot complete the OOB tail of a combined request.

Walk the entire request before the first write. Use each member's
writability and let the backing driver check its part of the request
without performing I/O. Reuse the DiskOnChip G3 write check and allow
staging only for a standalone OOB-only request on that device.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 11 ++++++++++
 drivers/mtd/mtdchar.c       | 22 +++++++++++---------
 drivers/mtd/mtdcore.c       | 49 +++++++++++++++++++++++++++++++--------------
 drivers/mtd/mtdcore.h       | 11 ++++++++--
 include/linux/mtd/mtd.h     |  5 +++++
 5 files changed, 71 insertions(+), 27 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index 4b2d635616ec..6bef2f7bbcea 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -1352,6 +1352,16 @@ static bool doc_oob_write_valid(struct mtd_info *mtd, u64 to, struct mtd_oob_ops
 	return ops->ooblen / avail <= ops->len / DOC_LAYOUT_PAGE_SIZE;
 }
 
+static int doc_check_oob_write(struct mtd_info *mtd, u64 to,
+			       struct mtd_oob_ops *ops, bool standalone_oob)
+{
+	/* Staging spare bytes is only valid as a separate one-page request. */
+	if ((!ops->len && !standalone_oob) || !doc_oob_write_valid(mtd, to, ops))
+		return -EINVAL;
+
+	return 0;
+}
+
 /**
  * doc_backup_oob - Backup OOB into docg3 structure
  * @mtd: flash device
@@ -1775,6 +1785,7 @@ static int __init doc_set_driver_info(int chip_id, struct mtd_info *mtd)
 	mtd->_erase = doc_erase;
 	mtd->_read_oob = doc_read_oob;
 	mtd->_write_oob = doc_write_oob;
+	mtd->master.check_oob_write = doc_check_oob_write;
 	mtd->_block_isbad = doc_block_isbad;
 	mtd_set_ooblayout(mtd, &nand_ooblayout_docg3_ops);
 	mtd->oobavail = 8;
diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index a702a3a977ab..2ea54fa33cd2 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -573,13 +573,15 @@ static int mtdchar_blkpg_ioctl(struct mtd_info *mtd,
 	}
 }
 
-static bool mtdchar_req_valid(struct mtd_info *mtd, u64 start, u64 len,
-			      size_t ooblen, unsigned int mode)
+static int mtdchar_check_req(struct mtd_info *mtd, u64 start, u64 len,
+			     size_t ooblen, unsigned int mode, bool write)
 {
-	struct mtd_oob_ops ops = { .mode = mode, .ooblen = ooblen };
+	struct mtd_oob_ops ops = { .mode = mode, .len = len, .ooblen = ooblen };
 
-	return start <= mtd->size && len <= mtd->size - start &&
-	       mtd_oob_range_valid(mtd, start, &ops);
+	if (start > mtd->size || len > mtd->size - start)
+		return -EINVAL;
+
+	return mtd_check_oob_range(mtd, start, &ops, write);
 }
 
 static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
@@ -626,8 +628,9 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (!mtdchar_req_valid(mtd, req.start, req.len, req.ooblen, req.mode))
-		return -EINVAL;
+	ret = mtdchar_check_req(mtd, req.start, req.len, req.ooblen, req.mode, true);
+	if (ret)
+		return ret;
 
 	datbuf_len = min_t(size_t, req.len, mtd->erasesize);
 	if (datbuf_len > 0) {
@@ -732,10 +735,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (!mtdchar_req_valid(mtd, req.start, req.len, req.ooblen, req.mode)) {
-		ret = -EINVAL;
+	ret = mtdchar_check_req(mtd, req.start, req.len, req.ooblen, req.mode, false);
+	if (ret)
 		goto out;
-	}
 
 	datbuf_len = min_t(size_t, req.len, mtd->erasesize);
 	if (datbuf_len > 0) {
diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index af509dbf1f6c..a61f84ed19fd 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -1650,23 +1650,45 @@ int mtd_panic_write(struct mtd_info *mtd, loff_t to, size_t len, size_t *retlen,
 }
 EXPORT_SYMBOL_GPL(mtd_panic_write);
 
-bool mtd_oob_range_valid(struct mtd_info *mtd, u64 start, struct mtd_oob_ops *ops)
+int mtd_check_oob_range(struct mtd_info *mtd, u64 start, struct mtd_oob_ops *ops,
+			bool check_write)
 {
-	struct mtd_oob_ops left = *ops;
+	struct mtd_oob_ops part = { .mode = ops->mode, .ooboffs = ops->ooboffs };
+	size_t data = check_write ? ops->len : 0, oob = ops->ooblen;
 
-	while (left.ooblen) {
+	while (data || oob) {
 		struct mtd_oob_span span = mtd_oob_span(mtd, start);
-		size_t n = mtd_oob_span_len(&span, &left);
 
-		if (n == left.ooblen)
-			break;
-		if (!n || mtd_oob_page_offset(span.mtd, span.start + span.len))
-			return false;
+		if (!span.len)
+			return -EINVAL;
+		if (check_write && !span.writable)
+			return -EROFS;
+		part.len = min_t(u64, data, span.len);
+		part.ooblen = oob;
+		part.ooblen = mtd_oob_span_len(&span, &part);
+		if (part.ooblen < oob &&
+		    (!part.ooblen || mtd_oob_page_offset(span.mtd, span.start + span.len)))
+			return -EINVAL;
+		if (check_write) {
+			struct mtd_info *master = mtd_get_master(span.mtd);
+			bool standalone = !ops->len && part.ooblen == ops->ooblen;
+
+			if (master->master.check_oob_write) {
+				u64 to = mtd_get_master_ofs(span.mtd, span.start);
+				int ret;
+
+				ret = master->master.check_oob_write(master, to, &part,
+								     standalone);
+				if (ret)
+					return ret;
+			}
+		}
+		data -= part.len;
+		oob -= part.ooblen;
 		start += span.len;
-		left.ooblen -= n;
-		left.ooboffs = 0;
+		part.ooboffs = 0;
 	}
-	return true;
+	return 0;
 }
 
 static int mtd_check_oob_ops(struct mtd_info *mtd, loff_t offs,
@@ -1686,10 +1708,7 @@ static int mtd_check_oob_ops(struct mtd_info *mtd, loff_t offs,
 	if (offs < 0 || offs + ops->len > mtd->size)
 		return -EINVAL;
 
-	if (!mtd_oob_range_valid(mtd, offs, ops))
-		return -EINVAL;
-
-	return 0;
+	return mtd_check_oob_range(mtd, offs, ops, false);
 }
 
 static int mtd_read_oob_std(struct mtd_info *mtd, loff_t from,
diff --git a/drivers/mtd/mtdcore.h b/drivers/mtd/mtdcore.h
index c25b2e25cfdf..5d3600a8abac 100644
--- a/drivers/mtd/mtdcore.h
+++ b/drivers/mtd/mtdcore.h
@@ -10,7 +10,8 @@ int del_mtd_device(struct mtd_info *mtd);
 int add_mtd_partitions(struct mtd_info *, const struct mtd_partition *, int);
 int del_mtd_partitions(struct mtd_info *);
 void release_mtd_partition(struct mtd_info *mtd);
-bool mtd_oob_range_valid(struct mtd_info *mtd, u64 start, struct mtd_oob_ops *ops);
+int mtd_check_oob_range(struct mtd_info *mtd, u64 start, struct mtd_oob_ops *ops,
+			bool check_write);
 
 static inline u32 mtd_oob_page_offset(struct mtd_info *mtd, u64 addr)
 {
@@ -26,23 +27,29 @@ struct mtd_oob_span {
 	struct mtd_info *mtd;
 	u64 start;
 	u64 len;
+	bool writable;
 };
 
 static inline struct mtd_oob_span mtd_oob_span(struct mtd_info *mtd, u64 start)
 {
 	struct mtd_info *master = mtd_get_master(mtd);
 	u64 len = start < mtd->size ? mtd->size - start : 0;
+	u32 flags = mtd->flags;
 
 	while (len && master->master.oob_device) {
 		start = mtd_get_master_ofs(mtd, start);
 		mtd = master->master.oob_device(master, &start);
 		if (!mtd)
 			return (struct mtd_oob_span){};
+		flags &= mtd->flags;
 		len = min_t(u64, len, mtd->size - start);
 		master = mtd_get_master(mtd);
 	}
 
-	return (struct mtd_oob_span){ .mtd = mtd, .start = start, .len = len };
+	return (struct mtd_oob_span){
+		.mtd = mtd, .start = start, .len = len,
+		.writable = flags & MTD_WRITEABLE,
+	};
 }
 
 /* Number of requested spare bytes addressable before the end of the span. */
diff --git a/include/linux/mtd/mtd.h b/include/linux/mtd/mtd.h
index 6dda43f1b56a..2992bbe59b89 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -224,6 +224,9 @@ struct mtd_part {
  *		     not only the master partition list, but also all
  *		     sub-partitions.
  * @suspended: set to 1 when the device is suspended, 0 otherwise
+ * @check_oob_write: check a write's mode and geometry without performing I/O;
+ *	return 0 or a negative errno. standalone_oob means the entire request
+ *	is OOB-only on this device.
  * @oob_device: find the member of a composite MTD and translate its data offset
  *
  * This struct is embedded in mtd_info and contains master-specific
@@ -234,6 +237,8 @@ struct mtd_master {
 	struct mutex partitions_lock;
 	struct mutex chrdev_lock;
 	unsigned int suspended : 1;
+	int (*check_oob_write)(struct mtd_info *mtd, u64 to,
+			       struct mtd_oob_ops *ops, bool standalone_oob);
 	struct mtd_info *(*oob_device)(struct mtd_info *mtd, u64 *start);
 };
 

-- 
2.53.0

