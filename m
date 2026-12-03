Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311878;
	b=a6lWFnQlGVY6IIcRc6l+kjkQymjlR7CNiiRBd9EtD6HwZJEpvUsHqgVAu63T83VOpKSk
	 JYZsEWti5IohVRlBmQel/3MHmpyDVQSvaxuu0dkkAOtlZrBNGlECIUmbuXeFBVVSL2jl0
	 BOYW9bytgJSVecpxXZ33ALt6HKq70D4p7h4UKFI3IklU9KLXGhDr4vhR6KxEHIKO9rer8
	 KWwymy1I7mDuqiDVfOYC2MwaVnBbtT88zL1+/2kMFTHq7eFiWIpnRDRH8zsjaw1bd/F63
	 8ihm659WnnkycHrT+PfLSHN4V4yyA+ml4pcX/xm6Gxt0FmO5TQDlAIJEEKLKmUFA43w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=exn6w08qMoqoFd0e9jf/Bkd5N15S5LzYQrCBN3tku00=;
	b=zn2ld6ksaHUI56eZXytnBiOSbtd8S53fOw12PubZAuftC4o4iE3vWAgaJcGR7D++Gq8x
	 nSS/av4RkNRDQ1wRI32m8kZIi+5R2gPOHJGjyrBltg/rJyF7wfk66cKKqBmiN7gpY+/4K
	 8+LBEZPC5Y9TDQ/+Yn9HAwQ5bPcywho5Sw8s/iR2PK5IVOsN0alfQUY+UtzzdrVFxOnJG
	 OrVDKEJ9uOCCskzt2jZxWiuNLpec8Lwyq58vR+2jIm9UBZllTLZCrvIkvrREgYtnmVmnx
	 kXrhFUKHLDgC5kxazM9JRvQTothxS811wnId8c055tKvWVkjK29Jf9DdcNw4KqHa6GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BEa3O2R2;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD3A60A2602
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD3A60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BEa3O2R2
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so125538515e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311876; x=1796916676; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=exn6w08qMoqoFd0e9jf/Bkd5N15S5LzYQrCBN3tku00=;
        b=BEa3O2R27QH8iiR4FSRBln7MGLePGeyw7eawavrMolKffoAJ114BXJsLf0g0dpOxgJ
         nE2guezs8SCsFgejxlLpWjuBm/2SOhKv68h72zNu/hbGvtTqIskl9ovYJ90s9mdqDqum
         R7FTKuzMOM6tc3doiJ0ErUH52d/2obmQ2xPpno6RPC2XxWx6jzZtxuPXhRnFy/mLGX9P
         DuDicSkKVU8efvy+YZeanCH60/zsGhJTmYeEOj0HBJydWXZtjP3yVU5tQdw382q6f0g4
         SMQvYcVvY9jnb0rq/VcGKjhv55hwiSAiTCFz2ww++zOn5ajnJE46Dcf/+N5pUvJf+puR
         PlcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311876; x=1796916676;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=exn6w08qMoqoFd0e9jf/Bkd5N15S5LzYQrCBN3tku00=;
        b=sjflnzOhFXsBHMAwNXJ/uV8CQj6SyxeKlXLf6K65jgRcZXWjvR43SAaFHNyuJFBSRK
         eABNCkjx6Kir2210I7oy8v+/7CnOGmcy5tXDOg0CbkOSVtmztf1gk6Wx24EkEDoCzaAs
         5Sol3DWjqn3HMyM3XLc32UUiiQLsq648/arQZzx86eAtj7ZO4zm8Kl2PR9pLDIuSHyHp
         vOJBOEN17w1nI5nQnlM/QiLHiif+AdoF138GYG8yGCjAocQcXF76YAvPJe31FEGU6DR7
         DOTgTBU36OwKcB0xPJU4+DrHmXxIs1BAQ+wuJC0/lNjmgo5fX7o0Ym5zDjYhHl6kEkhS
         Wpqw==
X-Forwarded-Encrypted: i=1; AL+hErGQdDWaZAUyJ5rgYV8l69RWwkbctdLR1Kt5INrCCx6RgkjX/c0m5aRSrYfY5TOAbN8JTJmvLQXxjKecSPQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WX1WpyaD1oPUpm267BZF1q6orvGXsSaAZcvf796YvTyPCdRCJ
	/fVj7t4nrBKHtICoZUngyUrJTqWJrm4lIklLnPTV7XjERjSBA6mkFjHKGCKRJEBL7IU=
X-Gm-Gg: AZFdTZe3othCHNzTB2J+GbFElwVYIDYy+4jk1DiwyJxWdyCaxqA+QibZY+Z2pmws/Z0
	nCiTVmC4p2EoHFmhc/qoTog4Uy7q7v70Ip4TuI8/sSDU1fpKrdUISNO8UGCyC075YxSO0xD8LAU
	aoJhgEec4v8YfSxGXSlseDzKeASYpzULMPx6bDOwccnGnrBJsa4MKXeERnU92o/MLMHlSxHHWJf
	XcjtpytPTMe0kXvGTivWROSQAg2eG+1l+eQAIBeXTkmi4KM/kti202NJYFoDGyEP8zJnwqOdTPt
	rEsojUZxUCdKd0XFhnrg33XIVITozT6gjNKXfoSe0e0aqMbFyUsN5XVbhdMxrYK5CPK2v4JkxC0
	tOtIIpcaHm9DxnxGME5zD+FXYOEbJvVxuG47Rzo9UY/nYyvB7lGn3QZtGcpfZkuUQ/sR34w7/1X
	JAx48IOjdOyMZlZdvHfJzxSV2dS57K+22wNKN99J4YAZn06CwpLtpb22z8d2AFkoZqRl6v7om1t
	PdKb/XLauPhWZufjHQ3sSS4bxILv75Vn5okNzBN9fPuuY1iMv1Lacw0Bc0FTYf3WaABADtLiuvB
	Nbfnrdi0w6emEPJ9KvMdQa2GiFvvglbJki3S9pMKHWxcQdc7
X-Received: by 2002:a05:600c:19d0:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bbc483edc0mr251708035e9.4.1796311875800;
        Thu, 03 Dec 2026 07:31:15 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe007079fsm89417325e9.15.2026.12.03.07.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC RFT v3 09/13] clk: meson: meson8: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-9-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-9-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186464.3767986.520557412389051118.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=8451; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=b6A6TTqc5NZS5/jPLzXt7sXWPOmvVbJej5zOFC6V3pg=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VZ9lyZXX7fWijq3a9HP0oXXy75KWxTyTfFsWZDf8
 erDRb9ZHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZjIqv8Mf/jN+lyvcLEs95zk
 39GlVr/C+uVEk33V+TwPd/UfUdJi28vwV64uv63TXkXY88sB3v25YZ8q76V5HfNZs/CO2bHExKc
 dbAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.

Martin, you've been the most active meson8 user. Any chance you could try this and
let us know what you think ?

> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/meson8-ddr.c |  33 +++++++--
>  drivers/clk/meson/meson8b.c    | 153 +++++++++++++++++++++++++++++++----------
>  2 files changed, 144 insertions(+), 42 deletions(-)
>
> diff --git a/drivers/clk/meson/meson8-ddr.c b/drivers/clk/meson/meson8-ddr.c
> index 0f93774f7371..4bf40fb86dbe 100644
> --- a/drivers/clk/meson/meson8-ddr.c
> +++ b/drivers/clk/meson/meson8-ddr.c
> @@ -23,6 +23,29 @@
>  #define DDR_CLK_CNTL			0x18
>  #define DDR_CLK_STS			0x1c
>  
> +static struct clk_regmap meson8_ddr_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = AM_DDR_PLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		/*
> +		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
> +		 * itself, so a value of 1 gives a divisor of 1 and the PLL
> +		 * input is not divided. The hardware keeps this pre-divider
> +		 * at 1, which minimizes the PLL jitter.
> +		 */
> +		.flags	= CLK_DIVIDER_ONE_BASED,
> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "ddr_prediv",
> +		.ops = &clk_regmap_divider_ro_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "xtal",
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static struct clk_regmap meson8_ddr_pll_dco = {
>  	.data = &(struct meson_clk_pll_data){
>  		.en = {
> @@ -35,11 +58,6 @@ static struct clk_regmap meson8_ddr_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = AM_DDR_PLL_CNTL,
> -			.shift   = 9,
> -			.width   = 5,
> -		},
>  		.l = {
>  			.reg_off = AM_DDR_PLL_CNTL,
>  			.shift   = 31,
> @@ -54,8 +72,8 @@ static struct clk_regmap meson8_ddr_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "ddr_pll_dco",
>  		.ops = &meson_clk_pll_ro_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "xtal",
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&meson8_ddr_prediv.hw
>  		},
>  		.num_parents = 1,
>  	},
> @@ -79,6 +97,7 @@ static struct clk_regmap meson8_ddr_pll = {
>  };
>  
>  static struct clk_hw *meson8_ddr_hw_clks[] = {
> +	[DDR_CLKID_DDR_PREDIV]		= &meson8_ddr_prediv.hw,
>  	[DDR_CLKID_DDR_PLL_DCO]		= &meson8_ddr_pll_dco.hw,
>  	[DDR_CLKID_DDR_PLL]		= &meson8_ddr_pll.hw,
>  };
> diff --git a/drivers/clk/meson/meson8b.c b/drivers/clk/meson/meson8b.c
> index bc029c6ab622..ae2bab501597 100644
> --- a/drivers/clk/meson/meson8b.c
> +++ b/drivers/clk/meson/meson8b.c
> @@ -119,6 +119,31 @@ static const struct pll_params_table sys_pll_params_table[] = {
>  	{ /* sentinel */ },
>  };
>  
> +static struct clk_regmap meson8b_fixed_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_MPLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		/*
> +		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
> +		 * itself, so a value of 4 gives a divisor of 4.
> +		 * The hardware design sets the division factor of this prescaler
> +		 * to 4 to produce a 2.55G output.
> +		 */
> +		.flags	= CLK_DIVIDER_ONE_BASED,
> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "fixed_prediv",
> +		.ops = &clk_regmap_divider_ro_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "xtal",
> +			.name = "xtal",
> +			.index = -1,
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static struct clk_regmap meson8b_fixed_pll_dco = {
>  	.data = &(struct meson_clk_pll_data){
>  		.en = {
> @@ -131,11 +156,6 @@ static struct clk_regmap meson8b_fixed_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = HHI_MPLL_CNTL,
> -			.shift   = 9,
> -			.width   = 5,
> -		},
>  		.frac = {
>  			.reg_off = HHI_MPLL_CNTL2,
>  			.shift   = 0,
> @@ -155,10 +175,8 @@ static struct clk_regmap meson8b_fixed_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "fixed_pll_dco",
>  		.ops = &meson_clk_pll_ro_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "xtal",
> -			.name = "xtal",
> -			.index = -1,
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&meson8b_fixed_prediv.hw
>  		},
>  		.num_parents = 1,
>  	},
> @@ -185,17 +203,42 @@ static struct clk_regmap meson8b_fixed_pll = {
>  	},
>  };
>  
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table meson8b_pll_prediv_div_table[] = {
> +	{ .val = 1, .div = 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap meson8b_hdmi_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_VID_PLL_CNTL,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= meson8b_pll_prediv_div_table,
> +		.flags	= CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "hdmi_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "xtal",
> +			.index = -1,
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static struct clk_fixed_factor hdmi_pll_dco_in = {
>  	.mult = 2,
>  	.div = 1,
>  	.hw.init = &(struct clk_init_data){
>  		.name = "hdmi_pll_dco_in",
>  		.ops = &clk_fixed_factor_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "xtal",
> -			.index = -1,
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&meson8b_hdmi_prediv.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -247,11 +290,6 @@ static struct clk_regmap meson8b_hdmi_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = HHI_VID_PLL_CNTL,
> -			.shift   = 10,
> -			.width   = 5,
> -		},
>  		.frac = {
>  			.reg_off = HHI_VID_PLL_CNTL2,
>  			.shift   = 0,
> @@ -279,6 +317,7 @@ static struct clk_regmap meson8b_hdmi_pll_dco = {
>  			&hdmi_pll_dco_in.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -318,6 +357,26 @@ static struct clk_regmap meson8b_hdmi_pll_hdmi_out = {
>  	},
>  };
>  
> +static struct clk_regmap meson8b_sys_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_SYS_PLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		.table	= meson8b_pll_prediv_div_table,
> +		.flags	= CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "sys_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "xtal",
> +			.name = "xtal",
> +			.index = -1,
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static struct clk_regmap meson8b_sys_pll_dco = {
>  	.data = &(struct meson_clk_pll_data){
>  		.en = {
> @@ -330,11 +389,6 @@ static struct clk_regmap meson8b_sys_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = HHI_SYS_PLL_CNTL,
> -			.shift   = 9,
> -			.width   = 5,
> -		},
>  		.l = {
>  			.reg_off = HHI_SYS_PLL_CNTL,
>  			.shift   = 31,
> @@ -350,12 +404,11 @@ static struct clk_regmap meson8b_sys_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "sys_pll_dco",
>  		.ops = &meson_clk_pll_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "xtal",
> -			.name = "xtal",
> -			.index = -1,
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&meson8b_sys_prediv.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -2035,6 +2088,32 @@ static struct clk_regmap meson8b_mali = {
>  	},
>  };
>  
> +/* The GP PLL needs pre-divider 3 to achieve the target frequency 364Mhz */
> +static const struct clk_div_table meson8b_gp_prediv_div_table[] = {
> +	{ .val = 3, .div = 3 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap meson8m2_gp_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_GP_PLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		.table	= meson8b_gp_prediv_div_table,

You are going to divide by 3 an extra time with table unmodified

-- 
Jerome

