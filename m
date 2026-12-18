Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585146;
	b=WS6RrCJRMjUJKGcGMT0JN6+fXnJXWRUcgLel43FyW3aSaTsUzhPztcSg0/ZZAh208K+t
	 0HYCd/ELF1FJ1/dGCV1eOF/eDHaS/fy5ojB8Uw+0+T4l7OcSpMtSYLKn+b82syrPg5kGN
	 RXXTBM4Oo2pR9uVE9iHGnDoKNYf+cUUPpR0FWl+lDHGYWCBLlXPK8cT7xbc5hqQ5d9a1E
	 SuKJ5dY82IOn0zSgYJCCp6nqUhKKT+oePNionMHQztvwOGCqg0GGr/EX0ODAIJIrvRcZT
	 FAFWmjTWxEcuJ96xTSz/F0FApj2gGDSeaghBmHChN8LAwyuI6vd12+yxFqyfaAkrtrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585146;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=6ZWdYv+Z2bm8fuAP5zs4aWQWrAolhutLAfic/aI0VZM=;
	b=LvvVhMamO/kLbW3WMkZPE/hDkQEe53vCA0zVAaDQgJH24ypKCxYU7vHsxSm2dE1t2Alc
	 VQkOYSvf4Zfz6BLeus4ldz/nmyof0vxxiK8HF3D5X1I1D81m9M9SFMn74mAw/vjlU61Ri
	 0zk9fIY8uxNlRxJJm4M0y9JrJFowao2MQTA3Ksy5FbmhimGmCAxNqdmtzVKfgbRUCjEdF
	 bzL4VJst8g1VvjdBE6BHyARminrCICVlMUfyLkHbyQdgP1BXk46qcNdGppgl+eUEb9x4C
	 AhR9faVed3VSlKqKMlrSutpIXCyRdetHZv7/mfVz+8O9qGwCDMq7yYIfygC/VYqangg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PHQFakla;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mdsTvs5C;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF52606A33D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF52606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PHQFakla;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mdsTvs5C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585145;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6ZWdYv+Z2bm8fuAP5zs4aWQWrAolhutLAfic/aI0VZM=;
	b=PHQFakla7HzMG54eY9McUybmPsZtqjkZ5W1h7cw/EMl7CyEULq48HNpaG8vvJkZBFcrz2f
	3wMe9BcBHHoG2NDSINXCYgXvR1pYmWbeRzeuFTifDldMNvfQs9SfjBdnO2cU639DJyXiEx
	QR8G2UznNjDDu+Awe0xSW6sHrD2o5i8=
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-128-u28ZKmbrOiObB9Rs90w76w-1; Fri, 18 Dec 2026 09:12:23 +0000
X-MC-Unique: u28ZKmbrOiObB9Rs90w76w-1
X-Mimecast-MFC-AGG-ID: u28ZKmbrOiObB9Rs90w76w_1797585142
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so1367958b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797585142; x=1798189942; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ZWdYv+Z2bm8fuAP5zs4aWQWrAolhutLAfic/aI0VZM=;
        b=mdsTvs5CA4XnrGbM2kbri0qBCFOzXyLfKGzM6vwZmRgm+wMYxW9CIpLicrBwWaNw8R
         5umF18mSYGNUBWdP9jCP9hFQ38L0+fRSOA3jEmYXQgi9r5MEw+AAB+1OvQ5GRAe7LVcF
         yJvIV43De2E/uFV/XTsXYE8XXRI8GtACS2en10wcnvzn7d1+7xueEBe9leVuxlg9aFrV
         CsooSm1EKPKE8wKzAanqNSHAy7vV41sLylcZCV25y9jVw32oFSAjzX+Ba5kbvBnNbN3j
         +/tmS+8QFD8n7jbYBx4a1xz29Kgr6WWoNT+bA4/fZo2UR+XdiCF2hOwBAY5ymka4tqcQ
         OF6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585142; x=1798189942;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ZWdYv+Z2bm8fuAP5zs4aWQWrAolhutLAfic/aI0VZM=;
        b=t8b1G/qfO5wwRDGthCfMzgI4Fx4txuQEmNUPQcq8Sh8WAGhkrHflQmQqIAS0Y63/20
         zxlAQyMFvRCRdc+Z2RP+vwUmZtSHM0vmL1iaQMLjZ5ROUKfi9u10DfQI+2SXXEAE1jgC
         U3CDxWV4aVkSc3dSjJ9FmtdI3qyXm3opHgAgGuZcW6YUZA8LzSNV/4WIOKLRQtYYytLk
         7xRc0hu6sZnZPe6IqOVihA/Nwp+BIvw3CGDG39Znuczy8talfsUr+vK5FIHOVo4BZWQ9
         MAAla7CJgBoQiUejb2ecObM+Vk5Jg8VuXX3iznDdXNWNivxqLAeNg6QDgXXOo4L4E+Rk
         YfrQ==
X-Forwarded-Encrypted: i=1; AL+hErHSAJMmbArRbL/eK+L7oA77pkpwtwE1aZe9yooyUIikl822zX2dFqiJGadtTmz6gIckW1CreagD9B0E/QA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtQxIXndu4uoykzrtLuDipgt44IVeBbWIpnGIGFjVJCiquJ5Es
	rWkIiTGWb+jLqkGPUF6qg//cDE0sJZFI00iyIUl4Lt+qoWAqLxIIZYWuyLjNkkyaydRLt7hC3zl
	TWTHUyAS1D4rlwZ6XdD93FWRRRa/6B7X2QYXJdBuIY7CYERV3Ovze/nCMrgNtLISTOw==
X-Gm-Gg: AZFdTZdbNAx/AGjnqu16iFZdtJ+b5s5XRaUzqnt3nz5MKF5kU6wKpjL3IRKR2ts23qh
	9LbS5wvaw9FMJL0QPeD0teJbNCAxYirgjzqpkomYqv8eeIU48ogXOwbHMulZeRNyRh0h0O/6R3u
	go1avbF8b6IUvcBbRP8ODqF3m78SODOAH3Oa1Hocd2DaE+/KukswdD3XQ1UPpcZXbJW8EKDLL3K
	V9p+uc8JhzelFz3bknjYlaZIS/9DW3Fk7pycBUzUU8l22zYfwAYZA+61WBAfbZk+9PdwpRn5fnP
	OZtkHqJK+JjiiEtOLFEIuprUPCtgOjubV0xVC71aspMsNrm5WqjvlE0Kcp99dvLY4lPO6zykmnn
	Xigc/6tV3HtStTWO/FCDlH//d8pwjP6wHXyi33z0kcWIqKL66/8PPcoh1vHbZeLlzJNEsOK/EHr
	JK5UlLmV4=
X-Received: by 2002:a05:6a00:2e92:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f2123b417bmr3554631b3a.47.1797585141952;
        Fri, 18 Dec 2026 01:12:21 -0800 (PST)
X-Received: by 2002:a05:6a00:2e92:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f2123b417bmr3554604b3a.47.1797585141401;
        Fri, 18 Dec 2026 01:12:21 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f16a:5ac:de56:d230:4043])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm10661122b3a.29.2026.12.18.01.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:20 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Fri, 18 Dec 2026 14:41:48 +0530
Subject: [PATCH v4 3/3] arm64: kexec_file: support zstd zboot images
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
Message-Id: <20261218-zboot-loader-v4-3-40c431cd185c@redhat.com>
References: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
In-Reply-To: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2

A CONFIG_KERNEL_ZSTD build packages the Image as a zstd rather than a
gzip zboot payload. Recognise zstd (and the legacy zstd22 name) and
decompress it with the in-kernel zstd decompressor, taking the size from
the frame header or, for older images, the trailing word. Payloads that
are not a plain zstd frame are rejected.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/kernel/kexec_zboot.c | 125 +++++++++++++++++++++++++++++++++++-----
 kernel/Kconfig.kexec            |   1 +
 2 files changed, 110 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
index e7b4315d4594..2fc3c9ff0880 100644
--- a/arch/arm64/kernel/kexec_zboot.c
+++ b/arch/arm64/kernel/kexec_zboot.c
@@ -1,10 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
  * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
- * around a gzip-compressed arm64 Image. Verify the signature over the whole
- * file, decompress the payload, and load the Image with the arm64 Image
- * loader. zlib is used directly as the lib/decompress_* helpers are __init
- * only.
+ * around a compressed arm64 Image. Verify the signature over the whole file,
+ * decompress the payload, and load the Image with the arm64 Image loader.
+ * zlib/zstd are used directly as the lib/decompress_* helpers are __init only.
  */
 
 #define pr_fmt(fmt)	"kexec_file(zboot): " fmt
@@ -23,6 +22,7 @@
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
 #include <linux/zlib.h>
+#include <linux/zstd.h>
 
 #include <asm/image.h>
 
@@ -33,7 +33,7 @@ struct arm64_zboot_header {
 	__le32	payload_offset;
 	__le32	payload_size;
 	__le64	load_size;		/* decompressed Image size */
-	char	compression_type[32];	/* "gzip" */
+	char	compression_type[32];	/* "gzip" or "zstd" */
 	__le32	linux_magic;		/* LINUX_PE_MAGIC */
 	__le32	pe_header_offset;
 };
@@ -47,16 +47,23 @@ static_assert(sizeof(struct arm64_zboot_header) == 0x40);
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
 
-/* Validate the header and locate the gzip payload. */
+/* Validate the header and locate the payload. */
 static int zboot_parse(const char *buf, unsigned long len,
-		       const u8 **payload, unsigned long *payload_len)
+		       const u8 **payload, unsigned long *payload_len,
+		       enum zboot_comp *comp)
 {
 	const struct arm64_zboot_header *h = (const void *)buf;
+	enum zboot_comp c;
 	u32 off, size;
 
 	if (!buf || len < sizeof(*h))
@@ -69,27 +76,37 @@ static int zboot_parse(const char *buf, unsigned long len,
 	    le32_to_cpu(h->pe_header_offset) >= len)
 		return -ENOEXEC;
 
-	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+	if (!strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+		c = ZBOOT_COMP_GZIP;
+	/* Pre-0b2c29fb68f8 kernels recorded "zstd22"; the layout is the same. */
+	else if (!strncmp(h->compression_type, "zstd", sizeof(h->compression_type)) ||
+		 !strncmp(h->compression_type, "zstd22", sizeof(h->compression_type)))
+		c = ZBOOT_COMP_ZSTD;
+	else
 		return -ENOEXEC;
 
 	off = le32_to_cpu(h->payload_offset);
 	size = le32_to_cpu(h->payload_size);
 
-	/* Payload (with gzip framing) must lie within the file. */
-	if (off < sizeof(*h) || off > len || size > len - off ||
-	    size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN)
+	/* The payload must lie within the file. */
+	if (off < sizeof(*h) || off > len || size > len - off)
+		return -ENOEXEC;
+	if (c == ZBOOT_COMP_GZIP ? size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN
+				 : size < 8)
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
 
 /* Inflate a gzip stream into a pre-sized buffer and check its CRC. */
@@ -164,6 +181,68 @@ static int zboot_gunzip(const u8 *in, unsigned long in_len,
 	return 0;
 }
 
+/* Decompress one zstd frame; it carries its own integrity checksum. */
+static int zboot_unzstd(const u8 *in, unsigned long in_len,
+			void *out, unsigned long out_len)
+{
+	zstd_dctx *dctx;
+	void *workspace;
+	size_t wslen, rc;
+	int ret = -EIO;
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
+/*
+ * Older images (pre-9bb15b6bedd5) append the uncompressed size after the
+ * frame instead of recording it in the frame header.
+ */
+static int zboot_zstd_isize(const u8 *payload, unsigned long payload_len,
+			    const u8 *buf_end, u32 *isize)
+{
+	zstd_frame_header hdr;
+	size_t rc;
+
+	rc = zstd_get_frame_header(&hdr, payload, payload_len);
+	if (rc)
+		return -EINVAL;
+	/* hdr is only valid on success, and must be a plain frame. */
+	if (hdr.frameType != ZSTD_frame)
+		return -EINVAL;
+
+	/* zstd_decompress_dctx() also accepts trailing frames. */
+	rc = zstd_find_frame_compressed_size(payload, payload_len);
+	if (zstd_is_error(rc) || rc != payload_len)
+		return -EINVAL;
+
+	if (hdr.frameContentSize != ZSTD_CONTENTSIZE_UNKNOWN) {
+		if (!hdr.frameContentSize ||
+		    hdr.frameContentSize > ZBOOT_MAX_IMAGE_SIZE)
+			return -EINVAL;
+		*isize = hdr.frameContentSize;
+		return 0;
+	}
+
+	if (buf_end - payload < payload_len + sizeof(*isize))
+		return -EINVAL;
+
+	*isize = get_unaligned_le32(payload + payload_len);
+	return 0;
+}
+
 static void *zboot_load(struct kimage *image,
 			char *kernel, unsigned long kernel_len,
 			char *initrd, unsigned long initrd_len,
@@ -173,17 +252,28 @@ static void *zboot_load(struct kimage *image,
 	struct arm64_image_header *h;
 	const u8 *payload;
 	unsigned long payload_len;
+	enum zboot_comp comp;
 	void *image_buf, *ret;
 	u64 image_size, text_offset, memsz;
 	u32 isize;
 	int rc;
 
-	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len);
+	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len, &comp);
 	if (rc)
 		return ERR_PTR(rc);
 
-	/* The gzip trailer's last 4 bytes hold the uncompressed size. */
-	isize = get_unaligned_le32(payload + payload_len - 4);
+	if (comp == ZBOOT_COMP_GZIP) {
+		/* The gzip trailer's last 4 bytes hold the uncompressed size. */
+		isize = get_unaligned_le32(payload + payload_len - 4);
+	} else {
+		rc = zboot_zstd_isize(payload, payload_len,
+				      kernel + kernel_len, &isize);
+		if (rc) {
+			pr_err("zstd payload has no recorded size\n");
+			return ERR_PTR(rc);
+		}
+	}
+
 	if (isize < sizeof(struct arm64_image_header) ||
 	    isize > ZBOOT_MAX_IMAGE_SIZE) {
 		pr_err("Implausible decompressed size %u\n", isize);
@@ -194,7 +284,10 @@ static void *zboot_load(struct kimage *image,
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
index 7c88bfb63e92..95993a09dfe3 100644
--- a/kernel/Kconfig.kexec
+++ b/kernel/Kconfig.kexec
@@ -129,6 +129,7 @@ config KEXEC_ZBOOT
 	depends on KEXEC_FILE
 	select CRC32
 	select ZLIB_INFLATE
+	select ZSTD_DECOMPRESS
 	help
 	  Enable loading EFI zboot images with kexec_file_load(). The
 	  signature is verified over the whole PE/COFF wrapper and the

-- 
Git-155)

