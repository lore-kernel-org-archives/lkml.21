Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249076;
	b=ONwqbiEsJJ2zUN8yKvCIqKvIPa8zGiXX4bUd4EGTvo1YKxIrAJJrJNFB6h8d5FjHQVN2
	 zTlBjITgu6x/pQgCAYjS1n2WrH6bzSK+Do6+XzqGj7bgNOWdc0DSOX3BdwVHMbf7Efrjo
	 gjATFvJxJYSPU0CfHS2VAE1yxaf3w4gDrscxs63SBcjzNhciY+aIZuzm9TlOfBQIu086i
	 93/dcWBa3mduKvHIMLTcq2c1ZSHfy3U3/WJaTQinchK6Z80pjenpgI9qNyUMntizTdthV
	 +bcS3/lyiYM1icRZ7r+KVB//Kpe+vTdOf4jnsyn/wOQvMAepbv2wnSLKuaVw/UaI7UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tLysUPoAETtycdbMDCntvMiKO74cmyEHnC5rBG+VhQw=;
	b=rUdzGjTA6F0e+ZBerWFljfOXBT8xA7f/8FHI3vJZyZnfQ0+Rm+IkfYg5k463utOW2GSO
	 W6HHT2kbNskDQUCH8Dwf1L1ozemugBKohnbGW3AzlCx20FmJEsVRL253+vfuLqLaaJ60M
	 7oUM7cl4i5zO511p6rzPIuxmhMUvtGYDxvQzXyCQwsteM0X/vQ7lUTsH66csSVfPsVoz4
	 GpIuXTS9GR/FsNX9bQbj/rT2cK9oVwq5QK6GOtdG0/80BjR7SO0wjwwASS5SJWPr25UUA
	 6JVt/WTV+EPUA6+X36NQzIcjDsV+xkl9irljX/roZd4EL/TKQhhL+4u0Yns4CbyJ1VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMtQigPe;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0493606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0493606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMtQigPe
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so20297865e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:51:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797249074; x=1797853874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tLysUPoAETtycdbMDCntvMiKO74cmyEHnC5rBG+VhQw=;
        b=iMtQigPe9Ox1Mj3ts6ppFbjssYfnhth8AgyoG8X8cl9sxp7OCXKkfKMiEetFTSdgrJ
         NSq+yQw6kR8MbvhIcpo7i8kLrWiPjo6RRHH+WAQyoI7OUGyF1RtFl2jXPZnQMzF4GGSG
         9SkKqCN4Rb/8dS1Wy68pqtqXE5sYZTvTOnA75bVrYkmlNcaDkDkhc7EvPlShsTUhTBS3
         ad9fcCeuojy9OoTUPnbwJnEJi53LYiXMeWqYx1Kcbzib089E8Diu6QGlkBbiZ/OAgzBa
         LTjWdfOixzUoN9eqHkXjosIOM6L9Ht+mNP573cf7CoM927E/Gs2jKA/PhniJ9Udb8bsG
         Miuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249074; x=1797853874;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tLysUPoAETtycdbMDCntvMiKO74cmyEHnC5rBG+VhQw=;
        b=quRoeUWZGQyNejQLT5nxtjKWYG4xEQ9N0B7bGwcGF9vLgDs5rcZfK7Zgaw4re1J7pV
         cQLGYsvq7AHdOit3BfBo6MySFkieJhtbBzyl3eeW+7m8Mp1SpEM6OULAdPQvH4JQhyQE
         OtHwt83J/j7D26bRJ+6+ggzLJmU0Mf/yb258Ai7ljimV6loFiysuyfJ6zkvwTTsB6sBi
         PYkiMPRVlRRMcZZVr+EBv3kWeOan8i1NxI8p3aMCAw0Y+E6pkcvJ3GT1Vn3o1YErL1D7
         83yomd7bgTXeCyzA+hz4ZHYBM/OQQfZH9PzKS149vLi+mBsp+ttJUkthuCKysFE1t/MM
         Mb7A==
X-Forwarded-Encrypted: i=1; AL+hErGp55+BoNG1oD1nmTqyV92w95PAK4iuSCwSWIDu65IsyCtnfGoiYIOFFPKHcb3rcS3jpWaHSxbUo6UScLM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sNwJoCOZYlpIW1fZW3k1M6kRqVRE02VQ63UseAYxEB7/0MC6o
	ItXfc2hnjen2jCWufHml/7VpXeE30myAsqjQdvOsqP2BDjScJAzfD6el
X-Gm-Gg: AZFdTZebasJ2nTOmEh3nVymYrExQN+QjQKIEz9NGhPUmdX0YL28a6ZPHQOLcAkYxJEX
	D4t7ZzBNbAJiOputDAMVCzR1jiSmgvSAT2Tn9d83BDLx5HwXLyKFRBCPKSIKKfeGJxi2S3DGVcC
	ghuN8lfb/kRzIjmr4B8oxQW2EB9IEyNtVFPipLscxNk/nyBlk8CXOTzXqAxOO5S1AK8b7GUAA3c
	gPvH2s29idnhBWh8ys3bSngUVxRsjWb+rNfCuaT3uGgROOixMt7paIX+qUh5C3uyvwqe+VC5Cv2
	nIW4+TE0HIEL5Hf6VyIu9DzngZzXmXxw9sNVzs2Gyz7RAifnYnslqlLiKIxUm6XxDYhsQNLGN1X
	9HeCMVNBqkFOz/UTZoyPlyjeHEf716LsKE1uSDybcqU1hHjn/Cdx5cLkbVQy8LITtOngZDRCfyn
	vbBZwxVXRxX0IaClpkzlg8O5h0Po+9VsnCdDw4oDgacUsALz5TgSAgldHewnOUNzwWCV1hVK11I
	+WlwaGgU9XkyFVWayL1K0RqkluKNNbBUOfO2EyQkZzFVl6KTMEJuSGmLMPC47S+7CVxZuwjTSVx
	N94azu2uVLkvCP5nJ6X9djH4r1tjy1IIn2iLNcBFE+m8lo4FIFiLkyjusxIJCw==
X-Received: by 2002:a05:600c:8a18:b0:4bd:848b:553c with SMTP id 5b1f17b1804b1-4bd848b56ddmr27713595e9.8.1797249074194;
        Mon, 14 Dec 2026 03:51:14 -0800 (PST)
Received: from [172.24.138.145] ([137.71.226.102])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd815efcf1sm89018135e9.4.2026.12.14.03.51.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:51:13 -0800 (PST)
Message-ID: <159be00e-828e-4b61-a199-cb5d680aa7b7@gmail.com>
Date: Mon, 14 Dec 2026 12:51:11 +0100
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
Subject: Re: [PATCH v2 07/18] iio: adc: ad4170-4: Fix output data rate on
 AD4190-4 and AD4195-4
To: Janani Sunil <janani.sunil@analog.com>,
 Marcelo Schmitt <marcelo.schmitt@analog.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ana-Maria Cusco <ana-maria.cusco@analog.com>
Cc: Conor Dooley <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
 <20261210-ad419x-release-v2-7-f51041539ebe@analog.com>
Content-Language: en-US
From: Janani Sunil <jananisunil.dev@gmail.com>
In-Reply-To: <20261210-ad419x-release-v2-7-f51041539ebe@analog.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


>
> @@ -2471,7 +2476,7 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
>   
>   	if (!ext_clk) {
>   		/* Use internal clock reference */
> -		st->mclk_hz = AD4170_INT_CLOCK_16MHZ;
> +		st->mclk_hz = AD4170_INT_CLOCK_16MHZ / st->chip->clock_div;
>   		st->clock_ctrl |= FIELD_PREP(AD4170_CLOCK_CTRL_CLOCKSEL_MSK,
>   					     AD4170_CLOCK_CTRL_CLOCKSEL_INT_OUT);
>   
> @@ -2498,6 +2503,8 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
>   				     st->mclk_hz);
>   	}
>   
> +	st->mclk_hz /= st->chip->clock_div;
> +
>   	return 0;
>   }
>   

[Severity: Medium]

Does writing st->clock_ctrl to AD4170_CLOCK_CTRL_REG clear the hardware

CLOCKDIV reset default on AD4190-4 and AD4195-4?

ad4170_clock_select() divides st->mclk_hz assuming CLOCKDIV keeps its

divide-by-2 reset default, but st->clock_ctrl is zero-initialized and only

gets the 2-bit CLOCKSEL field set.

Right after ad4170_clock_select() returns, ad4170_parse_firmware() calls

regmap_write(st->regmap, AD4170_CLOCK_CTRL_REG, st->clock_ctrl), zeroing

bits 15..2 (including CLOCKDIV).  ad4170_sel_clk() performs the same

16-bit write in the clock provider callbacks.

Clobbering CLOCKDIV leaves st->mclk_hz mismatched with the hardware ADC

clock, halving reported output data rates and doubling settling timeouts

(or programming a reserved divider encoding).

Using regmap_update_bits() with AD4170_CLOCK_CTRL_CLOCKSEL_MSK in both

places, or explicitly programming CLOCKDIV in st->clock_ctrl, would keep

the hardware divider and st->mclk_hz in sync.

-- 

Sashiko AI review · https://sashiko.dev/#/patchset/20261210-ad419x-release-v2-0-f51041539ebe@analog.com?part=7



CLOCKDIV[5:4] resets to 0b00, which translates to divide by 2 on the device. The full CLOCK_CTRL writes in the ad4170_parse_firmware() and the ad4170_sel_clk() writes 0b00 to that field. The hardware therefore uses the divide by 2 configuration to determine the sampling rate and for the settling time calculations.


Best Regards,
Janani Sunil

