Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922428;
	b=vWSqn5PFdgVqYC8SWUzfBYkO50AJnXLAz1kQNzMs+ymkTLBIRu2OmBozuBHeCftIS30e
	 jx1YQrHnItYAyRramRWAJ8Z2XUmLoZVm7Sthjoe2s78Ap5E3FQ6sFEQ+1ro77v1sYWAU4
	 pWh1uwbmnZb9Yqc6afZkRq16GiZnQjmeaidlcXx5PUccyrAPgnssn4NpuKKfjUlSy6Nri
	 9QkcCRqeS4L62CVFLQK7X3wluN6F//eZdKpYuQilnNXQ/teji/nJ4sBEqHMnzsW9u3UkC
	 R2H+AxsnBEtwDBOgKxeoMVCN4H25ooMcPO4gP/NkEBmCbZ0tjbIu1ggi5MEAZb6FonQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922428;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=b0Rgxb5JHvF42/e8X81bgRHB/Slnw++DZg7PbV0X4a4=;
	b=W9W++HKFEVXiFK8rEym1BwPIdEogjbUAv1KRmCAEetQdC13mpBp4LTJydpSMiIohYkQw
	 OZ4Mo1pZmcB8ZaCC/opBly1zU0kp6wiEeBwnoI0w3wVf0dSEI3/KVc951z33uuzRWHS9u
	 y5/h4wslzCBl32cDytlO3PeWUE5V7u0nJNPC8OLWR/862myG6egGCTItO8w9Z+M9FWXeU
	 IwFGCiSq5C55rRIoh4tZOAjUxp4Z20gE6YiS3q08rq4XuwvbFAp7qUH+r1k+PAL+a2rsT
	 vPMeybWUqOepFnil9sS7GKCmasP9RZRhYCTrAzrGQtLOj58b0z+ZowofR8pLHWiu0eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cko7ji2B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD98606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cko7ji2B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E060E1F00936;
	Thu, 10 Dec 2026 17:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922427;
	bh=b0Rgxb5JHvF42/e8X81bgRHB/Slnw++DZg7PbV0X4a4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cko7ji2BzJUZL5nbi4/gxAlMzl68FwRcAsPQyj+Za2EdyNT3a1SrMaPY7kpYDA04F
	 kIl/5IniQVyqDM52sFYLizDMFWZPr2lP2dG91ifMeG0iUD8IeX/JSzfJjtnYhCGyZU
	 yVOdvmWIvYFq+DBbInRgoYKvDIc5Yy50Sh0kmrow3HJs6PWdd4n0Eyp3F3L8MW2kks
	 KC4Wa1CZiPu5ZKLVZeCKFuF//Ky1BSd7oiiHTvGLWL661M4lVo0/z/Auh4dqGRB96e
	 8s0Ey9M1ggGg9Liv9dNMdjbxaIoNLmzh7ZR3n6fa/szyXelTRHHQD5CtmmSfpOq7ts
	 tXGw3/77Q994Q==
Date: Thu, 10 Dec 2026 19:07:00 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org
Subject: Re: [PATCH 1/3] arm64: kexec_file: add EFI zboot image loader
Message-ID: <axrcNEq3lshrMbOR@kernel.org>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>

Hu Mukesh,

On Wed, Dec 09, 2026 at 09:19:47PM +0530, Mukesh Pilaniya wrote:
> On arm64 with CONFIG_EFI_ZBOOT the installed vmlinuz is an EFI zboot
> image: a signed PE/COFF wrapper around a gzip-compressed bare Image.
> kexec_file_load() only has a loader for the bare Image, so it rejects a
> zboot file at probe with -ENOEXEC; under Secure Boot, where it is the
> only interface that verifies the signature, this leaves kdump without a
> crash kernel.
> 
> Add a kexec_file loader for zboot, like x86's bzImage: verify the PE
> signature over the whole file, decompress the gzip payload in the
> kernel, and load the resulting Image through the existing Image loader.
> 
> Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
> ---
>  arch/arm64/Kconfig              |   3 +
>  arch/arm64/kernel/Makefile      |   1 +
>  arch/arm64/kernel/kexec_zboot.c | 247 ++++++++++++++++++++++++++++++++++++++++
>  kernel/Kconfig.kexec            |  15 +++
>  4 files changed, 266 insertions(+)
> 
> diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
> index f28c54007cf9..3322b3d6438d 100644
> --- a/arch/arm64/Kconfig
> +++ b/arch/arm64/Kconfig
> @@ -1784,6 +1784,9 @@ config ARCH_SELECTS_KEXEC_FILE
>  	depends on KEXEC_FILE
>  	select HAVE_IMA_KEXEC_OF if IMA
>  
> +config ARCH_SUPPORTS_KEXEC_ZBOOT
> +	def_bool y
> +
>  config TRANS_TABLE
>  	def_bool y
>  	depends on HIBERNATION || KEXEC_CORE
> diff --git a/arch/arm64/kernel/Makefile b/arch/arm64/kernel/Makefile
> index fc5d1a0c38b3..3a795190cf91 100644
> --- a/arch/arm64/kernel/Makefile
> +++ b/arch/arm64/kernel/Makefile
> @@ -65,6 +65,7 @@ obj-$(CONFIG_ELF_CORE)			+= elfcore.o
>  obj-$(CONFIG_KEXEC_CORE)		+= machine_kexec.o relocate_kernel.o	\
>  					   cpu-reset.o
>  obj-$(CONFIG_KEXEC_FILE)		+= machine_kexec_file.o kexec_image.o
> +obj-$(CONFIG_KEXEC_ZBOOT)		+= kexec_zboot.o
>  obj-$(CONFIG_ARM64_RELOC_TEST)		+= arm64-reloc-test.o
>  arm64-reloc-test-y := reloc_test_core.o reloc_test_syms.o
>  obj-$(CONFIG_CRASH_DUMP)		+= crash_dump.o
> diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
> new file mode 100644
> index 000000000000..1d06b14d52c0
> --- /dev/null
> +++ b/arch/arm64/kernel/kexec_zboot.c
> @@ -0,0 +1,247 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
> + * around a gzip-compressed bare arm64 Image. The bare-Image loader does not
> + * recognise the wrapper, so without this loader a signed zboot image is
> + * rejected at probe (-ENOEXEC) and is unusable for kexec/kdump under Secure
> + * Boot.
> + *
> + * Like x86's bzImage, verify the PE signature over the whole file, decompress
> + * the payload in the kernel, and load the Image via the normal arm64 Image
> + * loader. zlib is used directly as the lib/decompress_* helpers are __init only.
> + */
> +
> +#define pr_fmt(fmt)	"kexec_file(zboot): " fmt
> +
> +#include <linux/crc32.h>
> +#include <linux/err.h>
> +#include <linux/errno.h>
> +#include <linux/kernel.h>
> +#include <linux/kexec.h>
> +#include <linux/pe.h>
> +#include <linux/sizes.h>
> +#include <linux/slab.h>
> +#include <linux/string.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>
> +#include <linux/vmalloc.h>
> +#include <linux/zlib.h>
> +
> +#include <asm/image.h>
> +
> +/* EFI zboot header; see drivers/firmware/efi/libstub/zboot-header.S. */
> +struct arm64_zboot_header {
> +	__le32	msdos_magic;		/* "MZ" */
> +	char	image_type[4];		/* "zimg" */
> +	__le32	payload_offset;
> +	__le32	payload_size;
> +	__le32	reserved[2];
> +	char	compression_type[32];	/* "gzip" */
> +	__le32	linux_magic;		/* LINUX_PE_MAGIC */
> +	__le32	pe_header_offset;
> +};
> +
> +/* gzip framing (RFC 1952): 10-byte header, 8-byte trailer. */
> +#define GZIP_HEADER_LEN		10
> +#define GZIP_TRAILER_LEN	8
> +
> +/* Sanity bound on the decompressed Image size. */
> +#define ZBOOT_MAX_IMAGE_SIZE	SZ_1G
> +
> +/* Kept alive until the loaded segments have been copied. */
> +struct arm64_zboot_loader_data {
> +	void *image_buf;
> +};
> +
> +/* Validate the header and, on success, locate the embedded gzip payload. */
> +static int zboot_parse(const char *buf, unsigned long len,
> +		       const u8 **payload, unsigned long *payload_len)
> +{
> +	const struct arm64_zboot_header *h = (const void *)buf;
> +	u32 off, size;
> +
> +	if (!buf || len < sizeof(*h))
> +		return -ENOEXEC;
> +
> +	if ((le32_to_cpu(h->msdos_magic) & 0xffff) != IMAGE_DOS_SIGNATURE ||
> +	    memcmp(h->image_type, "zimg", sizeof(h->image_type)))
> +		return -ENOEXEC;
> +
> +	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
> +		return -ENOEXEC;
> +
> +	off = le32_to_cpu(h->payload_offset);
> +	size = le32_to_cpu(h->payload_size);
> +
> +	/* Payload (with gzip framing) must lie within the file. */
> +	if (off < sizeof(*h) || off > len || size > len - off ||
> +	    size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN)
> +		return -ENOEXEC;
> +
> +	if (payload) {
> +		*payload = (const u8 *)buf + off;
> +		*payload_len = size;
> +	}
> +	return 0;
> +}
> +
> +static int zboot_probe(const char *kernel_buf, unsigned long kernel_len)
> +{
> +	return zboot_parse(kernel_buf, kernel_len, NULL, NULL);
> +}
> +
> +/* Inflate a gzip stream into a pre-sized buffer and verify the trailer CRC. */
> +static int zboot_gunzip(const u8 *in, unsigned long in_len,
> +			void *out, unsigned long out_len)
> +{
> +	struct z_stream_s strm = {};
> +	unsigned long hdr = GZIP_HEADER_LEN;
> +	const u8 *nul;
> +	u32 crc;
> +	int rc, flg;
> +
> +	/* gzip magic (1f 8b) + deflate method (08), then the flag byte. */
> +	if (in[0] != 0x1f || in[1] != 0x8b || in[2] != 0x08)
> +		return -EINVAL;
> +	flg = in[3];
> +
> +	if (flg & 0x04) {			/* FEXTRA */
> +		if (hdr + 2 > in_len)
> +			return -EINVAL;
> +		hdr += 2 + get_unaligned_le16(in + hdr);
> +		if (hdr > in_len)
> +			return -EINVAL;
> +	}
> +	if (flg & 0x08) {			/* FNAME */
> +		nul = memchr(in + hdr, 0, in_len - hdr);
> +		if (!nul)
> +			return -EINVAL;
> +		hdr = nul - in + 1;
> +	}
> +	if (flg & 0x10) {			/* FCOMMENT */
> +		nul = memchr(in + hdr, 0, in_len - hdr);
> +		if (!nul)
> +			return -EINVAL;
> +		hdr = nul - in + 1;
> +	}
> +	if (flg & 0x02)				/* FHCRC */
> +		hdr += 2;
> +	if (hdr > in_len - GZIP_TRAILER_LEN)
> +		return -EINVAL;
> +
> +	strm.workspace = vmalloc(zlib_inflate_workspacesize());
> +	if (!strm.workspace)
> +		return -ENOMEM;
> +
> +	rc = zlib_inflateInit2(&strm, -MAX_WBITS);
> +	if (rc != Z_OK) {
> +		vfree(strm.workspace);
> +		return -EIO;
> +	}
> +
> +	strm.next_in = (u8 *)in + hdr;
> +	strm.avail_in = in_len - hdr - GZIP_TRAILER_LEN;
> +	strm.next_out = out;
> +	strm.avail_out = out_len;
> +
> +	rc = zlib_inflate(&strm, Z_FINISH);
> +	zlib_inflateEnd(&strm);
> +	vfree(strm.workspace);
> +
> +	if (rc != Z_STREAM_END || strm.total_out != out_len)
> +		return -EIO;
> +
> +	/* Check the payload against the gzip trailer CRC32. */
> +	crc = crc32_le(~0, out, out_len) ^ ~0;
> +	if (crc != get_unaligned_le32(in + in_len - GZIP_TRAILER_LEN))
> +		return -EBADMSG;
> +
> +	return 0;
> +}
> +
> +static void *zboot_load(struct kimage *image,
> +			char *kernel, unsigned long kernel_len,
> +			char *initrd, unsigned long initrd_len,
> +			char *cmdline, unsigned long cmdline_len)
> +{
> +	struct arm64_zboot_loader_data *ldata;
> +	const u8 *payload;
> +	unsigned long payload_len;
> +	void *image_buf, *ret;
> +	u32 isize;
> +	int rc;
> +
> +	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len);
> +	if (rc)
> +		return ERR_PTR(rc);
> +
> +	/* The gzip trailer's last 4 bytes hold the uncompressed size. */
> +	isize = get_unaligned_le32(payload + payload_len - 4);
> +	if (isize < sizeof(struct arm64_image_header) ||
> +	    isize > ZBOOT_MAX_IMAGE_SIZE) {
> +		pr_err("Implausible decompressed size %u\n", isize);
> +		return ERR_PTR(-EINVAL);
> +	}
> +
> +	image_buf = vmalloc(isize);
> +	if (!image_buf)
> +		return ERR_PTR(-ENOMEM);
> +
> +	rc = zboot_gunzip(payload, payload_len, image_buf, isize);
> +	if (rc) {
> +		pr_err("Failed to decompress payload: %d\n", rc);
> +		goto err_free_buf;
> +	}
> +
> +	/* The decompressed payload must be a bare arm64 Image. */
> +	rc = kexec_image_ops.probe(image_buf, isize);
> +	if (rc) {
> +		pr_err("Decompressed payload is not an arm64 Image\n");
> +		goto err_free_buf;
> +	}
> +
> +	kexec_dprintk("Inflated %lu byte payload into %u byte Image\n",
> +		      payload_len, isize);
> +
> +	ldata = kzalloc_obj(*ldata);
> +	if (!ldata) {
> +		rc = -ENOMEM;
> +		goto err_free_buf;
> +	}
> +
> +	/* Hand the decompressed Image to the normal arm64 Image loader. */
> +	ret = kexec_image_ops.load(image, image_buf, isize, initrd, initrd_len,
> +				   cmdline, cmdline_len);
> +	if (IS_ERR(ret)) {
> +		rc = PTR_ERR(ret);
> +		kfree(ldata);
> +		goto err_free_buf;
> +	}
> +
> +	/* image_buf is now a kexec segment; freed in zboot_cleanup(). */
> +	ldata->image_buf = image_buf;
> +	return ldata;
> +
> +err_free_buf:
> +	vfree(image_buf);
> +	return ERR_PTR(rc);
> +}
> +
> +static int zboot_cleanup(void *loader_data)
> +{
> +	struct arm64_zboot_loader_data *ldata = loader_data;
> +
> +	if (ldata)
> +		vfree(ldata->image_buf);
> +
> +	return 0;
> +}
> +
> +const struct kexec_file_ops kexec_zboot_ops = {
> +	.probe = zboot_probe,
> +	.load = zboot_load,
> +	.cleanup = zboot_cleanup,
> +#ifdef CONFIG_KEXEC_IMAGE_VERIFY_SIG
> +	.verify_sig = kexec_kernel_verify_pe_sig,
> +#endif
> +};
> diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
> index b7e29e4d4ad0..5b08d6785ec4 100644
> --- a/kernel/Kconfig.kexec
> +++ b/kernel/Kconfig.kexec
> @@ -111,6 +111,21 @@ config KEXEC_IMAGE_VERIFY_SIG
>  config ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG
>  	bool
>  
> +config KEXEC_ZBOOT
> +	bool "Enable loading EFI zboot images with kexec_file_load() (ARM)"

Does it have to be user visible option at all?

And if yes, can you move it so it won't be between two bzimage
configurations.

> +	default y
> +	depends on ARCH_SUPPORTS_KEXEC_ZBOOT
> +	depends on KEXEC_FILE
> +	select CRC32
> +	select ZLIB_INFLATE
> +	help
> +	  Let kexec_file_load() accept an EFI zboot image (vmlinuz.efi): the
> +	  PE/COFF wrapper around a gzip-compressed Image that distributions sign
> +	  for Secure Boot. The signature is verified over the whole file and the
> +	  payload is decompressed in the kernel, so the signed kernel image a
> +	  distribution ships can be kexec'ed, and used for kdump, without user
> +	  space first unwrapping an unsigned Image.
> +
>  config KEXEC_BZIMAGE_VERIFY_SIG
>  	bool "Enable bzImage signature verification support"
>  	depends on ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG
> 
> -- 
> Git-155)
> 

-- 
Sincerely yours,
Mike.
