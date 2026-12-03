Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298455;
	b=YSg4kF2c5hyOU0Xx5pACY+2EiNKLbF67Yw0yYwjdtzoZTNZ3Rr/vecN6vMOZl+u63kQV
	 NeqNdOgqRu1l7m44LRarw1Prvi8Ze15uW3y/xDqM3UwxylNOXekOTl80SYsD34DhttswE
	 jVSVUnFC1Gc562ZORKgerOMPHJQYo+ovVgl+ykjABFuRxw+XUj5wSOKJO/nWkixF+cSW+
	 3d6A+YzzrCvd3N7NIf4wyEwUemSWNUqOeXvSSJCqIvUHi7EEYKgFXSV8IdRmUBZwgDCQo
	 Paw6HJOchqZpZQP3YQhasc/Etg76y4Phms7lHZk/SAkDSzd69ut0ytD672XQr228acw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=g5QjF0kF00Y0VtakanoG15q0aPwmBLg+tmpx8qrtLik=;
	b=dxAXbdffqa3gTDblcjIrvCnBiXVjB585lFzw1olWcbuVR2zmyet4xC6lfihkHBogTtwi
	 pTUhA+WUav4DvsKQTjXDoyzDLareAFi/WZbWbjOiE3rCRE/hbVa40HbtgRpvcdKvLQcMi
	 Mj13a9Vob+lUTSkE8RHboH8PPb3Fxs4LAir3tFMdDov/9BrNIsoxn7Lqa5ruTnuLugcPW
	 tCbTwuop6aFgoRyQVbOaWt5t48u95j8/iSbVbccyFV5yCZwjecJTiyZgY+S2cogpCqEDJ
	 f2wpqKuY9kGGsUvmxHrAjUH/qmpD0nyiQdMQe3twsvLt0C+9/5HtZiqWWmD3NdInRFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LTcVWv1k;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B3A606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B3A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LTcVWv1k
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso3357134f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298453; x=1796903253; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g5QjF0kF00Y0VtakanoG15q0aPwmBLg+tmpx8qrtLik=;
        b=LTcVWv1kBu1G3KUpPWmOWgFsLBPz34kIEy/A+O56twt1rmZynD9J8SNWIc02kx+kze
         gPf8uJjPmHo4KfGxpRyrndRHLXnXf1KijeIcijZhbK/tweaJj7T5kGAk36dUOfZwuiua
         CCLef7l2oL9k/bu7IzFK5T74bvA5aH0ahxJLPDJm6hbWwNp0HYqYWeh2HqDmmYUPDPgV
         lvuD+bXKe1x9yHJELpJJThB6M/aDbB+Nd/cjolRQk+tS8JTPnEBV0s9oPHZNSNNCLvqy
         huBmAJYnfCvuWRmQbta7M/kGsM2J6SJgUse8tXVbNGff7cRnVGRFJa0Ani0BNffjctDi
         RDiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298453; x=1796903253;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g5QjF0kF00Y0VtakanoG15q0aPwmBLg+tmpx8qrtLik=;
        b=NbgJHeW6UJ+n2mcA20bJGT2fd1BRMtQEkv+U4pfTDdJf1LCV1ueWauYEmu/XZ/U6BR
         BJybra8NnOvTMtb1o4y/0ilRu303qWUHdxrBBxOv220AVeXJJ9UTgfPpilQ+SZMu0qOB
         j08+5Czkd7bgDn/bXmCMxigUmj3IlOpmhULUaLBzghI6TAmZTvdWzy7wYT4xdmRmiktf
         zOurblD/XrXGJE4Cp9Jz4TURJKxsNigx6BYEYAsUZ+R3wGd685Rw1qPRZRSUBCqTPY/E
         RDFgSGZ8TG1m9ML0NE7eRTiBgLrqRZsNKydrZWPcrAjERLcxjvxho0b4fAr/687XKvrT
         aQsA==
X-Forwarded-Encrypted: i=1; AL+hErHSMYgUR+rxYQCqaMjpb40Gw7vFSQ7BxYt4xladSzPOIn8Csij9gs8n1BqflSjNQjd2RTbW/JBT0gtdfi4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qeu2KqbRbcB8ZbIi4EyoROm7GbStul+1i0+NlKhjNytmaOm1U
	HmXgkXjTYINDVwjw9oBybxUrtTLh1hQnczTxJchELVkaDBagKVMexqK3gKvB+kEHyA==
X-Gm-Gg: AZFdTZcUkcEiEsrKWaeMmpNsA6V1/x8iJMqChVdwMSl7uRJxcNuC+jyoYwfeMmSwtP1
	4DeixziR6Vlquq8tO26RhvY5QsDRsNAUwuhn3qCOYFu3LEdEf0/iR1a26KcrXS2IRf13KJstQqa
	kDu0g+KeO6UqV/elvA4gEW6LYYNd1tj4Wi2KNxFdgGGaRVmQ/88YA5R7KKz0balcfDvZf7C6u7Z
	d/WVeffOOSPsFsOFZYCmYXgzSJDWYbi4xxdhbSy95DvLehdHOqKKo8GnNtNdoH8TDrlBNLM4Tx8
	WPnA9K48DXerZAG36H2qeyr9hLW4GUu8Vode0GzueexTaEOzlFZUdz879ChYEBcmvZ4PXOzvqiv
	8FsdeEuxyExKL5XZhnqs+FC4qSzgO603Uob1wHhhvWDvYm9creG4bXF4qqp8Zza2QhpMKCAYFJ5
	VCupk58DTGznbCZwJzei+azor1PHOB8+Dge3LJ3pCRIr5nFpl4gMll6kmdyip4EDits1kQl2tUZ
	+NTVV+x6rEUwf6pKet0h0GCZuqXdOyi86hEHBr7DDMZPeqxPL30pvp1i6oRfVtuKk3CK5+voAc8
	g9Vo7ghV4LQCpALLroDhSfAk7YFxur6PAQk7ysa4SIVszsSATasRJm6XmJazaNWvucUaF5QyohV
	0U/wVsppFwvvmMLXtT3Qt
X-Received: by 2002:a5d:5d08:0:b0:4a6:4f91:284c with SMTP id ffacd0b85a97d-4abb83116bdmr98419775f8f.51.1796298451061;
        Thu, 03 Dec 2026 03:47:31 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm86818520f8f.20.2026.12.03.03.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:47:30 -0800 (PST)
Date: Thu, 3 Dec 2026 11:47:26 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Fuad Tabba <tabba@google.com>, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 01/20] KVM: arm64: Only allow ptrauth for a pVM on a
 system with full ptrauth
Message-ID: <axFWzuGkaLuUajj4@google.com>
References: <20261125153911.106793-1-fuad.tabba@linux.dev>
 <20261125153911.106793-2-fuad.tabba@linux.dev>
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
In-Reply-To: <20261125153911.106793-2-fuad.tabba@linux.dev>

On Wed, Nov 25, 2026 at 03:38:52PM +0000, Fuad Tabba wrote:
> EL2 allows a protected VM both ptrauth features whatever the system
> supports. An id_aa64isar1 override can leave a system with generic but
> not address auth. EL2 then doesn't trap the guest's key accesses, but
> it doesn't switch the keys either, since the switch is gated on
> ARM64_HAS_ADDRESS_AUTH. The host can read and write the guest's
> APGAKey.
> 
> Only allow the ptrauth features when the system has full ptrauth, as
> the host does.
> 
> Fixes: b56680de9c648 ("KVM: arm64: Initialize trap register values in hyp in pKVM")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/include/asm/kvm_pkvm.h | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_pkvm.h b/arch/arm64/include/asm/kvm_pkvm.h
> index fd042d2b54624..155ac35069245 100644
> --- a/arch/arm64/include/asm/kvm_pkvm.h
> +++ b/arch/arm64/include/asm/kvm_pkvm.h
> @@ -76,11 +76,14 @@ static inline void kvm_pkvm_vcpu_allowed_features(struct kvm *kvm,
>  	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PMU_V3))
>  		set_bit(KVM_ARM_VCPU_PMU_V3, allowed);
>  
> -	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_ADDRESS))
> -		set_bit(KVM_ARM_VCPU_PTRAUTH_ADDRESS, allowed);
> +	/* Without address auth, EL2 doesn't switch the guest's keys. */
> +	if (system_has_full_ptr_auth()) {
> +		if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_ADDRESS))
> +			set_bit(KVM_ARM_VCPU_PTRAUTH_ADDRESS, allowed);
>  
> -	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_GENERIC))
> -		set_bit(KVM_ARM_VCPU_PTRAUTH_GENERIC, allowed);
> +		if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_GENERIC))
> +			set_bit(KVM_ARM_VCPU_PTRAUTH_GENERIC, allowed);
> +	}
>  
>  	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_SVE))
>  		set_bit(KVM_ARM_VCPU_SVE, allowed);
> -- 
> 2.47.3
> 

If we mandate both GENERIC and ADDRESS on the host, do we need to also update
vm_has_ptrauth() to

  system_has_full_ptr_auth() && (kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_ADDRESS) ||
                                 kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_GENERIC)

and pvmid_aa64isar1 to

  MAX_FEAT_FUNC(GPA, IMP, vm_has_ptrauth),
  MAX_FEAT_FUNC(GPI, IMP, vm_has_ptrauth),
                                 

-- 
Vincent
