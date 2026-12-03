Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290475;
	b=zbDXePhMmYJGv08hhyc3vnJnrKZSFqMBq9vDvyYuznvHRpvz3nVR6npfrwg+4vvRbSHw
	 AA8DIIUoEN6O4/8LZXF2hlVm1W4IVUZG8FpDMamucyxPhVdaUw7FM5W0gpC4al2DVlZPH
	 5a//y4QyJswUc8AJlajxawwLGWtm6hKt+9/CzxolJw03Y5nDY2ntzXPw3VTJHKT+44U+g
	 n1tDi833A2vBZ4GcYOpZ7Sa5QXUMhOvV99tOCB/A3q1oqfJJEgzrvqaCn3jefK7QIiCOH
	 5p/p0wAAoUZgT4d1bXTESJPLe3lzJyVC7Q9ws37a2gALlunSdAcPXCP4Drq/U4EonNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2OnHoO8rilF7tLs0gRUjHAaoH5Mi86UlTdO/TMO7BTk=;
	b=SEcYUK32vzx2l2sUePGvFX+Ptq4E49XGJcGU4//EhYNRNXBcOQ7jW4nY1ralrYimDfZq
	 QGPO2qafGJdYqwqnqzrnAV9/mJ+M1aeRaITcPwTJ2oUXzElllHUKpNZA6WM4yVG0UUreJ
	 K4T/ylNa4dopPNZSTu7pvMteiaWkAQrm8eI6/dNDRk0yiRxl9kL18o3SNQ+Ngwqi8a0Cr
	 ifYigWavZ+Vc9oIWhu5nqUrQNiXZyEB8EsAvefqFMxah6fb6ZL9vHy836+IpHlmG86cM4
	 2keGdtNEj1QqKbMlA25HTD8bmT+BZkOuBe1cJSPn+MVFzyLS0/1ZgSKrtcbzFDaTZNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XTwUMFX0;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3585606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3585606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XTwUMFX0
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2214265f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796290473; x=1796895273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OnHoO8rilF7tLs0gRUjHAaoH5Mi86UlTdO/TMO7BTk=;
        b=XTwUMFX0xWA4PCct1Xik4AoiIuyDsnwr1VcjskwRNErgEXCuBNweMbNMgw/MkeO2Hh
         Z36St5D78UtCbD6tPtpFJyOxS6jl1G5w4jgyx1ELkOGOmaM9iR9GyQJQ9gueMvsAmNy0
         lhpVjSHq3wqpC7NxaC8NHsopB5nZURq+9yR5LSVXggzFCG9J9Y8+JOPljGqXSRUdZsh3
         1UOwP2MzQdhqOBG1oofwUuIG/K1wiwYjnR3gM78dt6NT+y0TaHUI6txG1E9ygZpCu7an
         1pMN1S0x9jmFF13Kp8HLUgr+SgJU74klZGA5UxjtHXSV4BSGh6bTtq7tcV2OmLvDoIuY
         4TTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290473; x=1796895273;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2OnHoO8rilF7tLs0gRUjHAaoH5Mi86UlTdO/TMO7BTk=;
        b=gKhsRyBK+uPg6rioHxJxATXk+yJVgVVm44R1S2ldARw6Zh04U2dCr0l4bii7DJAfJP
         cy2hD8tMNHqj+cIESqK1Nv96k4GSbojldnJkKrB1WkCfQppOaW7mSK4AY8DBzN3sbAfT
         Vyth7vn2MFMZDjl4Hsq0qP2KBGWox4XYRXqqRAX9GLmT3ECKONNYzmTbN7h2QMNO61ni
         EDx6ue/IaWhIyqLQg+fqi04nKPbQURaOwDhzE6cFP9E1vcSoegspBGNl+MXl1EBOYTqi
         a4l82+efW91lz/u12VYd4eqFF4us6jGIDJdkRCaZWewk52PXj/a3dRm3Omyqw2z3Svmw
         ykqw==
X-Forwarded-Encrypted: i=1; AL+hErE/NKTGSBOC8tnms0IcAAQjMpNk47PpjtUlmUFVd2PW7558RAHFpV7S6l9D+SbetI3MHvDxN0vtDDjcSS8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/i9GUGZodkcy2YvfTSH3m6u2hhjnIK9+qvaiqJ3fF1xdXfLjBn
	1O2uILKyZFEgjr9qnoSuUtdn+gSGLe5dPIIq8ocjQDL3gh9Y1w/FaTOfmNtqqbhcjiM=
X-Gm-Gg: AZFdTZfb+MfObrmkK96n7iBm34uYofPSFSsMW6JmHs8JSpIATgJyNvhwbPchKmp2cPT
	ZJzclX3maazM/FSQF8A6av1iqp2TQxKz1vhObkk9LG/2fB23qsiL9noGG51K/3QANMpT1mw4JC+
	IghHCWkaGCHQGwlIvx2R8qLoH/YqtLPRO3hCpcAnCDt9XH69QWQ+8sqwCXZgsmRgmWGR4lbAujE
	bt+1ORkVU70G7ZQfCeKlMzEgWvYrG3vkqxhpCeSlpAz0Fw+tQDviAR71xDefqH1xftAhM5S7lct
	VOcVArpoWZa0EuVTIZU+Ey9vIhmFIIW7BdLiEjDZFit0eD4+T4022/75N2e8pro5H5cE17oIenf
	UIWFg0hnArsXjs3QEyHFfw/eObdUEQ5MkiIz3czFwZtZc2ka8hOQGm04l82Z7y4TvOjeoO+X2xv
	eqjdUPFr+doQ8tNy6f7WMOkKuKNlOYX+iHTyocNLtm28vc7qV9K2BsivhcvcUG9D22m8OSpkbJl
	P/K6bGeAX8hxory71kLYrVVqLvYmJyMLrcZ7W/Yglm/d8LdYdVK4VPJrQS5fyIHlQr8RCzyg+93
	2dYPOV+9Shdjxf7RbfEycUX8A5gDNP0XtAPqiWc7GKian+peARInPL8nUfgKNSd93OHeimH5sR/
	JaYG/w9w=
X-Received: by 2002:a05:6000:258a:b0:4a6:4f35:1bdb with SMTP id ffacd0b85a97d-4abb44d3448mr85281214f8f.39.1796290473125;
        Thu, 03 Dec 2026 01:34:33 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm31792491f8f.53.2026.12.03.01.34.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:34:32 -0800 (PST)
Message-ID: <b5dbb09a-aab6-4574-999b-3376a5b9c4c1@linaro.org>
Date: Thu, 3 Dec 2026 10:34:31 +0100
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
Subject: Re: [PATCH 3/3] drm/panel: raydium-rm69220: Use mipi_dsi_*_multi() in
 prepare()
To: Hsieh Hung-En <hungen3108@gmail.com>, jesszhan0024@gmail.com,
 dianders@chromium.org, akoskovich@pm.me, luca.weiss@fairphone.com
Cc: dmitry.baryshkov@oss.qualcomm.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261203051011.447841-1-hungen3108@gmail.com>
 <20261203051011.447841-4-hungen3108@gmail.com>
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
In-Reply-To: <20261203051011.447841-4-hungen3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 06:10, Hsieh Hung-En wrote:
> Replace the deprecated mipi_dsi_picture_parameter_set() call in
> raydium_rm69220_prepare() with mipi_dsi_picture_parameter_set_multi(),
> as suggested in Documentation/gpu/todo.rst. Also convert the subsequent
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
>   drivers/gpu/drm/panel/panel-raydium-rm69220.c | 18 ++++++------------
>   1 file changed, 6 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-raydium-rm69220.c b/drivers/gpu/drm/panel/panel-raydium-rm69220.c
> index 3030f8b89760..ce680fb38798 100644
> --- a/drivers/gpu/drm/panel/panel-raydium-rm69220.c
> +++ b/drivers/gpu/drm/panel/panel-raydium-rm69220.c
> @@ -218,6 +218,7 @@ static int raydium_rm69220_off(struct raydium_rm69220 *ctx)
>   static int raydium_rm69220_prepare(struct drm_panel *panel)
>   {
>   	struct raydium_rm69220 *ctx = to_raydium_rm69220(panel);
> +	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
>   	struct device *dev = &ctx->dsi->dev;
>   	struct drm_dsc_picture_parameter_set pps;
>   	int ret;
> @@ -237,20 +238,13 @@ static int raydium_rm69220_prepare(struct drm_panel *panel)
>   	}
>   
>   	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
> +	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
> +	mipi_dsi_compression_mode_multi(&dsi_ctx, true);
> +	mipi_dsi_msleep(&dsi_ctx, 28);
>   
> -	ret = mipi_dsi_picture_parameter_set(ctx->dsi, &pps);
> -	if (ret < 0) {
> -		dev_err(dev, "failed to transmit PPS: %d\n", ret);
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
> -	msleep(28);

Same here:
if (!dsi_ctx.accum_err)
	return 0;

>   
>   	return 0;
>   

