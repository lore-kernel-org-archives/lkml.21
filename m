Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634240;
	b=1NeH3q4oh+nYMe5aw7WApz3cb7V/hyUhv4ken3i4EhBhIVhYVGUsUP2/S/ocdQMVJ5vG
	 eoGQk86h6KLWRdor92Q5fq0poLZ3Utk/0BFBm28bZmZdWt88jV/guAvICmP+vzuuyfOwa
	 JrYk8KUIm2SjktVJuYpv3WfTUCSB0MxvXvbaoCgdVe1XfURrLaesLcC1xDfX1x2pSRdxa
	 qiLJT+3HYcHKVi3DS+FlM4HdN65JBW5OoqC+FZ9HzJfUeUfPradKpsSqggwHei5n7TmKM
	 Voy+WXoHOgi692/fZJjIgOnvwddCVxhwPOfM51w+ZSEsf/5YyIxKlh5qcxc20FBIbsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=nZFSKX9FgFTiqDdUkE6K4n/hp4vtYRmLJVzrUPuo07w=;
	b=PuMJb220hNUSBpaCCtJhgTiWp1uZKS6YKO15H0dzlSKtF15wSGEy64S7IHlyd1ljnr1Z
	 56xvvpfptn/iHD2Xvq5QE0kNMYB1sVjIuySBcf443Z57EyI+gTc5KGfeD9WFdYk4G5bmO
	 ma100n7q3QTzDzZfD1+Jrx/osdaHp8gv05q6XVnG4hDhxN2CsfpOI9QpQt6/y4YQG+t2T
	 l0+5QUcBifH4pjBGiSR8gcpNMWJQ/LeS87JAAc2IWzWpbw2OSI41GBRoV5Ai4Opcgvici
	 WPrVh1NJpsexpcGQvpVDQKGmGhHAN2vzZC4t6n3rvu3VPUoRQxZN5L5bNWQCLL3cHFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UAoCUMf4;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7331A606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7331A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UAoCUMf4
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so2063849f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796634239; x=1797239039; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nZFSKX9FgFTiqDdUkE6K4n/hp4vtYRmLJVzrUPuo07w=;
        b=UAoCUMf4BmOz7GJXx3Xnu2iHppf/lzlMEbWh/nYfiN2uARkt+Nro6XVGj6F5cRqSBO
         7V5GylaWR4VG7LoxLebAY5ZGPJRZW9rUVjEtjWcV2w4Joe4Wm+2Q2T4/vpfyK7IJLauA
         jK6NXtgWqFpKaVaH2c/Bth4iW0Am7da5smVrVg7oNQ/1Dw5CPU2rQjToGajS2KdtPTXb
         VYf9crQA+dX9cgNmORAUC9jDKEl86JPh3DjXs0yCG0Ivbx2hQFGL3zJ1J7/iNwidyGw2
         q7JwgkFGzles13PlIPn5ytIBg2FMJXJOgWnJoI2DokEka7PFko+CT6xczFADqwIQdBs2
         sSYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634239; x=1797239039;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nZFSKX9FgFTiqDdUkE6K4n/hp4vtYRmLJVzrUPuo07w=;
        b=OVg+SAdP1wfIB7cxKKu49S36XJsyi4MFsAks64T/I2WY38UUCXaP7l8tDYc/Xc54nB
         TbPUV+GhTxtfoqS0Qr3I6573jGJzORTW3sS6D5YggXsQHXe6stmyH1oayMFG7oL2fKT2
         1GEbjmr0W+ILefFSD9cn6YQUKLeZV6yIkoy2TtcIy5eoEfGA/2v2EsXCH0erCj6fgOUv
         i8kUOKn+6hbjMAn2SD9DpN6XWgCpV2eos6LbP2D4kwA32nitl0tdiX+KLprZv/aAL5xy
         8HsIE73NWWz4AbF7QK+MyX6AgbF6AOVIdbMFnz19yP2X+FnT+61+9wx8swhYiXJCZuHf
         ePFA==
X-Forwarded-Encrypted: i=1; AL+hErFkrd2d/Jdy4UVYB2g8uhfpjUD4OFli5xLcYWv6qhuj7nnZt00r5m2N1JpVeJgcGBt8oTpMusmRuXx5eMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoUt6V/m8HqtIefqCThwrv6DhlnRwtKxX/BAip6mhBSe+dLBE0
	Vbr9W/PXpwJ3as8dsxmp6D3i5UOJtS+deRuW+X4dGX7WKNAYTWjvH+ofbtFHggt+bQ==
X-Gm-Gg: AZFdTZdQyETayK+1w7QuyHRwdGnJSp4jzcq2143SGAvDEgpT38MKyM2iS85TPfTqUJc
	/JjsSujQ8RtfoM7XZ2YtgKhgLkR9QI5pkRJ4zYZkl9fVJvQsFZZuZyvKYykxmZ/GfLxPS3laYSH
	JLhV1dK2TcuVo/Dswu4TEGHqZHzjDtAeZ/xFq8MVdGv3WOinvAZlceHQ/ITX7k3sWUd27zA3Jlc
	B4hcc1qPUd9uX/Ym89Yiq5WboK2JHZPc3btpq9w6fzlOLe+S60FoGmD7c6yyvXyWfI3wlUT6oh5
	C5+jb/8XzUvYN53y/+YUpTmMGCRmdIbpN0WDRQU6U1/NrE7GIH9cZeCQeYfNq7xZalWfCpbH/hN
	+CMbqQUiTaSiHNQl/jliYVNTmhtg6ESPiOynM7bXbTryMGFcusH9QBwyF8nGEPYvsW6o6nS1uHB
	tFoNmtUIKCfndXzEoJwf9ql5eHTFTxfbuqC6einWOud6IbBZvcgYvNJn3TZTSAzXckuB/hmc52g
	88QU83T6pokebbtYvn43GqyvGFEKWsox9wSuXZX3xiIhkA4v0KmZmRf6Y6rvrc2Xg7U2xu/t/q1
	yGfYaz45qLyG6Wwb6PMkb+dyr4zQSAO6Pz3/Ad+Sh+UBFFN8Hc0ABz0/reCXRvh7NLnwDOeV7sI
	lFhq+TERK/CX4NjCJOOXy
X-Received: by 2002:a05:6000:2c13:b0:4a6:4687:233e with SMTP id ffacd0b85a97d-4d1e2b0796emr19665542f8f.7.1796634238232;
        Mon, 07 Dec 2026 01:03:58 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm23663585f8f.37.2026.12.07.01.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:03:57 -0800 (PST)
Date: Mon, 7 Dec 2026 09:03:54 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>, Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/3] KVM: arm64: Remove map_donated_memory_noclear()
Message-ID: <axZ2enDs2RK0VXVy@google.com>
References: <20261207085456.3756860-1-fuad.tabba@linux.dev>
 <20261207085456.3756860-3-fuad.tabba@linux.dev>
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
In-Reply-To: <20261207085456.3756860-3-fuad.tabba@linux.dev>

On Mon, Dec 07, 2026 at 08:54:55AM +0000, Fuad Tabba wrote:
> map_donated_memory_noclear() translates and donates the PGD for
> __pkvm_init_vm(), its only caller. Its page-alignment test is covered
> by the PGD alignment check that runs before it.
> 
> Remove it. Translate pgd_hva first, so that the alignment check tests
> the translated pointer rather than cast a __kern one, and donate the
> PGD from __pkvm_init_vm() itself. A failed donation now returns the
> error from __pkvm_host_donate_hyp() rather than -ENOMEM.
> 
> Suggested-by: Vincent Donnefort <vdonnefort@google.com>
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/kvm/hyp/nvhe/pkvm.c | 25 +++++--------------------
>  1 file changed, 5 insertions(+), 20 deletions(-)
> 
> diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> index 03e530e15b4a2..4d2b9b4c678a4 100644
> --- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
> +++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> @@ -748,20 +748,6 @@ static size_t pkvm_get_hyp_vm_size(unsigned int nr_vcpus)
>  		size_mul(sizeof(struct pkvm_hyp_vcpu *), nr_vcpus));
>  }
>  
> -static void *map_donated_memory_noclear(void __kern *host_va, size_t size)
> -{
> -	void *va = kern_hyp_va_host(host_va);
> -
> -	if (!PAGE_ALIGNED(va))
> -		return NULL;
> -
> -	if (__pkvm_host_donate_hyp(hyp_virt_to_pfn(va),
> -				   PAGE_ALIGN(size) >> PAGE_SHIFT))
> -		return NULL;
> -
> -	return va;
> -}
> -
>  static void __unmap_donated_memory(void *va, size_t size)
>  {
>  	kvm_flush_dcache_to_poc(va, size);
> @@ -903,7 +889,7 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  	size_t vm_size, pgd_size;
>  	unsigned int nr_vcpus;
>  	pkvm_handle_t handle;
> -	void *pgd = NULL;
> +	void *pgd;
>  	int ret;
>  
>  	ret = hyp_pin_shared_mem(host_kvm, host_kvm + 1);
> @@ -924,7 +910,8 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  
>  	vm_size = pkvm_get_hyp_vm_size(nr_vcpus);
>  	pgd_size = kvm_pgtable_stage2_pgd_size(host_mmu.arch.mmu.vtcr);
> -	if (!IS_ALIGNED((unsigned long)pgd_hva, pgd_size)) {
> +	pgd = kern_hyp_va_host(pgd_hva);
> +	if (!IS_ALIGNED((unsigned long)pgd, pgd_size)) {
>  		ret = -EINVAL;
>  		goto err_unpin_kvm;
>  	}
> @@ -935,10 +922,8 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  		goto err_unpin_kvm;
>  	}
>  
> -	ret = -ENOMEM;
> -
> -	pgd = map_donated_memory_noclear(pgd_hva, pgd_size);
> -	if (!pgd)
> +	ret = __pkvm_host_donate_hyp(hyp_virt_to_pfn(pgd), pgd_size >> PAGE_SHIFT);
> +	if (ret)
>  		goto err_free_hyp_vm;
>  
>  	init_pkvm_hyp_vm(host_kvm, hyp_vm, nr_vcpus, handle);
> -- 
> 2.47.3
> 

Reviewed-by: Vincent Donnefort <vdonnefort@google.com>

-- 
Vincent
