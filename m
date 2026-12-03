Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293595;
	b=hEPWDJDojga6zVFmKv0tSXBexAz5cMVOq4IknlKxYhT+GPf2cMnq5INbj2hdB9UDReFH
	 GT3ZIrc0W6ng7Vv7kYmykkL8gH3vPRndcsBEvEfZbQg3B8vM4Rfn9x/Jzyq0xF+5yISXs
	 tMrt/O6fR38slTsNGOG3WzK83v70i3edWTozXVerzsp33rueKHBfetKN83ARP01WQS/rU
	 LcZbSfE8Cdh6g7Apak1ZhWQdC3diRVoWvAX0LmrYXP72tKyijBQLYddCb1A38fprqfhSa
	 vpyRLvq8noC/S9S25+fDXP6HcDA0rQ7rwNz4hD8GXSaLW7G+3GJWMTJZrbecqaL+/8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jAFh9Bu9Rx+XF+x8ZkSSj5E15xnh/7voHWp5QC+a/pA=;
	b=q9a7v2oozMRLESssHwRxPcl0h0Su+ay22P6mtUKUVhxHZoSu+hAZM4qPbSciOWz9fO3X
	 81nilFJsig+aMgX5HusFWp17a0mTbQoXxd19M27sHiHxvDndSBtE21oNfmi+GH0L/Ghs/
	 qibGSqV/vQgT30a/X3sAI//cwhGNYZfeGwtcN+wWh7F0BgLbrbr4dtHj0xb5ufYx/eddl
	 kjp0SVe77uPmz1wU0qnb++tvCmiiwo69FAAkkLSzaW+PqUNjLOrcVbXTRprvOQWgahnqZ
	 ZrJCzbKgp/mmwuQl4G+B6VnQaqNwR/j22draY46RBLLVeUCAJ+/bk5513x1QyhhISLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Fw8ePDGJ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BDF606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BDF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Fw8ePDGJ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so112176665e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293593; x=1796898393; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jAFh9Bu9Rx+XF+x8ZkSSj5E15xnh/7voHWp5QC+a/pA=;
        b=Fw8ePDGJoqYrfZlVKyRZNVvjhQ8qypIBcHPnvM5w+afUc34VV8nyCVyJ1f1AFfuEws
         SYpbFMxhOatpI6RwLUUllyzjhxYWuSbSBFGgdsWSn967FTqAyPLDJJTbOIbcuyodafqn
         dXlAyKSRr/oeKMcn5QOV9CRiKVhRKF5MWspU97C37G75S5rT1EJwy8yohlGbGCK28XLd
         to9Qcxj+MY6gFOfk+ofd1OdaaSUHKYWDrvlWbZf8bPc3akTJjaIjrwQi/sUdBwmpIPKj
         d4z6WFd1L++52g/1H7Ynnc4EMiKOOxX8tDKwuZ52eCLVYghXwOq7dGodidMTuSo/6mZ5
         pJEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293593; x=1796898393;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jAFh9Bu9Rx+XF+x8ZkSSj5E15xnh/7voHWp5QC+a/pA=;
        b=v4r7ZZMa7QODV7u/19YsiBBK5ZcPCiTMHjhzmBH2Ugveg9XgNN7DYd3b0WTq5z22q+
         2UjyGRyUldTT5d+6KayxUvAqwBmJH//w1bCcqvvEW/g6tveh99tXCnbLPlkrKx8X6E/B
         Wb1SkWyzGkrxG7jMi+W9PqBPyFZhZ/1GaB3WvN/pTxAXRfsFKkvXw1eccL0F0PiERpcT
         ULMYxRdfKjvaFzrdd8BKhqjKG1E0sAZeSCsvpfcfJCk8HY/Y/Uv4UcOQn4+OuKceK7ZO
         I8q6x/3TE9sgmLmUBRMUlg67QPlIJq/dEhfB2Qp5xCg23Ja2TMC2embR2pL+c7CAqpFY
         y+FQ==
X-Forwarded-Encrypted: i=1; AL+hErHltjzOWWT0b5bdl1YcGC/EWZnrU5BDHfLIkXrTUr938RZQYIqCdYceYzNTPg4bCVUSEToFT+LkvN+la8M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+i5T+Mk5DDQfLxCVzrgmLgL5xYz3C4MncYy9D9hhoHrQ+7nyNP
	ypYtIhE4PGOagFic3p7aKreynRFSBIlyFOKKwA5mLK84KBQ7vIkhp5i/gPqplKXqRe8=
X-Gm-Gg: AZFdTZeaYfMNDOdWuTiF3RO0gM1rhPMPQJkEly/vBrBHYshijFD5D0ozdhMrNaom0bn
	u6kj3gxVidru07qWhrC9htuf7Lfyct//+ghKODgU8V1ceydLLF/X3q1liTUEtpovIia8H7ztpPX
	1JXRM6zK0xss9h6upWsgkMQYpKT1TZ5cZp0hT386uavRfBI8lOd6foyGPMFFUqcSJba0zmSgDQP
	3u8m/GrRjw2iJgzdXmOiGzta7oNDvMBHqjdhS/SVCOu7SdKfv1FR/+3txpCGICbKrxC3HCyj5cZ
	bZplwOq8w/cvjEv6x19/tQQ0ivzmTgCII7KcoClTltWoo2WGjDX2rg2Hd43nuPIRnz2jCR6jYU/
	OpoeWM0avAXqh9pXJC16yav3pbQB1zG/CYtEEPr+EZnJmc/h6gdFWBQ61908SpVaZi4PxoBU/UF
	ySAl2alWG0M+ALCGxda94HcIRyd7xsWcM7Fm9uPPTeB50YtHY0l1CyzCkUAwfVBpFxXj3gxhP5d
	+8Cy+Mje8xeEzqat/Q9xqxPIR/RbMe1lP6PykZ15r8fqyPGDqvoObCOPECjHLPcmQ5S6fbvw6d2
	zBIbxJN2lQcnn5WM2BC3DBiCRlS2vdyzDbLIqvmY2ZQuva1n1OG3gjjP+4xYQqPJZ/EzrpkZd+4
	0tuJQ7mYSNw2LEw4UvuLjpfElkMTr
X-Received: by 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bb888120famr864914565e9.16.1796293593354;
        Thu, 03 Dec 2026 02:26:33 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm69923598f8f.45.2026.12.03.02.26.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:26:32 -0800 (PST)
Message-ID: <d1b966ae-3439-4fbb-bd27-c3af0d6af89a@linaro.org>
Date: Thu, 3 Dec 2026 11:26:31 +0100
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
Subject: Re: [PATCH 3/5] drm/panel: s6e88a0-ams452ef01: set prepare_prev_first
To: Vladimir Bely <vlwwwwww@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Stephan Gerhold <stephan@gerhold.net>, Michael Srba
 <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
 <20261129130026.581466-4-vlwwwwww@gmail.com>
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
In-Reply-To: <20261129130026.581466-4-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/29/26 14:00, Vladimir Bely wrote:
> From: Stephan Gerhold <stephan@gerhold.net>
> 
> This is needed to be able to send DSI commands when DRM_PANEL_BRIDGE is
> used, because otherwise the DSI host is powered up after the panel
> pre_enable() hook is called.
> 
> Signed-off-by: Stephan Gerhold <stephan@gerhold.net>
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>   drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> index 2178e03e4..a4063a5af 100644
> --- a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> +++ b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> @@ -195,6 +195,7 @@ static int s6e88a0_ams452ef01_probe(struct mipi_dsi_device *dsi)
>   	dsi->lanes = 2;
>   	dsi->format = MIPI_DSI_FMT_RGB888;
>   	dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST;
> +	ctx->panel.prepare_prev_first = true;
>   
>   	ret = devm_drm_panel_add(dev, &ctx->panel);
>   	if (ret)

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
