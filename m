Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831415;
	b=YRwgpUGi7gH/P4BHHE5UKW1IuZL0ccAGmhUiNe5AbRY3t0f2DJAI7Flryyi7Z4tHsBrd
	 C33YN/uPLmj06Gtr4da+8qAkZ3pxfdMUrE+IZR78H3mryKzslLdB7hV9VJzi7q1YuHUBm
	 go+qbyjpxUyBciFnQs/UaZ2AMKhXRyD2GSO6oLbw6vhOI2ca1xaN1+czJrSI8Rk8jKs2i
	 UD9HUL+5xWO83tlw+GqtN4Y9Vs1lcBiIUcg7Js2KP+m8C/vVhZEiLPlPHfrbf4ueuKgAZ
	 BD25fuKtjfsYvJmdKf7Eh755aJ91/w2M69XmelOzduohsmle84mTb59g3mXbWRDtpPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831415;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=3SgPLgVleUFcoWvHsFCyl2Tjalt8Yv8Ad3qPQ+zeB70=;
	b=gGJaEyX/hoeIG1B60XDGZ7Cai1O6PUzntqTWWbX9Qfh/UjCf2F/+p+BVwcXGxFVgQu9P
	 sNv3c9enj328nduBaYcQwON1ImXq6zY3L18c7ulZ/Qixz6NTwVhWXc8TCFWS6CMDcBm6c
	 KeA6ZYEvd4tKSwxXqvohGnjmrAA/9VoeYMhQrC+5px4KiVxjZQEgZxrli3QZU6ZfCvjS5
	 qY2iIGnIpPuhz07LOuiTFZwOB3/b3xC1RRbCYr3x4nX6+c7iFvuKz9Y7m5Wow+21Dq04K
	 VA0Ia4VnNKpmLa/nCqJGtQI8Epnqwm3QNU8Sy8BEmQY59oY0gdvN0OhsvHuVWmsQOgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZAenCbM0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ryVIkonp;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A583606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A583606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZAenCbM0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ryVIkonp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796831413;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3SgPLgVleUFcoWvHsFCyl2Tjalt8Yv8Ad3qPQ+zeB70=;
	b=ZAenCbM02QQ5gj6hg0x7+TCH2l4lT1ZQvvKwFcvQlMUM+XV5cIzc2lZxSVQ8pESMu5TPxB
	VsjJnuLXRXMcOekdABtsb2GQ3o7N8ircrq1p8nKqmsXQ6AWfVeh6I9tBYNG0K1H+GYQLTp
	wSxSm1Ms+PY1/s7dK7k+dx4YXXmKK5c=
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-531-3IYz9BYMPvWd-UIIR4zzAw-1; Wed, 9 Dec 2026 15:50:12 +0000
X-MC-Unique: 3IYz9BYMPvWd-UIIR4zzAw-1
X-Mimecast-MFC-AGG-ID: 3IYz9BYMPvWd-UIIR4zzAw_1796831411
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso550677a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796831411; x=1797436211; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3SgPLgVleUFcoWvHsFCyl2Tjalt8Yv8Ad3qPQ+zeB70=;
        b=ryVIkonpgwICL5eB7vctzOShRvS75mmZ9YqS8Wb4/zIwNtSQ87dA3ms/J+/hE4BgqH
         fG5jJEjgDgDenKC/FaOimOBqQ++g4dsTzfWVqyk331JelZON8TVket2eyikGILMDAd/Z
         swEacHeHMUCfUnXq9eb+go5yY0bhcO5aM5ryKRTG5eHjsIYowmSs2szds7ApA+9PpMvr
         JJfGNKxfwtWtCFwm+SBy6ahnmpC2VmGRsEHUJxz1lrxjLVp5oOPt7clhn3JRSaOTpu8m
         f2kOvdGQ9+6qiKS1DrGl5dSzBll+0AFW1EQ2RoSatTPyQe3Tu8MgBV2b/Ss6Dyo47c88
         uvCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831411; x=1797436211;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3SgPLgVleUFcoWvHsFCyl2Tjalt8Yv8Ad3qPQ+zeB70=;
        b=p8tgwVdq9aq/8zPEVoBzWIu6It0BjsbjNb+hLnxB4iVURH5yJGOSPPGmSt3Xxp35zG
         DmvJDi/XEoZJOfMs6Orjv2oLio7FO7eaQOoxJ/eJFQhZpxdFxpyGGGTnr6W0T6k8ojVZ
         OwoQJzNJ9OcAtK5r45U8Y0+4LcWoha/AtxcvIEPwTuzp9CUeWLTt6XgKQ2lZkH5Ghuv9
         Zx2O9hDUvM1KZuRpz0l9cc1taky1k0DUFwOb0XyEi91MYSj7eQUV176w2iBk5oodZs2t
         J0IG9uss9ssxS9VKHocy1iKtrPIhyIn/rykAxqB5PKJ+1L+jp0TEx+/7RE94bwJGqgT6
         C25A==
X-Forwarded-Encrypted: i=1; AL+hErGTasrvOiDydiU4Oi/3+Ec6y7mmmenSRuR6U9W+aH7ARUu6E7SeybTWFM0d+mwzxrCulFIS7jb4QCysdts=@vger.kernel.org
X-Gm-Message-State: AB4q+uH872c8ElIH5yVWq6U82YeK5pwH/0aDrxvPZciZZ14qqOMT49sI
	xxPF+p5KeE1y1ujNNXfRpQLNVek1BkplB+/PZKHXMQ+9qEWmiaD6Y2YWoXxu7UcFgWiydDzEDoM
	E3QaMV6mwLrY+s4JNKWGSpgR4vGRB4Efy3QAtInsFWPHGH7uKQrKoUG198JLt7EBTMg==
X-Gm-Gg: AZFdTZcPzohG0BRWpLstU2OwacuJFUyRDP5MFNPMfxZKtKQsHLfLdbAurzFWplInNOF
	BH5f8SvYXyXjrxZ/b9Re8SlXiTyJfbbRRQYFUgPV2NjG8hr53DH/0iXi3qAvq0UOn+9FvPOIuKj
	5q5FHnBbESxV30NNagZGbL2dUCrS35u9DhKzrm0zInk7t46Y+X4j522tb5wItPoebSaxddZLChZ
	SxCuK+g1nfXBepEIjSPjEVdNbyNM28X+DglrduvyUAOH3b8BPr6vrXCd5sWZbuO9SL6pkQBnr27
	WZoImfR4CSl4zKCVij3md2X3C1S70FVhxJBLKDwmxBswAm6CNqtletGk/2eHi5sXkPoOX6cpIct
	wjTV5M9fOpaJvLamUzYplUvqhqbDqit9htae9AHpnsd/DjRcUhHU0BGFIyPS9qTAJLdEqnkOdgw
	==
X-Received: by 2002:a17:902:e551:b0:2f0:4a4f:635 with SMTP id d9443c01a7336-2f42c599efamr35505755ad.49.1796831410645;
        Wed, 09 Dec 2026 07:50:10 -0800 (PST)
X-Received: by 2002:a17:902:e551:b0:2f0:4a4f:635 with SMTP id d9443c01a7336-2f42c599efamr35505415ad.49.1796831409954;
        Wed, 09 Dec 2026 07:50:09 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5867sm19274065ad.18.2026.12.09.07.50.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:50:09 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Wed, 09 Dec 2026 21:19:47 +0530
Subject: [PATCH 1/3] arm64: kexec_file: add EFI zboot image loader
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
Message-Id: <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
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

On arm64 with CONFIG_EFI_ZBOOT the installed vmlinuz is an EFI zboot
image: a signed PE/COFF wrapper around a gzip-compressed bare Image.
kexec_file_load() only has a loader for the bare Image, so it rejects a
zboot file at probe with -ENOEXEC; under Secure Boot, where it is the
only interface that verifies the signature, this leaves kdump without a
crash kernel.

Add a kexec_file loader for zboot, like x86's bzImage: verify the PE
signature over the whole file, decompress the gzip payload in the
kernel, and load the resulting Image through the existing Image loader.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/Kconfig              |   3 +
 arch/arm64/kernel/Makefile      |   1 +
 arch/arm64/kernel/kexec_zboot.c | 247 ++++++++++++++++++++++++++++++++++++++++
 kernel/Kconfig.kexec            |  15 +++
 4 files changed, 266 insertions(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index f28c54007cf9..3322b3d6438d 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -1784,6 +1784,9 @@ config ARCH_SELECTS_KEXEC_FILE
 	depends on KEXEC_FILE
 	select HAVE_IMA_KEXEC_OF if IMA
 
+config ARCH_SUPPORTS_KEXEC_ZBOOT
+	def_bool y
+
 config TRANS_TABLE
 	def_bool y
 	depends on HIBERNATION || KEXEC_CORE
diff --git a/arch/arm64/kernel/Makefile b/arch/arm64/kernel/Makefile
index fc5d1a0c38b3..3a795190cf91 100644
--- a/arch/arm64/kernel/Makefile
+++ b/arch/arm64/kernel/Makefile
@@ -65,6 +65,7 @@ obj-$(CONFIG_ELF_CORE)			+= elfcore.o
 obj-$(CONFIG_KEXEC_CORE)		+= machine_kexec.o relocate_kernel.o	\
 					   cpu-reset.o
 obj-$(CONFIG_KEXEC_FILE)		+= machine_kexec_file.o kexec_image.o
+obj-$(CONFIG_KEXEC_ZBOOT)		+= kexec_zboot.o
 obj-$(CONFIG_ARM64_RELOC_TEST)		+= arm64-reloc-test.o
 arm64-reloc-test-y := reloc_test_core.o reloc_test_syms.o
 obj-$(CONFIG_CRASH_DUMP)		+= crash_dump.o
diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
new file mode 100644
index 000000000000..1d06b14d52c0
--- /dev/null
+++ b/arch/arm64/kernel/kexec_zboot.c
@@ -0,0 +1,247 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
+ * around a gzip-compressed bare arm64 Image. The bare-Image loader does not
+ * recognise the wrapper, so without this loader a signed zboot image is
+ * rejected at probe (-ENOEXEC) and is unusable for kexec/kdump under Secure
+ * Boot.
+ *
+ * Like x86's bzImage, verify the PE signature over the whole file, decompress
+ * the payload in the kernel, and load the Image via the normal arm64 Image
+ * loader. zlib is used directly as the lib/decompress_* helpers are __init only.
+ */
+
+#define pr_fmt(fmt)	"kexec_file(zboot): " fmt
+
+#include <linux/crc32.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/kernel.h>
+#include <linux/kexec.h>
+#include <linux/pe.h>
+#include <linux/sizes.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/types.h>
+#include <linux/unaligned.h>
+#include <linux/vmalloc.h>
+#include <linux/zlib.h>
+
+#include <asm/image.h>
+
+/* EFI zboot header; see drivers/firmware/efi/libstub/zboot-header.S. */
+struct arm64_zboot_header {
+	__le32	msdos_magic;		/* "MZ" */
+	char	image_type[4];		/* "zimg" */
+	__le32	payload_offset;
+	__le32	payload_size;
+	__le32	reserved[2];
+	char	compression_type[32];	/* "gzip" */
+	__le32	linux_magic;		/* LINUX_PE_MAGIC */
+	__le32	pe_header_offset;
+};
+
+/* gzip framing (RFC 1952): 10-byte header, 8-byte trailer. */
+#define GZIP_HEADER_LEN		10
+#define GZIP_TRAILER_LEN	8
+
+/* Sanity bound on the decompressed Image size. */
+#define ZBOOT_MAX_IMAGE_SIZE	SZ_1G
+
+/* Kept alive until the loaded segments have been copied. */
+struct arm64_zboot_loader_data {
+	void *image_buf;
+};
+
+/* Validate the header and, on success, locate the embedded gzip payload. */
+static int zboot_parse(const char *buf, unsigned long len,
+		       const u8 **payload, unsigned long *payload_len)
+{
+	const struct arm64_zboot_header *h = (const void *)buf;
+	u32 off, size;
+
+	if (!buf || len < sizeof(*h))
+		return -ENOEXEC;
+
+	if ((le32_to_cpu(h->msdos_magic) & 0xffff) != IMAGE_DOS_SIGNATURE ||
+	    memcmp(h->image_type, "zimg", sizeof(h->image_type)))
+		return -ENOEXEC;
+
+	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+		return -ENOEXEC;
+
+	off = le32_to_cpu(h->payload_offset);
+	size = le32_to_cpu(h->payload_size);
+
+	/* Payload (with gzip framing) must lie within the file. */
+	if (off < sizeof(*h) || off > len || size > len - off ||
+	    size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN)
+		return -ENOEXEC;
+
+	if (payload) {
+		*payload = (const u8 *)buf + off;
+		*payload_len = size;
+	}
+	return 0;
+}
+
+static int zboot_probe(const char *kernel_buf, unsigned long kernel_len)
+{
+	return zboot_parse(kernel_buf, kernel_len, NULL, NULL);
+}
+
+/* Inflate a gzip stream into a pre-sized buffer and verify the trailer CRC. */
+static int zboot_gunzip(const u8 *in, unsigned long in_len,
+			void *out, unsigned long out_len)
+{
+	struct z_stream_s strm = {};
+	unsigned long hdr = GZIP_HEADER_LEN;
+	const u8 *nul;
+	u32 crc;
+	int rc, flg;
+
+	/* gzip magic (1f 8b) + deflate method (08), then the flag byte. */
+	if (in[0] != 0x1f || in[1] != 0x8b || in[2] != 0x08)
+		return -EINVAL;
+	flg = in[3];
+
+	if (flg & 0x04) {			/* FEXTRA */
+		if (hdr + 2 > in_len)
+			return -EINVAL;
+		hdr += 2 + get_unaligned_le16(in + hdr);
+		if (hdr > in_len)
+			return -EINVAL;
+	}
+	if (flg & 0x08) {			/* FNAME */
+		nul = memchr(in + hdr, 0, in_len - hdr);
+		if (!nul)
+			return -EINVAL;
+		hdr = nul - in + 1;
+	}
+	if (flg & 0x10) {			/* FCOMMENT */
+		nul = memchr(in + hdr, 0, in_len - hdr);
+		if (!nul)
+			return -EINVAL;
+		hdr = nul - in + 1;
+	}
+	if (flg & 0x02)				/* FHCRC */
+		hdr += 2;
+	if (hdr > in_len - GZIP_TRAILER_LEN)
+		return -EINVAL;
+
+	strm.workspace = vmalloc(zlib_inflate_workspacesize());
+	if (!strm.workspace)
+		return -ENOMEM;
+
+	rc = zlib_inflateInit2(&strm, -MAX_WBITS);
+	if (rc != Z_OK) {
+		vfree(strm.workspace);
+		return -EIO;
+	}
+
+	strm.next_in = (u8 *)in + hdr;
+	strm.avail_in = in_len - hdr - GZIP_TRAILER_LEN;
+	strm.next_out = out;
+	strm.avail_out = out_len;
+
+	rc = zlib_inflate(&strm, Z_FINISH);
+	zlib_inflateEnd(&strm);
+	vfree(strm.workspace);
+
+	if (rc != Z_STREAM_END || strm.total_out != out_len)
+		return -EIO;
+
+	/* Check the payload against the gzip trailer CRC32. */
+	crc = crc32_le(~0, out, out_len) ^ ~0;
+	if (crc != get_unaligned_le32(in + in_len - GZIP_TRAILER_LEN))
+		return -EBADMSG;
+
+	return 0;
+}
+
+static void *zboot_load(struct kimage *image,
+			char *kernel, unsigned long kernel_len,
+			char *initrd, unsigned long initrd_len,
+			char *cmdline, unsigned long cmdline_len)
+{
+	struct arm64_zboot_loader_data *ldata;
+	const u8 *payload;
+	unsigned long payload_len;
+	void *image_buf, *ret;
+	u32 isize;
+	int rc;
+
+	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len);
+	if (rc)
+		return ERR_PTR(rc);
+
+	/* The gzip trailer's last 4 bytes hold the uncompressed size. */
+	isize = get_unaligned_le32(payload + payload_len - 4);
+	if (isize < sizeof(struct arm64_image_header) ||
+	    isize > ZBOOT_MAX_IMAGE_SIZE) {
+		pr_err("Implausible decompressed size %u\n", isize);
+		return ERR_PTR(-EINVAL);
+	}
+
+	image_buf = vmalloc(isize);
+	if (!image_buf)
+		return ERR_PTR(-ENOMEM);
+
+	rc = zboot_gunzip(payload, payload_len, image_buf, isize);
+	if (rc) {
+		pr_err("Failed to decompress payload: %d\n", rc);
+		goto err_free_buf;
+	}
+
+	/* The decompressed payload must be a bare arm64 Image. */
+	rc = kexec_image_ops.probe(image_buf, isize);
+	if (rc) {
+		pr_err("Decompressed payload is not an arm64 Image\n");
+		goto err_free_buf;
+	}
+
+	kexec_dprintk("Inflated %lu byte payload into %u byte Image\n",
+		      payload_len, isize);
+
+	ldata = kzalloc_obj(*ldata);
+	if (!ldata) {
+		rc = -ENOMEM;
+		goto err_free_buf;
+	}
+
+	/* Hand the decompressed Image to the normal arm64 Image loader. */
+	ret = kexec_image_ops.load(image, image_buf, isize, initrd, initrd_len,
+				   cmdline, cmdline_len);
+	if (IS_ERR(ret)) {
+		rc = PTR_ERR(ret);
+		kfree(ldata);
+		goto err_free_buf;
+	}
+
+	/* image_buf is now a kexec segment; freed in zboot_cleanup(). */
+	ldata->image_buf = image_buf;
+	return ldata;
+
+err_free_buf:
+	vfree(image_buf);
+	return ERR_PTR(rc);
+}
+
+static int zboot_cleanup(void *loader_data)
+{
+	struct arm64_zboot_loader_data *ldata = loader_data;
+
+	if (ldata)
+		vfree(ldata->image_buf);
+
+	return 0;
+}
+
+const struct kexec_file_ops kexec_zboot_ops = {
+	.probe = zboot_probe,
+	.load = zboot_load,
+	.cleanup = zboot_cleanup,
+#ifdef CONFIG_KEXEC_IMAGE_VERIFY_SIG
+	.verify_sig = kexec_kernel_verify_pe_sig,
+#endif
+};
diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
index b7e29e4d4ad0..5b08d6785ec4 100644
--- a/kernel/Kconfig.kexec
+++ b/kernel/Kconfig.kexec
@@ -111,6 +111,21 @@ config KEXEC_IMAGE_VERIFY_SIG
 config ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG
 	bool
 
+config KEXEC_ZBOOT
+	bool "Enable loading EFI zboot images with kexec_file_load() (ARM)"
+	default y
+	depends on ARCH_SUPPORTS_KEXEC_ZBOOT
+	depends on KEXEC_FILE
+	select CRC32
+	select ZLIB_INFLATE
+	help
+	  Let kexec_file_load() accept an EFI zboot image (vmlinuz.efi): the
+	  PE/COFF wrapper around a gzip-compressed Image that distributions sign
+	  for Secure Boot. The signature is verified over the whole file and the
+	  payload is decompressed in the kernel, so the signed kernel image a
+	  distribution ships can be kexec'ed, and used for kdump, without user
+	  space first unwrapping an unsigned Image.
+
 config KEXEC_BZIMAGE_VERIFY_SIG
 	bool "Enable bzImage signature verification support"
 	depends on ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG

-- 
Git-155)

