Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036979;
	b=Fo6x5mGlfKcBoRrBCY+rLfjOe8RuIsIR44bAJuPRmfyEB7+UNSbL07jUv/waT0Rdatb1
	 3CbMuZeNCYjzfUNwlcKZUnYyOhgoNFn6or4ITwuJwsDKNC9weLfjkXF8lxduQ4eMP7UU7
	 j+JJjdk9+m3wWmyZb8IMKVEGXuR5JFSm4EL/70p9fNeccgL23b2G2TXevfxXMXpllhDvS
	 dAJS1QX4/jQ46CQs3BSPJ9VwqRM7zpxAZ/8CyAmgkKS0+g/c5PTAnNWTrPyrMPWR9Z+1W
	 ahIwtlqVqhxOjO8Nx5QgIlsXs99gNEibXHZYfL+qgLkSuMmvy1t//cX5qILE2s894vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CcavFM3FjX/6TIEJe/6s3wPoRP38gbF7T4C4wTvFMdo=;
	b=QgdMkOju41wE/lXy+vUeJPqRNMe/fg5xmw+iEYfL/p/yPbaNKiE2t+PA65AvdsN3Y9uY
	 yaCvCBahwU1YePaSNhk7enFT6di3a5mAGz+BDGr6ZpHJtXesI7WChTGFFMRyvsbdvuxPO
	 5Qx1oiC24RH2e/9H9amaTlYYqq6zyI8SOj0XhxKHZ7QEi82eFGMDLBDMB5pP/txL60p3X
	 /Ube8xwZPlB3owYOp+52p6ECUqG2DjTSwEJD1t+b+0jSmbvNuwGcsaGfcjHkNBv6vMdbC
	 W+mB7nj40yqjIJE4AH4JQXAcm6LmG7LSTzUBsXNi1Hdppjro4QoMbYUZdX7xRW6EEdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mtCiALXB;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B494606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B494606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mtCiALXB
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f429e7f22eso19945ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797036978; x=1797641778; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CcavFM3FjX/6TIEJe/6s3wPoRP38gbF7T4C4wTvFMdo=;
        b=mtCiALXBlZcCpKpG4oAUaRREY8ytdt/A7mNTK76Jx/cDRS9O3PEQqSZNRbGdC0x2h8
         7ciVUT7sqDSRY0XzhHViTCagxCRSuMcQt2NsGFNPmQdziCoM8cA7L9858AK9brQtNI5e
         6aAuqV1s05lhWjLbg9U5mQZVS7zjK+68RrEe7Qd7UF8aetc+YYYO6d6eU75kJtOhCbj6
         zi+BRjjHdBS3ASAbRapmLIq8Y/wkREwV9JKwh9F3KOaCLqt7ldswOsuQ+CzoYYuPCL+x
         0m8fWwGvDLsk2rtVq3e//jTOB4bdQHJf7avb0DlPy7Yf0Ff5UulBGoJmnPMd7LpRwrLe
         3pTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036978; x=1797641778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CcavFM3FjX/6TIEJe/6s3wPoRP38gbF7T4C4wTvFMdo=;
        b=KcRu+AXGXvcHtOqYuKnnrhPDudtbyRS0d1kExIVwikmTw4RzZx90v6x14Zx5QEZLdv
         59gI8OVwqwZCF/0RTNcb8o5h4ooyR/n6DqgS9noJT6moWPWt0GMbtK+Uingx5CCItODO
         H/K68DOmvSYxtTbVLgF0yrbVuyAfDsv2OOfjhuitkYCNBtIFG/UjnGay9UnFBg9LXhsj
         Ujp/0Fp0fORHhJiAYSZgEKrhpSc+DITa1Vs9USjCsWI3CaFnZDZAxsS8LqkbRRr+7JKp
         uki3slW366xaoJ/YLX4cV8eoIyKJV8Z1pMNk4MJyFZyX7nU5eS0lEyE268zRs/RB8I2S
         ghkw==
X-Forwarded-Encrypted: i=1; AL+hErHvHGLNus4bROM8f5Yu/lcP7ws0lSedghdOkchqQtoX9nbKt82eVuD/5Xs1VFfzjW0vw/z6+qUPWFoRpX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMyS/b0olVLMTwHMGQANuCSHkMGGVSkpN7s6F5IKfItgDmCHvq
	reTo2gRyDJNqjVMyxdmzAuhsAYd9iGaKOcl/FJNbLQel4IxY7akUIv3wpn5iy4m9Fw==
X-Gm-Gg: AZFdTZfwFt3af5qeLQkDzRX28lXLFwDYDRFimDPiNrRJj9pb5Sf+8CIHwJ8gkuEzgNu
	GmOMNiCu8hxwq1WjcO9eSKxfdXkaCvdQJmxdJiHf/akLBqXauKS7A2ngfK/9rHf03uImYYM8sUk
	MZclAhkiNS4Kp9l1RDETfoPMePB7iw4UTgNbC+YpOtLJoZb8XqEcT1LVGtghgLFOVo4E1kHeVIe
	IlxOt6Q16gSNsCtwNCqCK9cj3z7HWvzaMYVRdqhytzVHGo8lt1VtsiX9+LC0wg99VGoBtnp46LW
	L4dKtTGPqL2E9xvfd+vQupuAIjj4BCIdZIHevpyTC+CqzVH2jEenv/WNR+/TexK5JuTPD0fHkiA
	gLGFe8cWJBLKENH/7yS3AsnORAClpNLsYkr438cSCR/aILrGQkzVf2sylxUdWGicUnSH2O8m7mJ
	UT/CEztRw0MQYU3rVvAlRlzW2Cmcw0iN7W8lMMrKwK8nDZn2KSztUgCm3rrZk88WHK04kWMiuH0
	uaexD6yNbixaNvMPUL5zVT6xvL2CoXAE2FVbFddNddMK9A+OXCrpP6xBefXrdYbanM5IKD0L75c
	jvXMrxOke2wyz/NEYH7DT1LruSNKfl7F4VPy/KLMI+a/XnY3iTLS2ys5PF7MBsnrTe2YAJKJqy7
	q6IqciTte5MeR
X-Received: by 2002:a17:902:dad2:b0:2ea:1fa0:8068 with SMTP id d9443c01a7336-2f49b356a2bmr1303065ad.16.1797036977177;
        Fri, 11 Dec 2026 16:56:17 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c8b55esm2437138a12.22.2026.12.11.16.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:56:16 -0800 (PST)
Date: Fri, 11 Dec 2026 16:56:12 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Raghavendra Rao Ananta <rananta@google.com>, 
	Simon Song <xinmengs@nvidia.com>, Matt Evans <matt@ozlabs.org>
Subject: Re: [PATCH v4 2/3] vfio: selftests: Add vfio_pci_find_mem_bar()
 helper
Message-ID: <20261212004547.GA1084876.vipinsh@google.com>
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-3-almasrymina@google.com>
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
In-Reply-To: <20261211190049.1029532-3-almasrymina@google.com>

On Fri, Dec 11, 2026 at 07:00:48PM +0000, Mina Almasry wrote:
> Add vfio_pci_find_mem_bar() to libvfio to locate a BAR (or range within
> a BAR) of at least min_size bytes that behaves like ordinary memory and
> can be safely read and written without device-specific side effects.
> 
> Detection is backed by a table of known devices, starting with QEMU's
> pci-testdev (1b36:0005) BAR 2 when configured with membar=<size> and
> membar-backed=on. To ensure a matched BAR is actually backed by real
> memory (e.g., catching pci-testdev configured without membar-backed=on
> instead of failing later in consumers), temporarily enable memory decode
> if needed, verify complementary pattern write/read-back while restoring
> the original value, and restore PCI_COMMAND afterward.
> 
> Suggested-by: David Matlack <dmatlack@google.com>
> Cc: David Matlack <dmatlack@google.com>
> Cc: Matt Evans <matt@ozlabs.org>
> Signed-off-by: Mina Almasry <almasrymina@google.com>
> ---
> v3 -> v4:
> - Validate that the matched BAR is actually backed by memory via
>   write/read-back of complementary patterns (0x5a5a5a5a / 0xa5a5a5a5)
>   with PCI_COMMAND_MEMORY temporarily enabled and restored, per Alex
>   Williamson and David Matlack.
> - Drop David Matlack's Reviewed-by tag given the new verification logic.
> 
> ---
>  .../lib/include/libvfio/vfio_pci_device.h     |  10 ++
>  .../selftests/vfio/lib/vfio_pci_device.c      | 129 ++++++++++++++++++
>  2 files changed, 139 insertions(+)
> 
> diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h b/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h
> index 0fc03bb79448..d3c712f49e1b 100644
> --- a/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h
> +++ b/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h
> @@ -15,6 +15,13 @@ struct vfio_pci_bar {
>  	void *vaddr;
>  };
>  
> +struct vfio_pci_mem_bar {
> +	struct vfio_pci_bar *bar;
> +	void *vaddr;
> +	u64 offset;
> +	u64 size;
> +};
> +
>  struct vfio_pci_device {
>  	const char *bdf;
>  	int fd;
> @@ -164,6 +171,9 @@ static inline bool vfio_pci_device_match(struct vfio_pci_device *device,
>  		(device_id == vfio_pci_config_readw(device, PCI_DEVICE_ID));
>  }
>  
> +bool vfio_pci_find_mem_bar(struct vfio_pci_device *device, u64 min_size,
> +			   struct vfio_pci_mem_bar *mem_bar);
> +
>  const char *vfio_pci_get_cdev_path(const char *bdf);
>  
>  void vfio_pci_group_setup(struct vfio_pci_device *device, const char *bdf);
> diff --git a/tools/testing/selftests/vfio/lib/vfio_pci_device.c b/tools/testing/selftests/vfio/lib/vfio_pci_device.c
> index 4165abc1a128..d6247ac8a926 100644
> --- a/tools/testing/selftests/vfio/lib/vfio_pci_device.c
> +++ b/tools/testing/selftests/vfio/lib/vfio_pci_device.c
> @@ -13,12 +13,14 @@
>  #include <sys/mman.h>
>  
>  #include <linux/align.h>
> +#include <linux/compiler.h>
>  #include <linux/iommufd.h>
>  #include <linux/kernel.h>
>  #include <linux/limits.h>
>  #include <linux/log2.h>
>  #include <linux/mman.h>
>  #include <linux/overflow.h>
> +#include <linux/pci_ids.h>
>  #include <linux/sizes.h>
>  #include <linux/types.h>
>  #include <linux/vfio.h>
> @@ -243,6 +245,133 @@ static void vfio_pci_bar_unmap_all(struct vfio_pci_device *device)
>  	}
>  }
>  
> +#define PCI_DEVICE_ID_REDHAT_TEST	0x0005
> +
> +struct vfio_pci_mem_bar_desc {
> +	u16 vendor_id;
> +	u16 device_id;
> +	u8 bar_index;
> +	u64 offset;
> +	u64 size;
> +};
> +
> +static const struct vfio_pci_mem_bar_desc mem_bar_descs[] = {
> +	/* QEMU pci-testdev with membar=<size>,membar-backed=on */
> +	{
> +		.vendor_id = PCI_VENDOR_ID_REDHAT,
> +		.device_id = PCI_DEVICE_ID_REDHAT_TEST,
> +		.bar_index = 2,
> +	},
> +};
> +
> +static bool vfio_pci_mem_bar_verify(struct vfio_pci_device *device,
> +				    void *vaddr, u64 size)
> +{
> +	static const u32 patterns[] = { 0x5a5a5a5a, 0xa5a5a5a5 };
> +	u32 *ptr = vaddr;
> +	bool ok = true;
> +	u32 orig;
> +	u16 cmd;
> +	size_t i;
> +
> +	if (size < sizeof(*ptr))
> +		return false;
> +
> +	VFIO_ASSERT_TRUE(IS_ALIGNED((uintptr_t)vaddr, sizeof(*ptr)));
> +
> +	cmd = vfio_pci_config_readw(device, PCI_COMMAND);
> +	if (!(cmd & PCI_COMMAND_MEMORY))
> +		vfio_pci_config_writew(device, PCI_COMMAND,
> +				       cmd | PCI_COMMAND_MEMORY);

For style consistency we should use vfio_pci_cmd_set()/clear() helpers
provided by vfio_pci_device.h. In this case it adds extra config read
but I think it will have negligible impact.

You will still need to read config first, and guard set/clear similarly. 

> +
> +	orig = READ_ONCE(*ptr);
> +	for (i = 0; i < ARRAY_SIZE(patterns); i++) {
> +		WRITE_ONCE(*ptr, patterns[i]);
> +		if (READ_ONCE(*ptr) != patterns[i]) {
> +			ok = false;
> +			break;
> +		}
> +	}
> +	WRITE_ONCE(*ptr, orig);
> +
> +	if (!(cmd & PCI_COMMAND_MEMORY))
> +		vfio_pci_config_writew(device, PCI_COMMAND, cmd);
> +
> +	return ok;
> +}
> +
> +/**
> + * vfio_pci_find_mem_bar() - Find a memory-backed BAR range on a device
> + * @device: Device to search.
> + * @min_size: Minimum usable range size in bytes.
> + * @mem_bar: Output descriptor populated when a matching BAR range is found.
> + *
> + * Locate a BAR (or range within a BAR) of at least @min_size bytes from the
> + * table of known devices whose BAR behaves like ordinary memory and can be
> + * read and written without side effects. Validate that the BAR is backed by
> + * real memory via a write/read-back check while temporarily enabling memory
> + * decode if needed.
> + *
> + * Return: true if a verified memory-backed BAR range was found, false
> + * otherwise.
> + */
> +bool vfio_pci_find_mem_bar(struct vfio_pci_device *device, u64 min_size,
> +			   struct vfio_pci_mem_bar *mem_bar)
> +{
> +	const u32 rw_mmap_flags = VFIO_REGION_INFO_FLAG_MMAP |
> +				  VFIO_REGION_INFO_FLAG_READ |
> +				  VFIO_REGION_INFO_FLAG_WRITE;
> +	size_t i;
> +
> +	for (i = 0; i < ARRAY_SIZE(mem_bar_descs); i++) {
> +		const struct vfio_pci_mem_bar_desc *desc = &mem_bar_descs[i];
> +		struct vfio_pci_bar *bar;
> +		void *vaddr;
> +		u64 size;
> +
> +		if (!vfio_pci_device_match(device, desc->vendor_id,
> +					   desc->device_id))
> +			continue;
> +
> +		VFIO_ASSERT_LT(desc->bar_index, PCI_STD_NUM_BARS);
> +		bar = &device->bars[desc->bar_index];
> +
> +		if ((bar->info.flags & rw_mmap_flags) != rw_mmap_flags)
> +			continue;
> +
> +		VFIO_ASSERT_NOT_NULL(bar->vaddr);
> +
> +		if (bar->info.size <= desc->offset)
> +			continue;
> +
> +		size = bar->info.size - desc->offset;
> +		if (desc->size)
> +			size = min(size, desc->size);
> +
> +		if (size < min_size)
> +			continue;
> +
> +		vaddr = bar->vaddr + desc->offset;
> +		if (!vfio_pci_mem_bar_verify(device, vaddr, size)) {
> +			dev_info(device,
> +				 "BAR %u offset 0x%llx failed memory check\n",
> +				 desc->bar_index,
> +				 (unsigned long long)desc->offset);
> +			continue;
> +		}
> +
> +		*mem_bar = (struct vfio_pci_mem_bar){
> +			.bar = bar,
> +			.vaddr = vaddr,
> +			.offset = desc->offset,
> +			.size = size,
> +		};
> +		return true;
> +	}
> +
> +	return false;
> +}
> +
>  void vfio_pci_config_access(struct vfio_pci_device *device, bool write,
>  			    size_t config, size_t size, void *data)
>  {
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
