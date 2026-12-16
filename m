Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441635;
	b=kfFIQHxWX9Si6SapgJrXwVJ5zdQgHDzU8Qz9cnXrhv2q7qCpwiW+mBSk1aoTkOwdKFBm
	 1xREDh28dhcsHt3oQNiN9hxjf50evFGqoc9rJlJ0wtj8SZllhXkJv5M/5KPtN7PUHp8dr
	 YjkRFVorGjnHj7As4TBB9k2Ax41xHD3l4JgU9x5uIMBD2C9+HRfAo6v9o3nXZlKd9Q0Zq
	 /uS5mFiJTkDXg+XKFwSFakVU0uhHmW9kuap7iCjCbJa3djuqIjUjeOne4wnFC/V8ea50W
	 U1akrQVVhW5A/UCb1UROS/jotRX90sjkBiF3FMs49BoFBcZ65QGuxnWBTx3Q7Q2e5Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=R2zlvWyiA/cbRVKq35svorVVe6vP3mhNkRR5lmLR6Jc=;
	b=2RqWTDXApQtWGz8EUAGfQMcQ6MpOxbIUQLR8+Oo4hD5FQMvreNRWExM536WLhNJS+Chu
	 nginbpgSoCLnUC9vYPv79/C/iSCJPV+tkYNmjGSr2gCSyPZm1v4ZE1J4jdCZhP+qE3jKF
	 +miIHjDg4CyUulsX0yCyxxQH8Aijn5VRdgwz62ONU5WeOWzOK7nBJhBeX3azw4b4k90Ge
	 fjtFQ6SZ3ymlvg1GzJvCbSPQquJLrr3iwyCCjcA3ycLSdEKkxDhoo+i1d2c1G6+xmnBMw
	 LdUCpRh3JHyzm/1Ka4+oQNaw71FN5WpdmAHvqTAUAtb7vZR96d01M+FviO10t4nMrRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N0Of3De1;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6CC606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6CC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N0Of3De1
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd7ee932ffso6225e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797441633; x=1798046433; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R2zlvWyiA/cbRVKq35svorVVe6vP3mhNkRR5lmLR6Jc=;
        b=N0Of3De1IXsZp3CfWG0+5EkKZBRyLNCV9b5/IApBXYfv4Z2Ki6Uh+NV2N5JfPAXHVx
         WhduishQT9gO9CZ2cr17f5k27WoG49zzGs9jMSyilusRCLgCoCh6p06NwIc6C1Tz0DDR
         fnakQFtbHjkYGXYns2DOPjpcMq1kDxaiN8zEQeIIRUrODe0FeXAsmAdlzWsneuiDC6R5
         lp+NUppzCPNJ34HZ+eRtsunmCU48/OhHUaAfE9wUx/JgAsfiP+GrR2mAJK2qjHNrPVAv
         aa0p+bq34V3E1+8Yihs7htpGHKOrAaL7r8Ltu6aNNBWEkj4f8PoypdygP1fMX8fr46nO
         ny1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441633; x=1798046433;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2zlvWyiA/cbRVKq35svorVVe6vP3mhNkRR5lmLR6Jc=;
        b=vZekNRj11B0Hrtk1Fx6EqJZCpAxtIVYokUDw9UZ5pJ+QnRv9eS797jWqAb0AsZUlYW
         txC5Al/xBzjrT5RSIP8IGWLd6MKar+Utco+shFTa1Vl2vPlrF9vCvws9jU6iM3nco5tf
         JXroW3puJYWeplhq5/z+A0JDmSe372w1NjedxSt8mQpX1P9uGzsGXRRrDpCPQGJxsb9g
         jnsYJpRDZc+mXORka7IUAgDfncjkKOryml5x0fU8znn1Ecdmy1IyDbkeS4KB3jjYse+C
         mcsqb+pEBrHnOLyYUSW6d/3NXbiV0h3kw57L9tYY8gPhvxtHrotbNCupqu4nBzX+bSjw
         9Ncw==
X-Forwarded-Encrypted: i=1; AL+hErE0WiCvv2YCpAk07fL76AxDGr93mNaXLDndHAwAuVA6A4Jb3sJghjuUulUtyZtehtqQDp6NiUpyC50GdO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkkyzwv5eSMtOCwF4QPg+uAl+06SAImP2zU/fkiK0vNBrGPwhR
	cpvuEzftxEzE9TLzg973sWiyfISveuYcpSDesprp0QcD7jK8D14XhhBNnIXQIplmng==
X-Gm-Gg: AZFdTZcwY0o2ylJemAWS1RTwfWDuHVadJF+tC5qrol4etoGDcX4uAIU5lZUSvmvuKd/
	VnLQhQFA6ucXZzXyO+cu5ylIDcNw2IbW0zffz/w0rBYwh35pEWZUuDAJ5v0rEsn7YgYc9TNhPcz
	hZ+gFoLZq312O3EEZMMhGpdcMc2DpSSEhqVUhqHfdL78yMrGBtt8ZfWR9eVqNek+9gguiPkfBGN
	N/2ORRV/dcrQbCjys8ONCcUDudzXUGpS32SUVO2Y1WnElq+yWpcZ52ja2OccTd0Tx6yzuyi/Jfs
	ujoQacM4KHTbxWKURgHKGdESGCm+bsADsBU2UT7spk0d1+0EfsPhphDguBtIfdGz2LZk31qSrhM
	FETN3mmMZkIjhC7kVPZRR4wLArdrg/fvX2ZBlFJIMYDFkQxUM48R9ya8X3wqHmul5FJ77BBv/yt
	2DkxfFkQ5Rz+WDpDus0pez9YAsajGnyM5Pl737kTt2xCKLIoZ8voviXs7PVcUlOZqdr0AOa2X2h
	Jz8WQ4g9DOH+DG3XfP2Kdvdt7ALPRUW+BYGKzVxUiVTOdXR95307iEEUfuWQx+AZjeX8fK7shx0
	nFMe8iHSVyuZK1hILA7JT5exNhG+0vG6/Wars03h4Cy21loqGQZIRQj/GbmyFgo8L3hvlryQc0Q
	uYOe9oWiEyuf2tKZ8
X-Received: by 2002:a05:600c:4e8a:b0:4bd:9327:b06b with SMTP id 5b1f17b1804b1-4bd9327b0f9mr504305e9.31.1797441632367;
        Wed, 16 Dec 2026 09:20:32 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm6901734f8f.35.2026.12.16.09.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:20:31 -0800 (PST)
Date: Wed, 16 Dec 2026 17:20:27 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, joro@8bytes.org,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	aneesh.kumar@kernel.org, Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
	driver-core@lists.linux.dev, Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	shameerali.kolothum.thodi@huawei.com
Subject: Re: [PATCH v4 6/6] iommu/arm-smmu-v3: Probe a guest-level Realm
 VSMMU via RSI commands
Message-ID: <ayLIW_pfXCMyldTX@google.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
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
In-Reply-To: <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>

On Mon, Nov 30, 2026 at 11:33:58PM -0800, Nicolin Chen wrote:
> In CCA, the ACPI/etc doesn't tell the OS whether the SMMU is a confidential
> T=1 instance or a normal T=0 one. Instead, it has to be learned by issuing
> a trusted RSI. Before the kernel can operate the trusted T=1 IOMMU, it also
> has to validate all the information that it gets from ACPI against the true
> information that it gets from the RSI call, to ensure the ACPI is correct
> and prevent substitution attacks.
> 
> Use RSI_VSMMU_GET_INFO during probe and require the returned register range
> to match firmware. Then use RSI_ARCH_DEV_ACTIVATE before mapping registers.
> 
> Currently the driver doesn't support a T=0 SMMU inside a realm. For example
> it doesn't make the page table allocations into shared memory. If we are in
> a realm reject any SMMU that is not T=1.
> 
> Once the SMMU is activated, its DMA will follow the DEV_FLAG_DMA_CC_PRIVATE
> rules. It must set that flag to ensure its coherent allocations for its own
> structures are allocated from private memory, not the SWIOTLB shared pool.
> 
> Also skip the Tegra241 CMDQV in the realm world. The CMDQV hardware can be
> used in realms. But neither the RMM spec nor the RMM firmware supports the
> CMDQV yet. From a guest perspective, there is no way to verify the NVDA200C
> ACPI device with the RMM yet. Thus, its MMIO space cannot be used for now.
> 
> Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
> Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
> ---
>  drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 78 ++++++++++++++++++++-
>  1 file changed, 77 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> index 6d4520c473086..f71982d72cae7 100644
> --- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> +++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> @@ -11,9 +11,11 @@
>  
>  #include <linux/acpi.h>
>  #include <linux/acpi_iort.h>
> +#include <linux/arm-rsi-cmds.h>
>  #include <linux/bitops.h>
>  #include <linux/crash_dump.h>
>  #include <linux/delay.h>
> +#include <linux/dma-mapping.h>
>  #include <linux/err.h>
>  #include <linux/interrupt.h>
>  #include <linux/io-pgtable.h>
> @@ -5545,6 +5547,15 @@ static void tegra_cmdqv_dt_probe(struct device_node *smmu_node,
>  	struct platform_device *pdev;
>  	struct device_node *np;
>  
> +	/*
> +	 * A realm can have a CMDQV. But neither the RMM spec nor the firmware
> +	 * supports the CMDQV yet. So, a realm guest has no way to verify it via
> +	 * the RMM yet. Thus, its MMIO space cannot be used. Realms only get the
> +	 * standard SMMU for now.
> +	 */
> +	if (is_realm_world())
> +		return;
> +

This seems like the wrong place to have such checks. Shouldn't the RMM
or the guest bootloader enforce that and not the driver code (i.e
there is no handle for it and this function will return anyway in the
next line?)

For example in pKVM, pvmfw will check the DTB to reject any silly
configs from the untrusted host.

I'd expect that CCA to have something similar or it can attest
it from RSI?

Same for ACPI below.

Thanks,
Mostafa

>  	np = of_parse_phandle(smmu_node, "nvidia,cmdqv", 0);
>  	if (!np)
>  		return;
> @@ -5572,8 +5583,19 @@ static void tegra_cmdqv_dt_probe(struct device_node *smmu_node,
>  static void acpi_smmu_dsdt_probe_tegra241_cmdqv(struct acpi_iort_node *node,
>  						struct arm_smmu_device *smmu)
>  {
> -	const char *uid = kasprintf(GFP_KERNEL, "%u", node->identifier);
>  	struct acpi_device *adev;
> +	const char *uid;
> +
> +	/*
> +	 * A realm can have a CMDQV. But neither the RMM spec nor the firmware
> +	 * supports the CMDQV yet. So, a realm guest has no way to verify it via
> +	 * the RMM yet. Thus, its MMIO space cannot be used. Realms only get the
> +	 * standard SMMU for now.
> +	 */
> +	if (is_realm_world())
> +		return;
> +
> +	uid = kasprintf(GFP_KERNEL, "%u", node->identifier);
>  
>  	/* Look for an NVDA200C node whose _UID matches the SMMU node ID */
>  	adev = acpi_dev_get_first_match_dev("NVDA200C", uid, -1);
> @@ -5779,6 +5801,56 @@ static struct arm_smmu_device *arm_smmu_impl_probe(struct arm_smmu_device *smmu)
>  	return ERR_PTR(ret);
>  }
>  
> +static void arm_smmu_clear_realm_private(void *dev)
> +{
> +	dma_set_cc_private(dev, false);
> +}
> +
> +static int arm_smmu_probe_realm_vsmmu(struct arm_smmu_device *smmu,
> +				      const struct resource *res)
> +{
> +	struct device *dev = smmu->dev;
> +	unsigned long rsi_ret;
> +	phys_addr_t top;
> +
> +	if (!is_realm_world())
> +		return 0;
> +
> +	/*
> +	 * Currently the driver does not support a T=0 SMMU inside a realm. For
> +	 * instance it does not make the page table allocations into shared
> +	 * memory. If we are in a realm reject any SMMU that is not T=1.
> +	 */
> +	rsi_ret = rsi_vsmmu_get_info(res->start, &top);
> +	if (rsi_ret != RSI_SUCCESS) {
> +		dev_err(dev, "RSI_VSMMU_GET_INFO failed for %pr: %lu\n", res,
> +			rsi_ret);
> +		return -ENODEV;
> +	}
> +
> +	if (top != res->end + 1) {
> +		dev_err(dev, "VSMMU range %pr ends at %pa\n", res, &top);
> +		return -EINVAL;
> +	}
> +
> +	rsi_ret = rsi_arch_dev_activate(res->start, RSI_ARCH_DEV_SMMUV3);
> +	if (rsi_ret != RSI_SUCCESS) {
> +		dev_err(dev, "RSI_ARCH_DEV_ACTIVATE failed for %pr: %lu\n", res,
> +			rsi_ret);
> +		return -EIO;
> +	}
> +
> +	/*
> +	 * Once activated, the SMMU DMA follows DEV_FLAG_DMA_CC_PRIVATE so its
> +	 * queues and tables are allocated from private memory, not the SWIOTLB
> +	 * shared pool. It only translates for a device we've requested the RMM
> +	 * to put into T=1.
> +	 */
> +	iommu_device_set_cc_private(&smmu->iommu, dev);
> +
> +	return devm_add_action_or_reset(dev, arm_smmu_clear_realm_private, dev);
> +}
> +
>  static int arm_smmu_device_probe(struct platform_device *pdev)
>  {
>  	int irq, ret;
> @@ -5814,6 +5886,10 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
>  	}
>  	ioaddr = res->start;
>  
> +	ret = arm_smmu_probe_realm_vsmmu(smmu, res);
> +	if (ret)
> +		return ret;
> +
>  	/*
>  	 * Don't map the IMPLEMENTATION DEFINED regions, since they may contain
>  	 * the PMCG registers which are reserved by the PMU driver.
> -- 
> 2.43.0
> 
