Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262329;
	b=phlO0aASZyoW1885VKSmrML1nUJZO4vZQY5bFvvAXJyoDRcBHSywMkj9/cfugsVeJf8Q
	 xgP3X4qVNCfafdzLkWzZ3xW7w3TxenLJaPWDPusg8kQdNfMgQj0pxNq7JQrnO8aZEqfD4
	 uW+gQW6PahmQqhiVPkc3kVxPJrLEIjHRP1BSl4NmXZAWzXGqLvvdEeG8H1HQQ3TAZI/ax
	 jZ0On3V6RcDrq3ESZBUwud9O1d8LaaA8CRQsfC4rRmHFv72/Q9bs43zjunJMaLFl5Ir/7
	 V72dxOe5RmUcs8AIljfcjJuNcmi5Kl/jcA0y/n8/cUY4o17QhjFziYFGf6QsIvjPBYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Ccl6O302Gf7Wxu6CszMK2g/1p93YQ2pJOpcSfXAMwsU=;
	b=2IiHlo9MRtPrE73C1a/WjAy0eqPoGOEClbCn3DcXjPL751z5Mih7p+4cgvqzzgVg5/1K
	 DS8JDToOYuhrhOU/SYpJDXxT7Hl4qVV5iGgzmZLSSK4fK9wOX3fed5kii1ibq5QHuV7gi
	 3+T03rALi+/nDD++J2MUlkuINPQFKcWUMrIFfQiHcdgfBcvClOAsxcyTJ7yynG5Y8z8M3
	 IkzBea2dNvQM0e7Ia0Rfa6/jkckKQUIE5FGcPfFC9LkDs8LR+4jP1tFo6kbgLpWdssnNS
	 y6hXcQRfYzfYXW+gp9K7vDNw3U+AifMVdNS2c7/UdRYaT0aIbgcQ8APPGbRupJi9H3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=be6+8BXx;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E8E606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E8E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=be6+8BXx
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd7ee932ffso39275e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797262327; x=1797867127; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ccl6O302Gf7Wxu6CszMK2g/1p93YQ2pJOpcSfXAMwsU=;
        b=be6+8BXxD+vlBMW9JddzvNwv8HeakNJHgElE3MYV21fGc/iwA3hw43PgiMf+IxI1BL
         K3KpFJeSsT0FS9HwntftOhnyrxek2xREPa7qRIEG59OXRyk/YCay0VKf0iB7TCw8agSQ
         vhykUz3uIUlvMFuPQm+O1i8aZjylf8D7yqT2pBaofxauVBmWk8sRG/CvBSFcDEbHatoo
         UOGWpBcWTtJZEZu2hJRuy7KGlBedGt/h9U95j0VVtGG2jakxpoJ68xrj3mkcWVaSUTce
         siifk7yug7eTrwhadGZI3jNy95Wx3ihYHya62kG0nfUqL9f7thV/u/sqgNq65DJP/UdJ
         C06Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262327; x=1797867127;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ccl6O302Gf7Wxu6CszMK2g/1p93YQ2pJOpcSfXAMwsU=;
        b=I8vHJc5tG5ee6Gc9gT2at0Jp7KXXHgZjgT5cVv8I+KOUxeaidMu1uutxQn2KuZkBwS
         ieMisxos/+/bXFAMeEyHw8ynWF23PjKbe2+09muLHIBgRNdlUDLhuxpRXypInS6FkD+K
         B+4vVHl43co7dKLYd9OOErjSjfS6mtm3YYaTMvY0akZgE4U+bDTKas0MIwxmjoeXtjbE
         C6f1Qm3Hsb6z1JZs9fsLXRXq+Fwu7YS+n+ZcpRZr2dm/TqFhuaAtEwgARosnoJwLpHLK
         Rsd9Pud61VBD6pQlXQ/EaTQLuYZvUjyE3UPQJfXAhNNKMGpt3Pzup8nsilciVpweyHe/
         UUZg==
X-Forwarded-Encrypted: i=1; AL+hErGnlT2Bh5BzrtbA7Z64hmPr+8pDo2LEJocmWrpoWF+HYGXB8yPTV2/7tztD3nMzyLpSWZ3qIL8vlxh0jbg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7aCG2fu1HM7Qxw31WjSluGN+AZ1B0B63RjjarU4hDtZ3fNOyj
	JWEJa4llWWocKoubGfqi20b5I7RpYI/UtxIfNlney870TlEuGHh2lghhxrGjCszdCSku+lxO5Oe
	xiUP6uw==
X-Gm-Gg: AZFdTZf0fU7OJeIs1eX5Gp/Q8Ce8LNDe7vElYwXvscAiWZZu4GJJWWwWJwwhqfEQ3f4
	t0YF1AAP7a3yRVUmg1KieRZUrVupqCcIhwZxiG+ADRmkLmJTOCguZcKTzWFsZwmlcPmHOAfN9W1
	VmdOOdUdOS2T9Tda/aVLdLDKi97wCfu/HqcEN6/xX/7tHQUMR6YVjosQCRcWBwMsKIbYAUaVZG1
	ULSmH4DS7go6HvxJ4dSJkC6seWhPijdeNRwuJ/QPhYh4FEgLkdofZfOt4iWRdwUSyjo+aM8b5ou
	rMjgVirewkrVyJqSyi8jiEIA2XCJGCXqr1l9QFoWJRIiWgy3zEXiDWl6TXtAB6M4K/AdVF+F38H
	jvQa199aD5mdtaICB5U4EiFHCqK695HxvfzEyvaWQmUpTagMjvjFqiUpQ7LpzGEdLn2x5c/L9HL
	tcyYVCk+QeMm+DdovIPwP7PRh5NE9TR34w3WQtScWRJclyUprDtcgJLE2mGoGPNe4Km9KAhFqHR
	TVXeqOEICgdDxdP2Yun3V6pznQwfSPk28R5SE6Btsn+8Ic6s3wWMj0ZARBh2UuZbvDRiM9x9p91
	FC6BT781qi6SENncxDtOB4u4eUMtQnaqs6QG0HzjCmlTheQlNiW+LiKuKkMqGYiGcVNCULeuhd/
	u0+1QpcgClk+mRl1c
X-Received: by 2002:a05:600c:2301:b0:4bd:83a8:a028 with SMTP id 5b1f17b1804b1-4bd83a8aaa0mr358755e9.3.1797262326812;
        Mon, 14 Dec 2026 07:32:06 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm11007774f8f.27.2026.12.14.07.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:32:05 -0800 (PST)
Date: Mon, 14 Dec 2026 15:32:01 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Seongjun Hong <hsj0512@snu.ac.kr>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] iommu/io-pgtable-arm: align next walk address to
 large page size
Message-ID: <ayAL8U98ZlW3hDkT@google.com>
References: <20261026-iommu-arm-fix-missing-dirty-pages-v1-0-115b6b1cc0f5@snu.ac.kr>
 <20261026-iommu-arm-fix-missing-dirty-pages-v1-1-115b6b1cc0f5@snu.ac.kr>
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
In-Reply-To: <20261026-iommu-arm-fix-missing-dirty-pages-v1-1-115b6b1cc0f5@snu.ac.kr>

On Mon, Oct 26, 2026 at 01:36:43PM +0000, Seongjun Hong wrote:
> Align down walk_data->addr before the increment by page size to prevent
> the missing dirty pages on IOMMU_HWPT_GET_DIRTY_BITMAP ioctl.
> 
> As Commit e21952d72b47 ("iommufd/iova_bitmap: Ensure that iova_bitmap_set()
> handles the full IOVA") mentioned, the requested iova range can begin in
> the middle of the large page (e.g., 2MB page block). So incrementing walk
> address by large page size (e.g., 2M) could bypass next dirty'd small pages.
> 
> Fixes: 4fe88fd8b4ae ("iommu/io-pgtable-arm: Add read_and_clear_dirty() support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seongjun Hong <hsj0512@snu.ac.kr>

I believe the fix is correct, but I wonder if it is better to pass the
IOVA to the visit() function instead of computing it twice.

Otherwise:
Reviewed-by: Mostafa Saleh <smostafa@google.com>

Thanks,
Mostafa

> ---
>  drivers/iommu/io-pgtable-arm.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
> index 476c0e25631a..01c3f9cd5d9c 100644
> --- a/drivers/iommu/io-pgtable-arm.c
> +++ b/drivers/iommu/io-pgtable-arm.c
> @@ -821,7 +821,7 @@ static int io_pgtable_visit(struct arm_lpae_io_pgtable *data,
>  		return ret;
>  
>  	if (iopte_leaf(pte, lvl, iop->fmt)) {
> -		walk_data->addr += size;
> +		walk_data->addr = ALIGN_DOWN(walk_data->addr, size) + size;
>  		return 0;
>  	}
>  
> @@ -868,7 +868,9 @@ static int visit_dirty(struct io_pgtable_walk_data *walk_data, int lvl,
>  		return 0;
>  
>  	if (iopte_writeable_dirty(*ptep)) {
> -		iommu_dirty_bitmap_record(dirty, walk_data->addr, size);
> +		u64 iova = ALIGN_DOWN(walk_data->addr, size);
> +
> +		iommu_dirty_bitmap_record(dirty, iova, size);
>  		if (!(walk_data->flags & IOMMU_DIRTY_NO_CLEAR))
>  			iopte_set_writeable_clean(ptep);
>  	}
> 
> -- 
> 2.43.0
> 
