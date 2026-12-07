Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637589;
	b=QT1moNL2j61XPHIVGFQj14XQOUvPrCGD4zsGOeC2GbTJ4qyaFPBbrHa+gR9rUjT9lc/Y
	 J3XgOQzwco4PBX78oSBaGGdVUHKafYhbtdzBmR3D2E6QmUwLeGWfg2RXRHLDBIB2BpG9y
	 ctQcBqwN1WokhbPt0Eb17NQaCQpd6Wtthrl2CuhUg7NLBDDqdGMgY8AwMV6Yc5PwSUMlC
	 WBjuC4Q9UNnteEPxICtwAfew+78VRminkZpNibbUj2qij4St4qNr9Vp0IXWKbSH/KnpIN
	 jJNIFKC05kd3NIUI3W2AT+KeC04ptwrFpU8lxlMB4px3qFCUZF/GR51KGRN+PllJocw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637589;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=p/ebMnU3c+E1gVc7UYiY3J90PbUMcw6p3mCxF+HKavI=;
	b=ehAezu+e27ZDL1ho6nQ5GpQmNWbJfQUXX0A7AqdWPm7mZKBRwHLIxLF9GzskGNwWlm4+
	 44adRSGtU9nwY1IR7kBPJllbihC/sSNCQpY0VowOLrtG9n+q6X2/rZx/VS4eV4xzw3qfp
	 eU4o2ujRQZTAv8bbGXYoq37/anEChB3/UhM8CIr/W9SFIykRg+hfJb2nOiAcvozia/xWz
	 tjVlYBMk871fM6GK5v57oSjiouOnlGhXv2JkBc0IVIiuNa0pm8eE3kkVEyrK/QsycqSBx
	 WIrAL0z8h8EJHffW8hntn6yXNo/YIASZi/MhwrsYNnqig8jVmygRHZVdTY1MH2Z/W/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hTR4Slt9;
	arc=none smtp.remote-ip=95.215.58.251
Received: from mta1.migadu.com (out-251.mta1.migadu.com [95.215.58.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B41606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hTR4Slt9
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MAsz4gaz5RMz27heqa3hM/D8qzB8/QdISh+52XikVC8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796637586; v=1; x=1797242386;
 b=hTR4Slt97LPezIfr1EEEPrishAOw/gWf8BWiRaqA/Fie4SOcn1hsF6lh/8ZpmHH/QJyVanNZ
 maQCLhW9POPmMBrY8PGmwnjRgrhMq1iYRufqjxN9tE8OrxzuYU0DnC4EbWsF/6kiDnr0wQQfwyo
 1kcfTqvyQIDp8hR7tYgYk2/c=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 24132dad6a8dc1f4;
	Mon, 07 Dec 2026 09:59:46 +0000
X-Mizu-Trace-ID: 24132dad6a8dc1f4
X-Migadu-Flow: FLOW_OUT
Message-ID: <69e7d0d7-d0c3-433d-bebb-c82eefdbfe38@linux.dev>
Date: Mon, 7 Dec 2026 10:59:45 +0100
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
Subject: Re: [PATCH v2 1/2] riscv: misaligned: Do not decode cm.push as
 c.fsdsp without Zcd
To: Zihui Guo <youzih27@gmail.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261207055655.3554582-1-youzih27@gmail.com>
 <20261207055655.3554582-2-youzih27@gmail.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <20261207055655.3554582-2-youzih27@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/7/26 06:56, Zihui Guo wrote:
> The misaligned store emulation decodes the c.fsdsp encoding without
> checking for Zcd. Zcmp and Zcmt reuse that encoding for cm.push,
> cm.pop, cm.popret, cm.popretz, cm.mvsa01, cm.mva01s, cm.jt and
> cm.jalt, and both extensions are incompatible with Zcd. On a hart
> with Zcmp, a cm.push with a misaligned sp traps and is emulated as
> c.fsdsp: eight bytes of a floating-point register are stored instead
> of the register list, sp is not adjusted, and the task continues with
> the wrong stack contents.

Hi Zihui,

After looking a bit more in-depth at this, I wonder what's the current 
status of Zcmp support. AFAICT, Zcmp/Zcmt isn't exposed by the kernel 
HWPROBE interface. Additionnaly, "Zcmp is primarily targeted at embedded 
class CPUs due to implementation complexity. Additionally, it is not 
compatible with application class profiles.", do we still want to 
support such embedded class CPUs ?

If so, I would say that the proper path toward this is to expose ZCMP by 
checking the compatibility with a validate callback in cpufeature.c 
(same for ZCD), expose it via hwprobe and use it in the userspace.

Thanks,

Clément

> 
> Only accept the c.fsdsp encoding when Zcd is present. Otherwise the
> store is not emulated and the task gets SIGBUS, as for any other store
> the emulator does not handle.
> 
> Fixes: 7c586a555a48 ("riscv: add floating point insn support to misaligned access emulation")
> Signed-off-by: Zihui Guo <youzih27@gmail.com>
> ---
>   arch/riscv/kernel/traps_misaligned.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/riscv/kernel/traps_misaligned.c b/arch/riscv/kernel/traps_misaligned.c
> index 6e8ae6c66322..4e5d1d09a71e 100644
> --- a/arch/riscv/kernel/traps_misaligned.c
> +++ b/arch/riscv/kernel/traps_misaligned.c
> @@ -387,7 +387,9 @@ static int handle_scalar_misaligned_store(struct pt_regs *regs)
>   		fp = 1;
>   		len = 8;
>   		val.data_u64 = GET_F64_RS2S(insn, regs);
> -	} else if ((insn & INSN_MASK_C_FSDSP) == INSN_MATCH_C_FSDSP) {
> +	} else if ((insn & INSN_MASK_C_FSDSP) == INSN_MATCH_C_FSDSP &&
> +		   riscv_has_extension_unlikely(RISCV_ISA_EXT_ZCD)) {
> +		/* Without Zcd, this encoding is cm.push, cm.jt and the like */
>   		fp = 1;
>   		len = 8;
>   		val.data_u64 = GET_F64_RS2C(insn, regs);

