Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841401;
	b=fXy+kbBd64hw50IHvkLuMLX0fWg9zvhH6O/MXibnJLsHrwLjzUFrgk/BV3XyUkrbsqeB
	 l+WuOgT2g3xO1Ao6ITfjxNvlU1WO6taL2LacV/V+3sgxphT/p1rjVlkwdI+eVZHOZpQ5f
	 RCObJcesHXmAXd7lRftlNUkn13YdZzxbb9azFabiLZF8kK9WI5N4wnIqmtWVLqPz2qrW0
	 P2k7OzJkk+94xC4BXbULV0PnCmuCfT7o3zNjN9pJn21j7WXiL5+Va27jFhc0JUvHMN4fm
	 iTv2/0gQtt/M2jIz5FEUP90Pj36IeJSOYJi2qpQIIRNtVYK6duDs0FnTAg5nkx5HhxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JHYUzPb/1UfkG3XyodiY3Okss8A3BJSv1gTodsM8ET4=;
	b=bsXRAO5urWscl0ev7d2PqH4ms82CyhYzEysRoyHRHbeY9PQiYrZah1fm3dSoA5dZXp0/
	 SIlcy4LcAGcnOKLdpjjpEsxrCJDwGCyRFUtZ1D206qcsgenGZVyCoOsjjfvejWvlsV1+6
	 ufM4TYlw/F+Ad45ptMNrcfT7+Sd0a7ckp60RpOwI+ttT5qyoDa9pmX2r3vC+SmlcDdBYZ
	 Mq2iLSqMwJBTCDtmwU74rchbF4o4J04WlVeqnmfjkDkIuukCXDk5fjeIJJr12oenF6lEL
	 5lnUXDXNfSKKrdp0jssmB0IDPQ48Zey1S5I0alywgcZbpzUy0d5p4fSz7CQOddDbNxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jP+ZjnMD;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB27606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AB27606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jP+ZjnMD
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so23434275e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797841400; x=1798446200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JHYUzPb/1UfkG3XyodiY3Okss8A3BJSv1gTodsM8ET4=;
        b=jP+ZjnMD1YChAMuZvPb/4FpTdhHbYAMZQXPCLxJ/mN5NeOqj3PuvDHqjnfYBDBtSmf
         ddkWD4W3ys5x1kQqsR/GqEkihhS+g/50njJJFH+jJQtmtezGXjIQl3gZf2/9x++w1Oxj
         H7zf6oHtmsYE43qkyCSqaomv1PTUxbnZ2zw+xw5BgYK9z+I2wVnOKUYUmklnMghsGIAU
         mkxSm8YnC7GHlPbIdx9DcMlBScOmri/vkvPo+/WFd+dqOb0niPDKVKr2nqX4Pa2TaC+K
         Ug6G/e0nYeK8oHkmTZohxzs3DR4W297lLKM8Uu3ayuTIb3/eThSP8LBEsQDUiT+wY0b/
         XLIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841400; x=1798446200;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JHYUzPb/1UfkG3XyodiY3Okss8A3BJSv1gTodsM8ET4=;
        b=pmHfeSMBfLvbi8QYS2ToTyqGa2Cdg50usUBmr1nqGsfs6QyULEsD/rJOTqKAL0oTz2
         ErR9pwKxG+8Ga+kdSOyHvUk67NHDXRPZCkBkx14TGUnLaXj8VRKA0AduIMK8GNg2Pyew
         EYzGqU3bYcNYXxYdDtvhQToO02xrTRy/Qwk39JXVLerBQFwpTAxHZ0lu2jlfUkEWwjOh
         SvAMzIsljizpZD5AzHuKtAqtbUjH3fnX2K6BQS4K+88E84FaMWMusIdTCGWfn81XgFsE
         Wl4xVd6ftctt2NqgntoTvBisex0uda1Id9LcJS4wskUtmwQOQgzFuXsnW5NTRHH+aGYd
         COSg==
X-Forwarded-Encrypted: i=1; AL+hErETy9mewIJd8tpzzAWngkIeWvdJwTcBSXCpcwFFwBNGVI5bbtIeoC+plEBM/DfYQRBDijYTJZr4Z8cjwI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTnzxz/8bA8frdAGFICsOR6+PmIudlCEu1//MOMWRfsP0z+97e
	Q0UIck4ZzsFAkmnOXxp9V/6UFqoQEyc+y0bNtziycF+qg/ZyEi/IVzZHS2rF0B7Y1QI=
X-Gm-Gg: AZFdTZd9kGI5TYVaPZ4B/7wqtTT5FTU8T7Hc4VwImAqUQ1rhp/k9kE3D82rxSSLriea
	iwDsHTGSppAw4YHOK8arRhkEoYsJnDXHjzUGHyUSrMaDBNDjSmY9hkRiWuVUNrLVdM/U251FrlK
	Ij/OKKTQXVHsttOPxTt6ZuRzNJxQ+Ez1B95YoZnrHHAucqreHch6GaYtLsX/ubT5//wSJnQOMCc
	caS6JfW01u11M7mqlpj3ccqqBx30hzTwmeTMEId0/cyrVKpL/EdMZM3pqdDwjtiI8iEvp3/WiqG
	ZmR3UqzamCiXVW8Q8cL/aZ3wn4bft71q9yPwm4h4TIGGLluf/+QWeawieDe+PwKqwFASxGozWWP
	ldMvP1Ps3XTUqD4OmKPgiS8KHyRlkRrnxArALErZxgJOeYSSaMKXnzq6WRc+/L9TnhSCglcFvx4
	f8PoKw6HaRu3QYKlnlxRkzj4NqgQLtSSC9ahTDHtCGgExnAkYPeu7M1cMRf1D0VpOpMnTEPR79I
	C4RunXGDdq6sKdz9IafzpLsV/Oq7zNA+KDuAscnDh6U4v3HwxvJoe9Si6zgvGRmKljdGbRrRtvg
	bh8HBS9p1dp/FCu4X2yc785P+vGQcBIqwB1OJEo8B9GmrGokbAGCS5bu297cUBcVH1V2ftmPtRw
	WjGT0VFSrWXAHzqtyoaRcP1Sa1HY=
X-Received: by 2002:a05:600c:8a18:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdb27346aamr76005165e9.1.1797841398780;
        Mon, 21 Dec 2026 00:23:18 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:85d4:5b9c:aaa:9d14? ([2a01:e0a:106d:1080:85d4:5b9c:aaa:9d14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm40825185e9.13.2026.12.21.00.23.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:23:18 -0800 (PST)
Message-ID: <e77a63e6-ec01-41f2-9e59-8e46cbc385c5@linaro.org>
Date: Mon, 21 Dec 2026 09:23:17 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 2/2] phy: amlogic: phy-meson-g12a-usb2: Add SC2 support
To: msingh2127@gmail.com, Vinod Koul <vkoul@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, Jerome Brunet
 <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261220-sc2-phy-v1-0-302c33ba949c@gmail.com>
 <20261220-sc2-phy-v1-2-302c33ba949c@gmail.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261220-sc2-phy-v1-2-302c33ba949c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/20/26 14:26, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
> 
> The Amlogic SC2 (S905X4) USB2 PHY needs the PLL DCO clock select bit
> set in R18, as on A1 and S4. Amlogic's SC2 device tree specifies
> 0xac5f69e5 for R18, edge-drive trim 3 in R20 and 0x78000 in R13.
> Use the G12A tuning path with the additional DCO bit rather than the
> S4 edge-drive trim and disconnect threshold.
> 
> Keep the G12A R4 calibration setting (0x080f0f0f) used during USB
> peripheral testing. The vendor DT lists 0x08000fff for pll-setting-5;
> the two values are not identical.
> 
> Extend the S4 support added by Christian Stefan Kövér-Draxl.
> 
> Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/arch/arm64/boot/dts/amlogic/meson-sc2.dtsi#704
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
>   drivers/phy/amlogic/phy-meson-g12a-usb2.c | 15 +++++++++++----
>   1 file changed, 11 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb2.c b/drivers/phy/amlogic/phy-meson-g12a-usb2.c
> index 5fe9d484d349..349859c2cbce 100644
> --- a/drivers/phy/amlogic/phy-meson-g12a-usb2.c
> +++ b/drivers/phy/amlogic/phy-meson-g12a-usb2.c
> @@ -151,6 +151,7 @@ enum meson_soc_id {
>   	MESON_SOC_G12A  = 0,
>   	MESON_SOC_A1,
>   	MESON_SOC_S4,
> +	MESON_SOC_SC2,
>   };
>   
>   struct phy_meson_g12a_usb2_priv {
> @@ -222,9 +223,11 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
>   	/*
>   	 * The S4 shares the A1's MPLL programming: its stock "pll-setting-3"
>   	 * (0xac5f69e5) is the G12A R18 value with MPLL_DCO_CLK_SEL (bit 13)
> -	 * set, which is exactly what the A1 path adds here.
> +	 * set, which is exactly what the A1 path adds here. The SC2 uses the
> +	 * same value.
>   	 */
> -	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4)
> +	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4 ||
> +	    priv->soc_id == MESON_SOC_SC2)
>   		value |= PHY_CTRL_R18_MPLL_DCO_CLK_SEL;
>   
>   	regmap_write(priv->regmap, PHY_CTRL_R18, value);
> @@ -255,7 +258,7 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
>   		value |= FIELD_PREP(PHY_CTRL_R20_USB2_EDGE_DRV_TRIM_1_0, 3);
>   	regmap_write(priv->regmap, PHY_CTRL_R20, value);
>   
> -	if (priv->soc_id == MESON_SOC_G12A)
> +	if (priv->soc_id == MESON_SOC_G12A || priv->soc_id == MESON_SOC_SC2)
>   		regmap_write(priv->regmap, PHY_CTRL_R4,
>   			     FIELD_PREP(PHY_CTRL_R4_CALIB_CODE_7_0, 0xf) |
>   			     FIELD_PREP(PHY_CTRL_R4_CALIB_CODE_15_8, 0xf) |
> @@ -296,7 +299,7 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
>   		value |= FIELD_PREP(PHY_CTRL_R3_HSDIC_REF, 1);
>   	regmap_write(priv->regmap, PHY_CTRL_R3, value);
>   
> -	if (priv->soc_id == MESON_SOC_G12A) {
> +	if (priv->soc_id == MESON_SOC_G12A || priv->soc_id == MESON_SOC_SC2) {
>   		/* Analog Settings */
>   		regmap_write(priv->regmap, PHY_CTRL_R14, 0);
>   		regmap_write(priv->regmap, PHY_CTRL_R13,
> @@ -391,6 +394,10 @@ static const struct of_device_id phy_meson_g12a_usb2_of_match[] = {
>   		.compatible = "amlogic,s4-usb2-phy",
>   		.data = (void *)MESON_SOC_S4,
>   	},
> +	{
> +		.compatible = "amlogic,sc2-usb2-phy",
> +		.data = (void *)MESON_SOC_SC2,
> +	},
>   	{ /* Sentinel */ }
>   };
>   MODULE_DEVICE_TABLE(of, phy_meson_g12a_usb2_of_match);
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
