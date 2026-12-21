Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859644;
	b=1tnRWJDkE7zKDnj2+ozDH8j/Ngqa+CWjiF9dcpceqjdTTjcFqyd3XdRraK+IcLk7+XwA
	 9IG9jLqw6fVmatVYLDwBF/mpA+sBqPdxbga2mxylkmnfOudopV7rABvB0shinDNw7yucq
	 cAaFkv2NGvbifBlXG2aWNzXv4E4weZ33zK+fA75YYPzK0Bm3z+ONz1cqNLZnNmNKaf3DU
	 ZFEBuNWu4xivnpkpiG4pfP5LMjkMH/TFVi7WN9dDSIWD3lc8yFQrDgqwfbYR7hvjokaZF
	 Y8xiUfM6gNUZGQOjmM5hASbmwioOIT3U3ynnbiq+HAp8dWgxcIAOcM4qSxd6HXtQIFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7q+/dK4LNoYDviVHompKt/Zi/f32053DmeXqjJsL0ks=;
	b=DOqYsXsy2tDdkYoTpe2pG3lU1nvJ/EkQCD6vgqL+CVv4g60f9yXJ6LFVCBa79GlEddnk
	 YH+a+zaOnoXRrxu7qsYfIEkend70DMnEhzsK005LEeyR2yAwLfiEvqO+VnQpcm+Jt8g1L
	 6f9oS68lvGMLrhNG4w1PYInAH3q84ciquoWvH64zCIY8g33ImdaqeGnplDKpKuL0e2kgs
	 j4Lck6S75ek6wOMUNsdgC1WfiZ8IfyyDo70zXV+4LtOmTqfri5EzxhobJ5jYdE4q3utHI
	 KZ5dlYz9vUTS2P+si2tZaFR187xsQ5ODa8Sae75SjCwIzh6j2hvsSisNVZrUxbB0d2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZCUh5d6g;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1087D606A682
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1087D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZCUh5d6g
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso182876a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797859643; x=1798464443; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7q+/dK4LNoYDviVHompKt/Zi/f32053DmeXqjJsL0ks=;
        b=ZCUh5d6gEP9R+4pUnJK8LZcbACldc6rR+kYjoPzu+yDO7H1lCRjV5z6JiVg8dc31hF
         YlQPesxxwC2XHtLZP6PpRZDNvUK69i4VDEBmQW/1vsj6yajGCZrqflaxGenl8VRsTn1E
         SXV4NidadxahtgOr3mmbXbTXNtjdOMfjPILvdxFL4FXRZi1DMGz+2p7uHyTVuNsacns1
         PBl08VzZyDmegpKY58qChv/BCnDxsCmPosWar54WkXOW6X1SNX3Ft7vusgFEMNSAO1Uy
         6OcKrHtI+yHF/28sXpW81AXWt7esW2H4H7aN/FZsYUGrMDMxDK5b+rrS7ZVEIrd6YT0Y
         ccww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859643; x=1798464443;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7q+/dK4LNoYDviVHompKt/Zi/f32053DmeXqjJsL0ks=;
        b=Bbey964hRKsIZHs+1lEGAAiegEk8jm6PXDZogXiZ5mrmDrm1xsDoRQMdvLJtcucqwH
         1CVHEIgfElOKBVUKwQu0AWnszET8w4LGJnlbOw5az6/ny0jUSHcL0gnZgiedHa3lV9dn
         xWouAz8zCgComFaMYc0HuI67fzN7CdJ8b98bDvgtuQ3VVUWIiw6ys4smE3y8eshVVyZ8
         UWcHW23cJxGhgsLYD+eaCSRlCWJrMAoI4NO5uSLeg5YhanVfwWUgHufTCHfGahmN/Wwz
         LHUyajoDP/bQ5YJYGAUYuL3nysY/XAbgdIpXFVEvhjHxcfB41upjV3g/3h1OQiRP6ZO9
         gj/w==
X-Forwarded-Encrypted: i=1; AL+hErGBtEYnYseiwucvkH3ILNDDdrHx6iuMGF9/0o5W4UBnW7im0r1uN4x2y4vy3eH/LScozo367/TO8DUkBdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOvCCKQzXRnmU7lIw27Dfilln18RL1W3G9z5KdJNOGOWEtXBXh
	9tgXIrFRnDeDWCyJ1i8xEEAzqHH74Trr1MqFwMxjtmH06B9XBxXKAbdX
X-Gm-Gg: AZFdTZeuoNuKj2BXL6vwc80Vop+Hu5nhhHkfaLZCgydZNvN4KZDSMykBHHGV7Xq1dDh
	KFM27FQndUDCd+5QvPszvkoBLZeuWM624LuOiRqF+JNgNlhLEv38yNJwSiul2XwYzQxVXVoubs8
	Gy6STo998drP21J6lTMN0N0pjmSDpsOH5XfGgog8jkD5pG+QgVKDPB2kQYewH7M1iZ2RYAbSK3u
	9IJ8qFR+S2M2ODcfkinPdTAgjRm/BkJas3PbToKUcYt4R0HVXBlKQj8u7ytvkVm4TF7orO7W9tF
	IDKq42x2/VyKk1gAJ+QqLIkmeEYuNQEOjewudL1z8beCGUJsW/4O5XPLQaGpOT7esFFcuSR8i5g
	RXal4R8KE3iTXufdxQJ/NcZK30NXk9CS1wwn6cKRmIwEAaAz7plZICXTv/EhTvJrRhu6m+OxSXM
	mGOlQKHUNjrjq5QGf6rfTCdG4CQW4riLK1/fM3XWlLjXkldXT7sl/7S0dxJEz6R16X1ELUMbazt
	Kr/W3Z6QVaF7xDqL8msZcSxV5T3HYZxvtkHs6buhh3KaqIP6Ype1K3xkCL6cnqXC5meomQ2BaOR
	kX7jngShaCrXrd6B2TACLnYUilK5t1bKkt4Z+F82dEAfJwvzsp6wOgTIgnxHP3vq5T3BsvHYeOA
	b6jI=
X-Received: by 2002:a17:90b:4a48:b0:3bb:76fa:c3de with SMTP id 98e67ed59e1d1-3bb76fad270mr3231751a91.34.1797859643011;
        Mon, 21 Dec 2026 05:27:23 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7d64c49dsm3484141a91.3.2026.12.21.05.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:27:22 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
Cc: Han Gao <rabenda.cn@gmail.com>,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	guoren@kernel.org,
	qingfang.deng@linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
Date: Mon, 21 Dec 2026 21:27:11 +0800
Message-ID: <20261221132715.34498-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221121140.36526-1-matjss3346@gmail.com>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 21 Dec 2026 13:11:40 +0100 Mateusz Trzesiński <matjss3346@gmail.com> wrote:

> The C908 implements Zicbom, so the kernel uses cbo.clean and friends for
> devices that do not snoop the caches. But on this core the data of a
> clean can still be on its way to the memory after a fence, and even
> after the write to a device register that follows it. The device then
> reads what was in the memory before.
> 
> On a Siflower SF21H8898 about one of 140,000 packets sent by the CPU
> left the Ethernet port with 16 to 200 bytes of old memory contents.

This issue does not occur during testing on the Zhihe A210/Canaan K230.

Thanks,
Han

> 
> In floods of 200-byte packets, with this between dma_map_single() and
> the write of the descriptor:
> 
>   nothing     23 bad packets of 3.4 million
>   dma_wmb()   13 of 1.4 million
>   mb()         8 of 1.4 million
>   th.sync.s    0 of 2.0 million
> 
> The cache operations for the older T-Head cores end with th.sync.s. The
> C908 has the same instructions, so use these operations there too. They
> take precedence over the Zicbom ones. With this patch there was no bad
> packet in 3.5 million.
> 
> An AI assistant (Claude) helped to find the bug, write the patch and
> test it.
> 
> Suggested-by: Qingfang Deng <qingfang.deng@linux.dev>
> Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
> ---
> v3:
> - write the id of the C908 so that it fits into unsigned long on 32-bit
>   kernels too, no other change (warning from the kernel test robot).
> - v2: https://lore.kernel.org/linux-riscv/20261219133601.1600094-1-matjss3346@gmail.com/
> 
> v2:
> - use the existing T-Head cache operations instead of a new erratum that
>   adds th.sync.s after the Zicbom ones, as suggested by Qingfang Deng.
> - v1: https://lore.kernel.org/linux-riscv/20261218194613.2895424-1-matjss3346@gmail.com/
> 
> I found this with IPsec: the bad packets failed the integrity check, and
> a capture showed old plaintext, or parts of older packets, where the
> ciphertext should be.
> 
> Tested on 6.18.68 on a Banana Pi BPI-RV2, with CONFIG_RISCV_ISA_ZICBOM
> enabled too. The speed of NAT and IPsec did not change. On for-next I
> only built it, because the SoC is not supported in mainline. I have no
> other board with a C908 (such as the K230) and no errata document from
> T-Head, so the description is based on the tests.
> 
>  arch/riscv/errata/thead/errata.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/riscv/errata/thead/errata.c b/arch/riscv/errata/thead/errata.c
> index 6f1c683f0ec0..5e5984b8225b 100644
> --- a/arch/riscv/errata/thead/errata.c
> +++ b/arch/riscv/errata/thead/errata.c
> @@ -24,6 +24,8 @@
>  #define CSR_TH_SXSTATUS		0x5c0
>  #define SXSTATUS_MAEE		_AC(0x200000, UL)
>  
> +#define THEAD_C908_ARCH_ID	(BIT(BITS_PER_LONG - 1) | 0x09140d00)
> +
>  static bool errata_probe_mae(unsigned int stage,
>  			     unsigned long arch_id, unsigned long impid)
>  {
> @@ -112,7 +114,11 @@ static bool errata_probe_cmo(unsigned int stage,
>  	if (!IS_ENABLED(CONFIG_ERRATA_THEAD_CMO))
>  		return false;
>  
> -	if (arch_id != 0 || impid != 0)
> +	/*
> +	 * The C908 also has Zicbom, but a fence does not wait until the data
> +	 * of a cache clean has reached the memory. th.sync.s does.
> +	 */
> +	if (arch_id != THEAD_C908_ARCH_ID && (arch_id != 0 || impid != 0))
>  		return false;
>  
>  	if (stage == RISCV_ALTERNATIVES_EARLY_BOOT)
> 
> base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
> -- 
> 2.47.3
> 
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)
