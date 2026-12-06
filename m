Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551156;
	b=f+dlFsHe8emWdhCvGGMC3N+3OpJw+X3f/3oTDrSkYerMHHFlhaehbEQIcxnJPkrqEqK1
	 dpJG+0FIEaiz/qdvzecdnBHUK8lVvZzGUtB+4yOhVh8myFGdBWQ1/jp4JuyQr1FgVNt8p
	 C0i4amAB4zOoOnqypezvFru+tpyX3OiZBlvnuT0E7HZ9GL8CT5NrTelAorluP7rh1gar3
	 XTfmuKpsZgYEIr+BlyXEB9I8X4IfMm1SbqN9qAFB1/sPnoxx5ilIt2CLdMTIsTp1cr6UK
	 oKFeYn89JrQ5bKTJq5kJJA4girRhBGAsl7BK30yWQv5OIGLSlHYeYf1qXTYNqTl8SFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pYOqMDkwvPdiQMimGqAD20zR43hBSnnTUcSJkAuROIU=;
	b=w3VGYfC+OG7cevb4KDjsfmqlIzVdDUS0E67tLJqrBOrnGEum91HKSon3X4zrOB2fu1I6
	 L3xk+yrvi9aPFDwIJ0fqIPN40Bdjoo3jGcorfAx1zg+8ge4eaJodS6YEBUSHwvJhAaUnB
	 DddaVVKxIiOka9m5YpBTaqeqC4TQ5Eme+LUw0YI2qfgXx3qcUedpNaN2IA9Y4Fez8lZ7k
	 +eFC343NQrutrbicTH8smgYOQ3KLh+0Z10E6otWqUcXwVK9fMUl+5pb/lauBKBWk567H8
	 wLXwHcFf07jDrZ1BXBWFozSjorxu4eAXIhjh3cE5tjrtM2ou97esGsYKyruYext7eKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KPotTk4N;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AE2606A684
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 09:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5AE2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KPotTk4N
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71ad5f20016so1421193eaf.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551154; x=1797155954; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pYOqMDkwvPdiQMimGqAD20zR43hBSnnTUcSJkAuROIU=;
        b=KPotTk4NuHIVW9cEBe+mlBobEpRvODFTGf8DRcsJVfcoDbr8tCqkXkNbazHvkKDiF6
         ca6C4U4VCaHlJ4wcEeoPLuFm77dxUyzyzePAiXdFGXuPidEOjc+gZJsuzGcEHeD2hTWG
         iePTMn2JvunQj7D0Z5bov6E/BmEIH+kQY4eCy8HmiILrzUAti6nHd2pDnEQclOnk+sTO
         OdUl8p+1kVA7z3132KnXQdyGCWl8EE8PV4rZ27wRBhE+pRPXLby/Mfp3XgAHRsHnPdKE
         lmayM21PkZMQP6bnzd9ouN82udcKkM7G2YRhccuuCKHyiN3JIb24tPpbgUwesxQypzEO
         aKGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551154; x=1797155954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYOqMDkwvPdiQMimGqAD20zR43hBSnnTUcSJkAuROIU=;
        b=fJ6/gd4q5Pq/ulq/yz7rTpYRVOFZA2d2g7d8o5GqxwlfyaEGdRqjhmXyvcHS+er+ew
         9//5/sQSawPEpzUW8+8z5kLgNidjyWJ/ij64agUyUesDXUn6TCJjl7dzZQq/9/vKUqAW
         u4f/QWJCy6wlXT+LyCoUDjm08CaekMgRgo3atUl9ZOVumxUzBRjP2oSmKCGAlLmOjeGM
         4jbZtkejkkzAjq2frCyRyAa28C1oVVhfvm7pX2vEe6qWFbFRAoTyBrdLWzR3l3RhdHvA
         HFQUEtisBjT22DRJbsDZt9TbazppNZSXCGmhj8whR2nUKGODupEtjBtpa1LnVZ1i58bA
         +tjA==
X-Forwarded-Encrypted: i=1; AL+hErH9H9+ZyQtf7jvCUYm/+MqmTjzduNe1zvKKZaXSMaMsTuzBL6GMv4msmt0ms4k/IJz5vDjANEUc49KLRR4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1P7FFTLqWf9zB4Yf/hMTbkQ1Xh9dQ8OOvp+zC3HBtOSCz+GRf
	OPlj194XThcxmC8l8GZ0NFWXYyjd23vk+VoCvTBLenWGLdrgm0gQepyM
X-Gm-Gg: AZFdTZdUb+7Uh0wskm98DLETwnTBuZr4gY7xSTB054txSLFLRJfb4G8/NhZEsJeqzw8
	sCzPLu/GFvsABzlJsV5b+ZFhiDu+cMU1Ze4dxpQAt9jvZUxa3YQ0h5Du8NM5xkE2m3g4TNl4L7e
	gv3wvYYNdZatU/HJyHJwYRRF7RnU+4R3q8DBwYXVptOoNxGQ9WFnZ+iywrFVVO5Qwy8fE7Ek2nm
	bfvTo7vVRvffRXi+DqbVubQIBSt9fq8Jkg8lU3qqZ2BQnPB4DJJQcJaeyp2hiQXGy3dCwaXNZ1t
	Ad23OeCNsCIg91YKcfGOjbO4lNiqGYcFAg/efbhmMeXCUqKDibma3Yie/wUSydtzH4eh0s1yq9S
	ubu14uIv2cqQbenklusDAA88OLZvAgH4D7uaYvBesY9HDYdNCu0o0Sh/gsr1bt4MXHN7VogfjZY
	C9aBe3A2H7re8N35mivmgWGPcj3wqdN1OjINAzQ+8wGuyiCDP412+TnUKQz+wgyOUzf4npU4x+F
	TewBbhJRBbiuLXrXA1xST0ZU/fGd0BmFdSdeccr1I2sDK8RNriUMXo6amQYhjwgpx+/oCnAgOP0
	md+thtzcV7jcdFf3pk2zBNqwcsLglzbCh1/9utm0jEbMDzmvLYYP0gyAiUl9MAeW4Yp/7EXp22+
	YlO+qMHrd+lvlsCB1QF4DzcrnZWlvfP2KTEDMvXFOMBzzXyUE/vqNFLDSMO+0HDLujEGAsppRL9
	7U6SYInJvoDyfx9slR7wbuD8sEP7+K6Wtvic19P3y5MoE2MO+LzCNYMoCF3xK/il+irbSYM1bTp
	N9g
X-Received: by 2002:a05:6820:341b:20b0:71a:f730:32ff with SMTP id 006d021491bc7-71bf2072c8dmr4059424eaf.30.1796551153720;
        Sun, 06 Dec 2026 01:59:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:47 -0700
Subject: [PATCH v4 2/9] mtdchar: validate the full OOB range before
 splitting requests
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
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-2-5b23c7487d38@gmail.com>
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

When MEMWRITE splits an OOB request past the end of the device, an early
chunk can program flash before a later chunk fails with -EINVAL. MEMREAD
can likewise copy part of the request to userspace. Checking each chunk
does not validate the original request.

Check the full data and OOB ranges before allocating buffers or starting
I/O. Share the mode-specific OOB range check with the MTD core. Count a
backing page's spare bytes only if the span reaches the end of that page,
even when the span starts partway through it. Compare page counts instead
of storing the device's total OOB capacity in a size_t.

For a concatenated MTD, use each member's OOB capacity in the requested
mode. Members with the same physical spare size can have different amounts
of free space in AUTO_OOB mode.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c   | 15 ++++++++++----
 drivers/mtd/mtdconcat.c | 17 ++++++++++++++++
 drivers/mtd/mtdcore.c   | 37 ++++++++++++++++++++---------------
 drivers/mtd/mtdcore.h   | 52 +++++++++++++++++++++++++++++++++++++++++++++----
 include/linux/mtd/mtd.h |  2 ++
 5 files changed, 99 insertions(+), 24 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index d385dd67f98d..a702a3a977ab 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -573,6 +573,15 @@ static int mtdchar_blkpg_ioctl(struct mtd_info *mtd,
 	}
 }
 
+static bool mtdchar_req_valid(struct mtd_info *mtd, u64 start, u64 len,
+			      size_t ooblen, unsigned int mode)
+{
+	struct mtd_oob_ops ops = { .mode = mode, .ooblen = ooblen };
+
+	return start <= mtd->size && len <= mtd->size - start &&
+	       mtd_oob_range_valid(mtd, start, &ops);
+}
+
 static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 			      struct mtd_oob_ops *ops)
 {
@@ -598,7 +607,6 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 	uint8_t *datbuf = NULL, *oobbuf = NULL;
 	size_t datbuf_len, oobbuf_len;
 	int ret = 0;
-	u64 end;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
@@ -618,7 +626,7 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size)
+	if (!mtdchar_req_valid(mtd, req.start, req.len, req.ooblen, req.mode))
 		return -EINVAL;
 
 	datbuf_len = min_t(size_t, req.len, mtd->erasesize);
@@ -698,7 +706,6 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	size_t datbuf_len, oobbuf_len;
 	size_t orig_len, orig_ooblen;
 	int ret = 0;
-	u64 end;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
@@ -725,7 +732,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size) {
+	if (!mtdchar_req_valid(mtd, req.start, req.len, req.ooblen, req.mode)) {
 		ret = -EINVAL;
 		goto out;
 	}
diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index 354cc71cd722..51690d5a30ff 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -244,6 +244,22 @@ concat_writev(struct mtd_info *mtd, const struct kvec *vecs,
 	return err;
 }
 
+static struct mtd_info *concat_oob_device(struct mtd_info *mtd, u64 *start)
+{
+	struct mtd_concat *concat = CONCAT(mtd);
+	int i;
+
+	for (i = 0; i < concat->num_subdev; i++) {
+		struct mtd_info *subdev = concat->subdev[i];
+
+		if (*start < subdev->size)
+			return subdev;
+		*start -= subdev->size;
+	}
+
+	return NULL;
+}
+
 static int
 concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 {
@@ -667,6 +683,7 @@ struct mtd_info *mtd_concat_create(struct mtd_info *subdev[],	/* subdevices to c
 	concat->mtd.oobavail = subdev[0]->oobavail;
 
 	subdev_master = mtd_get_master(subdev[0]);
+	concat->mtd.master.oob_device = concat_oob_device;
 	if (subdev_master->_writev)
 		concat->mtd._writev = concat_writev;
 	if (subdev_master->_read_oob)
diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index 0d041892e173..af509dbf1f6c 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -1650,6 +1650,25 @@ int mtd_panic_write(struct mtd_info *mtd, loff_t to, size_t len, size_t *retlen,
 }
 EXPORT_SYMBOL_GPL(mtd_panic_write);
 
+bool mtd_oob_range_valid(struct mtd_info *mtd, u64 start, struct mtd_oob_ops *ops)
+{
+	struct mtd_oob_ops left = *ops;
+
+	while (left.ooblen) {
+		struct mtd_oob_span span = mtd_oob_span(mtd, start);
+		size_t n = mtd_oob_span_len(&span, &left);
+
+		if (n == left.ooblen)
+			break;
+		if (!n || mtd_oob_page_offset(span.mtd, span.start + span.len))
+			return false;
+		start += span.len;
+		left.ooblen -= n;
+		left.ooboffs = 0;
+	}
+	return true;
+}
+
 static int mtd_check_oob_ops(struct mtd_info *mtd, loff_t offs,
 			     struct mtd_oob_ops *ops)
 {
@@ -1667,22 +1686,8 @@ static int mtd_check_oob_ops(struct mtd_info *mtd, loff_t offs,
 	if (offs < 0 || offs + ops->len > mtd->size)
 		return -EINVAL;
 
-	if (ops->ooblen) {
-		size_t maxooblen;
-
-		if (mtd_div_by_ws(offs, mtd) >=
-		    mtd_div_by_ws(mtd->size, mtd))
-			return -EINVAL;
-
-		if (ops->ooboffs >= mtd_oobavail(mtd, ops))
-			return -EINVAL;
-
-		maxooblen = ((size_t)(mtd_div_by_ws(mtd->size, mtd) -
-				      mtd_div_by_ws(offs, mtd)) *
-			     mtd_oobavail(mtd, ops)) - ops->ooboffs;
-		if (ops->ooblen > maxooblen)
-			return -EINVAL;
-	}
+	if (!mtd_oob_range_valid(mtd, offs, ops))
+		return -EINVAL;
 
 	return 0;
 }
diff --git a/drivers/mtd/mtdcore.h b/drivers/mtd/mtdcore.h
index 3e65f85ec39a..c25b2e25cfdf 100644
--- a/drivers/mtd/mtdcore.h
+++ b/drivers/mtd/mtdcore.h
@@ -1,8 +1,5 @@
 /* SPDX-License-Identifier: GPL-2.0 */
-/*
- * These are exported solely for the purpose of mtd_blkdevs.c and mtdchar.c.
- * You should not use them for _anything_ else.
- */
+/* Internal interfaces shared by the MTD core, its frontends and concat. */
 
 extern struct mutex mtd_table_mutex;
 extern struct backing_dev_info *mtd_bdi;
@@ -13,6 +10,7 @@ int del_mtd_device(struct mtd_info *mtd);
 int add_mtd_partitions(struct mtd_info *, const struct mtd_partition *, int);
 int del_mtd_partitions(struct mtd_info *);
 void release_mtd_partition(struct mtd_info *mtd);
+bool mtd_oob_range_valid(struct mtd_info *mtd, u64 start, struct mtd_oob_ops *ops);
 
 static inline u32 mtd_oob_page_offset(struct mtd_info *mtd, u64 addr)
 {
@@ -23,6 +21,52 @@ static inline u32 mtd_oob_page_offset(struct mtd_info *mtd, u64 addr)
 	return mtd_mod_by_ws(addr, mtd);
 }
 
+/* A contiguous part of a device with one backing OOB geometry and policy. */
+struct mtd_oob_span {
+	struct mtd_info *mtd;
+	u64 start;
+	u64 len;
+};
+
+static inline struct mtd_oob_span mtd_oob_span(struct mtd_info *mtd, u64 start)
+{
+	struct mtd_info *master = mtd_get_master(mtd);
+	u64 len = start < mtd->size ? mtd->size - start : 0;
+
+	while (len && master->master.oob_device) {
+		start = mtd_get_master_ofs(mtd, start);
+		mtd = master->master.oob_device(master, &start);
+		if (!mtd)
+			return (struct mtd_oob_span){};
+		len = min_t(u64, len, mtd->size - start);
+		master = mtd_get_master(mtd);
+	}
+
+	return (struct mtd_oob_span){ .mtd = mtd, .start = start, .len = len };
+}
+
+/* Number of requested spare bytes addressable before the end of the span. */
+static inline size_t mtd_oob_span_len(const struct mtd_oob_span *span,
+				      struct mtd_oob_ops *ops)
+{
+	u32 avail, first, first_data;
+	u64 pages;
+
+	if (!span->len || !ops->ooblen)
+		return 0;
+	avail = mtd_oobavail(span->mtd, ops);
+	first_data = span->mtd->writesize - mtd_oob_page_offset(span->mtd, span->start);
+	if (ops->ooboffs >= avail || span->len < first_data)
+		return 0;
+
+	first = avail - ops->ooboffs;
+	pages = div_u64(span->len - first_data, span->mtd->writesize);
+	if (ops->ooblen <= first || div_u64(ops->ooblen - first - 1, avail) < pages)
+		return ops->ooblen;
+
+	return first + pages * avail;
+}
+
 struct mtd_partitions;
 
 int parse_mtd_partitions(struct mtd_info *master, const char * const *types,
diff --git a/include/linux/mtd/mtd.h b/include/linux/mtd/mtd.h
index 8d10d9d2e830..6dda43f1b56a 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -224,6 +224,7 @@ struct mtd_part {
  *		     not only the master partition list, but also all
  *		     sub-partitions.
  * @suspended: set to 1 when the device is suspended, 0 otherwise
+ * @oob_device: find the member of a composite MTD and translate its data offset
  *
  * This struct is embedded in mtd_info and contains master-specific
  * properties/fields. The master is the root MTD device from the MTD partition
@@ -233,6 +234,7 @@ struct mtd_master {
 	struct mutex partitions_lock;
 	struct mutex chrdev_lock;
 	unsigned int suspended : 1;
+	struct mtd_info *(*oob_device)(struct mtd_info *mtd, u64 *start);
 };
 
 struct mtd_info {

-- 
2.53.0

