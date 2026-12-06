Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587036;
	b=cZ57mzF/4QQkItR7oCJdqw0MZyBg/k/RpV8tbNE6dj5mdLNgzRX21BpkUfZxSF5JSq5j
	 U67EFS+PseJRp5W5fmKim6hV4JDOwqPMyesoUSf0YDpeDplzqpfOOC0NaWKiKK8qThfPm
	 ru+tUn2VasNQCwYKSkfvalvavYsubDQAbOHBrJqZHIbohBgHndAVkK0DXk+UMiOTfiLBt
	 KsaLKwK8Rk8MMNGBm96MuMeM3tXwjdRnUpbprw+Q6kChYLqKvrH6ahxHBL765oUdHG3ef
	 XUv4MF54DpOmB/NAOIv9Zw9LujmAFD2WCMzFIcpf+zr611k3f2sdvoP9oyoV3N5AUkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587036;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=jcCuquLWrzOFKkQM/VEArHErqXMb2gvxEJjCHjL/Vtw=;
	b=p9qDoX09OObSLhEZkWoVBvMxI8qgDCJIgHBtq00GxzMRtvj8Xw+EYJPxBZF5t0a4lECY
	 xf9RvmJsfKEc1M5UuesZB+cexn/m3xBeuvy3FQDdg4JRvF+fjy1YpHdih3A5AkqGrhyaH
	 AFcT36l4teI2pTrEKZUgUakksr/BZnj4Z9El0GisDns2n1DwPYy0YBaMgsdvWNKJ+Nb6K
	 yhb2C1mLd/vjD6eR2CkF2e83nb6xPiVCLGLu5Z+F28WXgEnwQ44TF2vK4riw81AWpAt33
	 XQ8l5RzrtBd6SdqyACuewHjKcwZCS21O4P4EbfpXF6UpjMN1+L0rZBFc4+ZX3dUNPBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29416606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29416606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f0339ec561so241123e0c.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:57:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796587035; x=1797191835;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jcCuquLWrzOFKkQM/VEArHErqXMb2gvxEJjCHjL/Vtw=;
        b=uA4ztdru6zfyxU6bP10tN2wRbYZ4P9wBAo6+NHepjMrjYkQBb7+aHRVg8wEXcdEosx
         2J/wsKe+vFPRxxGAiKuBy8xq3bmXCV63NAlLzDpLSnpQFbQdaW+hB9UUeNk8p+haM6oE
         0VT6u4TJnyhna1xpKcGqrsv9K+iGkjOPutxmNmi6OpbsxER/cyvDWqq9e16Be9vwRvsh
         As8dlZtZ4C+tpwTGcaZS6Mi6gYSNwBg0VYt7MAO25rkqMKPs0hNbMldr9VKRIU4k8fiS
         0KPg2fieETHaS+TPDylWkDTVQEk2izLMxczDHmoxxyT+fg06F1u007SZqDLq1ooQdzPm
         /Rtg==
X-Forwarded-Encrypted: i=1; AL+hErHL8X+Hgp9NPj9+ZWraIlReTHWgGEk41t1nKXamnFD40FI7uBIK5P//BkPDhnigcEgpWQ2Afn2OHI6XCWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7+wHxNX87rBDVt5YyAuLsbHBz95w7sXW93zGsxqxut2nvA9UP
	I/LhIN2HHraOuQhOSpkYNuX6OdgF69AoI1IqWByY+TujB4gdydZponZd3aWoBvCk
X-Gm-Gg: AZFdTZfGpYnlFxurod/t/7JlAYl3EGiDPQZJ7GgJkj+TO3x3W9yETUxOgmnnaq6G/aC
	bd857cP27HILkMWih3pMPuzrcGutZ8LZjRbKw+3jlYEulsTzgwBun9i23mAyVT4MhOYTlAHebBB
	yPH3ZaVIegYPlMenJv7/5CZEosKrE0+ItWc6cjTDvHLcSlxfZaPOljNz2ZPNzodaVvgfRCflo2a
	BvKXcN8LRUj7tFo8/98z2nrE/pCsDarUOHU0X5FEZPwwHwRjbvbiVg2UAOL/FEkBSS2jCGAlvqo
	yCnhyXFNrKZKnDq4BEGFl3vGXkWH+sxWJjJgedvPp7dT4RJZlvbX8EIUxXqTNedoCKI3kfrFL4G
	VmpjJDqzHTGkuzinFJ+dzq5+U2zMQLd2/uXFMnrB0ES8UKHnFoIEHadL9guPb1GBH7LxdZ9nQ/6
	2aNcw+uU7zrTKIffjqvDQIH1PZjj36ob9cavKNVxajoDNalY5gTHmqTPXLXUfW/4v/tEOXCRv0L
	Z8qgfGbbtIxhiuVybWmLk1XQC28pOroSbcv00JGRBD5+feopUC9BXiHz5Spmo/xed6Ha9luk98J
	y0zb5KSOi6qm6BC+xAWABKo04HAflMnKNFT/PjqvFgwH6GOAq8jvMKIshKH6hHLgXg==
X-Received: by 2002:a05:6122:1d51:b0:5ea:e7aa:acb9 with SMTP id 71dfb90a1353d-5f01cf92614mr7361141e0c.6.1796587035064;
        Sun, 06 Dec 2026 11:57:15 -0800 (PST)
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com. [209.85.217.52])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22dc37f7sm4557022241.9.2026.12.06.11.57.14
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 11:57:14 -0800 (PST)
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-77bf892b496so829505137.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:57:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHArZJ6Dh6MdU+8yf+ax+O7kD89EqER9P7mcZLW9eWPYqTZZ7UF+QKoW9WaS9j1gD54gpmxWgu07a6GEXE=@vger.kernel.org
X-Received: by 2002:a05:6102:2c14:b0:7cc:26e4:1943 with SMTP id
 ada2fe7eead31-7daec8a2fd6mr7212721137.28.1796587034575; Sun, 06 Dec 2026
 11:57:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119123558.2108296-1-daniel@0x0f.com> <20261119123558.2108296-2-daniel@0x0f.com>
In-Reply-To: <20261119123558.2108296-2-daniel@0x0f.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 20:57:03 +0100
X-Gmail-Original-Message-ID: <CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
X-Gm-Features: Aa3M54rcAXMw0rZwJffwbSy-glAQXMAm3qcmRaUI7NEVxgJlq7sgP6qfEfYqQVA
Message-ID: <CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
Subject: Re: [PATCH 1/4] m68k: Add and use wrapper for FPU inline asm
To: Daniel Palmer <daniel@0x0f.com>
Cc: gerg@linux-m68k.org, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Daniel,

On Thu, 19 Nov 2026 at 13:39, Daniel Palmer <daniel@0x0f.com> wrote:
> The assembler will refuse to assemble instructions that aren't
> supported on the current "chip". This includes the FPU instructions.
>
> For inline asm blocks that need to use chip specific instructions
> we manually set chip to the one needed to get the assembler to take
> the instructions and since chip propagates to all of the following
> inline asm blocks in the same source file we set it to generic "68k"
> after the instructions.
>
> The problem with this is that in a kernel built for only the 68040 or
> 68060 "68k" doesn't allow for the FPU instructions. Currently if the
> above pattern happens earlier in the same file (maybe via an include)
> chip will be set to 68k and FPU instructions will fail to assemble.
>
> FPU instructions are a bit of pain because we also need to consider
> coldfire. Coldfire doesn't want the same chip as classic m68k.
>
> Add FPU_ASM() to wrap FPU instruction inline asm and do the right
> chip dance for classic m68k and coldfire, and use it in signal.c
> where the fsave/frestore were duplicated for coldfire.
>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Thanks for your patch!

> --- a/arch/m68k/include/asm/fpu.h
> +++ b/arch/m68k/include/asm/fpu.h
> @@ -21,4 +21,10 @@
>  #define FPSTATESIZE (0)
>  #endif
>
> +#ifdef CONFIG_COLDFIRE
> +#define FPU_ASM(insns) insns
> +#else
> +#define FPU_ASM(insns) ".chip 68k/68881\n\t" insns "\n\t.chip 68k"
> +#endif

Yeah, an alternative would be to provide static inline functions.
Easy for fsave() and frestore(), but much harder for fmovem*...

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Greg: are you happy with this?

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
