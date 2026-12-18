Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585133;
	b=tCP6OAB4VmievFmhes0p9H18ZbbReBEP4Y9oOGOSjnIAAyd+m9iI4lSzFwJewjFElLki
	 kCj0ShoiFDQlnOT+ZpTNxoPHPRet3lJj/LwfhufXVv8CpvNu7oJI6Z3m22x1zwAdZHVcC
	 H+kttGaxqNwf5VIxDzbJYw1ilHEphjq6Yf5CNFDwfXb+m0TtqBeXhQGm9wfFI/CL2xQCd
	 XiGC6sFfvU8U6RSuJQg08gVsUORBbH6XvgrHx0EVbk0jSSVfsLMzMaSGRqKZL/IIU2m0l
	 bjdoGgZl+PBjCbW07KmSqVoat/LdllJKWy/McVKlIn7RPGpJeiauEaGg9p36mczXqfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585133;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=lGfhqtImZBdxmFI7s8OIqQFyknyI2ULunqRpQCpZgjs=;
	b=p8KmTzweLK+65IP5pzPRj1BvI0fV2OhMsSmBvmfmZrKigvdiUBfPIspb7YIXCSLhiIk2
	 zeFe/liXdLHY7opnvBAoT/5kGsTYO8fhqVEFEnCa3FJX2mH/bttOEzKNrrIGNz+zpg6SL
	 9Nh/wBl5cqCG3RN/aN2+mXnGGHmGZcRDfYkgAsV6MLIPFMR1OJD3qV5zOyVMxR5XMzmL/
	 RcBJQrdmZjWvSheTSLazG48BWlEXu9zlJKYLJ/ikbf9Jv6LDR83bLPQLDFUNYPeAwHS07
	 kN1jsB8CFayBk5b7KL7v3S08jb7uB0Wf3moRWawaRh6R2BDYM0GEDWmwTB9bhDLajnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YA2RfxpG;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aZQl6Euk;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1A3606A683
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1A3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YA2RfxpG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aZQl6Euk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585132;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lGfhqtImZBdxmFI7s8OIqQFyknyI2ULunqRpQCpZgjs=;
	b=YA2RfxpG1O5HyazsVb8AzUE1jabYlFo0ZF48Yns+fU2Ml8Nk48UqfjpiqbFeGaE+SCnXSS
	5YNJdIpZg/wprne/MmWhKXlNlqWCyS+WBhHPXE+z0wK0+VFhSwL4EvxvTZt4832fUGuNhP
	RGqhFB1ptNJq4OZmzTDEtJ5ZHi24xlI=
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-36-89G8HE3-PrGT0W9vCLnlgw-1; Fri, 18 Dec 2026 09:12:10 +0000
X-MC-Unique: 89G8HE3-PrGT0W9vCLnlgw-1
X-Mimecast-MFC-AGG-ID: 89G8HE3-PrGT0W9vCLnlgw_1797585129
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e93df2e267so941212b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797585129; x=1798189929; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lGfhqtImZBdxmFI7s8OIqQFyknyI2ULunqRpQCpZgjs=;
        b=aZQl6Euk7ZSbrkIYhriz9Wk15wDCpNK/xPnDDGNT/kJOqnyJEccDhc9vfkPrnxGUNv
         i57Gd1wAiBx+MLgzNmtf24fF1e8HAxw8XkbJsojwu4xquMn0uwxd1ybP7hjNukwITFgC
         iiufdmCIRcSQPvx8zJQlaRIoVTyFRdr/2mh8DKg9TdMVk9EJGP8mJ68Qth1ycU1nb1Nx
         4CiNQLaNLjnzXzoBhpmRRvgS3wBEp+O3YNdc5CAUl1WToz86U3ejg1XwW90vQ/h83REm
         bW22tjm+mh0PvgtyqkT2/NYawAxDNoRDLIWb0Ag4OCmhQIBhfE4OvT3mhYbkKZxmXLFq
         T1oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585129; x=1798189929;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lGfhqtImZBdxmFI7s8OIqQFyknyI2ULunqRpQCpZgjs=;
        b=V0L5doZPFTGViKyjVWRtmrHU+mZiO3FdOc4vYzefuxLEGeof4p6ZLYTfceulNwq6A0
         vnhxIqiBv4/x2EfKVJicIRwCLIvyLA700CjP07eoQbjx3UG6lY1+XN8vXWCizMhMOgmM
         MmE49ar+G8EeyNy/65BMJD0EM1ttIg1TtUzL4BgbJFQyp+3mVxMk/UBkFPFhyFNT7V7t
         JWvkezIdEocLKofWrfxljkPPkH2x7dHb+BqMlFO9CKp/MlBZDJCSndmQwWgYHTowAj5l
         7T+P5dy5JfBRBDG95iWqbAxwnj5z98n9aREyKR2RRUiKAWKcO/vbJ84YhX4Ds4xPq8d0
         3ONA==
X-Forwarded-Encrypted: i=1; AL+hErFGpGNOqcwgPWY/wEqv/uAvSl3U09EGHDQELGHKGo9AiP/l93k6Fiap97t0NrGU9hdBR5d2BTzTI+pN5mI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2nTzVk8kKYMb/QEqeeki1GJUPpVb9FZHUHmiq5UfJjDOTaIP/
	skJeyBdPLPM0vvTfzXbmBcxUZFnc5iRXGer4NeEBT5xV+M9X70GFlZu818LLcFwDjCsRWwSbey4
	ssqRFbNcQeFOrduQVfJKZzXDIA3GZIhymjoHihB1gpnPXjGJ+e/AfSLvgu/4UKcAi8Q==
X-Gm-Gg: AZFdTZefabsfz5oxnGEJnA2S+HSyEsZ1pSjhuXkvHx3EctCuQzKsrSTdw9HryfNG7j9
	acKITI/gbZe/A3BcsstUUN4gVs2DRDeoN2CAHizf9t5Qtih8PEATrJrqO3hNFlCh//ZozD2lJjB
	S7BYDfGN2RtKmGTgTWmzYStOeYUzvLP26ZhtBBfBEcEK8huIGXhxmsBC6fc1S4yVltWtXwpWkuz
	om9Nn5MY/OTH7a5At8FprvGghjNUCiC5eRn+iMA46ENCv+Fc5OvMMFOYxd37psqpq7GFSJUkgGw
	hpCcaoBN3tRMKvCihIGK64f6oCeKIko3MpOosMI8vyMIeY5Dx9AYSTO6VmOnvSCRo5Qyec56I1j
	FYsISJeRzXQxQqNxXfg3FRLDZyMwUc0YEECDhq9hneHNypadNwDtLmlU76bP2Qa4yDYoopakrJJ
	HoulxqgHo=
X-Received: by 2002:a05:6a00:1801:b0:8a0:3336:4b45 with SMTP id d2e1a72fcca58-8f210323b7bmr4254620b3a.12.1797585129150;
        Fri, 18 Dec 2026 01:12:09 -0800 (PST)
X-Received: by 2002:a05:6a00:1801:b0:8a0:3336:4b45 with SMTP id d2e1a72fcca58-8f210323b7bmr4254573b3a.12.1797585128345;
        Fri, 18 Dec 2026 01:12:08 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f16a:5ac:de56:d230:4043])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm10661122b3a.29.2026.12.18.01.12.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:07 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Fri, 18 Dec 2026 14:41:46 +0530
Subject: [PATCH v4 1/3] arm64: kexec_file: add EFI zboot image loader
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
Message-Id: <20261218-zboot-loader-v4-1-40c431cd185c@redhat.com>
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

On arm64 with CONFIG_EFI_ZBOOT the installed vmlinuz is an EFI zboot
image: a signed PE/COFF wrapper around a gzip-compressed bare Image.
kexec_file_load() only has a loader for the bare Image, so it rejects a
zboot file at probe with -ENOEXEC; under Secure Boot, where it is the
only interface that verifies the signature, this leaves kdump without a
crash kernel.

Add a kexec_file loader for zboot, enabled by the new CONFIG_KEXEC_ZBOOT
option: verify the PE signature over the whole file, decompress the gzip
payload in the kernel, and load the resulting Image through the existing
Image loader.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 arch/arm64/Kconfig              |   1 +
 arch/arm64/kernel/Makefile      |   1 +
 arch/arm64/kernel/kexec_zboot.c | 271 ++++++++++++++++++++++++++++++++++++++++
 kernel/Kconfig.kexec            |  14 +++
 4 files changed, 287 insertions(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index f28c54007cf9..1aca2e8a92ec 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -91,6 +91,7 @@ config ARM64
 	select ARCH_SUPPORTS_KEXEC_HANDOVER
 	select ARCH_SUPPORTS_KEXEC_IMAGE_VERIFY_SIG
 	select ARCH_SUPPORTS_KEXEC_SIG
+	select ARCH_SUPPORTS_KEXEC_ZBOOT
 	select ARCH_SUPPORTS_RMM
 	select ARCH_SUPPORTS_RT
 	select ARCH_SUPPORTS_SCHED_SMT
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
index 000000000000..e7b4315d4594
--- /dev/null
+++ b/arch/arm64/kernel/kexec_zboot.c
@@ -0,0 +1,271 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
+ * around a gzip-compressed arm64 Image. Verify the signature over the whole
+ * file, decompress the payload, and load the Image with the arm64 Image
+ * loader. zlib is used directly as the lib/decompress_* helpers are __init
+ * only.
+ */
+
+#define pr_fmt(fmt)	"kexec_file(zboot): " fmt
+
+#include <linux/crc32.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/kernel.h>
+#include <linux/kexec.h>
+#include <linux/overflow.h>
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
+	__le64	load_size;		/* decompressed Image size */
+	char	compression_type[32];	/* "gzip" */
+	__le32	linux_magic;		/* LINUX_PE_MAGIC */
+	__le32	pe_header_offset;
+};
+
+static_assert(sizeof(struct arm64_zboot_header) == 0x40);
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
+/* Validate the header and locate the gzip payload. */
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
+	    memcmp(h->image_type, "zimg", sizeof(h->image_type)) ||
+	    le32_to_cpu(h->linux_magic) != LINUX_PE_MAGIC ||
+	    le32_to_cpu(h->pe_header_offset) < sizeof(*h) ||
+	    le32_to_cpu(h->pe_header_offset) >= len)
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
+/* Inflate a gzip stream into a pre-sized buffer and check its CRC. */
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
+	if (flg & 0xe0)				/* FDICT or reserved bits */
+		return -EINVAL;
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
+	if (rc != Z_STREAM_END || strm.total_out != out_len ||
+	    strm.avail_in)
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
+	struct arm64_image_header *h;
+	const u8 *payload;
+	unsigned long payload_len;
+	void *image_buf, *ret;
+	u64 image_size, text_offset, memsz;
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
+		pr_err("Decompressed payload is not an arm64 Image: %d\n", rc);
+		goto err_free_buf;
+	}
+
+	h = image_buf;
+	image_size = le64_to_cpu(h->image_size);
+	text_offset = le64_to_cpu(h->text_offset);
+
+	/*
+	 * image_load() drops text_offset again, so the Image must fit in
+	 * image_size; its ALIGN() also wraps near ULONG_MAX and would make
+	 * it retry the same memory hole forever.
+	 */
+	if (image_size < isize ||
+	    check_add_overflow(image_size, text_offset, &memsz) ||
+	    memsz > ULONG_MAX - (PAGE_SIZE - 1)) {
+		pr_err("Invalid size in the Image header\n");
+		rc = -EINVAL;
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
index b7e29e4d4ad0..7c88bfb63e92 100644
--- a/kernel/Kconfig.kexec
+++ b/kernel/Kconfig.kexec
@@ -120,6 +120,20 @@ config KEXEC_BZIMAGE_VERIFY_SIG
 	help
 	  Enable bzImage signature verification support.
 
+config ARCH_SUPPORTS_KEXEC_ZBOOT
+	bool
+
+config KEXEC_ZBOOT
+	bool
+	default y if ARCH_SUPPORTS_KEXEC_ZBOOT
+	depends on KEXEC_FILE
+	select CRC32
+	select ZLIB_INFLATE
+	help
+	  Enable loading EFI zboot images with kexec_file_load(). The
+	  signature is verified over the whole PE/COFF wrapper and the
+	  compressed Image it contains is decompressed in the kernel.
+
 config ARCH_SUPPORTS_KEXEC_JUMP
 	bool
 

-- 
Git-155)

