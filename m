Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228641;
	b=sam9Wf+PMOl2G74z1uvxyE1waArUpShC2nI8Aqb52a4J6Tfwwz5I16aMINdz2CBp4ha0
	 qEh53YCglwxYnpV/QCJYj85N2soLeAAN11fE57fOrVeG7I5pOcVagWbgHrCrYjkze0uCZ
	 zEaOAI1DTGjlHlaPVyvti05CrCnQqvpIQVoehKmDRim36JHtCqiAoSua7FitBZeEMk6Pz
	 EJBZucp/t+8jkTurgxCpWydvL3mZ/799lNLAGGAWWHN0LJM43BjJf/zwpp8bl2f+vzquV
	 3B5nP34hxST6fCAi9VOqroj+EqjXE8Atd0nruBZiJJAo/b4voAVrrEQf8HGBZLE6giQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228641;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=7gIWfH8hvPP7Iu5Rolb4KTUZQCi9VaJurtasPD8NyPM=;
	b=RMRUDBv+cCp24IdkhUa++umWBBm6Rl/e23xXh2fyLjk2IGS/wKCD7tADmyz45mqrL23b
	 QfjJJ2eOAPMZ6tY6s5T+IAH9Fr4ycMo+l1SU43fGgr21tTxupFIvKPNO2xvZ8e3Hci8CX
	 8PxAzRIZytf0xqZLrCODl1JEJt2uSM8CRCjwJc1zot8PBHb5UqjAbv+QlcfGz55wyfCre
	 ET+OEQeQ21Qy9DBi1bkipFM1jp1L7NfF9A2vBdmqEsNiSrUACLfph7/50uIQ+mQyvGCY9
	 OPVHoJ/eM1a06lwSaa0SkBxske0qUVE2RQve2Py5zhrsWgNecUb4AsqQeWRuTvLhC8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31C6606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B31C6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5eabf243d05so4995440e0c.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:24:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228640; x=1796833440;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7gIWfH8hvPP7Iu5Rolb4KTUZQCi9VaJurtasPD8NyPM=;
        b=iOOJg48qPOzq19f8Xide+ih+qn3SuxELcM/quCpO+MLQwN+6wnGV/ilT14pnSsQq4G
         A61UsHe0yYKIIEB1LP3b/kaVBMdQxudDtmP+3nVTnYsY4NU2kAzKRESNnBKZfzMdmqGL
         xpZRKTMojcPhLweyjSw35U5oN58TYsf1bIN+LJW22WfzhqCjWGBm8d4qgi0NdxxdxBYX
         ZdAQm4k/BxHAQ0ZN+X/Xjhz/UEL4KAFIsbFnLVb6HmFOxZ822t2X0Xi1kwYao3QXgfkA
         Ah8zgsgKY3cqoEfTkoOlxAZxQ2AYHNMXNYp0qKtZIEVCHYzejZfQXjS6lyCep/ippY//
         8jPg==
X-Forwarded-Encrypted: i=1; AL+hErFY5/7nJOqwUea4mK6nZHkw4hMRtzzVmJnR5FTy13C/gWziXbKTaz+OCytZ7GOKKJarv1B93UgvoJDeRgY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VzxlBY0H7smCUoPxScUCz4sr5efAGUVtw8xSOeNGX5FsGvaM7
	tMUhvSOkNiyt5NdtNefr4+kNxiSWP/tO+Pzn6I2hHm0FSB7b4J5HMHMlip31LyGt
X-Gm-Gg: AZFdTZdzeGVxz9MDwA+8JhUdPDX9sZHDXzRCGZGVN2BA2XREOrZuBFjzD/yYL5aolMJ
	bIZgSDMO9NNjPmd0ANc+QFt6S5gspXSuavQt/sIiHUdWO7iHIqxKsOXvdVKoe3Q2biCDII+2dOG
	Ae4ztu1zPn6yJlZ1i4DWrxMYIzT1lqpDucxJIhh3kS1B+UyWG3mhGs0flQCaY8z7ZPLbcjfRHrD
	sZ1WRwxboXF9HAg/+WMYHHteMOMgxz96vVdxNhZLe1VZwRk42zhlBbZJ1PrdVn21ALgrC4GmzyR
	7fxIQ6lSLjw+oMV0PW+PHWzYwWC4BFoUwOq+a91BpDVv/uppvlap05zuu69zXaz4QQXQyuivZlx
	4BF27u0NAWXOlpLoOM6tkGBuSZI47ka+BrlTbkYXcgDBrPR1MwCC/jpBKhtT+cFhAoG27h1SYh6
	ABF5g3rIXy/dqt5Bn9Mk57sprJ05LjBtAHmCERVEZ/Yf7bJCkzsBMLdo+hg2D8f12DAB0raeson
	RHTGiOxwjko8f//bVtotkibcdbmTP1XAC/RJo+MaMVOTlFI+v9s2LdQHLswzVrFPAwNxHSXvCAb
	7ytbko7u6l3ePHcNgSlPT4QK/WrS4J3INYfx54WRkAyV8xQ1N+bG+9+nYYbQjJvpaoAlVA==
X-Received: by 2002:a05:6122:c1c8:b0:5ef:cbcb:3e68 with SMTP id 71dfb90a1353d-5efcbcb4582mr15376756e0c.23.1796228639624;
        Wed, 02 Dec 2026 08:23:59 -0800 (PST)
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com. [209.85.221.173])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0a2865sm42138161241.12.2026.12.02.08.23.59
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:23:59 -0800 (PST)
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5eae12762c9so5403983e0c.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:23:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHeTdvVfDxmydV0AJtQlMP2tgXefKu12yELA/vPTA54RO04YOfBCCGJB6SqrY037H8atBCgG3uQYxjQ2Yo=@vger.kernel.org
X-Received: by 2002:a05:6122:546:b0:5ea:e196:272b with SMTP id
 71dfb90a1353d-5ee8af58aacmr27461533e0c.19.1796228639056; Wed, 02 Dec 2026
 08:23:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20260929124829.237997-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20260929124829.237997-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:23:48 +0100
X-Gmail-Original-Message-ID: <CAMuHMdUCfhgLT19hyARVdQMkpv-=5ULPpaG4=631NXDoYxCz6w@mail.gmail.com>
X-Gm-Features: Aa3M54pghTErl44MDbl5_4PcQka_GjKHxrf99C-3QPYwU0jt60U2X6sHTuCNehw
Message-ID: <CAMuHMdUCfhgLT19hyARVdQMkpv-=5ULPpaG4=631NXDoYxCz6w@mail.gmail.com>
Subject: Re: [PATCH 2/4] arm64: dts: renesas: r9a09g056: Add ADC nodes
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

Hi Prabhakar,

On Tue, 29 Sept 2026 at 14:48, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Add the three ADC device nodes to the RZ/V2N SoC DTSI.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Thanks for your patch!

> --- a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> +++ b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> @@ -626,6 +626,150 @@ wdt1: watchdog@14400000 {
>                         status = "disabled";
>                 };
>
> +               adc0: adc@11c00000 {

Please preserve sort order.

> +               adc1: adc@11c02800 {
> +                       compatible = "renesas,r9a09g056-adc", "renesas,r9a09g057-adc";

> +                       dmas = <&dmac0 0x25b5>, <&dmac1 0x25b5>, <&dmac2 0x25b5>,
> +                              <&dmac3 0x25b5>, <&dmac4 0x25b5>;


> +               adc2: adc@11c02c00 {

> +                       dmas = <&dmac0 0x25ba>, <&dmac1 0x25ba>, <&dmac2 0x25ba>,
> +                              <&dmac3 0x25ba>, <&dmac4 0x25ba>;

I can't find the MID/RID values for the second and third instance.
Largest DkRQ_SELn value documented in Table 4.7-22 ("DMA Transfer
Request Detection Operation Setting Table") is 0x1b4?

The rest LGTM to me.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
