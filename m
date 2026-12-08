Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723142;
	b=dp7tBqizlydMe6EF/xikJ6otp4E9dlTHia2+lGR9lYE2EtWA8VCNvEBQv8kEzd9iXr6u
	 pkeI70ktg004htbw5urioupU+JvFumW7uFYjGbN0+GwEGtk7rok79CluSiDrGACbk5B14
	 yTXuTP91KXZRCSawtqTTbC+swtUJNSrmEF7tVI6Uy7PCUOwnrkjmFfK9wGHUrJKYENdEt
	 JHUqZj5mSvF0V/vblRvnuTHtDHgz+UJdOJyOBWMTN87okSzZQUsL7/Ns5yk6M4bLfD+c1
	 Z5dVQXRrs+t9inSx3DKcVtulOoFETrUbzFIxhElnf/JCg/f/bqRPL5G9UWclIEyUPqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723142;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1SYnW8/EATDifpiNT6B7GUJwexFeK1FlDeW/vG71ybU=;
	b=vzV1a5PvexFMd0ULR8EU39yq98ngO1BAb4LE41HfpirpbYsqFsby1IzkDVousKgf87ej
	 wxl1YPLs7cRwu4YfgZZ1KtHAQTBNjVDyE48S96Kei9GMBNn9jXrtibyLMAAcA29y23eiA
	 OF01nrZO/IAb1sL8m9fvTY8NHZ/HY5qlI7e3rSp3MGH8ePd2mr5c9twOf+M0aKyaw08BD
	 egGAzTOf/Ewudxy+1M4MJOm6cb/IELec5mex3Xe+u80ejCzpRTij4fkl5Fw2508ZC3rxd
	 exm02X3BQLO16O+6UXBk49Be6rN2vCrwyXr7MkEhqfCp1TdH4WsgOvXJktI61Y4VNyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e+xvisTz;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD797606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD797606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e+xvisTz
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1F6AD1476;
	Tue,  8 Dec 2026 01:45:38 -0800 (PST)
Received: from [10.57.33.222] (unknown [10.57.33.222])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D78303F632;
	Tue,  8 Dec 2026 01:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796723140; bh=AYzcNdBTwXqw357gSSsrdwv0y8H4mki/21j67aca96U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=e+xvisTzwk4ZAUzGXCbsgp+Ko73bJKZg5CzPGfKa6a+0cvAIkX88G/MC8psEeWhyR
	 KLwQysXji508OOJNb408jQ1XCNJRO05zVW+omBhbkvUW10IN0DLRreOt58ZDLc9m1w
	 4Bn9tU19nlMG13whAwBK7jBZ7D5lkW+37amgCfpw=
Message-ID: <a941f486-f3cd-41a8-8d0d-fd532fe5ca5e@arm.com>
Date: Tue, 8 Dec 2026 09:45:37 +0000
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
Subject: Re: [PATCH v2 2/4] KVM: arm64: Remove AArch32 from the host's view of
 protected VMs
Content-Language: en-GB
To: Fuad Tabba <fuad.tabba@linux.dev>, Marc Zyngier <maz@kernel.org>,
 Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>,
 Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Vincent Donnefort <vdonnefort@google.com>, Fuad Tabba <tabba@google.com>,
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261208084618.2006915-1-fuad.tabba@linux.dev>
 <20261208084618.2006915-3-fuad.tabba@linux.dev>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261208084618.2006915-3-fuad.tabba@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 08/12/2026 08:46, Fuad Tabba wrote:
> pKVM doesn't support AArch32 in protected guests, and EL2 computes the
> ID registers that a protected guest reads. The host's copy of the VM's
> ID_AA64PFR0_EL1 still advertises AArch32 at every exception level
> where the CPU has it. The VMM reads that copy, and the host reads the
> VM's features from it, so the host treats AArch32 as allowed for the
> VM.
> 
> For a protected VM, limit the EL0 to EL3 fields of the host's copy to
> AArch64 only. A write of AArch32 to those fields from userspace now
> fails with -EINVAL.
> 
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

> ---
>   arch/arm64/kvm/sys_regs.c | 11 +++++++++++
>   1 file changed, 11 insertions(+)
> 
> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index c7d91138a6d49..c0dcc91f98239 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c
> @@ -2162,6 +2162,17 @@ static u64 sanitise_id_aa64pfr0_el1(const struct kvm_vcpu *vcpu, u64 val)
>   
>   	val &= ~ID_AA64PFR0_EL1_RME_MASK;
>   
> +	/*
> +	 * EL2 runs a protected guest in AArch64 only, and the host reads
> +	 * this register to check if a VM has AArch32.
> +	 */
> +	if (vcpu_is_protected(vcpu)) {
> +		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL0, IMP);
> +		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL1, IMP);
> +		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL2, IMP);
> +		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL3, IMP);


ID_AA64PFR0_EL1_ELx_IMP => 1 => Implemented, AArch64 only. So, this 
matches what we want to do:

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


> +	}
> +
>   	return val;
>   }
>   

