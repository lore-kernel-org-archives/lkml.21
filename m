Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722348;
	b=Jwd+YRD0cogpj2l4XERkKV+rtDWGwKE8mR2MmiLGVfEbAP2K/B/PsCH7lhuRxBJMUo6Z
	 7Ei1w9mBMj8rtbQohVgVvdfrMjSPR9QBswPLmZT1wgT3/L3ckHkOzO46ui8icyW9nATK9
	 zc3xSuL6eu+PpD9CIMC5OhbDfnklbmVnZFGpQLIOpKdVExWScuZK0NbXAFybrAUIUKkcQ
	 m84RXpMPyarEqYRaUUREFZqR0hp0E24PbkwHUoHfxoB1wI5jzCfICVp/uNgSeNAhH7QgM
	 vYUeF24OXlikyBpg7QeabUTD3w8qOEZCbfME779ebDKV8yxmUOyxpgq/hIQBCe6btbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722348;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=76XdS3nfiqhBisCYxHN5ob31rMDLSqfcIElRSEBl6dk=;
	b=uKiN+bD+sgcxcumUlL1QPm5hjd40ZqDv7ANCmfK/TvhLhK6YC0n6R7U6z6aTBI+gdD10
	 gbdbZvuOuwKoNX0pgqvUVGCa1Ha4qHF7ewSFxdRpdlAMgxH/qNG1UVtp5TvQz25vrg7Xf
	 tvNEOsVtJ3eS7qOcDEIGnB722Xmg2nD3vvSE8D33HWn++xID2DFHABZU4ZAq1KBzXDz7k
	 0z+HeRdLC8j3Tft26FtZenb/+cu60nhGXf1Ha8L19dOwjQyBz02TpVDdAzBMyYjEh1HVM
	 KShPZ+LItJNJm1qZzVuYAYz0srU32XJm32jtm8AIZjFRuLhDgWcZFveNnFVAsfxclZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=T9EFDc6S;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23603606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23603606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=T9EFDc6S
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8310A1476;
	Tue,  8 Dec 2026 01:32:24 -0800 (PST)
Received: from [192.168.4.157] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 225333F632;
	Tue,  8 Dec 2026 01:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796722347; bh=i9miDf5jkKfnQbOYCgPa2M9mBQ1pG+vvJra+g6DgaGs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=T9EFDc6SJSKWKCSYWxhfQ/wSPopTy/7Kt80rAl/1AIbC1v7mEUCFDuyDSxuIHYP4g
	 Xz+7F/wEUSNdVAudC4FGcjAE2X5/u+EJZH1YY9P/ndcEeN5MgzwDRuk5pcEj4JK7ye
	 EvFtluADRwy5cQ2BZcWxHCVmL9Dc5z9i3cDdfI0o=
Message-ID: <c19d5271-dc47-4ff6-b3f7-2e928a37aaa3@arm.com>
Date: Tue, 8 Dec 2026 09:32:23 +0000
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
Subject: Re: [PATCH v2 1/4] KVM: arm64: Kill the VM if a guest enters AArch32
 when it isn't allowed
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
 <20261208084618.2006915-2-fuad.tabba@linux.dev>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261208084618.2006915-2-fuad.tabba@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 08/12/2026 08:46, Fuad Tabba wrote:
> If KVM catches a guest in AArch32 when it isn't allowed, KVM clears
> VCPU_INITIALIZED on the vCPU, and the VMM can initialize it again.
> However, with the flag clear, KVM_ARM_VCPU_INIT calls kvm_setup_vcpu()
> on a vCPU that has already run.
> 
> For a vCPU with NV, the setup frees the VNCR page if it fails to grow
> the nested MMU array. The virtual timer's offset, CNTVOFF_EL2, is in
> that page, and the timer reads it from the freed page the next time the
> vCPU is loaded:
> 
>    BUG: KASAN: use-after-free in timer_restore_state (arch/arm64/kvm/arch_timer.c:642)
>    [...]
>    Call trace:
>     timer_restore_state (arch/arm64/kvm/arch_timer.c:642)
>     kvm_timer_vcpu_load (arch/arm64/kvm/arch_timer.c:910)
>     vhe_vcpu_load (arch/arm64/kvm/arm.c:764)
>     kvm_arch_vcpu_load (arch/arm64/kvm/arm.c:814)
>     vcpu_load (arch/arm64/kvm/../../../virt/kvm/kvm_main.c:179)
>     kvm_arch_vcpu_ioctl_run (arch/arm64/kvm/arm.c:1426)
>     kvm_vcpu_ioctl (arch/arm64/kvm/../../../virt/kvm/kvm_main.c:4575)
> 
> Kill the VM instead, so that a vCPU that has run is never set up again.
> The VMM can no longer re-initialize the vCPU, but a guest can't carry
> on after one of its vCPUs is reset anyway.
> 
> Update asymmetric-32bit.rst to match.
> 
> Fixes: 469c4713d4802 ("KVM: arm64: nv: Allocate VNCR page when required")
> Suggested-by: Marc Zyngier <maz@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


