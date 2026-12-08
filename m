Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720924;
	b=kw1ggW2mjL5nduZnTUH2zwU3Oxb/yuw8tvF6szv6Yf9R7mYqec/ZU2Sr+9JMbzACXe6u
	 sPE1QG51KW6hJK7+8KmR46wKOeMgQzXJ1b0roeoAerMXNGAa/NXwOcYsz+ZQKj7MGq7Pb
	 /LNY7Leg/dTkr7s7qvICWrF6tjPXbr+sqYqQMRSK2HYEEdWdoD9fuHkMh/EBzJr7teLt9
	 3uzcpCIb0AVkaFjJR7LwZ1mc837eGD1p+DgaySHAgqFJNDK73WzlG1CZG5nRcp6v2Ehm2
	 Sg3eN/18vrogjb+BN255ms7sfFglMf+KLe5WZXztkMO3651ucfJOhfsagiomurRMFeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qPr1CNdnxDu66CxQXd979mOW+F7W6twUIGZVYcrNCCA=;
	b=43hBhAvn5jFviZ/SnJl0c9VcfdN4EOv6C/7ccB4cHMHc5Wzh7okzbUDLk9hQ3z8AA5M0
	 iwCp3l8c5tCkZUcSd/2M1yxUQsgIoyj5RGE37GJ4Aa03QsTNz+KdEU/1NbnkuwQZobP6O
	 P8redVotbGl4SaBmzzUCqu15eRBjjbUQorXgUMpGxgtYS17RYbdaOxus7rFYB7dcPZuEI
	 /w62tMozzu7SnwlVaEh1jMyfEhDjHr/RSNyvi7KpSJnV4C0xy8Gby/KEjXcLC1i780S3b
	 IqfNipeLHeOWnzHqBv6zsQhdvJxUC3lf8wMxEJT/U9vNzgM61rVaBFB70Hd6LUJkb7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Gqh1F/Bv";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B941606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B941606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gqh1F/Bv
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso40681045e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720922; x=1797325722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qPr1CNdnxDu66CxQXd979mOW+F7W6twUIGZVYcrNCCA=;
        b=Gqh1F/BvChPLShgqg2Nr91al+cliTod6cPY1fdymZjcvOyYDlGyuv9QGGQuHBXeSmZ
         z+t6BtzrZTaHwGiPNgKEMp7tMw5HOqGRl7fVGdd52E7NMmujRy9L9IpBB7KhfFI0Xr4t
         NWAoJTpjmmBJrlDXUSKBl++G7ixJQ0yFSMDji0JktL90/kjxtQr/MZ6lk2nfuVX81zhZ
         LtGI3AbuNJFPGCaNFIwV0vhctITktuZbcaG/I4vb5BLqdtgMRhJyreEvYYo6it2g6oFX
         hVb1bVYz6CGiIyyNrLRMrQse+lh6WqXSQ7hTiiyk3kl7d4jSlRXArwryOB0hiM3DjzbK
         XhTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720922; x=1797325722;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qPr1CNdnxDu66CxQXd979mOW+F7W6twUIGZVYcrNCCA=;
        b=o+NO8A5J4yW18syQIH/MNOjLmrXf/YdBcKK2Z/UordpClcd/8OBwLqCMKN97peJedf
         aUWOROysQ9B1fbuydtFaZMy6ZwSBrd2zCjosXYBo2qh3KsQNbhn3ylLwhcpgtRwI5nE0
         ydKdN8krOaeeAHYj0GZBoH+tYHJDb73aVrSw6HjrXShIvYXTs8Oox/qllPMG6SuVI/YH
         w96dNH1+bpRCF7Eo2KoVWY8aaaSSoOIjAk+GzDJE/GbX6jNF4ei3dAkthxHFfZggeiQo
         ezbkQNxaeRHoGQwzOHIwPgbC/d0EYLQ7jshaiKT3KeTVpo2qVsVj//BlmK9Zk7KSrTZ4
         zvXQ==
X-Forwarded-Encrypted: i=1; AL+hErGddXsuNH5vCJu4xQ8Edrv+xBbtpL6VXc4Ruv+zvLMFJhPBDnwCwcK2pDdDmfDmWSwL1wAqtZzfHZxx2HI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lV1zWsDAWPSK0Q2hxpLhMC3MBfCE5xsfbSvSvh6+S8Fm7IHT0
	9dzaNH6mIMVysuib1mcttkuJ0YEXAm5QPsocyWBLWUpA3MDRHxKdqAKQ
X-Gm-Gg: AZFdTZe/g7iwRqd5qmvc886v0oY9bJCBKuFHVB95fQTISCAA2FKyeGD6jTLqdDW7CI1
	366h5oUf7aNL4TjrnltEqN8eGmBX+Go+CI7EiehlP14FNXtsplBU1R6Rm8vhQOEqnCtNETPrSlK
	MagmtofTBypASAkax9/PdT3HKdyqewAHPMS7sFnTy1hKyEgCusqbbsR4XgZKDbDhwjdV3uu0qKA
	cd31Gz92OCvdAH/EK9JA9gBEfgw15tBOHOHX/933f+KlU7wRm3bfmUmxy1B//rDBgF9h29HZUXG
	orPXkk/GVlspZvhu3m9WkUPFQmNAZBoMhyWbmPYSPU/HM/91PixpmuE8T3d2TsjqV3bukxlyvUc
	4Dfv4oOigbWjllWDB9KsriBxIQ20vfK7PUa/elJIt/CHvG7jsQpFZvnbZ5zT1RsaHjNAkXrj/sK
	uQEyGYJ69hWtazUyPVl6HTxRIOgd+x3T7xhHd0EKQBuJ0dMPZc/4o6mfezMhRn+g6vuJo6T7Dwv
	QjRkm2vd+cOaBxjHADfKkvECSbrM/2ioZ8lnAHVIo/ukAnbUu7PP/cI6lekZYRHaue0ID7l8hVu
	gH42Z8WJKu7nTxn/C4BXQpQpKT2zwPlWAT0RdnhZf1GGFNPPOxuwkNwAPUET1xFu
X-Received: by 2002:a05:600c:a49:b0:4bb:e8b5:7c8e with SMTP id 5b1f17b1804b1-4bbeb8cf93cmr246680285e9.35.1796720921501;
        Tue, 08 Dec 2026 01:08:41 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5efecsm63935705e9.15.2026.12.08.01.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:08:41 -0800 (PST)
Date: Tue, 8 Dec 2026 09:08:37 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Yunhui Cui <cuiyunhui@bytedance.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
 alex@ghiti.fr, dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
 oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com,
 puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net,
 jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com,
 thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk,
 rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com,
 debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com,
 menglong8.dong@gmail.com, cyrilbur@tenstorrent.com,
 wangruikang@iscas.ac.cn, atishp@rivosinc.com, apatel@ventanamicro.com,
 arnd@arndb.de, nathan@kernel.org, nick.desaulniers+lkml@gmail.com,
 morbo@google.com, justinstitt@google.com, qingfang.deng@siflower.com.cn,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org,
 llvm@lists.linux.dev
Subject: Re: [PATCH] riscv: clean up AMOCAS handling in this_cpu cmpxchg
Message-ID: <20261208090837.37fbdabf@pumpkin>
In-Reply-To: <20261208034923.62248-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
	<20261208034923.62248-1-cuiyunhui@bytedance.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 11:49:23 +0800
Yunhui Cui <cuiyunhui@bytedance.com> wrote:

> The native-width and subword AMOCAS paths duplicate the per-CPU address
> handling and operand constraints. This is a cleanup suggested in review,
> with no functional change.
> 
> Factor out the shared assembly while preserving the expected-value
> input/output constraint and helper interfaces.
> 
> Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%40bytedance.com?part=8
> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> ---
> Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
> preemptible this_cpu cmpxchg operations".
> 
>  arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++-----------------
>  1 file changed, 24 insertions(+), 27 deletions(-)
> 
> diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
> index 275abdd1c5a76..1bb2d7e5d992d 100644
> --- a/arch/riscv/include/asm/percpu.h
> +++ b/arch/riscv/include/asm/percpu.h
> @@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
>  __PERCPU_8_16_XCHG_CASE(8, .b)
>  __PERCPU_8_16_XCHG_CASE(16, .h)
>  
> +#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)		\
> +do {									\
> +	__PCPU_OP_CONTEXT();						\
> +									\
> +	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,		\
> +					pcpu_offset)			\
> +		".option push\n"					\
> +		".option arch, +" isa "\n"				\
> +		"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"		\
> +		".option pop\n"						\
> +		__PCPU_GPRS_END(gprs)					\
> +		: [gprs] "=m" (__ti->pcpu_gprs),			\
> +		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
> +		  [ret] "+&r" (ret_arg)					\
> +		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
> +		  [pcp] "r" (pcp_arg), [new] "r" (new_arg)		\
> +		: "memory");						\
> +} while (0)
> +

Don't believe everything the AI bots suggest :-)

This adds back hidden arguments.
Something like:
#define AMOCAS(sfx, ...) \
	".option push\n"	\
	".option arch +zacas +zabha\n"	\
	"amocas" #sfx ", " #__VA_ARGS__ "\n"	\
	".option pop\n"
with the define below then having:
	AMOCAS(sfx, %[ret], %[new], 0(%[addr]))
would factor out most of the repeated mess.

Although for grepability passing amocas_sfx through instead of
pasting on the suffix wouldn't do any harm.
In which case the name of the define could be more generic.

The ".option arch" is there to stop the assembler rejecting the opcode.
It can't matter if all the possible extensions are always requested
provided the same version of the assembler adds them all.

David

>  #define __PERCPU_CMPXCHG_CASE(sz, sfx)					\
>  static __always_inline unsigned long					\
>  __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
>  			   unsigned long new)				\
>  {									\
> -	__PCPU_OP_CONTEXT();						\
>  	u##sz ret = (u##sz)old;						\
>  									\
>  	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
>  	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
>  	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
> -		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
> -			".option push\n"				\
> -			".option arch, +zacas\n"			\
> -			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
> -			".option pop\n"					\
> -			__PCPU_GPRS_END(gprs)				\
> -			: [gprs] "=m" (__ti->pcpu_gprs),		\
> -			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
> -			  [ret] "+&r" (ret)				\
> -			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
> -			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
> -			: "memory");					\
> +		__PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);	\
>  	} else {							\
> +		__PCPU_OP_CONTEXT();					\
>  		const long cmp = (long)(s##sz)(u##sz)old;		\
>  		unsigned long rc;					\
>  									\
> @@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
>  	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
>  	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
>  	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
> -		__PCPU_OP_CONTEXT();					\
> -									\
> -		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
> -			".option push\n"				\
> -			".option arch, +zacas, +zabha\n"		\
> -			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
> -			".option pop\n"					\
> -			__PCPU_GPRS_END(gprs)				\
> -			: [gprs] "=m" (__ti->pcpu_gprs),		\
> -			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
> -			  [ret] "+&r" (ret)				\
> -			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
> -			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
> -			: "memory");					\
> +		__PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,		\
> +				(u##sz)new);				\
>  	} else {							\
>  		__PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);	\
>  		const unsigned long old_field =				\
> @@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
>  #undef __PERCPU_8_16_OP_CASE
>  #undef __PERCPU_XCHG_AMO_CASE
>  #undef __PERCPU_8_16_XCHG_CASE
> +#undef __PERCPU_AMOCAS
>  #undef __PERCPU_CMPXCHG_CASE
>  #undef __PERCPU_8_16_CMPXCHG_CASE
>  #undef __PCPU_8_16_LRSC_CONTEXT
> 
> base-commit: 3e9715c757358569d1fadd1231c04667139d0055

