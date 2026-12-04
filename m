Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796399061;
	b=1MMTCO5BOkCjNMJ0apCTk9qAsAyAszqWexhOCNhkYLFsvdYRVeX0k6/5hZSo2vrjQQaK
	 f6ipJh01hk5mpY3lq2D9xBukT2nbVYRZsFmYwobtrm2tsB3tl+U/OOwvCOD0v66nqTklo
	 TjJgp3ZT9dKPDFk3XfB4nuw18GoXE+JZ76jNJAVFVqSxJDn06pHIbmONuGQYKt2M4HAiR
	 54/HGA09RkMc2STFmcVmoE1HaCMZWL/yo7LHb88lu9iVLdIZ6eISvvxvKbUQWc83Ncbme
	 8RntsPpgjyCKTJ9P0ClRk65ulvHZSiPGWjKsFrsOblQxDi4KrtShrYS/umTwTShpnBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zuv0Q0lUOi58380B2c8QHHiHY5bNWSxlK6UQz9cd+YI=;
	b=Ik/ruUD3fu8cyOz6tJRYDl/6Z84XUwQfeO65E8dDL1JPt1b7+9e9jnCFt59zUc3ltU9c
	 fP5NIY9W0MNID391Ztw1hfNoV+nsWclqxQvhdwFQ4rCoUhU+MNsgecf3Q8l2n8CclmTw2
	 DWpGdu8I5wj4z4IVAY621pmdIImdi526I/IjQtxb5rEfKqXVc0AMZbd43XjqMkak5VmVV
	 0IV1IdBHsR8y09kF8UZ6iRB7evyEq/DBvDLnCHhOM/2jVv0jPq5Btp66ANaFwG/yyFiEO
	 PB+GYRV00l59GQC2oIv5vJWW5GyB0aPraDqQKAMjBABwp+6zhYfyDrddt/99kAHBEGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woHmWsaZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A38606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A38606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woHmWsaZ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c51d158acc6so226685966b.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:44:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796399060; cv=none;
        d=google.com; s=arc-20260327;
        b=djdrlal7aGAoGjEh3/fCQRuAHsXsH4Qs2HmUrSZNj09rYxAodzvD9nHgseMFy5lnD+
         UbjEpHAKQ66Us5y22sI4lSB+t5hcEsgbbarRj2JpxRrf9BN1cjNM0qNqNLIe5kDN/WOD
         Jkh2Qa7g1Rgnnmuk3a5SPi1+YtH+oKb9psqQCm09S7Zw0mn4nUUcCMT0a3pu9VM5WKyf
         +uveUm9W173H+/IMvq8/MD+0U5DZs4lSPOnH3H5mqQfCLeQ6kDnPyXYjM4o9/WNyH40K
         t41OvZ/A/SGI3NVppEihY5uU3xo9GuniVBdEzvDSEhkEsmPhBdOHJEvRmceEV8aJ3Jws
         AknQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zuv0Q0lUOi58380B2c8QHHiHY5bNWSxlK6UQz9cd+YI=;
        fh=UA/7aSL68MQ/MV0T8GJZmS0Chl6FfhfmZu9SELaGaAM=;
        b=QY7Bynqik12dthk99zIefIXSfv+UQw95YScPe2+Dge1QksATMcc7Dt7KtHcjsJWq2u
         x4XX0S/83DP/jkswNy7tFFKgQjr2vNs1HoPNngpCF2uKiEtRGRZpE5lv/DvTT0es7RtB
         NTMC5p0WYcUdaqqsK/ec36wdSCA4tbqiE0p5ZcUJJEzQQ8Zg+Lv7RFZba/q+1LVn+DV6
         RI++X8700Zi0V71FG4r3M0mZMhYEYJCecFoqd0HQuvewVJy47hcCvZEPkayG49AZEleA
         gCIp5qpn/KLUG3XJi6yvEx9jCpG4gNgWKmjivXTXD0X0QOhOkxyv+2FLKJSzpvKInk0o
         mk5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399060; x=1797003860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zuv0Q0lUOi58380B2c8QHHiHY5bNWSxlK6UQz9cd+YI=;
        b=woHmWsaZhgu96OZdkiDoxTVaSGGXUMXDxWoBnOSjWZ4qMuQh4BQ6l6Bg3awZq9vRxk
         7b98VO3R/34UT125e9gQnc7N0MPCSHFNasZTbjy++AoxFMuY5o2EVa8OI7wkdbavE53T
         TJJr/1cNsLbNZRpraztaVdyN5CdaT89B9n3htkB3/WqoUP6m8DBvoPvY9GvnY10mn0ol
         w66OrsouotnHPrPE3kL5EVos8D8IBnVHcw8fQI6vDp+nnUIO3LnRwsRUl8a0FmA4TGZg
         trY0THC5EA+XEBmse4tiKOQYfyMEHNEQgsYWsWTNFEk4Oc9DfA8UxbzT0rYk90Dx1R7c
         ZaJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399060; x=1797003860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zuv0Q0lUOi58380B2c8QHHiHY5bNWSxlK6UQz9cd+YI=;
        b=PMawfOMJ2VS+7tT7zFC9IKU6cBfNgQXLHPGYeshxe/O8NSIIEXVmZoD+Ck4I1wonKt
         qDx7NUNItPBlE1KUEhoJOuQjaOL2LaJ7+246T41/dBPO3cQiIdW/L2oq6gyeybA8jOGL
         +WSw84YCY337NndI5ZIoKgfG8RHX/QPOltVbc2Miv30g1aFbZu8cThK4ZUYWT5r2A6Jh
         DSfmPtEBJtPwHsVEy5U/yb9zISqY8mnpXHhActiIR59i5uB2oPq4xE0OhC01OKeE5yjP
         +KcFm+5Ty4xA757KLePFG/Lv12rqxXGXwSsYrWcwSXFuoe5LSCUfXDkTAf9lyffcbPE2
         +45g==
X-Forwarded-Encrypted: i=1; AL+hErFMKraCEmxLTOCAN7XGZ08zTHeOu9+9US9u2g8Bhl8bW4NcvxW+beV56uwFT/x2JBUsBqSAmte08sDFclI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jaGF+ThEibYWOlSp5zcxB61LXO5U01pT0VyI+kwwDh32XI2fa
	oz60nKaovRZTCKWkIEMVcOsHYrgMtHsdZRWDe4jyCunyf+BlDDORiP6POsbqoWTnx85T3k1/MQN
	ObbT1qxaKh4eNgLHCDOwXmatPvNWKQWM=
X-Gm-Gg: AZFdTZfu+5jC2I9zcvlHzZDoJQ9VGyihIxlgqiGnClioVVyyFkyvW/yhV17WgWCWkND
	GRjRqjxzmH94FJ67+U6uscf9XtGRZpWIY2xMmeYT8NO0oAVexNUifFw9e47W7KamxJVqbI731yG
	j4zi4kAB550flkMM0VVDO5Go6vu69u9DsyHrfr5AjCfBLSuyXlSesjNZ4dLQNIJTfVOtPrDJlqX
	e7WQbx5hxXXOlcEnnA7NX48j/TDSTompzUjCnC8ioC2XCLB04ZdRrvj7hbyEd/GX9e4hjwbletg
	Sme2uWfBWXbqDyYnXLMYw+geaRGKO/WPv2NT4APrQWPZPXzzkJQd7hBzTQsTcIhCX9DVCynTEPT
	aVeXfE8HGmTVy2Wh0IOieDrvxJLpAoopXovK455UVDSaQy0Acd+9br48WBRGrx8w2ztcwLLbe30
	BlYfSZS55cE5BU2hao6GDY9dA=
X-Received: by 2002:a17:906:c3a4:b0:c52:6623:b572 with SMTP id
 a640c23a62f3a-c526624004emr111548266b.36.1796399059448; Fri, 04 Dec 2026
 07:44:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203165851.2505535-1-julianbraha@gmail.com>
In-Reply-To: <20261203165851.2505535-1-julianbraha@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Fri, 4 Dec 2026 16:44:08 +0100
X-Gm-Features: Aa3M54otSngAfk1VFFv3ASSSPBNgVgNonikWZPg8aOkos_qEQGg2oK7kKZWwZ8U
Message-ID: <CA+=Fv5SxmxO-ymETUPU6__HX5GZ=YomV-U5Z3yahpvgs8BgYnQ@mail.gmail.com>
Subject: Re: [PATCH v2] alpha: cleanup dead ALPHA_LARGE_VMALLOC
To: Julian Braha <julianbraha@gmail.com>
Cc: richard.henderson@linaro.org, qi.zheng@linux.dev, 
	akpm@linux-foundation.org, viro@zeniv.linux.org.uk, geert@linux-m68k.org, 
	catalin.marinas@arm.com, rppt@kernel.org, joao@joaoff.com, 
	linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-janitors@vger.kernel.org, Matt Turner <mattst88@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Julian

On Thu, Dec 3, 2026 at 5:58=E2=80=AFPM Julian Braha <julianbraha@gmail.com>=
 wrote:
>
> Currently, the ALPHA_LARGE_VMALLOC config option can never be enabled,
> meaning that all references to it are dead code.
>
> As Al explained [1], the code for a larger vmalloc area set up only the
> first PGD slot at boot. It added PGD entries on demand and relied on the
> page fault handler to copy a missing entry into the faulting address
> space. That synchronization was racy.
>
> The 8 GiB vmalloc area fits in one PGD slot. callback_init() sets up that
> entry at boot, and pgd_alloc() copies it into each new address space.
> Later vmalloc updates use the lower-level page tables that all address
> spaces share.
>
> Let's remove this dead option and its associated code.
>
> This dead code was found by kconfirm, a static analysis tool for Kconfig.
>
> Link: https://lore.kernel.org/all/20251130030146.GN3538@ZenIV/ [1]
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
> Changes since v1:
> - add Al's rationale and link to RFC (Magnus)
> - clarify comment in callback_init() (Magnus)
>
> Link to v1:
> https://lore.kernel.org/all/20260816143835.1068971-1-julianbraha@gmail.co=
m/
> ---
>  arch/alpha/Kconfig               | 15 ---------------
>  arch/alpha/include/asm/pgtable.h |  4 ----
>  arch/alpha/mm/fault.c            | 24 ------------------------
>  arch/alpha/mm/init.c             | 10 ++--------
>  4 files changed, 2 insertions(+), 51 deletions(-)
>
> diff --git a/arch/alpha/Kconfig b/arch/alpha/Kconfig
> index 79700e350603..e78174c8d990 100644
> --- a/arch/alpha/Kconfig
> +++ b/arch/alpha/Kconfig
> @@ -520,21 +520,6 @@ config ALPHA_WTINT
>
>           If unsure, say N.
>
> -# LARGE_VMALLOC is racy, if you *really* need it then fix it first
> -config ALPHA_LARGE_VMALLOC
> -       bool
> -       help
> -         Process creation and other aspects of virtual memory management=
 can
> -         be streamlined if we restrict the kernel to one PGD for all vma=
lloc
> -         allocations.  This equates to about 8GB.
> -
> -         Under normal circumstances, this is so far and above what is ne=
eded
> -         as to be laughable.  However, there are certain applications (s=
uch
> -         as benchmark-grade in-kernel web serving) that can make use of =
as
> -         much vmalloc space as is available.
> -
> -         Say N unless you know you need gobs and gobs of vmalloc space.
> -
>  config VERBOSE_MCHECK
>         bool "Verbose Machine Checks"
>
> diff --git a/arch/alpha/include/asm/pgtable.h b/arch/alpha/include/asm/pg=
table.h
> index e96fcafc3f00..afedfda13543 100644
> --- a/arch/alpha/include/asm/pgtable.h
> +++ b/arch/alpha/include/asm/pgtable.h
> @@ -50,11 +50,7 @@ struct vm_area_struct;
>  /* Number of pointers that fit on a page:  this will go away. */
>  #define PTRS_PER_PAGE  (1UL << (PAGE_SHIFT-3))
>
> -#ifdef CONFIG_ALPHA_LARGE_VMALLOC
> -#define VMALLOC_START          0xfffffe0000000000
> -#else
>  #define VMALLOC_START          (-2*PGDIR_SIZE)
> -#endif
>  #define VMALLOC_END            (-PGDIR_SIZE)
>
>  /*
> diff --git a/arch/alpha/mm/fault.c b/arch/alpha/mm/fault.c
> index a46553b5e7d9..1d49776333d6 100644
> --- a/arch/alpha/mm/fault.c
> +++ b/arch/alpha/mm/fault.c
> @@ -153,10 +153,6 @@ handle_page_fault(unsigned long address, unsigned lo=
ng mmcsr,
>         if (!mm || faulthandler_disabled())
>                 goto no_context;
>
> -#ifdef CONFIG_ALPHA_LARGE_VMALLOC
> -       if (address >=3D TASK_SIZE)
> -               goto vmalloc_fault;
> -#endif
>         if (user_mode(regs))
>                 flags |=3D FAULT_FLAG_USER;
>         perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
> @@ -289,26 +285,6 @@ handle_page_fault(unsigned long address, unsigned lo=
ng mmcsr,
>                                                : "access violation");
>         force_sig_fault(SIGSEGV, si_code, (void __user *) address);
>         return;
> -
> -#ifdef CONFIG_ALPHA_LARGE_VMALLOC
> - vmalloc_fault:
> -       if (user_mode(regs))
> -               goto do_sigsegv;
> -       else {
> -               /* Synchronize this task's top level page-table
> -                  with the "reference" page table from init.  */
> -               long index =3D pgd_index(address);
> -               pgd_t *pgd, *pgd_k;
> -
> -               pgd =3D current->active_mm->pgd + index;
> -               pgd_k =3D swapper_pg_dir + index;
> -               if (!pgd_present(*pgd) && pgd_present(*pgd_k)) {
> -                       pgd_val(*pgd) =3D pgd_val(*pgd_k);
> -                       return;
> -               }
> -               goto no_context;
> -       }
> -#endif
>  }
>
>  asmlinkage noinstr void
> diff --git a/arch/alpha/mm/init.c b/arch/alpha/mm/init.c
> index 6c28947d6e2d..d6b9b8418543 100644
> --- a/arch/alpha/mm/init.c
> +++ b/arch/alpha/mm/init.c
> @@ -45,12 +45,7 @@ pgd_alloc(struct mm_struct *mm)
>         ret =3D __pgd_alloc(mm, 0);
>         init =3D pgd_offset(&init_mm, 0UL);
>         if (ret) {
> -#ifdef CONFIG_ALPHA_LARGE_VMALLOC
> -               memcpy (ret + USER_PTRS_PER_PGD, init + USER_PTRS_PER_PGD=
,
> -                       (PTRS_PER_PGD - USER_PTRS_PER_PGD - 1)*sizeof(pgd=
_t));
> -#else
>                 pgd_val(ret[PTRS_PER_PGD-2]) =3D pgd_val(init[PTRS_PER_PG=
D-2]);
> -#endif
>
>                 /* The last PGD entry is the VPTB self-map.  */
>                 pgd_val(ret[PTRS_PER_PGD-1])
> @@ -147,9 +142,8 @@ callback_init(void * kernel_end)
>            On systems with larger consoles, additional pages will be
>            allocated as needed during the mapping process.
>
> -          In the case of not SRM, but not CONFIG_ALPHA_LARGE_VMALLOC,
> -          we need to allocate the PGD we use for vmalloc before we start
> -          forking other tasks.  */
> +          With or without SRM, the vmalloc PGD entry must be set up earl=
y
> +          so pgd_alloc() can copy it into each new address space.  */
>
>         two_pages =3D (void *)
>           (((unsigned long)kernel_end + ~PAGE_MASK) & PAGE_MASK);
> --
> 2.56.0
>

Thanks for the update. Built and boot-tested on my three-CPU ES40.
A vmalloc/fork stress test passed across all three CPUs: 3,300 forked
processes and 13,200 allocation/check/free cycles, checking mappings
created before and after fork. No failures or new kernel errors.

Reviewed-by: Magnus Lindholm <linmag7@gmail.com>
Tested-by: Magnus Lindholm <linmag7@gmail.com>

Thanks,
Magnus
