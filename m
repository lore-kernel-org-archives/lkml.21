Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293131;
	b=EmfPFEXUNRLVLFSpvQhYbc2gof/192WBnjQwdDaLP+P8GmUf27bxX9jvxGAnNKQXZQ8o
	 PigB+2XDXavDvOL7wAKgGzNQVnUSqXvrzFWfQebRyOoZGFDkUzp/xNWipK1OFNsLtciXQ
	 di27flYad4eGDmAyM3PfACqp7f+rvQ7g5UnKKluveNFakX2juF8ImtatlYf+OWKtaqQQ4
	 17CGOcL9DIZwd4i/cfMzZb0SgNGAM5RFVhm2mvpaYXSSv560vDg6LfeDBrhjajCQhf49E
	 XORPSY/Qg5dHTomTW04aSIoZgVSRPNyNVT8NKWA1OOBK+BdFYz5wjRdyURR208F4Ezg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FZOF9P4Rwv6yU78CI3AEcI21pmdRGzsSKge2CH/Wby4=;
	b=oR17TM+H2FpLBtzg3BtaLJw+92FlG8MgteisPOozWGFUnM6DUp++YCeWbzkcQ+OqwFHc
	 sBf5gO+QNQSLYSFytQKqljS6acwexEQv5aIoqx/V2brI5JPYoSnUS2LJ272QI0baJ0wl0
	 HvwZxcfN3cyGiN1UZxOBYWoTibeB4Dx23dnm7ZALCanUHnYfJBENhw6aKzXyZncYAitOq
	 3Stz4fwuoDTlU+LTfRK84UAX63BHlsmfwWtYJ1WOg3gsuHq9xOMW4MSJDuCkC+d61mm9u
	 BKtkxODcVNXbh1M5Vsc6Ec5y6aupYbdpbmRZVtP3bX04KuMwAE4nPr3YgV21O8pPzMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XBeD38Z2;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0FB606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B0FB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XBeD38Z2
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a42b34e930so12622187f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293130; x=1796897930; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FZOF9P4Rwv6yU78CI3AEcI21pmdRGzsSKge2CH/Wby4=;
        b=XBeD38Z22+nD2R6vTK1vdh3VqInGFKeYpjp+V/nYjtYOTK7LruNTEo4Nn3vtq8H3zk
         x/LrAbwG3Lvz70ESTX6EaxGrEzYeXZeT7eJK31VuHIJDgfGQdb7yaXBsebAF8sMpehx5
         Om54tkAnMCUhy+zXh1A5WKeE3dovoAKT7zZ2rxy7/Xsb8funjpxoN1I396EkA2zjuyCe
         S+VYg1WV6KFQko1J14bbsx9fVFfsSyuxJOrlrgMZXbHylIdid3AvmRDnNDmcLruA4yyi
         IVf+X/67YyEaTbaXyDHBbg1k42ZbmoC+UkZx3sjCyLKuJnp0kpFG1U+mwDcOyJaa8ShR
         8XUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293130; x=1796897930;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FZOF9P4Rwv6yU78CI3AEcI21pmdRGzsSKge2CH/Wby4=;
        b=bKJh9+CtN5cMX/y0Q+J1g7Lkkvbj4t6QxfVIlOGFz0QrXMnEcwwOVks3KdwjhKUYQY
         Y75O820wFEllmXBnBZMgiDskYDdN4Vv49taMvlgMpaz/Fn+NaVxhqrcAfWM78ObQhkfV
         4Icv1ojwJVlIC5vAyv7nHU/ZjaGw5A/qI/MVUT9uguQLtRr2n80XWjodV00PFSX6OqWq
         6a2/KONoakV331mGDZsWia2DnOeSCMPlqsv2SgxbUV3KuiTSHKHsvWn9SJ5AVZ1Sg2T2
         V0Co49/QJQFyY6USkoopwej5u05Zkn1Df6JEXRcLafg51BMQHg3+JtlaCZoVFnl1EbJf
         scAg==
X-Forwarded-Encrypted: i=1; AL+hErGk7nFP+kBsiC/Cbs5KQUBkvtCBDPcnSr7VvpDvxlCN71Mxb6okdwt1uo3j2zM+eQvWWmwfhmpGvepBCx0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DYEEitYaUjcnN8a88mA4OR3yrHYhsvNN+pnwKyetdu2JgaJPs
	xNi3grSRv2l7ZNEXSXAVJ/5Lpy5/YlE4CcR4WogpyAigzWdk/Oxz+BP2SpESbAW+5GM=
X-Gm-Gg: AZFdTZdWsxGn2SagZuo2705CpE209bo+GRWEy2zP81rxwFfFfJ8CuRfQpB1J75EuKZW
	HXEpJzUtlBzYxqQwFhVJG5Qg8LMi6PO2ZDsbIoD0FKFoupPAhpb+HYnOpBdLc/2IwZXtgdb1XSs
	Vgk138LErWqal0EC/cWmj+ldFzI/tYaECHXYkuniBgO9+LDYZOgUhzE2QcChIt4XX6LJS3TOC/7
	V1LSLV6jtVblkzTyfrVJy+Tbk0x6dDiRAmE5heCLRTu0YfTBrQI9BLiB47A9UARgrYDWnkcoOor
	6WAPChqBDnAyLdMj+7CFZYvTaZe2YkJ/WYRX0IaluDhpXzavNy7Hwl0FL9Y4lIEtXpyGuA1wU/u
	3Dmlx5+T/nYlhxyxBvHYdfafNeL0QZAHNNyZyoFVr9Lo3jvIOZQz65vepuP8Hqwc6Gqd9UXwjpV
	1ANI04KWo60hG2RI0/GlkMw9KmBeCVDO/BmCkjLdtflFQ7IrP6dB6chOCfjZSvuU8lEdAU3vw0l
	9RR3Eb6m4bT1LHbm7EI2ntA8k6YNEkmuFPG5e7/6ERQMS4yS+ImxIOFMBPOvxFvP9mPS9wH/peh
	9rvxma20eWIDmTG6eozG0N6Oo3GG0baQFvRo7NTYvh0RKxJEFx6q1OuHhjneYG80FWJqoTQYvJo
	hNTGXj0rqnTYwIu7J2WDhxzw/V7yc
X-Received: by 2002:adf:e013:0:20b0:4aa:812f:4cc6 with SMTP id ffacd0b85a97d-4abb27274cfmr58442576f8f.22.1796293129626;
        Thu, 03 Dec 2026 02:18:49 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm4512814f8f.41.2026.12.03.02.18.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:18:49 -0800 (PST)
Message-ID: <f3aebc5a-9834-4097-b87e-dc7cd16b0321@linaro.org>
Date: Thu, 3 Dec 2026 11:18:48 +0100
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
Subject: Re: [PATCH v3 2/4] drm/panel: novatek-nt36536: finish setup before
 attaching DSI devices
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
 Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261202090911.3987891-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090911.3987891-3-xiaqinghuan@mail.ustc.edu.cn>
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
In-Reply-To: <20261202090911.3987891-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 10:09, Qianhui Xu wrote:
> Attaching a DSI device can bind the DRM bridge and immediately prepare
> the panel. Two things must be ready by then: the backlight device, which
> prepare() enables, and the MIPI DSI format/mode flags of every DSI
> device of a dual-DSI panel. Resolve the backlight before
> drm_panel_add()/attach, and configure all DSI devices in a separate loop
> before attaching any of them.
> 
> Fixes: 75a5dbd1f4f7 ("drm/panel: Add Novatek NT36536 panel driver")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>   drivers/gpu/drm/panel/panel-novatek-nt36536.c | 26 +++++++++++--------
>   1 file changed, 15 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> index 003e8561dc45b..7aa26796e2a90 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> @@ -439,6 +439,18 @@ static int novatek_probe(struct mipi_dsi_device *dsi)
>   	ctx->dsi[0] = dsi;
>   	mipi_dsi_set_drvdata(dsi, ctx);
>   
> +	/* Resolve suppliers before attachment can bind DRM and prepare the panel. */
> +	if (desc->has_dcs_backlight) {
> +		ctx->backlight = novatek_create_backlight(ctx);
> +		if (IS_ERR(ctx->backlight))
> +			return dev_err_probe(dev, PTR_ERR(ctx->backlight),
> +					     "Failed to create backlight\n");
> +	} else {
> +		ret = drm_panel_of_backlight(&ctx->panel);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "Failed to get backlight\n");
> +	}
> +
>   	ctx->panel.prepare_prev_first = true;
>   
>   	ret = devm_drm_panel_add(dev, &ctx->panel);
> @@ -450,23 +462,15 @@ static int novatek_probe(struct mipi_dsi_device *dsi)
>   		ctx->dsi[i]->format = desc->format;
>   		ctx->dsi[i]->mode_flags = desc->mode_flags;
>   		ctx->dsi[i]->dsc = &ctx->dsc;
> +	}
> +
> +	for (i = 0; i < num_dsi; i++) {
>   		ret = devm_mipi_dsi_attach(dev, ctx->dsi[i]);
>   		if (ret < 0)
>   			return dev_err_probe(dev, ret,
>   					     "Failed to attach to DSI host\n");
>   	}
>   
> -	if (desc->has_dcs_backlight) {
> -		ctx->backlight = novatek_create_backlight(ctx);
> -		if (IS_ERR(ctx->backlight))
> -			return dev_err_probe(dev, PTR_ERR(ctx->backlight),
> -					     "Failed to create backlight\n");
> -	} else {
> -		ret = drm_panel_of_backlight(&ctx->panel);
> -		if (ret)
> -			return dev_err_probe(dev, ret, "Failed to get backlight\n");
> -	}
> -
>   	return 0;
>   }
>   

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
