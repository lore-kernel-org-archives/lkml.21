Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244167;
	b=iKEgjxVdwYSPACI39uTi5drUqYcEwSRyBXVMh734LiRUZb0ndMnYVRwwNq73jILxQOOw
	 Wl0V1hRQtF8UqKkmlrHaSQdSiQAI/8r0nXnYNP+WJXKHay3VHpyQw3rc7HZjUhx9ZhD0l
	 PCzXgObylpE0tKRuUvaxhiHJstbHr0jMIs7tPP29lgH/u2iXBQ++Xmr/CYQNGYdN6JM7U
	 nRMcrf5dW34BymtqSBNgHd/+nFl5lzE8chjJze9QOTWOvKIyaCs9dOwskmBSjVAIodVs+
	 gBrnJFz0AzCZLT9fd4oedjiz1bOpWG6qhjhfejOapBO11rtkwXpgTaSAc2QcF4r9kUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JxWXUUPofOnwQrv//LTxTWDmOcXHROG3qppRmxaIe7o=;
	b=s06Ca2pQ2QD6vAAlDCN+gWNnVd6IbyjQg3l/p3dPxfdmA+Mt7icsoX/1wPHjFttf/cww
	 Kq/mD8THh1u39US110/K82c3Ajf3nXiS5SzWLJ2L24oVZukcXpWI31ofCqMQHvrNXpeaN
	 hFCk5cwQhgNd8Vp4gG7hd4TYMhh5iSb/Z+/kUQPtfMYCkK15mvQvLqeE7lf2P60YbDhng
	 gOiDW0lTg5DiAaglCvcMgLsiXrM4Jytjy2a2iHiBPdLGRsbk6SgGVqRGWA9ZzmOdIhONk
	 4W6w2OPudZuAO0394G+Skm8BqAxEw3ABUPJQA1zhBw4AD6jojUoNekJN3un4JCws4aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ko+FZj0+;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D300E606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D300E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ko+FZj0+
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso164811255e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796244165; x=1796848965; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JxWXUUPofOnwQrv//LTxTWDmOcXHROG3qppRmxaIe7o=;
        b=Ko+FZj0+or2xQ7fACxvrSoxSDa9DR5la8whvOrrkQ2hJqF1f3k61ZejtH9m4UrxjHt
         bTFmPECiA2xqTZ/NZAzV51/xVhEenkqTrs4w3gkLTi2f24HVamZ7DHx5Y/WooauG7I7w
         xxT9RU42o96OJPLC7T2MhZVty0zZG3XOgBkOzkm/Do7Gb6xCqvr+gQKyj86z3aW5BD3C
         Vb/UahemV1rtC8CZKpKwO3yNTG59pW0FwLHnmLTaFn/a9dcYqpY0FtDnUX4VMzY36UJ/
         zQm8DF4HVwtOZ+STsIGxM9Oi0riFRmxQ/XrMnUc6jF4TaGZk5qDVvt9EVtnzNe1XTCc0
         8FAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244165; x=1796848965;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JxWXUUPofOnwQrv//LTxTWDmOcXHROG3qppRmxaIe7o=;
        b=I5sbG354y6EMpIxDPyLDE5XTq15D1vax7LrvjjY7tlf5ee68yy6HNfssgnK6lswS50
         2D9mXDcB+9TprVyZ6IiYqLH4WxlkH86y26JEt+XzbUxCGifz2bKwITIXU3j33giLWB2E
         zoO3O3/60qahc9o2hvBcjN7jgdWBDZDZyx4g7xJhzRsxDsUqEXQSnMwaaJcQDhAG3Mwa
         pvlILdsuwmr8G7anPSzY+A+N/uOoV+eeHi9dJN9qFceaj8ZHUl4UFhLJEBZsQrbPOeKd
         +mFyL8vmQrHB5y5cuFfxmC3aJWhiRkSQngQn2JzgHRbu5iS3MtciDSvhCV1gzhI+1Rwq
         XRZw==
X-Forwarded-Encrypted: i=1; AL+hErHqVvb34uFoD9PFBsnObhGEAqtQBHvixS9pVhMEvM1oQTi4ehbDbLxCUm4MFsP8uRwgi/7q175uKXBsuM4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8N8JRRkW0Ht/tizpZltVgzDsMPhaMtuMvIy+w6MhcCXvgXeEvE
	eW5sqP8ci9GMM1i2N4TX5cRwQf8y2HCUsP33bH1hRXltP8D3Yss19sd1prfPdJmmHA==
X-Gm-Gg: AZFdTZedsreL3cfbQm68iabKrSJ7V3691dihCkHC5JGrZvWq6Be1BVe9Z6MuyyJgGDa
	BJbvmkSYBUPRh/8Yd9ygyD7ITlXO5DPWb1MbPKA0Iw01jfha5IrUkf18lMrpNDGXJw2hVx5vE7w
	k6kXBTlXEM4Z1rRqlSfU/DQjEIfeSFozH95aB1t7zt4NxOeQCaV9Ypurm9dbM1i7aszJBVhB0IJ
	NCQkyrkmzgzgP+M1FcNbOm63422fTBT7hjwyiaIaCGxWsWiftAUPyR86BEm8snrY1RI4q9ZSK85
	fsbnuYOcPAnh0ps22Qfy+1k4My9SXWTQgphcSuQbccYtgbmZVohPum0bwmty9z9fBsKQzCeba/+
	N2+as1rQCO4R1RtfbXIogVegpawA7aEeQZCYcBZV4k0ZmXt1YtxEaPNWV5sWSijW8ZMkaI+FeM8
	DBgjhLZ7uWiJtPdBmG5ZThfr/9EHetZzQbZqbp1jbj7gDCcJuc1JJVlExg8cbwR7OkrzqO7kuEV
	Q7D89EqApPtshKw339DMtef3HQpsPOrJyVxfpkcHmV4BdkPAn/VEEAMjq1UJUSacw+gjwIcCObf
	DIUJzmPduT4C31TknM42h6teQf1G7d3T6rgiiCF1d/puigN37OImd0Wu6T7IAum9hSmsfUnzHAB
	0P4kXtWcTsXgQCNZD8QcvZMgdBYlKDQ1nOeHbQrtxxA==
X-Received: by 2002:a05:600c:5246:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bb887fe892mr862902315e9.7.1796244164847;
        Wed, 02 Dec 2026 12:42:44 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c50sm77836280f8f.37.2026.12.02.12.42.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:42:44 -0800 (PST)
Date: Wed, 2 Dec 2026 20:42:41 +0000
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
Subject: Re: [PATCH v2 3/3] KVM: arm64: Honour the requested IPA size under
 pKVM
Message-ID: <axCCwQqUs0TEN7MS@google.com>
References: <20261105075606.367005-1-fuad.tabba@linux.dev>
 <20261105075606.367005-4-fuad.tabba@linux.dev>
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
In-Reply-To: <20261105075606.367005-4-fuad.tabba@linux.dev>

On Thu, Nov 05, 2026 at 07:56:06AM +0000, Fuad Tabba wrote:
> pKVM gives every VM the host's IPA limit, whatever size the VMM
> requested with KVM_VM_TYPE_ARM_IPA_SIZE, so the vgic_init selftest fails
> on any pKVM host whose limit exceeds 40 bits: the addresses it expects a
> 40-bit VM to reject are in range. EL2 also sizes the guest's stage 2
> from the host stage 2's VTCR, which on a 64K kernel built for 48-bit PAs
> on a 52-bit part is 48 bits where the limit is 52. KVM_RUN then returns
> -ERANGE on the guest's first access to a memslot above 2^48 that the
> host accepted.
> 
> Have EL2 take the IPA size from the VM's VTCR, the one the host sized
> the donated PGD from, and drop the host-side override, so the request
> is checked and honoured as on any other host. A VMM passing the default
> type then gets 40 bits, and -EINVAL on a host whose limit is below 40,
> as without pKVM. EL2 rejects a size below 32 bits or beyond the host's
> IPA limit, which kvm_hyp_init_symbols() copies to EL2 before the host
> drops its privileges.
> 
> Fixes: 60dfe093ec13 ("KVM: arm64: Instantiate guest stage-2 page-tables at EL2")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/include/asm/kvm_hyp.h |  1 +
>  arch/arm64/kvm/arm.c             |  1 +
>  arch/arm64/kvm/hyp/nvhe/pkvm.c   | 20 ++++++++++++++++----
>  arch/arm64/kvm/mmu.c             |  4 +---
>  4 files changed, 19 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_hyp.h b/arch/arm64/include/asm/kvm_hyp.h
> index b0e42be3d9eef..8cffdf614af46 100644
> --- a/arch/arm64/include/asm/kvm_hyp.h
> +++ b/arch/arm64/include/asm/kvm_hyp.h
> @@ -154,6 +154,7 @@ extern u64 kvm_nvhe_sym(id_aa64smfr0_el1_sys_val);
>  
>  extern unsigned long kvm_nvhe_sym(__icache_flags);
>  extern unsigned int kvm_nvhe_sym(kvm_arm_vmid_bits);
> +extern u32 kvm_nvhe_sym(kvm_ipa_limit);
>  extern enum mitigation_state kvm_nvhe_sym(spectre_v2_state);
>  extern enum mitigation_state kvm_nvhe_sym(spectre_v4_state);
>  extern enum mitigation_state kvm_nvhe_sym(spectre_bhb_state);
> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 157bf4b812020..81262193ffaca 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -2836,6 +2836,7 @@ static void kvm_hyp_init_symbols(void)
>  	kvm_nvhe_sym(id_aa64smfr0_el1_sys_val) = read_sanitised_ftr_reg(SYS_ID_AA64SMFR0_EL1);
>  	kvm_nvhe_sym(__icache_flags) = __icache_flags;
>  	kvm_nvhe_sym(kvm_arm_vmid_bits) = kvm_arm_vmid_bits;
> +	kvm_nvhe_sym(kvm_ipa_limit) = get_kvm_ipa_limit();
>  
>  	kvm_nvhe_sym(spectre_v2_state) = arm64_get_spectre_v2_state();
>  	kvm_nvhe_sym(spectre_v4_state) = arm64_get_spectre_v4_state();
> diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> index 820baf9ff74a2..0cbe15b15d08b 100644
> --- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
> +++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> @@ -30,6 +30,8 @@ unsigned long __icache_flags;
>  /* Used by kvm_get_vttbr(). */
>  unsigned int kvm_arm_vmid_bits;
>  
> +u32 kvm_ipa_limit;

Nit: I think we have __ro_after_init in the hypervisor.

> +
>  unsigned int kvm_host_sve_max_vl;
>  
>  /*
> @@ -505,7 +507,8 @@ static void unpin_host_vcpus(struct pkvm_hyp_vcpu *hyp_vcpus[],
>  }
>  
>  static void init_pkvm_hyp_vm(struct kvm *host_kvm, struct pkvm_hyp_vm *hyp_vm,
> -			     unsigned int nr_vcpus, pkvm_handle_t handle)
> +			     unsigned int nr_vcpus, pkvm_handle_t handle,
> +			     u64 vtcr)
>  {
>  	struct kvm_s2_mmu *mmu = &hyp_vm->kvm.arch.mmu;
>  	int idx = vm_handle_to_idx(handle);
> @@ -525,7 +528,7 @@ static void init_pkvm_hyp_vm(struct kvm *host_kvm, struct pkvm_hyp_vm *hyp_vm,
>  	/* VMID 0 is reserved for the host */
>  	atomic64_set(&mmu->vmid.id, idx + 1);
>  
> -	mmu->vtcr = host_mmu.arch.mmu.vtcr;
> +	mmu->vtcr = vtcr;
>  	mmu->arch = &hyp_vm->kvm.arch;
>  	mmu->pgt = &hyp_vm->pgt;
>  }
> @@ -908,6 +911,8 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  	unsigned int nr_vcpus;
>  	pkvm_handle_t handle;
>  	void *pgd = NULL;
> +	u32 phys_shift;
> +	u64 vtcr;
>  	int ret;
>  
>  	ret = hyp_pin_shared_mem(host_kvm, host_kvm + 1);
> @@ -926,8 +931,15 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  		goto err_unpin_kvm;
>  	}
>  
> +	phys_shift = VTCR_EL2_IPA(READ_ONCE(host_kvm->arch.mmu.vtcr));
> +	if (phys_shift < ARM64_MIN_PARANGE_BITS || phys_shift > kvm_ipa_limit) {
> +		ret = -EINVAL;
> +		goto err_unpin_kvm;
> +	}
> +
> +	vtcr = kvm_get_vtcr(id_aa64mmfr0_el1_sys_val, id_aa64mmfr1_el1_sys_val, phys_shift);
>  	vm_size = pkvm_get_hyp_vm_size(nr_vcpus);
> -	pgd_size = kvm_pgtable_stage2_pgd_size(host_mmu.arch.mmu.vtcr);
> +	pgd_size = kvm_pgtable_stage2_pgd_size(vtcr);
>  	if (!IS_ALIGNED((unsigned long)pgd_hva, pgd_size)) {
>  		ret = -EINVAL;
>  		goto err_unpin_kvm;
> @@ -945,7 +957,7 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  	if (!pgd)
>  		goto err_free_hyp_vm;
>  
> -	init_pkvm_hyp_vm(host_kvm, hyp_vm, nr_vcpus, handle);
> +	init_pkvm_hyp_vm(host_kvm, hyp_vm, nr_vcpus, handle, vtcr);
>  
>  	ret = kvm_guest_prepare_stage2(hyp_vm, pgd);
>  	if (ret)
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db73..861d10983d0d0 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -972,9 +972,7 @@ static int kvm_init_ipa_range(struct kvm_s2_mmu *mmu, unsigned long type)
>  	u32 phys_shift;
>  
>  	phys_shift = KVM_VM_TYPE_ARM_IPA_SIZE(type);
> -	if (is_protected_kvm_enabled()) {
> -		phys_shift = kvm_ipa_limit;
> -	} else if (phys_shift) {
> +	if (phys_shift) {
>  		if (phys_shift > kvm_ipa_limit ||
>  		    phys_shift < ARM64_MIN_PARANGE_BITS)
>  			return -EINVAL;
> -- 
> 2.47.3
> 

Reviewed-by: Vincent Donnefort <vdonnefort@google.com>

-- 
Vincent
