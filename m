Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125073;
	b=GqeGDgriyG7FVRnPzKcLA9nBy82YkI6OsG2PBtgMBiQzYUZztaRKbVGXY/EWHnRI7Bgs
	 q9IO9YTaaG2NP8t0G7hhyyWLe8FYuanmlrtoa4gugYmprNogkWF+OCPLYTca2tJ3WCvQG
	 CCCEhwFigUJAC9bhJMN3IQ4r8PMQIsIGR2/+MxfZc2ym+J4VNexDNu9zlWx3Pk/X0aEv3
	 pZR9kH7RxkXNbxNczicre7R+0+5psemx2NpQ5HmMlULtmFV4+ayfvXzGuLD376pc+NRgC
	 gtW9p2XrW41sEPXRAohFK2TI3Ejks4R4VoHsHPCNL6Du8fm+H3Ye8N5XJGUWoEPxJ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RSYYuOwe6Enc5BYp3/5OpcCbyeRnTCovQpbl8+0hZlA=;
	b=AmOIDV6xh0LmK3C138GnEKXEA7RAuSjX1Gq2jAK4oBgxKI3xQZTYYBeKJ4bvFJnCpvnL
	 CVtLzNurcM7zAeaNzBdpV1orS94Mn+cPBpHR487fBjB9tAU1tWODCGu/5pjL9OKeb2oC+
	 4988zc4RbTX+MjoSilBhebsGeQTFM5/q+KeJ0IHQLlpguOurwDvACgwk3tg3OCP5A5syp
	 AVatBWUpSecNsFOKZHW+S2fKFmKl+8uY2yw1EIAqxvS30OeU7S6mteRq+F/DZsucCTmpI
	 oZtdekF/BHubPstHL2jz6gIx2VEZY4MX19dLRjE2zkJlY7DJcRxafkvvaRLDP0cchYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=baqqsZxM;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8EF606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E8EF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=baqqsZxM
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so6926025f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796125070; x=1796729870; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RSYYuOwe6Enc5BYp3/5OpcCbyeRnTCovQpbl8+0hZlA=;
        b=baqqsZxMuHPtvHzTLAZ3PlMD5gKTqLC1bispYoadlNYdw/h0OiABKjOOr0h5BE9hFK
         cVQ2TbgcpDjLtVhc004uitpoagZDYdNgZ1ubAD0EOZ31wuBmCwlmk5sQjbhnriG8b+XM
         EapmuHO0fZZFBX5Adjas9f0DWXb/VMoYxrvcK0yR+TkKz4mFSnC5aznmkyyA9NTvk+xh
         Of+cdCEgDUAhpXtykgY9LO3qitVOAM2LfvuwqnCBAHiqbKWWcsQ65D9Vkc+YSD7DoWpM
         DABtGinHh4/ccxfBcVbGp18GpkxQpKDk5chct6jzJrlstXqTQLv9CGoKy1293lujEEZf
         A21g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125070; x=1796729870;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RSYYuOwe6Enc5BYp3/5OpcCbyeRnTCovQpbl8+0hZlA=;
        b=V7ckI0xp3a0N3eh7Lf3h/PZe9vP1aUM0UIBEf5XuefQ7iGyGtykkxLdSpFIAKDLsnn
         ZZtjrP6BcjdHMD7f4k/WzsDI3u8NgVPNkCLysGt7lqWhfjg7s90n7zCTCZch8xOHlqbr
         gaCfkRcV8PEKGlno44s4qR6zQS0PDamiIBDB65WbfzLfAyYgBncXBeXfQ6UTOGXIlK/0
         CiZcvuG7Mv83AAbZLOA8oa0KPv+JVsN2NCy+YWSMyU0ABmkAtWuW4P16l4SjC0rcSpeW
         kuHH3g3N8xgFDpu1aFLHi8+oLh9vCmcZwOovI/PPpD1KuMWHoTzrB1Z6K/B7YeeYS2YY
         Es2Q==
X-Forwarded-Encrypted: i=1; AL+hErGu1/GZI1A2XzPKXVb3cWZRQmoXGGJ3E4/ryJYfFSJjFJD97aQK++FehsM5LxfQLGRfrDEYl+adfMwOEo4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Mt8wbj/0ZdF0+59ZqH7ibkEXwFaTSHiDjtB5lsAqzH2Wn+/Zm
	irC3fLLxI/nrxns37KViFD2KWi1X3C12XxsIvejU4lE6LXFROliVQOGGY7K+66zUX6k=
X-Gm-Gg: AZFdTZcE7/Na5cMmG9FisH6drSe2MyCMDYJR3QP0bxStmmtwDGK8cJALin0X9Mnh6pZ
	aXtFhvT1K4/3erbj+vLBvYTTLtOfl0hLAGfSfJSsK141++GXxe2i6MKTJqM7UVS66Kx+uiihnYv
	VX/qD7RNKLJ1C95A1NKq02wWQAZFzoaDKoE69xwtongN+J+G1GdWd3LEHs0UzOFsMQpznuZ9yHX
	DKLn6lXFP3Bppb/WfL6b48nZlLEYKiUR72GiL7htOJKrPaAVejFetDvipKx/tlHtATTESGUz/P9
	vQ/tk9OIuEANMYmx0H7bwXp/69jlAxDu+Zws6JzD3heLa8d1ZNF/8QVx2zb4Dt4E/pK3b0GYa37
	EYKVxvIMaeSdTD6mNXv37yn9zWduNT6qSGJdnvhuxn2QCzIqb5Gh2uCK1LsgnZJ4QNbLAOL/pAk
	8McF/dw/ZJJHt5tSFzht2FcbrlwPpA79u0ejSbAUm2T1TyE+k1JD508FT/XB4j/eYMsUTIqae5s
	i4obumFxvvg/MlsXhu1SA5k6eVCTp8mGHt5Ze9wGIT59zWeKJonxYJqhRVwioLmEJ7NWIwd7aHm
	sY7uNMFiG2C+iKNnEMWgpsHGUH73N+W4T/VyeMQo7wWcqMfh5Vksxv2bKVla1Hb25C3m2gvkeF9
	I7yn66xAHLEI=
X-Received: by 2002:a05:6000:61d:b0:4bf:6241:aac2 with SMTP id ffacd0b85a97d-4bf6241ad61mr29725325f8f.33.1796125069825;
        Tue, 01 Dec 2026 03:37:49 -0800 (PST)
Received: from macbook (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm72427405f8f.16.2026.12.01.03.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:37:49 -0800 (PST)
Date: Tue, 1 Dec 2026 12:37:44 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: jian.hu@amlogic.com
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH RFC RFT v3 11/13] clk: meson: s7: Model the PLL
 pre-divider as a divider clock
Message-ID: <aw6wbLqTpp1mrPf0@macbook>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-11-f85a4460fd80@amlogic.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-meson_refactor_n-v3-11-f85a4460fd80@amlogic.com>

On Tue, Dec 01, 2026 at 16:56:24 +0100, Jian Hu via B4 Relay wrote:
> From: Jian Hu <jian.hu@amlogic.com>
> 
> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/s7-pll.c | 33 ++++++++++++++++++++++++++-------
>  1 file changed, 26 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/clk/meson/s7-pll.c b/drivers/clk/meson/s7-pll.c
> index 5b115c3ff35e..0387c25082ac 100644
> --- a/drivers/clk/meson/s7-pll.c
> +++ b/drivers/clk/meson/s7-pll.c
> @@ -38,6 +38,29 @@
>  #define HDMIPLL_CTRL3			0x1cc
>  #define HDMIPLL_STS			0x1dc
>  
> +static struct clk_regmap s7_fixed_pll_prediv = {
> +	.data = &(struct clk_regmap_div_data) {
> +		.offset = FIXPLL_CTRL0,
> +		.shift	= 11,
> +		.width	= 5,
> +		/*
> +		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
> +		 * itself, so a value of 1 gives a divisor of 1 and the PLL
> +		 * input is not divided. The hardware keeps this pre-divider
> +		 * at 1, which minimizes the PLL jitter.
> +		 */

Nit: the firmware runs the fixed PLL with N=3 (FIXPLL_CTRL0 =
0x92091bf4), so fixed_pll_prediv is 8 MHz here. The clock is read-only,
so I'd just drop that sentence. With that:

Tested-by: Carlo Caione <ccaione@baylibre.com> # S7 BH201

Thanks!

--
Carlo Caione
