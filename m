Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224712;
	b=TBOZu/4oOCeMFA0BgnwMOXLNLZ0X9P56UoLe0CsvgiWNjg6GVEnwifhcXqkB5Amj6ryx
	 FHgaZkXHNsVQm3IGiX1+z7sLeLDliLqOxoS1LsHXH9pMakhpBYXIHTOw4UvTUyGH54tCK
	 EHZzdt0+TDGcjRgRbU8xcIz4E4z+OXPdVfnfzzWJ9LYexVs6qkXj3gpk7TVoakS0Wg2WX
	 w94f/8mxPhyboEEqgV6RN4kyzFld9pPNbSmvoJzB+MEM8XBHgX3+58ZWinUT7IoBxOBMn
	 SzKURhBRpewLwyXgdq53qqmTaRWyFW6UYk7mf2oEOYTXUCmGRCXT/Yf4QMnJ/tNMlig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Lf8mMnWEm5R1banBpAv5i4++2SMCiIZ02QPZQfoivYg=;
	b=NsIZlkLDvERplLGjMm5O2FUNpTNXRS5dZG4YXqDSQG0Hhdf2lMPtun0YHIlwkpKXE3i2
	 foTzPUN6kiVDVK40UbyGOz23Zm3BEVPD+zCTvdQcC4+CATCvKfa/whWzdIi7JJZfeJiqz
	 ksoFM7uziKZQEZRTiMMKg2TUGsXimvkZ/BqxdnM/L10nbenp20Um5B1vPinCF9NCV8iXs
	 OAqaWzwKniX5PFqwQeUFbbXjeUSeJExIkMxiGtNnY0F9OpCHEp25BPvihOoJLk4CI3TCx
	 Ls+iE7G9pg4ZJieWrNAyWy+Yfin220P60dza0zTyDnRi4BDdlXMtA4UcAi5CbDoZmTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mgOaLqOj;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F400606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F400606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mgOaLqOj
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so9449420b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796224710; x=1796829510; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lf8mMnWEm5R1banBpAv5i4++2SMCiIZ02QPZQfoivYg=;
        b=mgOaLqOjVbE7xSaTu4RuBykCosFY59hL1s+pe7Hv+kQx81ryT2mT8F5pcHOEq1F73p
         kuML1zhaszXM3wbFMUlEZon9E3HUFdXaQTzvtI6yeHkiZvb2fcq+oimlvIpCLSPuKs4m
         cylDRGI3G7PC3I1RQ5HInvGMcfJJqeMIk4VYmToGO5EInLI7v0C3qrNp1CzT+hbcO5np
         7vQzVEzqBKw7lal4y4QIGQRATHNm3MzmU7uLo4F3UO3KN7wYOem4bJ+EcozE7R6/CVu8
         pNi/aJw8SXx1I61eLqBbhMorm5Y7tkU1Qz/VJP5A4KRiLuOEu4U6bRlCZenGNDdP+CBU
         GGKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224710; x=1796829510;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lf8mMnWEm5R1banBpAv5i4++2SMCiIZ02QPZQfoivYg=;
        b=rrj5OYx5/HkYUBISc6jCT6wdmFWA77Yz6gP47LxGasMC8if08PMZY0HP2mOY3zsGoC
         dBoLU4zRG0tptZSV6t9SJ8p2eR7d/4VuPNZzqfOBz/bmE6uj75ScrQCzaGCtk8Lo4iAV
         yekeJEmcSoC/uyZgQWK6s49yviENmYe6WUV6nTwExiq6JPDOIXzKS14UIfC2IKqo5SGo
         oPJc+alPCKBiLSKQYG6AdJBKKwskhUVUr3VpNBP2njqL7mWLJM9L3KN9s/vzhhwNL4TF
         wqAhKoe97KBhYorj5bKogkTSi+CU+GDre5M6pWG4jqd+vdqlj7MxDCaPIQpxxswZFNZx
         8lcQ==
X-Forwarded-Encrypted: i=1; AL+hErEJItAJowebtm4VGu7gvHRGbfdJQ4OMw2QtE4d9KKEh3BzF3JsmeNTp6yJ9IMwGn5VU7FnvNfU2jqoEzoc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QAnPhZ/J9CWwoyM/9ocIeakoSSBqY3Hbq/o10FsbtXOm99VNX
	6zJykWBm745JnLEDYsLUgViQkdm4XlsSoox4BRNudUcEZFchBSJE/6HtfNYRvYgp3L8=
X-Gm-Gg: AZFdTZdrS3+IkJ+wvrc5+adkrfxhnCJZ9TCIyFnL+feDGpdVF3bDJKW41LFFHsTuNVO
	OtqMyInjJLxDHFFom/2T2qycMoUmTibeVcJNnBS9T/YfsURISMjX/sv12hJQeMK6TxpHZTjEtAB
	5n2Do4htBTwqMD42SVAsw7uyczv9WoOQmu7hiwO4Pela06RyODjev3DPdMHtLryGRWbhSsa9Lia
	XfEWN24t4IqT01YTmAqUJFHGdEec1yM6FShrM9nkGhxazIw4w7uMEx+lvtlMbzmSqZhT5E3YykS
	WugyWAjV3fhoNwM32eMYVzcbq79ZC5A7in+dOm9m1XVOueJXr5OUImdP6HMzxeF0Mxn6h6LmyUO
	F7F9baVJ9wI6hI2Iyqa6HH4+sbCQSpTD/OM65GbpbIe05yirNp77RUqOXh2y14/7nMFNfEVWBN+
	XLu6YMCbInP/TkkUS+JyO0otXcIktAPFdBZWGi1uB4cbmuBkq4l2pxasOmvz70G08l7M5UhqPgF
	j5eVmwEJkDpt9ALPfQV6pqpsDR5Wzttv6rTg3+DCdrK6N2T46xfeTB2U/fHIMLcxI8YKpJwcNxG
	MlZgbcrRKgB6vq+hzmcAKzLxtVeOipNLOBBQvfoYiw==
X-Received: by 2002:a05:6a00:1c95:b0:89e:a661:ef5e with SMTP id d2e1a72fcca58-8c87d805b41mr40156906b3a.55.1796224710526;
        Wed, 02 Dec 2026 07:18:30 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:73::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c263sm22146751b3a.11.2026.12.02.07.18.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:18:29 -0800 (PST)
Date: Wed, 2 Dec 2026 07:18:28 -0800
From: Joe Damato <joe@dama.to>
To: Robin Murphy <robin.murphy@arm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] iommu/dma: Add helper for coherent devs without
 swiotlb
Message-ID: <axA2xIjFB42bhYbD@devvm20253.cco0.facebook.com>
References: <20261106175745.3362057-1-joe@dama.to>
 <20261106175745.3362057-2-joe@dama.to>
 <2ca7331a-68b0-4751-a014-f430782e34ca@arm.com>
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
In-Reply-To: <2ca7331a-68b0-4751-a014-f430782e34ca@arm.com>

On Tue, Dec 01, 2026 at 08:30:38PM +0000, Robin Murphy wrote:
> On 2026-11-06 5:57 pm, Joe Damato wrote:
> > Factor out some repeated logic which checks if a device is coherent and
> > if there is a swiotlb.
> > 
> > Replace repeated instances of this logic with a call to the helper
> > instead.
> 
> dev_use_swiotlb() itself already contains a frankly confusing number of
> levels of indirection. I guess I can buy the argument for patch #2, but
> please just make it the trivial 2-liner that doesn't obfuscate the
> conditions (and thus correlates even more clearly to those same
> conditions in the map path) i.e.:
> 
> @@ -1280,7 +1280,8 @@ void iommu_dma_unmap_phys(struct device *dev, dma_addr_t dma_handle,
>  {
>  	phys_addr_t phys;
> -	if (attrs & (DMA_ATTR_MMIO | DMA_ATTR_REQUIRE_COHERENT)) {
> +	if ((attrs & (DMA_ATTR_MMIO | DMA_ATTR_REQUIRE_COHERENT)) ||
> +	    (dev_is_dma_coherent(dev) && !dev_use_swiotlb(dev, size, dir))) {
>  		__iommu_dma_unmap(dev, dma_handle, size);
>  		return;
>  	}

OK, will do. I'll respin this as a single patch. Thanks a lot for the review,
I appreciate your time!
