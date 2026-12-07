Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634189;
	b=v3UvQpRHxTjfR4iq3R83oXu/DEn1plRpdOrpjfBH5+555dy/JcGYru7wWa3+uK3N7rrr
	 JLXIs8fKkqIZpWDtsSwhfElol9wgeV569uZjBZJ7fRnpplPzqmFqQzM2TPL6Rxs6AuAC0
	 A9qOzzAcTz7jeKBrGzHoF0ZjUSaavRE5biNkoAMsdnHI1hGLhm3YHm2Lslx7iBXRXtXbL
	 ZTyEpEtDv+jFYeuX1727lcs+LOLI4RcadQlQ24fON0ON3s+PhHzKa5IxOF1XWg5AY1/1C
	 XAjeK88gP3q1oeGIpEWuaotKRDIucRzqKn5A+sQ8YPj5f9Mx/JYmgQo58rVNMFBrhrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2311ASTInq8bEFohzeDBad6zT5bjG93DKTVxygnHsyM=;
	b=Pnz++EVzEdnWRPwlxfJVqkO0VST4n1Yr65qIg6Z+bjOwOeWoizJATysyDR1AoILq4u2i
	 ROotMhgeABDHKTjXO8jKlfldTVv+c3BvB3Rep5Ut9ZjcOoggNHhapkJ0FDTyI0l065Kvl
	 qG0JYbTOrm2Tz0rtzM99eB7PjwXd1q3DhaxUKYzS6KMRpmfL6ltcVPsZNvzMM/dW1M0a1
	 HUBh3C/7SsmfSCUFr7AT61uVoR06XGXbzNkpZwkxx5OuOsqEqMhVJ4FiLCqLX5XO3CPEV
	 GXKUTitOppaxomdFazRq8ze3Vk2R2i1QRKQ5Ix+7tM+7mu51WbFMoHJuwABlDuhEaHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P9e0SLJt;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA856606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA856606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P9e0SLJt
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so31141125e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796634187; x=1797238987; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2311ASTInq8bEFohzeDBad6zT5bjG93DKTVxygnHsyM=;
        b=P9e0SLJthZJsonuLXlhK6ewcmhWOwtBnWmDBAAB5XL2XH/8NNsa4QSBk+kjRo8CnII
         xpZKJHqhFirl+Wrrbe3VyOBMMFMgH+nf07SapLjNyHu9IBVt7FEzvFpYxLIUcfj6RDnZ
         vbpKOQo1rb8mQAAoL9eCsKVsWq7LQ3GxlFpVIdFaPdsxZtrv6aLYFGTqjU3V2eCuS9NT
         ouTEMOFXwwCPaXtWeFPA/LhvKYbyaAFeiqVNj5l623MmQKNIfIb7DdCe1Qs6j6juksLB
         YwBc1Ho7LwzxPYYuMmLCy147/bpnu6IH5Vu4J2/5DmRDH+75uqCUgeWCbEYSzwr4ysjW
         A06Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634187; x=1797238987;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2311ASTInq8bEFohzeDBad6zT5bjG93DKTVxygnHsyM=;
        b=PPmwaiS6amDcvaJltG+B+aF9RSEOGwaYKsgIwYuQdvGt/Pc3v89J4BHkSzOjY0tiTl
         pBhO01s+dIv+TDYsTABlnyjWPmPE0wOcRBwMs9iZk41kccbhklIHAYXgZ4ZM7V+LqwG8
         dJ4Crgyyrt/8HTjRz3EqwGeRqCqbTBGc3B0dF2wtikAcwuPVfu3mGyVqojuBE4+OXo3h
         +CKn+3gM1+G9JxLu9SLDSIdVtG9ivSmBX5cNcM52PZ6BiHGJgOQYKuNKZJOsGh8m6R0A
         iYrLXKcfmESXTUiNsJ80RohsfVAVMhlbadqXR56xoAyNlQdjKdfyxOrs+dJZCvbEEwdP
         LmZQ==
X-Forwarded-Encrypted: i=1; AL+hErFLbQmbEwY1IV3Z3Izwml/nLKpg13MV7MizAWiqhyUJwIQmYML4D2eJ/EUkrGKvHcVvNgZFgOsQ0MmT0fo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uIbMzxiqb+Isq19n269oKq9BzoakzG0VjDQ8yTcQvAeP+1N6d
	GhVInu3BGSDBcKz3Mm6FBgKXGu9gFhHGYNHwjTQq01KunvT34XgqzmH7BMgc2IU1Mw==
X-Gm-Gg: AZFdTZd01E+ZCdhMoO4Jt6obvRqJiPRVx2JI3VZtDM9ScopDFI/qhmniF8P/qNbt+XL
	YvQasAUo3H3WQr+vEjg7PQHbf8UPkuiSI/5HWo4b/RQLLIIG/V71cpFYUJsSh7jCctorsa7oyl0
	JV2UesYdsmH1hjjvKb930I7zipiV1dHAlem2WcNc6Ndt4l57r14Iree0Kepu9paa6q6gkF3Ayvk
	739vxX43WgGE5ukeneZ+UduuxNRdbvVO5pxBDMmdGaKxg5XXz2JhMkVBbwILhjXsoup2OXFqvFV
	fU29Pt0zBl3X5BVi45k6iOzIOoz86aqYpmEbwON0/OTipJW1KF/N7Dcxf0FcWWNRkcYeS8mc3lH
	Sr/WExzrr4U8O/eSd0xiy/O/8ePpQYswpyu7hqlT+qqysI85/PaOI0QSnRcQcLzfSf0WyFH87VG
	Puozwz5Tgp0LW8wlmbNUul80FDVOPA6aEcodjD54inCrFnIs0+7iyWdLWeSaQyMPZ93jvqBQ2em
	OOmPqCSUiZywcynRjPA03Dwf6G7kz3dD9o7AYTFJa24Ej3V4mmYb7oLhZr6dLn5b/GxXOjAl5LH
	B7kw9SnLN3y3H5tSLAVC1530c5xPaLjwoLUBHNS8J6NR4mN8fPL0LVg0cU9t3U16hHVFBklxab6
	87wYcfEoXLqXZOS2xPYBu
X-Received: by 2002:a05:600c:8b48:b0:4a2:a3b:7aa8 with SMTP id 5b1f17b1804b1-4bbeb6eefb8mr215061195e9.3.1796634186690;
        Mon, 07 Dec 2026 01:03:06 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17cd773sm127982035e9.3.2026.12.07.01.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:03:05 -0800 (PST)
Date: Mon, 7 Dec 2026 09:03:01 +0000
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
Subject: Re: [PATCH v3 1/3] KVM: arm64: Check PGD alignment when creating a
 pVM
Message-ID: <axZ2Rf8pk9ghwNpM@google.com>
References: <20261207085456.3756860-1-fuad.tabba@linux.dev>
 <20261207085456.3756860-2-fuad.tabba@linux.dev>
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
In-Reply-To: <20261207085456.3756860-2-fuad.tabba@linux.dev>

On Mon, Dec 07, 2026 at 08:54:54AM +0000, Fuad Tabba wrote:
> From: Quentin Perret <qperret@google.com>
> 
> Martijn reported a hypervisor crash when providing pKVM with an
> undersized PGD allocation. Indeed, although the size of the PGD
> allocation at EL2 is not under host control, a smaller host-side
> allocation can lead to providing pKVM with a misaligned PGD, which will
> cause the guest stage-2 init to fail in a bad way. Specifically,
> guest_s2_zalloc_pages_exact() expects a successful allocation from
> hyp_alloc_pages(), which can only happen if the pool has been pre-filled
> with a physically aligned high-order page.
> 
> In order to guarantee allocation success in this path, check the
> host-provided PGD alignment early on.
> 
> Fixes: 60dfe093ec13 ("KVM: arm64: Instantiate guest stage-2 page-tables at EL2")
> Reported-by: Martijn Bogaard <martijnbogaard@google.com>
> Signed-off-by: Quentin Perret <qperret@google.com>
> [fuad: Returned -EINVAL, with the check ahead of hyp_alloc(). Cast
>  pgd_hva, updated the comment and the Fixes: target. Made
>  guest_s2_zalloc_pages_exact() return NULL on a failed allocation.]
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/kvm/hyp/nvhe/mem_protect.c | 3 +++
>  arch/arm64/kvm/hyp/nvhe/pkvm.c        | 8 ++++++--
>  2 files changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
> index d4c332a918035..bdcd0083b9d3c 100644
> --- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
> +++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
> @@ -186,6 +186,9 @@ static void *guest_s2_zalloc_pages_exact(size_t size)
>  {
>  	void *addr = hyp_alloc_pages(&current_vm->pool, get_order(size));
>  
> +	if (!addr)
> +		return NULL;
> +
>  	WARN_ON(size != (PAGE_SIZE << get_order(size)));
>  	hyp_split_page(hyp_virt_to_page(addr));
>  
> diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> index fc0475f0877d1..03e530e15b4a2 100644
> --- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
> +++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> @@ -892,8 +892,8 @@ void teardown_selftest_vm(void)
>   *
>   * host_kvm: A pointer to the host's struct kvm.
>   * pgd_hva: The host va of the area being donated for the stage-2 PGD for
> - *	    the VM. Must be page aligned. Its size is implied by the VM's
> - *	    VTCR.
> + *	    the VM. Must be aligned to its size, which is implied by the
> + *	    VM's VTCR.
>   *
>   * Return 0 success, negative error code on failure.
>   */
> @@ -924,6 +924,10 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  
>  	vm_size = pkvm_get_hyp_vm_size(nr_vcpus);
>  	pgd_size = kvm_pgtable_stage2_pgd_size(host_mmu.arch.mmu.vtcr);
> +	if (!IS_ALIGNED((unsigned long)pgd_hva, pgd_size)) {
> +		ret = -EINVAL;
> +		goto err_unpin_kvm;
> +	}
>  
>  	hyp_vm = hyp_alloc(vm_size);
>  	if (!hyp_vm) {
> -- 
> 2.47.3
> 

Reviewed-by: Vincent Donnefort <vdonnefort@google.com>

-- 
Vincent
