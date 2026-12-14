Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262562;
	b=eadVdiTuNBVlK8zerEGgGJzrrA1r/ykUtXYNjrxnhgt+MB5m2HXoZETl7X5NlCgSQgxh
	 q1B2yiNO0rHaBdhnb9m8XA29aIaLS53uK/XasNme6krKDOmI5kgAFO2+JtsbjlBgPhWD/
	 3jW3yg/Kpnd/GbK9FOmxH4J97e+bhvuCVY+6z+sGYttabECFFOI48fOIIF/pV8CQi0S5M
	 5r7KQVFrIIloENxPUgVuJ1n8245Yu75oWC4P/Qh7v5YL2z7YoTPQ+YnML5Ch1HMbeZOdF
	 d1cTQB7yKgsr2WRrjRFR05kAVKQ2XjmCLzVgjgoAYMcsZHdZEe2eq/Vel2vHRZ5dljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZdHNDBI1mC0HGF8k1zShHj3CxcMycHPZCdjrLpHmxoI=;
	b=R+y8oXQNQvhB+Y4CUjx+o/18zEnkT+XKu67IUhK9SN1LinmdDQXvzzYURBJs3SYSBCqC
	 hRKamWlr6+kBG6nqHMy/qn0GpxzGuKEUjo0rjbwmY5SG/6JriyxGYgMen+DbgLle/PPpT
	 3rznAMQI4ljwsunUVXOf7xCykKpU9HWHeacWK31eu7pJV4ycpzrwac9SgH0QpwFJKPGkl
	 d7LYx8wB8odS7XhCC03y+MM18C9hZYDeazMfY2ENqxMniWzVgUV3YpzSw/2widzC5Hn12
	 N3g3KQKyAVDyUdVKqxtvuZIULEqesChG0FVbavCPaymYQ1IQayakm0ungXA/ODLySeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dgiPciFW;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95796606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95796606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dgiPciFW
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c3c149c535so12233a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797262560; x=1797867360; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZdHNDBI1mC0HGF8k1zShHj3CxcMycHPZCdjrLpHmxoI=;
        b=dgiPciFW+tQm8Fq3ottxDHzoBVvd8HOeK7mquaKliDO3rXlRVOxB/oiPDJt0+b013Q
         WvYJDDeuPWJqSuwsi8TWI67K9MtTy8h392v6nPmnnG2/TPjZG4/rxUgAit73CmdioQb/
         qdFYdrgV//7Fna7M4SgihEwzmV2OBXofjziloIUNneeb1xtrx5+PbbWYsKqpILhgfyaL
         3DooZvAq2Se94YypzoKXakBjuKqBxZS/fK9nPF1/rnh1gs7BFoZ7V+4RyoqfY7SQ/LlP
         8XTvR5LHJs+4lOKO9TBWSpz1+Ld8A//sBU21d8UpZLVeAQ/1HbZ9j2aoYeHe+ULfzV+m
         VMVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262560; x=1797867360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdHNDBI1mC0HGF8k1zShHj3CxcMycHPZCdjrLpHmxoI=;
        b=1CsW6jRq7WxXHqWW1v14IXz4mJ/cxXHaJ2jIoqC/92h+1ECR1N6ie4zKVOOGoWX/KR
         mtN12Kz2JWuMh+pUi0WyUxS4LGy4alR3GZF08wGWcjdUzX0Mw2Uw9N03UIe8nqyL1FMJ
         PdbqOq88eaZpJ9f8TztR8P/vqaZE0JNINOUAD+3CTTSzw7FF1RoxgpKod8pmiC+82Di5
         pNJncokXg/vlW0JDYDkXwQoJcN16GOkiFOcdm3ebUSrxj/6N1LpdpE7Z4s8SP3EXzrql
         bTLx/g7gvVNyMJDrCNo6k1kg2HRsskRbbUoQV4P4UWUWAKT79CW5/oTGVehYJuxBcrZW
         HhzA==
X-Forwarded-Encrypted: i=1; AL+hErG/qJZ0yZUdTGC+sZT3N0Q4/fAlhAxnpO9e6v8JqGeD3ISv/skp5MdJIfhN3vAC8P7FC1juemAb97MZxKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMX2fjw2sU4FYSsh5Qblqscjy3IkSiuy1S+z8yHBEGruKgUQJ3
	P4Mu71tNN1b+pd5nvpRuDjz06hQD1Fiqa5EOHAb2S1Yvmg03rrhbFE7oUEermGjfgfcuO0vCptF
	JCPaVhQ==
X-Gm-Gg: AZFdTZclfgLb3PVevkVYoQjodNH5+J/Ol+iMbvz1KkFUSj1m2Zz6htOdAMOOEoGWbVe
	tAeLUuryVESNuPMNm69oVnqV8/qg/cxrqx7FV8on8Omb4lUzcOLGUAMIqqjySw0scaJ2E854z1c
	kHT5As21e5vLMEwlySdO/JlPvgWXIyKBXK9hFkpAwZQigVxST5ds/lHpEhgPwYklsuveFYmCtQR
	g/S5vEpUBG2nio/nxChy+zvtlBtwRzT1LCn4AVPEza4sAILlX77QWjL6KhYzm68rwGbm5gz3pfM
	L2ZL76e1c04nMrFGv9u7kg3XIbT1DR7Fo9c4UUG9M/xVWw7wNEHstohvVBlDl7EX9a9KGCPPhdu
	+s0q0Jtdqm81BZxF/Aq3fDGhijH2TcchBsdMFmMWJcmtcCzjhw2qPLYvR37/DvHaQJrnq0shmDa
	HWLgPRwxOLxL3oLz2QZc/pzUkfY6m2utmPBeR3wgMcUoagC8y0t+OhpjR2s5mSeB2Z+rLW6qwxF
	2NPJR4xHsGbHGrCat2KSNlfl9FdwPHCJnhDHHn/V4DhTqxwBczMDEKWb5QBHLevu/fO0pYERs/+
	qfSG2ay4KR5vNKY2949kuRGyWn3MdYqt1dpPi6E9ud0XbHBG/5/N+XmrOsxhyZask3LzOMTbYCC
	JSzsG9QqY+q9s/fEN
X-Received: by 2002:a05:6402:a594:20b0:6b1:aa31:a627 with SMTP id 4fb4d7f45d1cf-6c2e07ff70cmr94912a12.4.1797262559435;
        Mon, 14 Dec 2026 07:35:59 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ce04sm10018156f8f.40.2026.12.14.07.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:35:58 -0800 (PST)
Date: Mon, 14 Dec 2026 15:35:54 +0000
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
Subject: Re: [PATCH 2/2] iommu/io-pgtable-arm: invalidate iotlb on dirty pte
 read_and_clear
Message-ID: <ayAM2onIBKwhqd5C@google.com>
References: <20261026-iommu-arm-fix-missing-dirty-pages-v1-0-115b6b1cc0f5@snu.ac.kr>
 <20261026-iommu-arm-fix-missing-dirty-pages-v1-2-115b6b1cc0f5@snu.ac.kr>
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
In-Reply-To: <20261026-iommu-arm-fix-missing-dirty-pages-v1-2-115b6b1cc0f5@snu.ac.kr>

On Mon, Oct 26, 2026 at 01:36:44PM +0000, Seongjun Hong wrote:
> Use io_pgtable_tlb_add_page() instead of iommu_iotlb_gather_add_range()
> to prevent the undesirable case where iotlb invalidation cannot be executed
> because gather->pgsize is not updated before arm_smmu_iotlb_sync().
> 
> io_pgtable_tlb_add_page() leads to iommu_iotlb_gather_add_page(), which
> updates gather->pgsize. It prevents missing iotlb invalidation because
> arm_smmu_iotlb_sync() invalidates iotlb only when gather->pgsize is not
> zero.
> 
> Update gather iova range only when IOMMU_DIRTY_NO_CLEAR flag is not set,
> as record_dirty() does.
> 
> Since iommu_dirty_bitmap_record() becomes stale, discard it.

That will create an implicit dependency between io-pgtable-arm and
IOMMU_API, I guess that can break compiling is other configs.

Thanks,
Mostafa

> 
> Fixes: 4fe88fd8b4ae ("iommu/io-pgtable-arm: Add read_and_clear_dirty() support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seongjun Hong <hsj0512@snu.ac.kr>
> ---
>  drivers/iommu/io-pgtable-arm.c | 11 +++++++++--
>  include/linux/iommu.h          | 17 -----------------
>  2 files changed, 9 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
> index 01c3f9cd5d9c..6513dac26e79 100644
> --- a/drivers/iommu/io-pgtable-arm.c
> +++ b/drivers/iommu/io-pgtable-arm.c
> @@ -870,9 +870,16 @@ static int visit_dirty(struct io_pgtable_walk_data *walk_data, int lvl,
>  	if (iopte_writeable_dirty(*ptep)) {
>  		u64 iova = ALIGN_DOWN(walk_data->addr, size);
>  
> -		iommu_dirty_bitmap_record(dirty, iova, size);
> -		if (!(walk_data->flags & IOMMU_DIRTY_NO_CLEAR))
> +		if (dirty->bitmap)
> +			iova_bitmap_set(dirty->bitmap, iova, size);
> +
> +		if (!(walk_data->flags & IOMMU_DIRTY_NO_CLEAR)) {
>  			iopte_set_writeable_clean(ptep);
> +			if (dirty->gather)
> +				io_pgtable_tlb_add_page(walk_data->iop,
> +							dirty->gather, iova,
> +							size);
> +		}
>  	}
>  
>  	return 0;
> diff --git a/include/linux/iommu.h b/include/linux/iommu.h
> index ef5043752a36..df57ead2cc3c 100644
> --- a/include/linux/iommu.h
> +++ b/include/linux/iommu.h
> @@ -1106,17 +1106,6 @@ static inline void iommu_dirty_bitmap_init(struct iommu_dirty_bitmap *dirty,
>  	dirty->gather = gather;
>  }
>  
> -static inline void iommu_dirty_bitmap_record(struct iommu_dirty_bitmap *dirty,
> -					     unsigned long iova,
> -					     unsigned long length)
> -{
> -	if (dirty->bitmap)
> -		iova_bitmap_set(dirty->bitmap, iova, length);
> -
> -	if (dirty->gather)
> -		iommu_iotlb_gather_add_range(dirty->gather, iova, length);
> -}
> -
>  /* PCI device grouping function */
>  extern struct iommu_group *pci_device_group(struct device *dev);
>  /* Generic device grouping function */
> @@ -1449,12 +1438,6 @@ static inline void iommu_dirty_bitmap_init(struct iommu_dirty_bitmap *dirty,
>  {
>  }
>  
> -static inline void iommu_dirty_bitmap_record(struct iommu_dirty_bitmap *dirty,
> -					     unsigned long iova,
> -					     unsigned long length)
> -{
> -}
> -
>  static inline void iommu_device_unregister(struct iommu_device *iommu)
>  {
>  }
> 
> -- 
> 2.43.0
> 
