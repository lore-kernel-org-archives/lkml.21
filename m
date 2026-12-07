Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611093;
	b=20+YZZzSiOOkGUsF2YUIlsfWKE4o+ppxdt07jX7oMytqA1xijL1g3poPPh21HHC66zS3
	 yYVDeC67JZnTYIerg32mM2b4JBDtNXRTIsd1V7s6IW7Q8B4ICcnW/f6aCu85IvwYPimxS
	 /WBIEgA54cdrSja8af3yHZ111MHJJeOTmkKLCGkY+sJx2YBBXxfIMGQdYJhTmJAhKcLIF
	 HHeCvA6rNDEGolEIe/igPXPB5BjvRTLE2Avq0P1cW+Y6nVXlyGHUfZyxEJIVFM8NE1lxG
	 5rk1ukRYNRgJKgR+0ey9Wh+9c0FZdPrva7uYFTWh3ovTP8GaYPX7ZvxLM48YXXWPXBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=crUPK6ZVuU6oaldN4ZodE6k1F9og+5woCP8Rh4MIv2w=;
	b=Tfm/rCsbqrmP+mYwkEGPc0568nbx5UKTtjejBJJmcDQKezZkjABlMXRHBaPCpKmWyn2T
	 Cd2fIxDaFaRB1YhMxZmkBcGYfzoRicgqIcnajciBErAzQBFQJmIKJEFPphI4D3d44FDFv
	 ImgMkZpxdpUkwKyWj1Qjf3lUrYeKAD45N8G2cenLxzJIqIGpBNVyj0GaeWpt/WFV8wVEX
	 DSFNvDDDN4fgqL6c95KM6CXuC2XrrMSiWGIYkSRbDz4aqZTQWZv69/TSKJc5yaa7lmn+u
	 UtvFEIgmFtlUHuuckS5D45OYLlZ8njHw3MpZ8fTzksJUHGK3IHNZOV9G8u8VPUdvx8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xh7zPJpA;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1788E606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1788E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xh7zPJpA
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso1281418a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611092; x=1797215892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=crUPK6ZVuU6oaldN4ZodE6k1F9og+5woCP8Rh4MIv2w=;
        b=Xh7zPJpA6kALl35QWlu4L3KrlRiqzIpcOc/GSwrWzfF1sLnYBO7J/TCOPfcvbZDCtT
         Z3msF6PY8b10aoJhbDBcXosfHHT8Cm559ych5GUxw1/dYK82R7admpm/7DDFd9Sa2reu
         IapVBhL+ICvBSaAwszkP+l3Ho+vZu8Rb6Vt+XJCYbYaybSeiOlfl0w+89SLzYlSC587S
         COA6b+sWAiHA4906JAh6KpeGb48VTJikVumYT0855vzv4HPS4ci8l61UleVzrMu0bYkV
         aAeR5WBNK8xldew2q5SnktdEOvirSHyqEI11v5yNLNM0wHj0wKw5rTHb3L/XBjnfP+Ml
         t3ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611092; x=1797215892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=crUPK6ZVuU6oaldN4ZodE6k1F9og+5woCP8Rh4MIv2w=;
        b=SZoPP8mo+jsHvVOpbl8FHrV0hqEK209rUclhX2xSKHGG6eowCogF5jANXDas0Wo0lS
         jLo2pgg5QTpeL/eKmV/xUR/PO6n+f0VGYdObLAwJZAa1XT9hgOSoKKl3YCFNek0MgFGm
         5Sxmn3vZVPlfpcS2Mo5/qimu2AxfYaoch2Xzm7Nb4BoCUtvP5zf6swf3eiHdnODSLLYs
         eoAR/4GvFRp0mhVht4aRp8CFHZZQ0UHpgcjfPc/7WvtLiPxpSuE3eV/H2IZQjs1pcB04
         VtFa48QmU2khVn1hLn+BZXpm90slt3NGMPf3ELNHwMNxAH3OYQObfI0fAOygARADT77+
         Mkyg==
X-Forwarded-Encrypted: i=1; AL+hErF2N0TxeAyjHjAFUn35N336c/R8eCYpaMkXU5Boqz4jdO3GS/8doWHUT+L5f8wY6w6mGpHndcMFggqzVK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+ZOdUv4Aw07L1n6Bp+kxBbJ1Ld6U56jjIe8UuScg6snZPjjDT
	uOFymJWmISojLUcCFxUsz65j1fkrJ//zzwdrErfLJ1CdVbhJ/F7CqTIR
X-Gm-Gg: AZFdTZfCHoZTNb+WXUVLavl7IP6biDrqjKMExU+bJ0ATsGMLlLZ9gxyD50HSgVRj4ae
	1wkQ2SAP13wizQyV+STpduOkTJf2KjG7CR66t/B1692yQhAJGjsasqfAmf52eT8YOUR0ZlIN1Ey
	fhST+2GQ2op5/oNwzR208uIV7WEI7xMjJPSbVcKtTYN4uaLE72LjWmA22DzTdMbT0U91tpTCV5P
	OLLtGbalOM1mTstntZEggjnz/NzuPUvzdoxihqzR+/2YVXnCPWJCEWKl5/pw3QRQU8ivP7ExQsz
	Z/LoiUZxE241VWU4KvA9a6zs6E42VPEficTXttSYbMhiNOYTNW4DAxSoLzvE8nO+okhGaN1q8Fg
	PaE+r6y5i5Aljhq32J6WcurzZ/KnahnNlTkm1cUyE/J5MUaWRzeWkm8umpDblBtTajAmRmmxvGo
	Bjs16W7KZlPPU6UXHWOSnfxvNJI+RwdXMm5UAb+3C9f838Z++JtTZ/ivdmpvmN2OIcaS7XyHzw/
	vz9v1R04y/6iCkrwatQ9bHbViV4mxv7t1SON8OPZfOrgdjYIZtVSTB/sjABh363Orn6Mx91Azgg
	GN4UPDk2KxJnXW6FRWTuus0PpF5kZjFlZQ==
X-Received: by 2002:a17:90b:5346:b0:3ac:9c37:942e with SMTP id 98e67ed59e1d1-3b5e065799dmr8722032a91.49.1796611092204;
        Sun, 06 Dec 2026 18:38:12 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm5019935a91.0.2026.12.06.18.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:38:11 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v5 1/4] mtd: core: add per-device bounce buffer allocation helper
Date: Mon,  7 Dec 2026 10:37:58 +0800
Message-Id: <20261207023801.1784434-2-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
References: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Introduce mtd->allows_vmalloc_bufs and two helpers for the callers:

  - mtd_alloc_buf(): by default buffers come from
    mtd_kmalloc_up_to(), which gracefully reduces the size under
    fragmentation so that drivers never receive a buffer which is
    not DMA-able.  Drivers that only memcpy() the buffer, or which
    bounce it internally, may set the flag in their probe to get
    kvmalloc()'s vmalloc fallback instead, so the requested size is
    kept even when the buddy allocator is too fragmented to serve a
    contiguous block; this avoids degrading large transfers into
    many small ones.  The size reduction is intentionally not kept
    as a last resort for those devices: an allocation failure is
    reported to userspace rather than silently shrinking the
    buffer, so that the declared contract cannot be quietly broken.
    __GFP_NORETRY is passed so the vmalloc fallback does not
    invoke the OOM killer, and __GFP_NOWARN so that the failure,
    which userspace only sees as -ENOMEM, does not splatter the
    log.  Systems without an MMU have no non-contiguous fallback
    and always take the shrinking helper.
  - mtd_free_buf(): the matching release, kvfree() based.

The flag defaults to false (zero-initialized) and partitions
inherit it from their master, so a driver which does not opt in
-- on the master or any partition -- keeps today's behaviour and
can never unexpectedly receive a non-DMA-able buffer.

No functional change yet; mtdchar is converted later in this series.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/mtdcore.c   | 47 +++++++++++++++++++++++++++++++++++++++++
 drivers/mtd/mtdpart.c   |  1 +
 include/linux/mtd/mtd.h |  9 ++++++++
 3 files changed, 57 insertions(+)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index b170c3144ca8f..bc51857c13801 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -2566,6 +2566,53 @@ void *mtd_kmalloc_up_to(const struct mtd_info *mtd, size_t *size)
 }
 EXPORT_SYMBOL_GPL(mtd_kmalloc_up_to);
 
+/**
+ * mtd_alloc_buf - allocate a bounce buffer for an MTD device
+ * @mtd: the MTD device the buffer will be used for
+ * @size: requested size, updated to the size actually allocated
+ *
+ * By default (see mtd->allows_vmalloc_bufs) buffers come from
+ * mtd_kmalloc_up_to(), which gracefully reduces the size under
+ * fragmentation so that drivers never receive a buffer which is not
+ * DMA-able.  Systems without an MMU have no non-contiguous
+ * fallback and always use the shrinking helper.
+ *
+ * Drivers that declared themselves vmalloc-safe (they only memcpy()
+ * the buffer or bounce it internally) get kvmalloc()'s fallback
+ * instead, so the requested size is kept even when the buddy
+ * allocator is too fragmented to serve a contiguous block; this
+ * avoids degrading large transfers into many small ones.  The size
+ * reduction is intentionally NOT kept as a last resort for those
+ * devices: an allocation failure is reported to userspace rather
+ * than silently shrinking the buffer, so the declared contract
+ * cannot be quietly broken.  __GFP_NORETRY is passed so the vmalloc
+ * fallback does not invoke the OOM killer, and __GFP_NOWARN so that
+ * a failed allocation, which userspace only sees as -ENOMEM, does
+ * not splatter the log.
+ *
+ * Buffers must be released with mtd_free_buf().
+ *
+ * Return: a pointer to the allocated buffer, or NULL on failure.
+ */
+void *mtd_alloc_buf(const struct mtd_info *mtd, size_t *size)
+{
+	if (!IS_ENABLED(CONFIG_MMU) || !mtd->allows_vmalloc_bufs)
+		return mtd_kmalloc_up_to(mtd, size);
+
+	return kvmalloc(*size, GFP_KERNEL | __GFP_NOWARN | __GFP_NORETRY);
+}
+EXPORT_SYMBOL_GPL(mtd_alloc_buf);
+
+/**
+ * mtd_free_buf - release a buffer allocated with mtd_alloc_buf()
+ * @buf: buffer returned by mtd_alloc_buf()
+ */
+void mtd_free_buf(void *buf)
+{
+	kvfree(buf);
+}
+EXPORT_SYMBOL_GPL(mtd_free_buf);
+
 #ifdef CONFIG_PROC_FS
 
 /*====================================================================*/
diff --git a/drivers/mtd/mtdpart.c b/drivers/mtd/mtdpart.c
index ddded0dbe77e0..9c245ad421a55 100644
--- a/drivers/mtd/mtdpart.c
+++ b/drivers/mtd/mtdpart.c
@@ -75,6 +75,7 @@ static struct mtd_info *allocate_partition(struct mtd_info *parent,
 	child->oobsize = parent->oobsize;
 	child->oobavail = parent->oobavail;
 	child->subpage_sft = parent->subpage_sft;
+	child->allows_vmalloc_bufs = parent->allows_vmalloc_bufs;
 
 	child->name = name;
 	child->owner = parent->owner;
diff --git a/include/linux/mtd/mtd.h b/include/linux/mtd/mtd.h
index 8d10d9d2e8300..e746c9d490041 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -368,6 +368,13 @@ struct mtd_info {
 	 */
 	bool oops_panic_write;
 
+	/*
+	 * Set if the driver can handle vmalloc'd buffers (memcpy-only
+	 * or internal bounce).  Defaults to false: buffers always come
+	 * from mtd_kmalloc_up_to().
+	 */
+	bool allows_vmalloc_bufs;
+
 	struct notifier_block reboot_notifier;  /* default mode before reboot */
 
 	/* ECC status information */
@@ -699,6 +706,8 @@ struct mtd_notifier {
 extern void register_mtd_user (struct mtd_notifier *new);
 extern int unregister_mtd_user (struct mtd_notifier *old);
 void *mtd_kmalloc_up_to(const struct mtd_info *mtd, size_t *size);
+void *mtd_alloc_buf(const struct mtd_info *mtd, size_t *size);
+void mtd_free_buf(void *buf);
 
 static inline int mtd_is_bitflip(int err) {
 	return err == -EUCLEAN;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.34.1

