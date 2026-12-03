Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290435;
	b=S6ZocIbFKIdtHANdzHjGMcRer+Lot8kaNM/GE6wq0F9h7UDBGJuJFSu0nRt3kSqu0XuY
	 I+f0N0sqFk4nEpN7zxme8UV13NYEnaALGqe+pFkvXSVlKOBcowK4sEvXdSZiBahpA1DAn
	 9S3qObcfZ6XK0/FJ3fRkCtNBtXaRXkn+VnxfQkrI6uyfmeH/fQoG3c7NRodv2b7FlQ//f
	 765QxEMAhU+mdAi+RWVrDDYjwZ04wQaNxJ8N3Evb2dPHWkP2Y9SsjZfGSjD9rwbcnbrAJ
	 Gp1oAXaFDXhVX2utjKkWKnZOgtgqSckMqRcd02q19/j3sZJPrNCLqApIY8JpoRRvi9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Px/eQ5xSCAYkI6G0jbtM0sUdp4Ix7v1vtkiPyjjsir0=;
	b=mRDmrktqlTGrwq5AJDtInrc7zXbJf7w4VCD5n4aTDp46b1GeAJ1/IruiVn2ym6x5W2mo
	 bRVdUi4hsrdtSopLMiP7M+RtMwtnTEqO/NYGJV2uyEn3axStqEtDkhhsd9PlNNe2miuhI
	 5SKzKgReU1wRuEd9hQehZh729qWp5ilcfhSctFQ39Kz7Pcs8ryqP+t9tB2qn8S48TJZFw
	 OdGjXIObg5Yrvlo1kbOdEVQeCviXV8DdQBj2HMFz/ijkSKN/Rl7TsanOC2qrAON04AGik
	 e6YR9z0XcqeMQtbySdlDcpYQEJBG1Wa/YbTnONJRrYrN7BaG1VsUMmP/lBbx6ywCSIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UvwSb6w6;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42BE0606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42BE0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UvwSb6w6
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso12621442f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796290433; x=1796895233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Px/eQ5xSCAYkI6G0jbtM0sUdp4Ix7v1vtkiPyjjsir0=;
        b=UvwSb6w6/IWTIlM06gZdIbXS3FG40Uz5UYyGSXWnLPaewRawNYZ2xQ1LJ+6oPvQTPd
         19nQJxlpUfegzaCcEGqHW+8iFDifUMcy5+mMKeW8M7SKUb0wwbX3UrvH5QRF8HNkYr70
         fnux5MocLYb8O1idiSKrTZjMqmS0zuqq0YcbgndjnftauS/S3w6Z05x2aNm/N3sLOEht
         vqxvJkUP/t0Ir8BWYAyDG4eZbPK4dY84qs2l2JAzK9UoQPnVxpEtLJj89zZvb3R83E1Q
         ovg74RAcLtSDbBV8Y5M8WbtHbNouyAmH9NDbHxEXM1UKOPrbAQWsUVG0kKK1NEAy89xZ
         op7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290433; x=1796895233;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Px/eQ5xSCAYkI6G0jbtM0sUdp4Ix7v1vtkiPyjjsir0=;
        b=NB+92IPVAQrZvHaYWDzglNfLrB+xJjPwau5fPX6hkIratJ0xpvG60CijL90iJFDtpp
         lTLo6GkWSiuPr5GiIq3fJvj2Ww1ATYbbAZGg4jE2IakJUqwRHDaMeOYUtESysW1TZq/+
         m+Y+yzdWuyTLR9vWj/j5J7wwTKMgKyKlr/Oi8T5CoeZaiLwWr6RM2fnJoFdrHVHjgjJ7
         h9/SSy3GLqsH4goccfVx94usZ+9a4q0GdiLCUlzENBTsO64aNKvb0qPmCRU6BNc7ugQ0
         ceTpQxJncc/r/1x20RnW9PAPwwMV1QAxYOXLyeSsJ46mUIxX9L/wsuSJGJdpJTOAVjG0
         qc9A==
X-Forwarded-Encrypted: i=1; AL+hErFn5avZZ4MHorxDoifFvDFqo06Dmtt6uRhiA5WQdkV/VHfyuXDSYSSHnXvlmD1L3MkyZLLqSDcws32RAM8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IKGIYUjA0VzbtvvWlWOCj7Vi/FWBE9F1Lk4Rlq2OZEYuyAKRr
	5c6Qzz6FCeTrZwlFqjdc+jcDQ5ReVvGHvtdghhdxU5yyNkmmD46bHnjbJIFqJ5oIqAk=
X-Gm-Gg: AZFdTZd5WdqseRGb1mO8c/nqtO9jLybLlQvAPT15XVMN3+Is4riI/7O29YfntuNjGjQ
	KTQaDEJFSO07GSd5zOpS6uFR77nDQLSbZWsEjHG7K5DMMwF7+juNauqpp5Soa7zgsw8fK/aziS2
	zhGbV1/cKLIGjzcmPnb4Dwkw+FoLAIgNqehOZXgvlmd7Vl600Nwr8oG9wSKf8xw/a0xFj1yHm1n
	STTTF/QF8yVGVaVHw5Qtu5+Ll6dkDo3bUNX7RddePXvZrOSInUm1Xy35QRlBq8LSCZjubpUV/aa
	iMZoxj5Gch0tVWaJcXlUrWn6dpJB6RuZgfnOhw4fjedI+pWM87gHygSZlf1gkySekheDajutPDz
	SwCa0VlYAT7MkmGPP2uxo/cmpZpgEXxhZQa/Gv3UCX5kBO8VbMKEqIGendlOJRgtrrNwqRo/CWJ
	Ja8aRgdeFdIJ3r2QoMN8+5sX6484gIIrm3KHEDALpV0o6aNtkfQv+zM0VuWgxThIhlT/fe7s4nJ
	q2f39uRlMKeAjkBfCBGuVaWzWgT2l4hdpxs+8xjeYHPXEuB1CcbTQhJLRC8jZFQ2Vgf+g5IhJ90
	GhzqKR3UIYtH7ZwDl4SlhIj9r1zlGoyrW9w3LAUxG+O7MA+CERnvE5dL0+oda/s6WCie6nu4gLR
	tJcdgkyo=
X-Received: by 2002:a05:6000:184b:b0:4a7:1fca:e548 with SMTP id ffacd0b85a97d-4abb7d46559mr84237591f8f.39.1796290433351;
        Thu, 03 Dec 2026 01:33:53 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm76943225f8f.25.2026.12.03.01.33.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:33:53 -0800 (PST)
Message-ID: <53b5f355-1cf6-4bc8-b4bf-cc184e2233ed@linaro.org>
Date: Thu, 3 Dec 2026 10:33:51 +0100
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
Subject: Re: [PATCH 2/3] drm/panel: novatek-nt37705: Use mipi_dsi_*_multi() in
 prepare()
To: Hsieh Hung-En <hungen3108@gmail.com>, jesszhan0024@gmail.com,
 dianders@chromium.org, akoskovich@pm.me, luca.weiss@fairphone.com
Cc: dmitry.baryshkov@oss.qualcomm.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261203051011.447841-1-hungen3108@gmail.com>
 <20261203051011.447841-3-hungen3108@gmail.com>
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
In-Reply-To: <20261203051011.447841-3-hungen3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 06:10, Hsieh Hung-En wrote:
> Replace the deprecated mipi_dsi_picture_parameter_set() call in
> nt37705_prepare() with mipi_dsi_picture_parameter_set_multi(), as
> suggested in Documentation/gpu/todo.rst. Also convert the subsequent
> mipi_dsi_compression_mode() and msleep(28) calls to
> mipi_dsi_compression_mode_multi() and mipi_dsi_msleep() so the whole
> DSC setup sequence shares one mipi_dsi_multi_context and a single
> error check.
> 
> The _multi() helpers log transfer errors automatically, removing the
> need for the manual dev_err() calls. As before, the 28ms delay is
> skipped on failure. The command sequence and error cleanup path are
> unchanged.
> 
> Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
> ---
>   drivers/gpu/drm/panel/panel-novatek-nt37705.c | 18 ++++++------------
>   1 file changed, 6 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt37705.c b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
> index a37bbd569ee5..55abc4034823 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt37705.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
> @@ -194,6 +194,7 @@ static int nt37705_off(struct nt37705_panel *ctx)
>   static int nt37705_prepare(struct drm_panel *panel)
>   {
>   	struct nt37705_panel *ctx = to_nt37705_panel(panel);
> +	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
>   	struct device *dev = &ctx->dsi->dev;
>   	struct drm_dsc_picture_parameter_set pps;
>   	int ret;
> @@ -213,20 +214,13 @@ static int nt37705_prepare(struct drm_panel *panel)
>   	}
>   
>   	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
> +	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
> +	mipi_dsi_compression_mode_multi(&dsi_ctx, true);
> +	mipi_dsi_msleep(&dsi_ctx, 28); /* TODO: Is this panel-dependent? */
>   
> -	ret = mipi_dsi_picture_parameter_set(ctx->dsi, &pps);
> -	if (ret < 0) {
> -		dev_err(panel->dev, "failed to transmit PPS: %d\n", ret);
> -		goto err;
> -	}
> -
> -	ret = mipi_dsi_compression_mode(ctx->dsi, true);
> -	if (ret < 0) {
> -		dev_err(dev, "failed to enable compression mode: %d\n", ret);
> +	ret = dsi_ctx.accum_err;
> +	if (ret)
>   		goto err;
> -	}
> -
> -	msleep(28); /* TODO: Is this panel-dependent? */

I would rather do:

if (!dsi_ctx.accum_err)
	return 0;

>   
>   	return 0;
>   

