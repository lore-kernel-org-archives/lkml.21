Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233418;
	b=5Wjdl59xSuNY/dAGQhm5erXZE/92EeQWe8bAFKsiAghLF/8i0Y5Rqm45gV1y0K8oouaO
	 VnnO+XHSaGxsX9KW+83KzKe7UkNrXV6IlAyqY5p4d1ZbRwAreaoEVvJgDM+MKvW54N+uO
	 83pevs0gCkrW6J90iX/N0GA0mGKCgcRlkAsHao0QUlgBfYwc3/0Ez67D3L4QKLmxdq2So
	 bn4EdS8u0I1/ifa3hL9eTKAK3fseGYg3JhuM0sI9EgrahUjH+PUnsJ93ZFuMUuiH40Tkc
	 HkFoMvZRcmv4SHndXsUXRC/TS58Hp1ECmBcprKFTvQA7fa1vRLGMrhTXfIh4DPNNm9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233418;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vcYiSOk66ZiKOIQKKHs2s4O0IWAJBRyJVExUXlwXyGk=;
	b=Yw2glFimRsOJavNsT/Nx/5tsdTLWnN4gRUTKlhoA84FakeeCnbQKeC1h7BpagBUOmP/Q
	 r7c/LKIJAPx3LAsh4XexCdf3fPVW2p5TN3C+vZqxPeLiqGutPE4lVaC5d+jbJCowo0Cf1
	 aqYIVH/YVwyK/kj4Gc+hnUNqCfbw4A3DeQ5mqhDU00EbPx8CROYjRG1ZguNWXzzvT9/Yr
	 X1yY5ifXOj7I7eiOyJsPEM02cz567oAjLXUlN2dtsHcctTvFAFXd65xsRsskE8E1olV+n
	 pYVGPo7v1VpTB0G8dUVRnX+8WyHgaqFCeAUj2FPn43z1ZUcDdTAbpzyS2NWFUN2ou6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TunBpjC5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QFnrX59h;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C7B606BD04
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C7B606BD04
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TunBpjC5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QFnrX59h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797233417;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vcYiSOk66ZiKOIQKKHs2s4O0IWAJBRyJVExUXlwXyGk=;
	b=TunBpjC5DjIiEXbgM9Ql3k7MMccVfbVXgsE/ckIk/sNKsNcqLtpzhlyaOQqY8xs2EKHOLB
	9TqAKMvRxeufmhHRJPITAyA2O22o+1nNT8RFpnGCCHRhmjOW+d7PevlULtDYEj1tgUz5OM
	17EfpzKvmKhkygDiHESufyx2AyHj7bg=
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-683-7ciueLAKNvWYDKFBg3nRCA-1; Mon, 14 Dec 2026 07:30:14 +0000
X-MC-Unique: 7ciueLAKNvWYDKFBg3nRCA-1
X-Mimecast-MFC-AGG-ID: 7ciueLAKNvWYDKFBg3nRCA_1797233414
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so959011a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797233414; x=1797838214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vcYiSOk66ZiKOIQKKHs2s4O0IWAJBRyJVExUXlwXyGk=;
        b=QFnrX59hMZKOKz6o3mwX83v7C2+Vk1Nq+VwSy+1PmUiHCjge1RyvTdHwMqRs2xjRVi
         Ib7qOA0zS9U0NFr+pVNktzLGKHEfWifB53skkq92QiY/oYDAYenjmT9SI9Qtqqgk1giL
         q47t2oYf/zhx6tlSylCkb2zC4Pjrm8HDou5FW7IUX4mCfgNUvAVviuV3UuvHufQ9feVN
         VbiZTAKpNxRZJze4Zudb5LpJxUZ1+v9Q2DWv7KRWmvq1oeWsO1g6E/gEhLlYZORStxA0
         i6lPLnvTnb4DY5og9Rsdrkgh0Gv8syUo6xR5IMkSPsk57KVStdhTCRXY01GE7asb5sDa
         OEvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233414; x=1797838214;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vcYiSOk66ZiKOIQKKHs2s4O0IWAJBRyJVExUXlwXyGk=;
        b=Jcg6JSYmM7ude+BwbEidQkXeJLObhdwhoEw4cJAKxC7X+b4PlZF5Kyx3U2xB5PtsoR
         QSzYCBJdhJeR/TKVrPIbQpXIf+qUS2SRSJdkONKtEGw1CrpIjE+BVUNdZ7r9tLAr6F8B
         PnXMTInc6tfkZ5X9cIixPWlSRfLqG80XBnC/MnmIKJ/HiF4Mf2SeN1pkXT7kWKUYFFiW
         8+JpxTh8UeNMB2ojCjYsTRtK4USThfipuYuV8ZFk4McarEE13V7jrcD1KPZSFj1nWEq7
         8FVYmsaWw9UHd/YKGiO+AR3ZVWotFkvVhdoscff+zSH5okWHdDdo8hRqrpqM0gXhVEUz
         arHg==
X-Forwarded-Encrypted: i=1; AL+hErG8f9/aXhn+3HDB5MoLlFjM90BxV4qZYt3+B7qcoGA2SuZaxoFvuDfC3uRGjQ++kENxuQC45NIxOURTd7s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bJmFKbhcXMHOYVuyIvfW3unVzZFHJcFmTJliyaf+mqqohTkix
	2ggnsnyJLuP+W+dNUHnWms41EsrQm928iIZxVtrjDszAFTOYDcL7xIQs8H/fqlcQfy/GeFYgZ6a
	IR/H3g5Ivn3k3X2bmMZ7YLbENSqy4OZWYHW0APLc0W3ScPE35sgX6W+DCEvvC63I93A==
X-Gm-Gg: AZFdTZfkoTdm4vD9uen85s09X6S85+/v6PgScSS0LQPuC6FW9iGpvgTPqWs6SaS+wJh
	Ob61bi4iQdZETCL9JfSn5ofz4La/BMsSfGMfPXB8MJ3Q32ozI1Whz47x0074nkGVyek2VWjT6LO
	evcGp1KEXB52JAPSBJQifC/yNTk+K16U9Ib8s6rEXJ3Lc14Rj8WOP+VS/YSup16MrNMfi8F2m22
	fVu4zvhtxZ8xNortvN4Ay1szSIPmIVOh3YrpAgBwz9bAXsJON6JyUBZ6aRx3bISe2Q0UD8KYGLY
	RGebH4kaNYSHj/Jou5p6qKtF+EOWP56TcOgYSNl9rZKmUXn7nB3SwkyxdFtkWEf8Xs+bEY6IXLM
	x3geBZM03Rk6c1BhL3G/y1MBaVg5OZM1fGgVpi2t1V0jE97NG22NTHkS9Xnd0FNHKF/bP
X-Received: by 2002:a05:6a21:e58d:b0:425:2daa:6284 with SMTP id adf61e73a8af0-4252daa6655mr1172097637.30.1797233413513;
        Sun, 13 Dec 2026 23:30:13 -0800 (PST)
X-Received: by 2002:a05:6a21:e58d:b0:425:2daa:6284 with SMTP id adf61e73a8af0-4252daa6655mr1172072637.30.1797233412847;
        Sun, 13 Dec 2026 23:30:12 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbb6e8fasm2724412a12.1.2026.12.13.23.30.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 23:30:12 -0800 (PST)
Message-ID: <21d3e5f8-55c3-4c81-9df5-acfb5d21b239@redhat.com>
Date: Mon, 14 Dec 2026 13:00:06 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] arm64: kexec_file: add EFI zboot image loader
To: Mike Rapoport <rppt@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He
 <baoquan.he@linux.dev>, Pasha Tatashin <tatashin@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
 <axrcNEq3lshrMbOR@kernel.org>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <axrcNEq3lshrMbOR@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Mike,
Thanks for reviewing, please check inline comments.

On 10/12/26 10:37 pm, Mike Rapoport wrote:
> Hu Mukesh,
> 
> On Wed, Dec 09, 2026 at 09:19:47PM +0530, Mukesh Pilaniya wrote:
>> On arm64 with CONFIG_EFI_ZBOOT the installed vmlinuz is an EFI zboot
>> image: a signed PE/COFF wrapper around a gzip-compressed bare Image.
>> kexec_file_load() only has a loader for the bare Image, so it rejects a
>> zboot file at probe with -ENOEXEC; under Secure Boot, where it is the
>> only interface that verifies the signature, this leaves kdump without a
>> crash kernel.
>>
>> Add a kexec_file loader for zboot, like x86's bzImage: verify the PE
>> signature over the whole file, decompress the gzip payload in the
>> kernel, and load the resulting Image through the existing Image loader.
>>
>> Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
>> ---
>>  arch/arm64/Kconfig              |   3 +
>>  arch/arm64/kernel/Makefile      |   1 +
>>  arch/arm64/kernel/kexec_zboot.c | 247 ++++++++++++++++++++++++++++++++++++++++
>>  kernel/Kconfig.kexec            |  15 +++
>>  4 files changed, 266 insertions(+)
>>
>> diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
>> index f28c54007cf9..3322b3d6438d 100644
>> --- a/arch/arm64/Kconfig
>> +++ b/arch/arm64/Kconfig
>> @@ -1784,6 +1784,9 @@ config ARCH_SELECTS_KEXEC_FILE
>>  	depends on KEXEC_FILE
>>  	select HAVE_IMA_KEXEC_OF if IMA
>>  
>> +config ARCH_SUPPORTS_KEXEC_ZBOOT
>> +	def_bool y
>> +
>>  config TRANS_TABLE
>>  	def_bool y
>>  	depends on HIBERNATION || KEXEC_CORE
>> diff --git a/arch/arm64/kernel/Makefile b/arch/arm64/kernel/Makefile
>> index fc5d1a0c38b3..3a795190cf91 100644
>> --- a/arch/arm64/kernel/Makefile
>> +++ b/arch/arm64/kernel/Makefile
>> @@ -65,6 +65,7 @@ obj-$(CONFIG_ELF_CORE)			+= elfcore.o
>>  obj-$(CONFIG_KEXEC_CORE)		+= machine_kexec.o relocate_kernel.o	\
>>  					   cpu-reset.o
>>  obj-$(CONFIG_KEXEC_FILE)		+= machine_kexec_file.o kexec_image.o
>> +obj-$(CONFIG_KEXEC_ZBOOT)		+= kexec_zboot.o
>>  obj-$(CONFIG_ARM64_RELOC_TEST)		+= arm64-reloc-test.o
>>  arm64-reloc-test-y := reloc_test_core.o reloc_test_syms.o
>>  obj-$(CONFIG_CRASH_DUMP)		+= crash_dump.o
>> diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
>> new file mode 100644
>> index 000000000000..1d06b14d52c0
>> --- /dev/null
>> +++ b/arch/arm64/kernel/kexec_zboot.c
>> @@ -0,0 +1,247 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
>> + * around a gzip-compressed bare arm64 Image. The bare-Image loader does not
>> + * recognise the wrapper, so without this loader a signed zboot image is
>> + * rejected at probe (-ENOEXEC) and is unusable for kexec/kdump under Secure
>> + * Boot.
>> + *
>> + * Like x86's bzImage, verify the PE signature over the whole file, decompress
>> + * the payload in the kernel, and load the Image via the normal arm64 Image
>> + * loader. zlib is used directly as the lib/decompress_* helpers are __init only.
>> + */
>> +
>> +#define pr_fmt(fmt)	"kexec_file(zboot): " fmt
>> +
>> +#include <linux/crc32.h>
>> +#include <linux/err.h>
>> +#include <linux/errno.h>
>> +#include <linux/kernel.h>
>> +#include <linux/kexec.h>
>> +#include <linux/pe.h>
>> +#include <linux/sizes.h>
>> +#include <linux/slab.h>
>> +#include <linux/string.h>
>> +#include <linux/types.h>
>> +#include <linux/unaligned.h>
>> +#include <linux/vmalloc.h>
>> +#include <linux/zlib.h>
>> +
>> +#include <asm/image.h>
>> +
>> +/* EFI zboot header; see drivers/firmware/efi/libstub/zboot-header.S. */
>> +struct arm64_zboot_header {
>> +	__le32	msdos_magic;		/* "MZ" */
>> +	char	image_type[4];		/* "zimg" */
>> +	__le32	payload_offset;
>> +	__le32	payload_size;
>> +	__le32	reserved[2];
>> +	char	compression_type[32];	/* "gzip" */
>> +	__le32	linux_magic;		/* LINUX_PE_MAGIC */
>> +	__le32	pe_header_offset;
>> +};
>> +
>> +/* gzip framing (RFC 1952): 10-byte header, 8-byte trailer. */
>> +#define GZIP_HEADER_LEN		10
>> +#define GZIP_TRAILER_LEN	8
>> +
>> +/* Sanity bound on the decompressed Image size. */
>> +#define ZBOOT_MAX_IMAGE_SIZE	SZ_1G
>> +
>> +/* Kept alive until the loaded segments have been copied. */
>> +struct arm64_zboot_loader_data {
>> +	void *image_buf;
>> +};
>> +
>> +/* Validate the header and, on success, locate the embedded gzip payload. */
>> +static int zboot_parse(const char *buf, unsigned long len,
>> +		       const u8 **payload, unsigned long *payload_len)
>> +{
>> +	const struct arm64_zboot_header *h = (const void *)buf;
>> +	u32 off, size;
>> +
>> +	if (!buf || len < sizeof(*h))
>> +		return -ENOEXEC;
>> +
>> +	if ((le32_to_cpu(h->msdos_magic) & 0xffff) != IMAGE_DOS_SIGNATURE ||
>> +	    memcmp(h->image_type, "zimg", sizeof(h->image_type)))
>> +		return -ENOEXEC;
>> +
>> +	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
>> +		return -ENOEXEC;
>> +
>> +	off = le32_to_cpu(h->payload_offset);
>> +	size = le32_to_cpu(h->payload_size);
>> +
>> +	/* Payload (with gzip framing) must lie within the file. */
>> +	if (off < sizeof(*h) || off > len || size > len - off ||
>> +	    size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN)
>> +		return -ENOEXEC;
>> +
>> +	if (payload) {
>> +		*payload = (const u8 *)buf + off;
>> +		*payload_len = size;
>> +	}
>> +	return 0;
>> +}
>> +
>> +static int zboot_probe(const char *kernel_buf, unsigned long kernel_len)
>> +{
>> +	return zboot_parse(kernel_buf, kernel_len, NULL, NULL);
>> +}
>> +
>> +/* Inflate a gzip stream into a pre-sized buffer and verify the trailer CRC. */
>> +static int zboot_gunzip(const u8 *in, unsigned long in_len,
>> +			void *out, unsigned long out_len)
>> +{
>> +	struct z_stream_s strm = {};
>> +	unsigned long hdr = GZIP_HEADER_LEN;
>> +	const u8 *nul;
>> +	u32 crc;
>> +	int rc, flg;
>> +
>> +	/* gzip magic (1f 8b) + deflate method (08), then the flag byte. */
>> +	if (in[0] != 0x1f || in[1] != 0x8b || in[2] != 0x08)
>> +		return -EINVAL;
>> +	flg = in[3];
>> +
>> +	if (flg & 0x04) {			/* FEXTRA */
>> +		if (hdr + 2 > in_len)
>> +			return -EINVAL;
>> +		hdr += 2 + get_unaligned_le16(in + hdr);
>> +		if (hdr > in_len)
>> +			return -EINVAL;
>> +	}
>> +	if (flg & 0x08) {			/* FNAME */
>> +		nul = memchr(in + hdr, 0, in_len - hdr);
>> +		if (!nul)
>> +			return -EINVAL;
>> +		hdr = nul - in + 1;
>> +	}
>> +	if (flg & 0x10) {			/* FCOMMENT */
>> +		nul = memchr(in + hdr, 0, in_len - hdr);
>> +		if (!nul)
>> +			return -EINVAL;
>> +		hdr = nul - in + 1;
>> +	}
>> +	if (flg & 0x02)				/* FHCRC */
>> +		hdr += 2;
>> +	if (hdr > in_len - GZIP_TRAILER_LEN)
>> +		return -EINVAL;
>> +
>> +	strm.workspace = vmalloc(zlib_inflate_workspacesize());
>> +	if (!strm.workspace)
>> +		return -ENOMEM;
>> +
>> +	rc = zlib_inflateInit2(&strm, -MAX_WBITS);
>> +	if (rc != Z_OK) {
>> +		vfree(strm.workspace);
>> +		return -EIO;
>> +	}
>> +
>> +	strm.next_in = (u8 *)in + hdr;
>> +	strm.avail_in = in_len - hdr - GZIP_TRAILER_LEN;
>> +	strm.next_out = out;
>> +	strm.avail_out = out_len;
>> +
>> +	rc = zlib_inflate(&strm, Z_FINISH);
>> +	zlib_inflateEnd(&strm);
>> +	vfree(strm.workspace);
>> +
>> +	if (rc != Z_STREAM_END || strm.total_out != out_len)
>> +		return -EIO;
>> +
>> +	/* Check the payload against the gzip trailer CRC32. */
>> +	crc = crc32_le(~0, out, out_len) ^ ~0;
>> +	if (crc != get_unaligned_le32(in + in_len - GZIP_TRAILER_LEN))
>> +		return -EBADMSG;
>> +
>> +	return 0;
>> +}
>> +
>> +static void *zboot_load(struct kimage *image,
>> +			char *kernel, unsigned long kernel_len,
>> +			char *initrd, unsigned long initrd_len,
>> +			char *cmdline, unsigned long cmdline_len)
>> +{
>> +	struct arm64_zboot_loader_data *ldata;
>> +	const u8 *payload;
>> +	unsigned long payload_len;
>> +	void *image_buf, *ret;
>> +	u32 isize;
>> +	int rc;
>> +
>> +	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len);
>> +	if (rc)
>> +		return ERR_PTR(rc);
>> +
>> +	/* The gzip trailer's last 4 bytes hold the uncompressed size. */
>> +	isize = get_unaligned_le32(payload + payload_len - 4);
>> +	if (isize < sizeof(struct arm64_image_header) ||
>> +	    isize > ZBOOT_MAX_IMAGE_SIZE) {
>> +		pr_err("Implausible decompressed size %u\n", isize);
>> +		return ERR_PTR(-EINVAL);
>> +	}
>> +
>> +	image_buf = vmalloc(isize);
>> +	if (!image_buf)
>> +		return ERR_PTR(-ENOMEM);
>> +
>> +	rc = zboot_gunzip(payload, payload_len, image_buf, isize);
>> +	if (rc) {
>> +		pr_err("Failed to decompress payload: %d\n", rc);
>> +		goto err_free_buf;
>> +	}
>> +
>> +	/* The decompressed payload must be a bare arm64 Image. */
>> +	rc = kexec_image_ops.probe(image_buf, isize);
>> +	if (rc) {
>> +		pr_err("Decompressed payload is not an arm64 Image\n");
>> +		goto err_free_buf;
>> +	}
>> +
>> +	kexec_dprintk("Inflated %lu byte payload into %u byte Image\n",
>> +		      payload_len, isize);
>> +
>> +	ldata = kzalloc_obj(*ldata);
>> +	if (!ldata) {
>> +		rc = -ENOMEM;
>> +		goto err_free_buf;
>> +	}
>> +
>> +	/* Hand the decompressed Image to the normal arm64 Image loader. */
>> +	ret = kexec_image_ops.load(image, image_buf, isize, initrd, initrd_len,
>> +				   cmdline, cmdline_len);
>> +	if (IS_ERR(ret)) {
>> +		rc = PTR_ERR(ret);
>> +		kfree(ldata);
>> +		goto err_free_buf;
>> +	}
>> +
>> +	/* image_buf is now a kexec segment; freed in zboot_cleanup(). */
>> +	ldata->image_buf = image_buf;
>> +	return ldata;
>> +
>> +err_free_buf:
>> +	vfree(image_buf);
>> +	return ERR_PTR(rc);
>> +}
>> +
>> +static int zboot_cleanup(void *loader_data)
>> +{
>> +	struct arm64_zboot_loader_data *ldata = loader_data;
>> +
>> +	if (ldata)
>> +		vfree(ldata->image_buf);
>> +
>> +	return 0;
>> +}
>> +
>> +const struct kexec_file_ops kexec_zboot_ops = {
>> +	.probe = zboot_probe,
>> +	.load = zboot_load,
>> +	.cleanup = zboot_cleanup,
>> +#ifdef CONFIG_KEXEC_IMAGE_VERIFY_SIG
>> +	.verify_sig = kexec_kernel_verify_pe_sig,
>> +#endif
>> +};
>> diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
>> index b7e29e4d4ad0..5b08d6785ec4 100644
>> --- a/kernel/Kconfig.kexec
>> +++ b/kernel/Kconfig.kexec
>> @@ -111,6 +111,21 @@ config KEXEC_IMAGE_VERIFY_SIG
>>  config ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG
>>  	bool
>>  
>> +config KEXEC_ZBOOT
>> +	bool "Enable loading EFI zboot images with kexec_file_load() (ARM)"
> 
> Does it have to be user visible option at all?
> 
> And if yes, can you move it so it won't be between two bzimage
> configurations.


Placement fixed in v2 — KEXEC_ZBOOT is now after the
KEXEC_BZIMAGE_VERIFY_SIG
pair (kernel/Kconfig.kexec:123), no longer between
ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG and KEXEC_BZIMAGE_VERIFY_SIG.

On visibility: I kept it as a prompted bool default y to match
KEXEC_IMAGE_VERIFY_SIG/KEXEC_BZIMAGE_VERIFY_SIG and to allow opt-out
of the decompressor selects. If you prefer it hidden, I can make it a
hidden bool with default y and have arch select it — please let me know
your preference and I'll respin.

Link to v2:
https://patch.msgid.link/20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com

> 
>> +	default y
>> +	depends on ARCH_SUPPORTS_KEXEC_ZBOOT
>> +	depends on KEXEC_FILE
>> +	select CRC32
>> +	select ZLIB_INFLATE
>> +	help
>> +	  Let kexec_file_load() accept an EFI zboot image (vmlinuz.efi): the
>> +	  PE/COFF wrapper around a gzip-compressed Image that distributions sign
>> +	  for Secure Boot. The signature is verified over the whole file and the
>> +	  payload is decompressed in the kernel, so the signed kernel image a
>> +	  distribution ships can be kexec'ed, and used for kdump, without user
>> +	  space first unwrapping an unsigned Image.
>> +
>>  config KEXEC_BZIMAGE_VERIFY_SIG
>>  	bool "Enable bzImage signature verification support"
>>  	depends on ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG
>>
>> -- 
>> Git-155)
>>
> 

-- 
Regards,
Mukesh Pilaniya

