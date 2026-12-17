Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512161;
	b=1TdIQV9MFlBQwEpgojj/JUA2tEBGb/XkOZN70PJ5WIIt92Hq+PJmD7oa8xzN6Q5Vmaqs
	 sTB6JEq1G1rCja3CwCQZW1rlDQ0OV5ilG3ZuJDWxbzKPxFWbOUO1NbuJgsA7BHo32ojOs
	 P3gJ+LCkeaaWbmZ/Q8FcLtX3SOzNPqBeVXi9NS9MpDuFovBrhuMhCzgNCnn0cNmDrhvb/
	 1RwRwnquIj/7Ge8deYelejxhRdmBwLFO85a8WSe+clkvn328yXVxC1jZFLo5SLqNrCJdy
	 u67jad93iujD/b7nQ5o/GlU306UXprYKdyB/X3yDjDbeaA1EY78CIqyYUGJeadmz+cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512161;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=d8U8XzfIT7Cbw7wYXFPCvRXzYiHZxECZibKkNkKjaKI=;
	b=TMyHfC5zp+wM0cSyCV+ZZTWgt4gGmahuX7ZLmaQBNsMxuioWPRWE5wC+Imwn0+sWGhLa
	 ccD7S0CDtgB8wQp3KMNsOcjP7/ncToJy45qOgOb3+/qf8MDl60XsOkju2oqT4foNJfFIu
	 cK7u2Klc3jq/M61EY2J2xr8VPONZGDwuORg2czN7eDaIdPEHyMJb1SEzVeG1r1A4QX8wX
	 SdgNHlWkRx1s3FxZP2vTBnQJt4nevidWN4C6cLFJwYq8hXiAwrKQXzbhJDjBbujuHYBZO
	 pJFIoIAixraH/MCmkFpi/QJwGSFlkxbGBvh3edEUGiGxYwS6hgBYpcy9Ggcfl5Dwx3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FAoR+xxu;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hGYuSbg0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE474606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE474606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FAoR+xxu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hGYuSbg0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797512159;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d8U8XzfIT7Cbw7wYXFPCvRXzYiHZxECZibKkNkKjaKI=;
	b=FAoR+xxuCryHbUyW9YkZRmOextZx4tQ0oroWJS7DWcjFcXAFmHtYDwn9O3nZFS6cFSZP0D
	vcHPLi0T7Jy1WWzdgcXS1GxuJAsR/IOHTJ5PJXYTzkX2G7xDksiaxu95Hu4AsMMydsQX2V
	k0WZifEmK6TfL6qAh0idzyG3BIbc4JM=
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-317-GwXVU006MyyfnxfoylX5Rw-1; Thu, 17 Dec 2026 12:55:58 +0000
X-MC-Unique: GwXVU006MyyfnxfoylX5Rw-1
X-Mimecast-MFC-AGG-ID: GwXVU006MyyfnxfoylX5Rw_1797512157
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8eeeab248d0so434508b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797512157; x=1798116957; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d8U8XzfIT7Cbw7wYXFPCvRXzYiHZxECZibKkNkKjaKI=;
        b=hGYuSbg0escTwoitO5kZnVcN8eOBOm2zBtR/6y7R6EWLchyTnis/iOpgJl0F5Z74eC
         ob0nCFzIAf73yZ0VrW7yChm7kdpsvpGPxGVZw3G16vu5VYKIIA8R6FfK1xNWmK3EhlJL
         zsp2mjDLs/LKAebLn1XPY3KXrRl+JNZL+vishS1HZs65y/29oIaPk9ODeHctvLvFXw/W
         N7Dg8hYlZ57xopCwOJVvmYjjJcxI3mOtrJSYGdb2xtLJ5owzBb+23UTjo270pE/WeRPv
         y/yFV3NqVTpXrX5RyqeZrq9/ovEQ8RzNBss9R6XFlmfJXIvNhVTDuy0o3NFAl4zYwMH5
         BUUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512157; x=1798116957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d8U8XzfIT7Cbw7wYXFPCvRXzYiHZxECZibKkNkKjaKI=;
        b=KQkbRVguP3UeS92R3BpshBhD/xgMa7IuebBiu9dUrUHmK5rycq/0LKjRsaso9sYxAc
         KdcD5Z6jAXoRWqEUYHlfz9Oedc2acbYQOJMEgQnA8tcZAbWTEsyWj0qRJhb0ZmVJV1Xv
         tTdXNjpbswncBKIOCP/CHeC3eXOGafc5d8/NKR/QUKCLCfYZgDQ0wSEJWCRuTROPTUa/
         pqHttCrNiSZniPhRPmlQBJiA1tu851oWRt7aHi2TWyzufaab3s6z2yf1MWeQcHZZpbSy
         kM8rlq2vL+E46IkwRwG+etUMrEiuaJn84MHOg0obnKG1v1wHPqTyKKCRl/qX3rKvAfZY
         NDBg==
X-Forwarded-Encrypted: i=1; AL+hErFtcDbc+IBQt0QP3YnY4zrTuL62o1VjgRrXLYzrP7px79CveiBDbAg9+aWwCtAHj30tmS/Z6JQ1Ie2ECwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6W5kpzu5p48iY/DX9+igBnk3SIiFUWbz0ae25mUrMecILhLw0
	8TvDt5xj5pMOx9k4gQYanFpGsMcD15zDhGjgx2706WXhAF4iS6mm4EuXquGBu3+QGDQPuKbjAQn
	opZF3M1VHifGB0wG3NiegY3pkekzWF6eciom1DWyXFKrH5jjxPQlc/rUIz08RWK0EPA==
X-Gm-Gg: AZFdTZc5ijUsUkqzoh36IqWmUs6VrvbLYuRlOZXxsRLyvXn0qguOHfcixSgg83sgxJm
	3bVIP7IHgyASb1yrHjul1Y6jrs7iOgStYDmwQllnTAP5xj5hTpG9Pu6esgl90iMVb23Aw2HV8bm
	yx93Kweecf3RD4ADHX255/tr43vcB5AGDNg4jm9rJgoCTK4/WvDLnCKxMYdn5mWQJRnWccvXOXz
	tl93Zxs1lguDpkFqDqhzLD0FHLe96xMCEy7purwAbrA0pSu6+VUWTt1/69Fy+kgYOzDqsSojOI3
	CbEXFV1fuRkEcTBH8Fmy11nzpMV2Ud/JTBRrQGEpNkmJ0Dn+a/B4m2BDli2Jpmt4hYHLmVrNAmi
	pzfU/NfqbYk848sH/TIEeqdfIVCniD7Ru4Thl0oPgUhiHXdRdBsVY0CWTIrH26m72zqJ/N4mYwd
	c=
X-Received: by 2002:a05:6a00:9090:b0:8e2:a046:66d5 with SMTP id d2e1a72fcca58-8f210ef0a19mr1324571b3a.28.1797512157135;
        Thu, 17 Dec 2026 04:55:57 -0800 (PST)
X-Received: by 2002:a05:6a00:9090:b0:8e2:a046:66d5 with SMTP id d2e1a72fcca58-8f210ef0a19mr1324534b3a.28.1797512156621;
        Thu, 17 Dec 2026 04:55:56 -0800 (PST)
Received: from [127.0.0.1] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm8270505b3a.53.2026.12.17.04.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:55:56 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Thu, 17 Dec 2026 18:25:24 +0530
Subject: [PATCH v3 3/3] arm64: kexec_file: support zstd zboot images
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
Message-Id: <20261217-zboot-loader-v3-3-3937e270e58a@redhat.com>
References: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
In-Reply-To: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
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
 arch/arm64/kernel/kexec_zboot.c | 120 ++++++++++++++++++++++++++++++++++------
 kernel/Kconfig.kexec            |   1 +
 2 files changed, 105 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
index e7b4315d4594..4fed1a51d35f 100644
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
@@ -164,6 +181,63 @@ static int zboot_gunzip(const u8 *in, unsigned long in_len,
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
@@ -173,17 +247,28 @@ static void *zboot_load(struct kimage *image,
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
@@ -194,7 +279,10 @@ static void *zboot_load(struct kimage *image,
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
index 46cc056acd8f..d785e5bd7c15 100644
--- a/kernel/Kconfig.kexec
+++ b/kernel/Kconfig.kexec
@@ -129,6 +129,7 @@ config KEXEC_ZBOOT
 	depends on KEXEC_FILE
 	select CRC32
 	select ZLIB_INFLATE
+	select ZSTD_DECOMPRESS
 
 config ARCH_SUPPORTS_KEXEC_JUMP
 	bool

-- 
Git-155)

