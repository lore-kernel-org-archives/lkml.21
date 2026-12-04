Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796403470;
	b=ehg2djVCiQ302YLG4NAdKMwf9lG4ro2M7Hu9uQnWewYPWzqyn7Ge/I3nQNho1T56XA1X
	 NyouQxj/e5KhxZGWdr00JfmdAyICgGdYGD38F0vAMloRBNuPfZbuTqcwY7qRhMvv4peit
	 gm2gEwkSg8tPzH7KlMqzIYLYAO8VOjIaBUmmobkWhG5AzhK1A0rePBzBP5DenpedQU6jL
	 e6EpHhyxox7jzO/65IuygcShU6kGbPflT/N6l/624UaY6ZNCjno4naimdQP6blQxPioKy
	 9HLwPHdUN+tmJvsbKeBOwSJOrp1T6CRcGh6DAVhoR6xl0gMceTYMg1y+z1lLa0DPPrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
	b=AsLO46A8qS6wlnylb0jPvH6r4tH6gtUwav/M6sgPJnr4Lf2NmkmwHpXCQ1l8CNzM5E/w
	 /rrGE7KuLuSC4iO6BiCDAyInZz1AQixqt4Ey+xoR1mpEL07bx+etQnqZQclTT4RDk8ZXW
	 Lu+1VddMiPJ0n5CV/W25MWrhCegXUjFvoP5shEeKp/E/SYEuvA6iTpPc4vsa3zGXjlGa6
	 0GyoyLmY+e8GaEFVgOQ1UUobeiK5SiAzJ+Ls597AGDXyDMJuyp3zuJhvvzBxE6gJUiXdA
	 GyCW1ELQI0GRPd7ZUOzwy/EEaquz8+vOGJ/c50VOP2ujW20ffGsM/19yuo77QLgp8Ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KIiBRZaQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85923606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85923606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KIiBRZaQ
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so1334362a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:57:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796403468; cv=none;
        d=google.com; s=arc-20260327;
        b=RT/CrGmd4gFafJmq7F4ynINJpmVCsN6Lh1/4KyZZIiuKxWz8OaQqh1GVWGlQhkhbDc
         TSwC8qGmnfsI3QbIf3SPa4bHFyB82hxNF/qEgsUKZOnWDU/P70kU9x/bswWB1aQQ6RUo
         2H9glsRLbW7GOSoN52OpWjCl/817g5PlJhHLoHxNyzI3vOjlwpU80epMgmnhKP+f9Uxt
         a/UV91iwDa9cTqfO9IrorXds8o2n/tlHD9qbMyy/zd2RIFozqOxt4mD25qlwW6ijD3hG
         oZkRwk1KOmooVTP1pB+V3FEmX9NBZvT2u7MTzdSXVjICocs3wbSxZHIqEWg7Ew9S0x0+
         ZMag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
        fh=GWW74e3KulGnxncQ3hP5Rs+UmJFOIhzE6R62XrSvIBo=;
        b=WIhpxJRY/1rGhkW01p/fD7jPGF7/QHWCJLslZXt9mOAHccriC5qgg+PqYg+IZGKuir
         N93WrJU8tNL14yjJzMdeIgOgffn0jNZWNG+gjGPlVMmOFxLz/ooeE4SriGuUh3Xg/a6g
         dpYQypONXQPFNJ1jV9HChO31zOCMqwyUKb/bltC1d5BKqIOvbxC/l5BgiaOWAb3yeMlu
         xkwK4Zr8hDjiKBcAF9Kn1HMgH4/uMOS6D/2cT2IDdHmpGr30DcKYXx8SbGNmfW50Ve+M
         CgcdPo9sSWtvi6h/tOgGq2wzsmIPQkLnH0gA+XOFpdaKTCEiKX+g6sEYWQQPRmZItJNg
         lHnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796403468; x=1797008268; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
        b=KIiBRZaQt4eZGePKlVp44boueWywb+mDropokSKLCzJuVCXw9/MT8xTnd4/b2NnbHh
         DD941k5kIDmELm09n2qkZqFk8Rvvxulp8m8tqh3AlI9jcmGWeI/dM0CNMrtjjjuESJKZ
         aHfCth7TH7pqgY9RLUkgms3bazk6WnnxkoP/neRHMvTpalwRM5KYmYEbJSTA+W3ir5eR
         1d9iatiQ2pfIyHa9i9Idmefv+YLCGedKW1JmGtJJ1nOJemD4wbtVJ89VyONSBiogSsjQ
         Q3NjX0DbpYtG3JrE91B0PgG9m56XhC3ei6UntGhqqVO3XwSJ01SWsuCUtrRUMX83+bIC
         6/fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403468; x=1797008268;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
        b=sYjov7wrxBw+MuYu2cxYxip23kKcLr4QgcGDXld/K3g5PKryD9/UnJsrSzSBtWFEgM
         2U7YUYOvZih5YAo9PvVQS46FJ2L3N3XaP0xev/lPBDFH0z4wlr1N5oNOarrrUwT/kuyu
         tDpydLg85lga0NnS8YKQ6MRg63dQ0kM1pyLb2aZg+bD9EiwUefd36BFE+Z93ItV7tUSy
         TJCjqtN+Ggx1ETG7mRklSlTY72S+EgpwzDLhwAer8E11K8xTFQ7TIKZQ/gUDpWD/xePo
         90nXJKW8vKoo/efKLS5wDA67HqtggJkxnl35x2+liW/C9NuMz5vbsVv4cVebXBuypKLw
         Amig==
X-Forwarded-Encrypted: i=1; AL+hErHs+lMxOgb/Ksich18lmLOSl5izIMkD30T6N44gL72+ABHPgXBsEaLbTn3R8/6HdimSwcgr3EnFWc69Nv0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8B4kNHBHQXIFK5woETPCRkg4qU2yB9dI5W/lqtrSbUCwcG2DvP
	HEmLoTuY1vy2qMjZLv0traqYJymWWbJsMh9L5ISToANvcqwQS/1x6AJNC4HTZWvtmrKw4ac535i
	zXRInzxWyrUu/71YLIxr5NQwPbyD977jiRXa38Q8PZg==
X-Gm-Gg: AZFdTZfuEeAG92OhgVU/my40+wh+sYqQmVOJLVKIWEYazbUxi+bEJIXi6STgPbAIVBh
	VW9MHUXly2iYfQNj63t3Usl/3pjMYKugsAN8L7oQ7wj7sZ3HM9SrAaPI/DxY69UlooOCwBrNRJ5
	5xD8/yx2mE3F3P3qQ1JZ9BVmCjadSCt4N1IJf4UhOciNmj5YihrDiKcx0mISBOnRlC664yCd9Iz
	aePKi7Dot2f66Ut41SgHYJWr986n70NbaiAQGeFAFxfKvQHYmihSB0fByTzLHN/BJF4nuAuNdJx
	DEre1vzYozU6WZLBO2/dQLyHI3B4lG8XOk/xiI3ZeIlJeAITEV1sRl5e5X8qrZLXjK1c1D3LUj6
	3+8qrDf3F+GKLXbB2ep/5LKMXz2NrFGVpc0RPMWLgoC5hQMTCEhoKRqRe17tZPdDK9ZWC4rw=
X-Received: by 2002:a05:6402:2812:b0:6b8:ac39:bb96 with SMTP id
 4fb4d7f45d1cf-6bcc1d0a4a0mr1582552a12.12.1796403467752; Fri, 04 Dec 2026
 08:57:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261203145325epcas5p4cbe000c2566285b42739adc780ed2812@epcas5p4.samsung.com>
 <20261203151046.1562399-1-raghav.s@samsung.com> <20261203151046.1562399-6-raghav.s@samsung.com>
In-Reply-To: <20261203151046.1562399-6-raghav.s@samsung.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Fri, 4 Dec 2026 16:57:35 +0000
X-Gm-Features: Aa3M54oJY03NLXWzx-bdqV2Q3ofAKMmSYu32UgxEFcQg7yMsIVVd1p4bWSH_Tw0
Message-ID: <CADrjBPp6TUzQ1UvqJsSqDb5ac7dvaNgHK=PUEDVodqeOeWhUJg@mail.gmail.com>
Subject: Re: [PATCH v4 05/14] clk: samsung: clk-pll: Add support for pll_4313
To: Raghav Sharma <raghav.s@samsung.com>
Cc: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
	alim.akhtar@samsung.com, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, robh@kernel.org, conor+dt@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com, 
	pokala.reddy@samsung.com
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 15:10, Raghav Sharma <raghav.s@samsung.com> wrote:
>
> From: Alim Akhtar <alim.akhtar@samsung.com>
>
> PLLs 4313 are found in the Exynos8855 SoC and it is similar
> to pll_531x except for PLL_CON8 offset, so re-using code for
> pll_4313.
>
> Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
> Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/clk/samsung/clk-pll.c | 11 ++++++++++-
>  drivers/clk/samsung/clk-pll.h |  1 +
>  2 files changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/clk/samsung/clk-pll.c b/drivers/clk/samsung/clk-pll.c
> index 3d837bd74355..7b0756127306 100644
> --- a/drivers/clk/samsung/clk-pll.c
> +++ b/drivers/clk/samsung/clk-pll.c
> @@ -1306,7 +1306,15 @@ static unsigned long samsung_pll531x_recalc_rate(struct clk_hw *hw,
>         u64 mdiv, fout = parent_rate;
>
>         pll_con0 = readl_relaxed(pll->con_reg);
> -       pll_con8 = readl_relaxed(pll->con_reg + 20);
> +       if (pll->type == pll_4313) {
> +               /* Offset for PLL_CON8 which hold FDIV different for PLL_4313
> +                * which is PLL_LOCKTIME_OFFSET - 0x4
> +                */
> +               pll_con8 = readl_relaxed(pll->lock_reg - 4);
> +       } else {
> +               pll_con8 = readl_relaxed(pll->con_reg + 20);
> +       }
> +
>         mdiv = (pll_con0 >> PLL531X_MDIV_SHIFT) & PLL531X_MDIV_MASK;
>         pdiv = (pll_con0 >> PLL531X_PDIV_SHIFT) & PLL531X_PDIV_MASK;
>         sdiv = (pll_con0 >> PLL531X_SDIV_SHIFT) & PLL531X_SDIV_MASK;
> @@ -1729,6 +1737,7 @@ static void __init _samsung_clk_register_pll(struct samsung_clk_provider *ctx,
>         case pll_309:
>         case pll_531x:
>         case pll_4311:
> +       case pll_4313:
>                 init.ops = &samsung_pll531x_clk_ops;
>                 break;
>         case pll_1031x:
> diff --git a/drivers/clk/samsung/clk-pll.h b/drivers/clk/samsung/clk-pll.h
> index 2457cf47c109..4825e1f5b9db 100644
> --- a/drivers/clk/samsung/clk-pll.h
> +++ b/drivers/clk/samsung/clk-pll.h
> @@ -49,6 +49,7 @@ enum samsung_pll_type {
>         pll_0718x,
>         pll_0732x,
>         pll_4311,
> +       pll_4313,
>         pll_1017x,
>         pll_1031x,
>         pll_a9fracm,
> --
> 2.34.1
>
