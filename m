Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290325;
	b=bTzvdd2rlT0BG0q4lwGabfktvDRT6OgBXp3pJsXu73qoQrmtJZmvorypu3llA36DS6Lr
	 KhqdNN7ZnC93yvPsq6LqXZ+5mvcX/GRtXSOCCcDEHAbTZl+NNNIZysDWD/0CfS7QaqjXa
	 X5SNa6JEsUFeM9tanAmzrr9BhphIVYywUvQOatFzLtWyRgOTHjjdI2hG8aI53mmJ203+R
	 hYgU6UePa95nbtxqC67LzK1gGD496WNyD1NhDzeuJB29x8Cf/gA9ae/3f5dQ8Rrt0smo9
	 kN95L/HaKzVmT39PG0khjYujc8fbJDuCl7typP73n7fwRc6/tYi0SM9KVUU7f2lpEew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=zb+9a3qREEKVP43Qe67OgeGnwtaSL3JaAoCBkc7q9Sk=;
	b=bbtDEOg6SrClhr5gD6mw7oivH1yFiuv+WnuzTbId5SqyqjnQDgF441zs1SzB6RwrHpbX
	 b/GLVfyoYxfalQZJOaIPBcg8CryRJVYnFvQ6hgVQJo9jU3w4bvFYvuS/3PQAN29Ctcr48
	 dSCXIgmqT1yJf4yBI2d5tdJwRi5ED4juEnT+/R19sWwLDOMetjRMHhy2bwpLuW4nAcAUZ
	 fj5vXiz/MNGt0B1gxtyEFgh4IxI6gJcFcoP7f1OIaRkPYAfASKBKc8RJntmUEBWYZbVRC
	 kJ2IP5+/2fgZ4tjKmxkRxNBdZv6MHnSCBGrqkYd7LmLkOcqiEaqIq8NMekjswQ7V2wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A0LnPvzU;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C59FC606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C59FC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A0LnPvzU
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso122572035e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:32:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796290323; x=1796895123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zb+9a3qREEKVP43Qe67OgeGnwtaSL3JaAoCBkc7q9Sk=;
        b=A0LnPvzUQr3VwnSaCMZTjRNvFGvNwBknDlV5709ten8ssIEoQW4+XY90beAkc1P5F0
         q0GOcr1G/KXBRdRCrq3HCAEAgzY3/a0WyspZpHF44XijPKA61/ofmAsN64PIZ+xRGKEl
         RCrPWauVcgW0UBGcASTKDQpBOS2jpbId+OqscUV0pX0/lgkEE0eDy2e2U0s9dTZ4DYxg
         a3lMHzqC2uUvszonNs9Tw2BJ3Qf9N4FjTt4bTIjgDqIJtbaIZplQkiSWnwLBMvcqmrAC
         Ks2tIEO2ExudSfOh+tfz4OGYJjEYrnYtpJ1t+2+twG7Jmo82iwgVES1XGwELBlMPZnaQ
         zpuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290323; x=1796895123;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zb+9a3qREEKVP43Qe67OgeGnwtaSL3JaAoCBkc7q9Sk=;
        b=2fqWfnw7LPAhWNwZgSRaM/G0L4kcey1OjxGnHKOcJ22y6HOngcmqc3Rkpj0AoVLCgf
         Jn2YIhoaejmSkG0C3pS+CQeGcuViXW3ZMF5qUvfU0++XusPIlzI7FM38gJRhpEwhqUSR
         vfVmolwVi5GzSx63oD3toqdr9WUv+I782rdND4t40J3teLztHxmosIHyrUp5zPGIrHqD
         4T/vl5fu59VMkT57+ucc44a9sv/2nKW2nYUlidiaTXoFXUWikCidn+UygO4mnTwcguIi
         qSeYzZP1nJxM/A3O4n19MmdFhx82u+1/ejxF98nGFJUouBqqCjDWRCoHyUgSVUvsO0n5
         B33g==
X-Forwarded-Encrypted: i=1; AL+hErHJyrq23CIGM3rvgJCRkv3e3URk6bmwnGFVHIVYySFatlc0es4uWcBe9fumzlKBIn3EvZnl5fUZwLnwyJg=@vger.kernel.org
X-Gm-Message-State: APuU4Z98uKLmlLdNOOJWld4/IcEuL24jmYPwKB3f5AwqB0323UUZeykM
	QjDTshr3HJo8lEbLhDDaatmCrKYtfX9657yryv+2vuPea8nLVcMrmN/wI8QdWhKUD7c=
X-Gm-Gg: AZFdTZfnReAyuZmwkOai7Nwumlb/z2ai+MukGSNTb4VXolk7dh6A0aLKk0wuouGdfTI
	KtT6WJNh7ae277Yseluigoskh/NeBX9ckQLrWMOx4OlDhshV2X1qv0m3+a3IKRZzqJ/ndCm0H6f
	NExvOBO7DB56/mAt2LH2gOrbwqeYXH0yiylG/ZgfO6W402vnNi8/VWx/TwlHplm6UxtyGag3kUt
	nJTg4Dp8jJSnRTsqpBpOualUjXSdmPE7SA0MBYE/tltO/iGv3jIE94+2+1crY207WClRHebIrsY
	giAvsyJRfPFeeAh9BlTLNkMtBLbqcaKywd68xpFLrI/s3oICzVhOCuaReNQ8UafRBfs+bQPEgey
	mTwIQfuuxckbTS0a7s3kjaNCR65vfEXXvTj9IKZxTXpxxvZfuRqe+vcWotvYQPl59lMdwknUVq0
	w/fjxeRC4DiKaGCvXB02e3Suw/C53F0w9dbKWeqHZ/Jops8WW9/O+tHWPl1nPxMDUxy+Mw7ZM3T
	YHJGbeXIlES3YC+Zx4pyUWSJ7Z9xCsnmag2IJk31/CLosrkg7o8lZ1MOmcIc3SzS2WeO8+SgWUr
	AzG917z9rWQDH8PlE6c8e2ZLYZR1ksr4pqO8m6QgpAW2ZGs9yAUp0yIbuH+VyzHCg4GQtE0MyiJ
	3k0UKH/jJ
X-Received: by 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bb88822642mr974432365e9.31.1796290322895;
        Thu, 03 Dec 2026 01:32:02 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm91248695e9.0.2026.12.03.01.32.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:32:02 -0800 (PST)
Message-ID: <e331d5ec-35df-4df4-8126-64164e96cb31@linaro.org>
Date: Thu, 3 Dec 2026 10:32:01 +0100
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
From: neil.armstrong@linaro.org
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 1/3] drm/panel: novatek-nt37705: Fix prepare error cleanup
To: Hsieh Hung-En <hungen3108@gmail.com>, jesszhan0024@gmail.com,
 dianders@chromium.org, akoskovich@pm.me, luca.weiss@fairphone.com
Cc: dmitry.baryshkov@oss.qualcomm.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261203051011.447841-1-hungen3108@gmail.com>
 <20261203051011.447841-2-hungen3108@gmail.com>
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
In-Reply-To: <20261203051011.447841-2-hungen3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 06:10, Hsieh Hung-En wrote:
> If mipi_dsi_picture_parameter_set() or mipi_dsi_compression_mode() fails
> in nt37705_prepare(), the error is returned directly without asserting
> reset_gpio or disabling the regulators. Because drm_panel_prepare() does
> not mark the panel as prepared on failure, nt37705_unprepare() will not
> be called, leaving reset deasserted and leaking the enable count on all
> three supplies (vddio, dvdd, vci) so they can no longer be powered off.
> 
> Route all failure paths after nt37705_reset() through a shared error
> cleanup path that asserts reset_gpio and disables the supplies.
> 
> Fixes: 9ffe0df0262b ("drm/panel: Add driver for Novatek NT37705 panel")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-165407@kernel.org
> Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
> ---
>   drivers/gpu/drm/panel/panel-novatek-nt37705.c | 13 ++++++++-----
>   1 file changed, 8 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt37705.c b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
> index 342e58591bab..a37bbd569ee5 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt37705.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
> @@ -209,9 +209,7 @@ static int nt37705_prepare(struct drm_panel *panel)
>   	ret = nt37705_on(ctx);
>   	if (ret < 0) {
>   		dev_err(dev, "Failed to initialize panel: %d\n", ret);
> -		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> -		regulator_bulk_disable(ARRAY_SIZE(nt37705_supplies), ctx->supplies);
> -		return ret;
> +		goto err;
>   	}
>   
>   	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
> @@ -219,18 +217,23 @@ static int nt37705_prepare(struct drm_panel *panel)
>   	ret = mipi_dsi_picture_parameter_set(ctx->dsi, &pps);
>   	if (ret < 0) {
>   		dev_err(panel->dev, "failed to transmit PPS: %d\n", ret);
> -		return ret;
> +		goto err;
>   	}
>   
>   	ret = mipi_dsi_compression_mode(ctx->dsi, true);
>   	if (ret < 0) {
>   		dev_err(dev, "failed to enable compression mode: %d\n", ret);
> -		return ret;
> +		goto err;
>   	}
>   
>   	msleep(28); /* TODO: Is this panel-dependent? */
>   
>   	return 0;
> +
> +err:
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> +	regulator_bulk_disable(ARRAY_SIZE(nt37705_supplies), ctx->supplies);
> +	return ret;
>   }
>   
>   static int nt37705_unprepare(struct drm_panel *panel)

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
