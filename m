Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831426;
	b=Ktzwwd4TQwO4rO00jdO2BdJJ9+IFMKSDOV/41mkiO3gs+k+LwqII/d/gz+IYWEEyD68n
	 b+1YZYqDoOV44VqcV2FwuZftLqEQksGaO39DWqJU1bCsOcO4QjQHmwHQIkhL8CbbuV/gx
	 qyNJDSyYCBIH7DHiuUmDTfERAP/CQbVHWMRU5kFayiMKzpRD4EWrkaXWy5p+ZNMReq8gn
	 0SBbsAygLNUJLaApTwkIjIQ+Bq2ccMCIRemHaHH0wdNfjTWykZynEh/PPNwpaYuVQduRO
	 3pRBEJGas15EdY7hkjCdLzcscrUQh33DMBEGMYJx49ypl3KPYQuVo+Kdza7OV8LDZlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831426;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=bMvTqQrNwMhXwnEc1uTrXU9lVDrOhzMPalTC9QO2QeY=;
	b=sWmQbIGhMY4d6uMxu/uurhRY4ed9lrivVjziLS4hU1PzmZndfqj5i0LiElGY0mWHqQbv
	 4XEFyOzSEzGH0Ymlt38kBdv28Ve0a9bBVPIGBOCEqh61ygcE1LJaUyseDgBmAvuqwkX24
	 5craFL4pXTpgqSeztbCL+2OLJJjBfvFpZ7lJnJvEzVfvXFFbx3rdmzTmC9+YTILsYRaOL
	 Uf+Sxm7ihGiN4yoxTvf/gm/GFJILGXWOXJ1KcqFQ7N3yGof0HyWlwJNvuazSwM4pxO0ee
	 stOPUScMcPjKOt1Xp5rF527qU14F4a7s6ojByJoc/v2AG0C8y3EPlanEozlifayyr6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eymNtFJU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RcPt2IiR;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B10606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B10606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eymNtFJU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RcPt2IiR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796831424;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bMvTqQrNwMhXwnEc1uTrXU9lVDrOhzMPalTC9QO2QeY=;
	b=eymNtFJU0Zm99QZoImpIJRGUJeUaJ24hidzNBvMY/uims5FLukJEQetQJvy7KoZW1DSdF3
	cE5AWtpqwyHTSsydqiiqvJs+RGE8xf3ndx+duHRVqetw7CsXbN3dZ5n0Uc6TPbGaYxWyiu
	Ofvp9/UI0msqbfjMvtdEo9uGdHEjrSA=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-592-G-czR3NNPAy5SyzuQiU9Pg-1; Wed, 9 Dec 2026 15:50:22 +0000
X-MC-Unique: G-czR3NNPAy5SyzuQiU9Pg-1
X-Mimecast-MFC-AGG-ID: G-czR3NNPAy5SyzuQiU9Pg_1796831420
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f05c68629cso8639835ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796831420; x=1797436220; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bMvTqQrNwMhXwnEc1uTrXU9lVDrOhzMPalTC9QO2QeY=;
        b=RcPt2IiRoePQT3t7szMjFtCAHx+LfA/KVVqUuf+2Mz9EXhX/WcHv8oKcBcpaxqgFrj
         34iCyCXgNsVA5lCeJ/9zK9/+DZ+YCSR79w9fS9RbyLaYUbfPogSGX/MseUdMd2fKTx2V
         eUIMAa9nxsCwmsSxt7qSwvlD7HIrcbJ0x4bP5dgRd0DLiqdJIcbH0XAYoCTeRO0u2vl+
         2JJjW3JXVqDQNNq8cla7j/aUL2XkCqVbewf4Goi5MWfL9BA3pEz93giX5IxlElIbrKOr
         GulcLpOoFMoLuHkYeBQ9jKPkRvXKHcpjyI21yEXFvkGNV4snSpik7Vg/MkCghHWZYd/1
         XQaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831420; x=1797436220;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bMvTqQrNwMhXwnEc1uTrXU9lVDrOhzMPalTC9QO2QeY=;
        b=vztxK9tuxTfgRLhI+hq0aKtr1rZpQhuTG01LwjeL0LnBZ2aTtuD9FFaRywn0Ci0sFx
         do08WdE8B/TTXg/YCtBqiwoTUI2ycFyVLSYqw5gKh/XF95Tww5iwsUb91a2S/ZrXygxg
         nqKPjgHFCJGwqWu66maFkUj4OAVAHepPyl+V8OGVUijSd1MKmX3f/D9xoiRJ6dvJmoie
         ab4XfqzskGnSM5Ua9/vBU8gk0BuLYTSDgGCBN2kJ/pax0XpI+myoXKKWOef9hwuwDnak
         /rqDZCJhppB8efjUPoBaOACGIt9ySou0VRHDNmuI8Cr9xkwmzeXmcThAXMzDdhmXozAQ
         D1+A==
X-Forwarded-Encrypted: i=1; AL+hErEiP7TxgAF2oURcidaJl3Kv4vUZILVk4VQLP6lYW7Ab4Mqi/qz+kUuErgVeUVD1NWrfCXKsiuQPEoPzicQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWbrqpU8Jyvi0hCMzToJSpJBquHDWMXLoMlcpzQlh3scNLkDtT
	uqXA0jA7OaJDXFcbM9nVK6pQZLu1a0azhW3qofamwfqQfsgi4asIXV9pAbsFv1K2RDBcN8IeqaX
	1J4uiGzTVXFpZxfAJ3XrvMw8WJ0xfJVNtZ3oQg0fvJP4lql04bBI/yoGvzPiVy7c3yw==
X-Gm-Gg: AZFdTZcFeIjrTU4NPeiSwjCU+1nQ1kQZx05VnWn9oexYHayGkWwveAAUpQ6+eXuM+CD
	CuRh73N4aPPbOnPPEyw/bDiO6Xy06lYxvpKBsuKi1eoI/Y7Gn9UVyorKTLpFMyVdgwd/wZ+bXOp
	hsWwFw/mQ6Hf3zNocGFCH5onRZjyO+ye30OOsTrRl4Ho54UUIEJ1mEP6EaXUR1Zx2zjELpuoFdj
	XB472ckudcN7VdHiJzM/QyaVNESBhrArDRTu2SRMPNa6s5mHbBW7iAduWY5bi78Qu9HTKj+BBZL
	eC8KZX09tmmIUM2S7eez3y2N+7QWFmSH8f5qR1lBKwHsHnrphE+9UoIpMQIvM5C8NWiNMuvAs/a
	9BGZvfdqJwKZ1E0qn78vhV6eXPwjZfXXVUSQHJuW91p0AEO4B1dVJqNnDa0ooImZxF1FPYBouqg
	==
X-Received: by 2002:a17:903:1ce:b0:2ed:18cc:d3ac with SMTP id d9443c01a7336-2f42c55e7c7mr33411925ad.16.1796831420081;
        Wed, 09 Dec 2026 07:50:20 -0800 (PST)
X-Received: by 2002:a17:903:1ce:b0:2ed:18cc:d3ac with SMTP id d9443c01a7336-2f42c55e7c7mr33411515ad.16.1796831419518;
        Wed, 09 Dec 2026 07:50:19 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5867sm19274065ad.18.2026.12.09.07.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:50:19 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Wed, 09 Dec 2026 21:19:49 +0530
Subject: [PATCH 3/3] arm64: kexec_file: support zstd zboot images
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
Message-Id: <20261209-zboot-loader-v1-3-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
In-Reply-To: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>
X-Mailer: b4 0.15.2

A kernel built with CONFIG_KERNEL_ZSTD is packaged as a zstd zboot
rather than gzip. Recognise the "zstd" compression type and decompress
it with the in-kernel zstd decompressor; size discovery, signature
verification and the load path are otherwise unchanged. ZSTD_DECOMPRESS
is selected so a gzip host kernel can also load a zstd target.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/kernel/kexec_zboot.c | 81 ++++++++++++++++++++++++++++++++++-------
 kernel/Kconfig.kexec            | 11 +++---
 2 files changed, 73 insertions(+), 19 deletions(-)

diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
index 1d06b14d52c0..ec3e7ef5c2a9 100644
--- a/arch/arm64/kernel/kexec_zboot.c
+++ b/arch/arm64/kernel/kexec_zboot.c
@@ -1,14 +1,15 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
  * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
- * around a gzip-compressed bare arm64 Image. The bare-Image loader does not
+ * around a compressed bare arm64 Image. The bare-Image loader does not
  * recognise the wrapper, so without this loader a signed zboot image is
  * rejected at probe (-ENOEXEC) and is unusable for kexec/kdump under Secure
  * Boot.
  *
  * Like x86's bzImage, verify the PE signature over the whole file, decompress
- * the payload in the kernel, and load the Image via the normal arm64 Image
- * loader. zlib is used directly as the lib/decompress_* helpers are __init only.
+ * the payload (gzip or zstd) in the kernel, and load the Image via the normal
+ * arm64 Image loader. zlib/zstd are used directly as the lib/decompress_*
+ * helpers are __init only.
  */
 
 #define pr_fmt(fmt)	"kexec_file(zboot): " fmt
@@ -26,6 +27,7 @@
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
 #include <linux/zlib.h>
+#include <linux/zstd.h>
 
 #include <asm/image.h>
 
@@ -36,7 +38,7 @@ struct arm64_zboot_header {
 	__le32	payload_offset;
 	__le32	payload_size;
 	__le32	reserved[2];
-	char	compression_type[32];	/* "gzip" */
+	char	compression_type[32];	/* "gzip" or "zstd" */
 	__le32	linux_magic;		/* LINUX_PE_MAGIC */
 	__le32	pe_header_offset;
 };
@@ -45,19 +47,29 @@ struct arm64_zboot_header {
 #define GZIP_HEADER_LEN		10
 #define GZIP_TRAILER_LEN	8
 
+/* zstd payloads carry the uncompressed size as a trailing le32. */
+#define ZBOOT_ZSTD_SIZE_LEN	4
+
 /* Sanity bound on the decompressed Image size. */
 #define ZBOOT_MAX_IMAGE_SIZE	SZ_1G
 
+enum zboot_comp {
+	ZBOOT_COMP_GZIP,
+	ZBOOT_COMP_ZSTD,
+};
+
 /* Kept alive until the loaded segments have been copied. */
 struct arm64_zboot_loader_data {
 	void *image_buf;
 };
 
-/* Validate the header and, on success, locate the embedded gzip payload. */
+/* Validate the header; on success locate the payload and its compression. */
 static int zboot_parse(const char *buf, unsigned long len,
-		       const u8 **payload, unsigned long *payload_len)
+		       const u8 **payload, unsigned long *payload_len,
+		       enum zboot_comp *comp)
 {
 	const struct arm64_zboot_header *h = (const void *)buf;
+	enum zboot_comp c;
 	u32 off, size;
 
 	if (!buf || len < sizeof(*h))
@@ -67,27 +79,35 @@ static int zboot_parse(const char *buf, unsigned long len,
 	    memcmp(h->image_type, "zimg", sizeof(h->image_type)))
 		return -ENOEXEC;
 
-	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+	if (!strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+		c = ZBOOT_COMP_GZIP;
+	else if (!strncmp(h->compression_type, "zstd", sizeof(h->compression_type)))
+		c = ZBOOT_COMP_ZSTD;
+	else
 		return -ENOEXEC;
 
 	off = le32_to_cpu(h->payload_offset);
 	size = le32_to_cpu(h->payload_size);
 
-	/* Payload (with gzip framing) must lie within the file. */
-	if (off < sizeof(*h) || off > len || size > len - off ||
-	    size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN)
+	/* Payload (with framing and trailing size) must lie in the file. */
+	if (off < sizeof(*h) || off > len || size > len - off)
+		return -ENOEXEC;
+	if (c == ZBOOT_COMP_GZIP ? size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN
+				 : size <= ZBOOT_ZSTD_SIZE_LEN)
 		return -ENOEXEC;
 
 	if (payload) {
 		*payload = (const u8 *)buf + off;
 		*payload_len = size;
 	}
+	if (comp)
+		*comp = c;
 	return 0;
 }
 
 static int zboot_probe(const char *kernel_buf, unsigned long kernel_len)
 {
-	return zboot_parse(kernel_buf, kernel_len, NULL, NULL);
+	return zboot_parse(kernel_buf, kernel_len, NULL, NULL, NULL);
 }
 
 /* Inflate a gzip stream into a pre-sized buffer and verify the trailer CRC. */
@@ -159,6 +179,35 @@ static int zboot_gunzip(const u8 *in, unsigned long in_len,
 	return 0;
 }
 
+/* Decompress one zstd frame; the trailing le32 size is not part of the frame. */
+static int zboot_unzstd(const u8 *in, unsigned long in_len,
+			void *out, unsigned long out_len)
+{
+	zstd_dctx *dctx;
+	void *workspace;
+	size_t wslen, rc;
+	int ret = -EIO;
+
+	if (in_len <= ZBOOT_ZSTD_SIZE_LEN)
+		return -EINVAL;
+	in_len -= ZBOOT_ZSTD_SIZE_LEN;
+
+	wslen = zstd_dctx_workspace_bound();
+	workspace = vmalloc(wslen);
+	if (!workspace)
+		return -ENOMEM;
+
+	dctx = zstd_init_dctx(workspace, wslen);
+	if (dctx) {
+		rc = zstd_decompress_dctx(dctx, out, out_len, in, in_len);
+		if (!zstd_is_error(rc) && rc == out_len)
+			ret = 0;
+	}
+
+	vfree(workspace);
+	return ret;
+}
+
 static void *zboot_load(struct kimage *image,
 			char *kernel, unsigned long kernel_len,
 			char *initrd, unsigned long initrd_len,
@@ -167,15 +216,16 @@ static void *zboot_load(struct kimage *image,
 	struct arm64_zboot_loader_data *ldata;
 	const u8 *payload;
 	unsigned long payload_len;
+	enum zboot_comp comp;
 	void *image_buf, *ret;
 	u32 isize;
 	int rc;
 
-	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len);
+	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len, &comp);
 	if (rc)
 		return ERR_PTR(rc);
 
-	/* The gzip trailer's last 4 bytes hold the uncompressed size. */
+	/* Uncompressed size: payload's last 4 bytes (gzip ISIZE or zstd). */
 	isize = get_unaligned_le32(payload + payload_len - 4);
 	if (isize < sizeof(struct arm64_image_header) ||
 	    isize > ZBOOT_MAX_IMAGE_SIZE) {
@@ -187,7 +237,10 @@ static void *zboot_load(struct kimage *image,
 	if (!image_buf)
 		return ERR_PTR(-ENOMEM);
 
-	rc = zboot_gunzip(payload, payload_len, image_buf, isize);
+	if (comp == ZBOOT_COMP_GZIP)
+		rc = zboot_gunzip(payload, payload_len, image_buf, isize);
+	else
+		rc = zboot_unzstd(payload, payload_len, image_buf, isize);
 	if (rc) {
 		pr_err("Failed to decompress payload: %d\n", rc);
 		goto err_free_buf;
diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
index 5b08d6785ec4..48c4ee10efe3 100644
--- a/kernel/Kconfig.kexec
+++ b/kernel/Kconfig.kexec
@@ -118,13 +118,14 @@ config KEXEC_ZBOOT
 	depends on KEXEC_FILE
 	select CRC32
 	select ZLIB_INFLATE
+	select ZSTD_DECOMPRESS
 	help
 	  Let kexec_file_load() accept an EFI zboot image (vmlinuz.efi): the
-	  PE/COFF wrapper around a gzip-compressed Image that distributions sign
-	  for Secure Boot. The signature is verified over the whole file and the
-	  payload is decompressed in the kernel, so the signed kernel image a
-	  distribution ships can be kexec'ed, and used for kdump, without user
-	  space first unwrapping an unsigned Image.
+	  PE/COFF wrapper around a gzip- or zstd-compressed Image that
+	  distributions sign for Secure Boot. The signature is verified over the
+	  whole file and the payload is decompressed in the kernel, so the signed
+	  kernel image a distribution ships can be kexec'ed, and used for kdump,
+	  without user space first unwrapping an unsigned Image.
 
 config KEXEC_BZIMAGE_VERIFY_SIG
 	bool "Enable bzImage signature verification support"

-- 
Git-155)

