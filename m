Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293483;
	b=IEkrS+DUTqnBsWUbIH7PaOkLuQPMc+3yc+iutcz+kqhF7Q5ejbRRYMFUcUXDaKPWEqqK
	 ekUOYSzb7iiVH9n3/Ak+kdkQmKaz3gKnUxZPQGzFcid1Dm5wVDVLGNCzzsb7d79sFz/Mn
	 18ipB59+T7xOMi5JKcgyM7p68G6EfytQFD7QtJ+WfzREsL2ZbPKqTwxZCsKSTHKHvpoW6
	 LLWn1hRgIahLFWLqZ2Os09oCoO82B+dg4iF/05i5OthoufeMvhe0i4UyU+v+5V0FlEQKm
	 5RgtLYU0WsKmgLeVUbtxdtJOLvhOdw34zzhBsyCMQWHVSBbJhmdnp0udvCJoC5Oybgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XpZfNXdjWbQGgkQ4m1JJl9Fu+1oSLyHjaa5y8Mh6LQI=;
	b=urIpaJd9XKlvlQ8Hwo+PuqvNja6Za82Mj9/2AFhVLk168/+zy2oOQRq1v2dhp2TpsH7+
	 w4LR6SPdzWeIZXEbfO/a/5/ED1eIbwJs2FSekO2ruxFVDzw6y45YG0/C6CjGIQuyLNbbs
	 9w/FVBkFSmvbPVqk1yC0Own7iTFN3aWQKocBO6/N3jyn1sNVVK7slXoxM8RsGigBZSJZr
	 oQ+zPxU6e5h0KaGLvYnbQVYenZ3fdJzJIPMVW6aqO5TzVUuM2M3cV9ffbLfYRafh8at0d
	 Jfgli/4HaDHMSVvnYtTvCW+bCB0eaZOkq79KqrG3lzXEeRXKI13F4Sp4vwbbFfEZ8qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WJ1djMq6;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41320606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41320606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WJ1djMq6
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso143112475e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293482; x=1796898282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XpZfNXdjWbQGgkQ4m1JJl9Fu+1oSLyHjaa5y8Mh6LQI=;
        b=WJ1djMq6CzANCtX3OD6ym8/5O2bBF7fa8hyemmcmQa77xjdY4J3BY6rj/PxCWQbqwR
         cSkaPvX+GRX3i6h2oBnBW2htKub6dZZ0y4wMwlK7g95YcW81AKqC8926wNhYwVmcoEpB
         nlURCc85vtC0UCQzhFn/ZxUVkphgzMJH87Y309fRGnXsVEUfEpyeAsN1c10I8QFDTBv0
         KnYts0AiDYMmoU6+a1LDuJj+UI6PWzknVZRRaU555bzPfhvtW58Uprr1+1ywaZSQEb5U
         nU0wb6HQIPPd4goFYTBdPV3DOSm+/W1d95IrtCXuxu0EFjNIpf7O0QVy1/nKPigPT+re
         MA/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293482; x=1796898282;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XpZfNXdjWbQGgkQ4m1JJl9Fu+1oSLyHjaa5y8Mh6LQI=;
        b=iqwYcgyksjZ2KMiLyCOgZ47qAwU+9GIVUaByeO88nUbxLBiU6kkuD8oXULm0LV8k5J
         nL2uy9E+gjs+3Dju+2B78Yr6KwEFJ7DtfoT1VytSv3ViJBqAiMJ07Et4cn+tnwLmp5p6
         ad0pTcXsiEBgF95GNBTt30c+/olPJXrGYQYnx2d95AxUae8zHyAeBEr9qLGTdoCwlRZ/
         DqeGC8oesCFMqUyyciAMrgHyElpqgkdCQgJjBmEM/ReWmh3nD6XR5T+qxPUEY8nrl8TQ
         Zuru3kTxmT6kLLmWk7rqsKoa1nwPOgY9GRILZpdDTP8lxpivUOMlpA6kX4SJrjqyaZoP
         lAEg==
X-Forwarded-Encrypted: i=1; AL+hErHM6rRRhctIe4kK8iyVHcYVvEyjUQ8HvgUFYcJFBLB60l7Cwv810BNKQYy6Ck7GXgSKDXykP43b/2J//ho=@vger.kernel.org
X-Gm-Message-State: APuU4Z9s/bV1JxEZZ3xV3M58FQgJrr8Pa+JG5nCmyBRXzBn4D8TvTRe5
	DkWZLwmsqXhzwq45GLxlzmGQ7C/OMmXE+2mFAqUsfRT6EGZ7nt4pDRP6BOzWv0fXPUs=
X-Gm-Gg: AZFdTZez5tNksrEoQneE9JPSpxx4UdDNl08MgrB2FBwhQGOZuxDMXeIO7AENgy8kvyA
	dznt5hAJzeoJ6Jsfdmp8Crwu1RKQU96tjR77htmGQu8cdN1cICrj9AJohwFzxwW6JyhzMmLcBZu
	b1OcaN4w9y9Hu+rf4PxsF+1akHFSJ4OndKIR1jSUpRSalK1AmZ138F0tc+p1p5gatqxXC3hVzQr
	wU1Yyf+E4enZDEYd51WTv6MNWDlwmoqhGBodDx1cyZI21nrpjnAqY2QE1lQ8HRGg+pz42Gd+eEZ
	elpj/fTvX0MLX7YjH7DRYtLeEyFH1qk6f3kSlZXBRGHfdrNryBZFz5tcxvN+tnZBSVtsRPsriGz
	D0b/UgKsnfWo1MprU/bBeW5T1tfoJqBMDZJg3p93VpgVsKaBOFerf1mTQyQYL/jhiagKgBVB2GI
	bvebAaLUE71Q6vrXUuhUYciaq+OPV9uMkOdF8j5TVo0iwLhNNdobyH+7sbWN+pZpZTInsJuheB5
	3QknpAAvtP4Wp14hdfMA90lbzgdUw6bmxcqTwR2BIhCTsprbRwCm6zyb9b7qFEsaOgCkp1oyYrn
	1aZEJDr4YbInUq3EvQW4VvXGpI0iAwPWKfLhQSeoGMSQ2mBXaIbEeYdhXfSPrddysAvOtcDnQC4
	3+7IJzZEv
X-Received: by 2002:a05:600c:19d4:b0:4a1:f377:5c6c with SMTP id 5b1f17b1804b1-4bb8880ac6amr847320505e9.10.1796293481565;
        Thu, 03 Dec 2026 02:24:41 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm86286428f8f.20.2026.12.03.02.24.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:24:41 -0800 (PST)
Message-ID: <117cc2e9-41d6-4dbb-a6f5-83ca8797a24c@linaro.org>
Date: Thu, 3 Dec 2026 11:24:40 +0100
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
Subject: Re: [PATCH] drm/panel: chipone-icna35xx: select the DSC helper
To: Pengpeng Hou <hppiscas@163.com>
Cc: jesszhan0024@gmail.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261130123707.73098-1-hppiscas@163.com>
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
In-Reply-To: <20261130123707.73098-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 13:37, Pengpeng Hou wrote:
> The ICNA35XX panel initialization sequences call
> drm_dsc_pps_payload_pack(), but DRM_PANEL_CHIPONE_ICNA35XX selects
> only DRM_DISPLAY_HELPER, not its DSC component. The panel fails to
> link if no other driver enables the DSC helper.
> 
> Select DRM_DISPLAY_DSC_HELPER in addition to the existing display
> helper.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: f747473a838e ("drm/panel: Add panel driver for Chipone ICNA35XX based panels")
> Link: https://www.mail-archive.com/dri-devel@lists.freedesktop.org/msg611517.html
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
> 
>   drivers/gpu/drm/panel/Kconfig | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
> index 7a520b4..4be87f2 100644
> --- a/drivers/gpu/drm/panel/Kconfig
> +++ b/drivers/gpu/drm/panel/Kconfig
> @@ -122,6 +122,7 @@ config DRM_PANEL_CHIPONE_ICNA35XX
>   	depends on DRM_MIPI_DSI
>   	depends on BACKLIGHT_CLASS_DEVICE
>   	select DRM_DISPLAY_HELPER
> +	select DRM_DISPLAY_DSC_HELPER
>   	help
>   	  Say Y here if you want to enable support for the panels built
>   	  around the Chipone ICNA3512 and ICNA3520 display controllers,
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
