Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433739;
	b=fqeXp0YWXToUoa+Gx5M/UeVhiitvbw4nd98qFqJOplZQSznqN6i2Je0sh0b9ndLdFFdj
	 Ls+VMtD8MqRTm6dsl+Ho7QWulJmib7A2GM3dvCjpkgFpUGfbrIj3yUPUswaxJmz4D7Pi/
	 Fjlyy9xUcZx6pPYZgoDMdyS4cdjjGYA2E+ECOwFRPPm72TWtfCQ8sZDN/DdV0La4wYlrN
	 EADw6HIqQ8Rc7KwTvNTDdRziQlnop8uv3aGyfH7vNH8PoaZkyVow5wJJGjqRmqYQyG5zy
	 Wcny0UuLWDmqcJqAC4egdL3pbQuH8hVcHC6El1nxsaGs7jqBPrgh8ZSPOFc+X1ZVAcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433739;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=PNmnSs0EHLpsoxf60Stghuro/i6ZkODfWzI/Qe2H+l4=;
	b=Hsa8HMNFlqAJen5taQDWLep2ZrDSn7QxEFglk2fDC+nKdyoPEa9lxC+CAC4558g2ekru
	 0J03sBmdUa63ZYDyy3glfnZ5w+dC1PfnyU8dG27wolo97dXTFxBvzUVSc757gJgZkAzvh
	 oVHJEqjp/WGfH+PckAgdjcvlRX8DH8V0O/pTRoo3XfBOP0y36qFwqNr05v82H+AfCyfi5
	 8wyValzShFSCmb6NU3Fy65huz++tCHy2Fg81yGemskn70TMxVRQiCHvgssmTuJM00Y/Vo
	 hbmEku+2lpmOnd7m0n3tFJC/W2Lb/NUCvt0oGhC9t9g2G45rdu0GF6cCOs8zGfQHioA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="CCLsU3w/";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 337D7606A320;
	Wed, 16 Dec 2026 15:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337D7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CCLsU3w/
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 963001476;
	Wed, 16 Dec 2026 07:08:54 -0800 (PST)
Received: from J2N7QTR9R3.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 761F53F632;
	Wed, 16 Dec 2026 07:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797433737; bh=u0iJFNu1iveHlDsUzIepEnnjwuLM/4ofFtIwoulMS6g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=CCLsU3w/Y2Gy3NGrQf2UQkHju0sdvN+tln0IEDTIr75qXZRFxTS0IMOHv7vthQzD5
	 Kg9tobwYf25o9XZDbt9eyV7zwvW0KpoOVOi8gXFNT5r0qlBjmRreDXaQYPoDiueyrC
	 qeDBPeC6GpXVjGwKkTww9ias9BPTyO40vaEZUaUA=
Date: Wed, 16 Dec 2026 15:08:53 +0000
From: Mark Rutland <mark.rutland@arm.com>
To: Troels Vognbjerg <hekatombe@gmail.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] arm64: SMCCC v1.1 register clobbering on Qualcomm Glymur
Message-ID: <ayKphRtVkbZn13tj@J2N7QTR9R3.cambridge.arm.com>
References: <CAPMyOuAcfkwkmUfBui8V52ySTkmC_xFxGWpum7D_c=6c_TtMpQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPMyOuAcfkwkmUfBui8V52ySTkmC_xFxGWpum7D_c=6c_TtMpQ@mail.gmail.com>

On Sun, Dec 13, 2026 at 12:55:32PM +0100, Troels Vognbjerg wrote:
> Hi,

Hi,

> While testing a KASAN-enabled kernel on ASUS Zenbook A14 (UX3407NA,
> Qualcomm Glymur, BIOS 316), I encountered an early boot panic in
> arm_smccc_hypervisor_has_uuid().
> As far as I can tell this is caused by Glymur firmware clobbering the
> x4 register during the SMC call.
> Changing arm_smccc_hypervisor_has_uuid to explicitly declare x4–x17
> as potentially clobbered by the SMC call made the kernel bootable again.
> However the system still struggles with odd lockups and spontaneous resets
> that I haven't been able to pin down the reason for.
> 
> The panic message:
> [    0.000000] KernelAddressSanitizer initialized (generic)
> [    0.000000] psci: probing for conduit method from DT.
> [    0.000000] psci: PSCIv1.1 detected in firmware.
> [    0.000000] psci: Using standard PSCI v0.2 function IDs
> [    0.000000] psci: MIGRATE_INFO_TYPE not supported.
> [    0.000000] psci: SMC Calling Convention v1.1

Given FW rports it implements SMCCCv1.1, this is a clear FW bug, and
presumably it might be clobbering registers across other SMCCC calls.

From SMCCCv1.1 onwards, registers r4 to r17 must be preserved unless
they contain results. The SMCCC spec is pretty clear about that. See
section 2.6 ("SMC32/HVC32 argument passing"), and section 2.7
("SMC64/HVC64 argument pass") in DEN0028:

  https://support.arm.com/documentation/den0028/hb/

Is there any way to report this bug to Qualcomm?

Mark.

> [    0.000000] Unable to handle kernel paging request at virtual
> address dfff800000000000
> [    0.000000] KASAN: null-ptr-deref in range
> [0x0000000000000000-0x0000000000000007]
> [    0.000000] Mem abort info:
> [    0.000000]   ESR = 0x0000000096000044
> [    0.000000]   EC = 0x25: DABT (current EL), IL = 32 bits
> [    0.000000]   SET = 0, FnV = 0
> [    0.000000]   EA = 0, S1PTW = 0
> [    0.000000]   FSC = 0x04: level 0 translation fault
> [    0.000000] Data abort info:
> [    0.000000]   ISV = 0, ISS = 0x00000044, ISS2 = 0x00000000
> [    0.000000]   CM = 0, WnR = 1, TnD = 0, TagAccess = 0
> [    0.000000]   GCS = 0, Overlay = 0, DirtyBit = 0
> [    0.000000] [dfff800000000000] address between user and kernel address ranges
> [    0.000000] Internal error: Oops: 0000000096000044 [#1] SMP
> [    0.000000] Modules linked in:
> [    0.000000] CPU: 0 UID: 0 PID: 0 Comm: swapper Not tainted
> 7.4.0-rc6-next-20261211-ux3407-kasan-00292-gc06b7be638e4 #43
> PREEMPT(undef)
> [    0.000000] Hardware name: ASUS Zenbook A14 (UX3407NA) (DT)
> [    0.000000] pstate: 604000c9 (nZCv daIF -ALLINT +PAN -UAO -TCO -DIT
> -SSBS BTYPE=--)
> [    0.000000] pc : arm_smccc_hypervisor_has_uuid+0x164/0x1b0
> [    0.000000] lr : kvm_init_hyp_services+0xbc/0x1a0
> [    0.000000] sp : ffff800088717bd0
> [    0.000000] x29: ffff800088717c40 x28: 000000000000000a x27: 0000000000000018
> [    0.000000] x26: 0000000000000001 x25: ffff80008a0bafe0 x24: 00000000b06ce000
> [    0.000000] x23: 00000000b05cf81c x22: ffff80008a6acc80 x21: ffff80008a6ac000
> [    0.000000] x20: 0000000000010001 x19: 1ffff000110e2f8a x18: 000000000000000a
> [    0.000000] x17: 0000000000000000 x16: 0000000000000000 x15: 0000000000000000
> [    0.000000] x14: 0000000000000000 x13: 0000000000000000 x12: 0000000000000000
> [    0.000000] x11: 0000000000000000 x10: 0000000000000000 x9 : 0000000000000000
> [    0.000000] x8 : 0000000000000000 x7 : 0000000000000000 x6 : 0000000000000000
> [    0.000000] x5 : 0000000000000000 x4 : 0000000000000000 x3 : 0000000000000000
> [    0.000000] x2 : 0000000000000000 x1 : dfff800000000000 x0 : 0000000000000000

It looks suspiciously like all of x0 to x17 have been clobbered here,
given they're all zero.

If we want to bodge around this in the kernel, we'd need to rework the
way we make calls generally, to not inline those, and go through the
SMCCCv1.2 assembly wrappers. That'll be painful, and this is a pretty
blatant spec violation, so if we can get Qualcomm ot fix their firmware
it'd be far preferable.

Mark.

> [    0.000000] Call trace:
> [    0.000000]  arm_smccc_hypervisor_has_uuid+0x164/0x1b0 (P)
> [    0.000000]  kvm_init_hyp_services+0xbc/0x1a0
> [    0.000000]  psci_probe+0x2f4/0x320
> [    0.000000]  psci_0_2_init+0x20/0x38
> [    0.000000]  psci_1_0_init+0x1c/0x68
> [    0.000000]  psci_dt_init+0xd4/0x130
> [    0.000000]  setup_arch+0xf8/0x170
> [    0.000000]  start_kernel+0x9c/0x520
> [    0.000000]  __primary_switched+0x8c/0xa0
> [    0.000000] Code: f2b0c000 52800000 d2d00001 f2fbffe1 (f821689f)
> [    0.000000] ---[ end trace 0000000000000000 ]---
> [    0.000000] Kernel panic - not syncing: Attempted to kill the idle task!
> [    0.000000] ---[ end Kernel panic - not syncing: Attempted to kill
> the idle task! ]---
> 
> The relevant KASAN configuration is:
> CONFIG_KASAN=y
> CONFIG_KASAN_GENERIC=y
> CONFIG_KASAN_INLINE=y
> CONFIG_KASAN_STACK=y
> CONFIG_KASAN_VMALLOC=y
> CONFIG_KASAN_EXTRA_INFO=y
> 
> Best regards
> Troels Vognbjerg
