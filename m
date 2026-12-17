Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496730;
	b=YPPxs3T4uYo2TuKdmH8SoxoydrItAU50uv5S/97KNCxFsYmLIk4Mw6oyLgd+4pKYnEQa
	 /5TFW61mWJftOtxe4e/8Gp1wwedDTK6hW9ZXy6WCg0kieTOWK8usulymvpv3/lkZlMKe4
	 thBb2gLVTZ0V9+qBZBtIvyRC2Zj9daTAusm/L/wpwouS966ovkOUDdtJjA+9eCwaOdj6N
	 5b96NHrvCuf8+GFUZ7JupYipjQIxsq9jU+jqkyjpGNR6PbEKaAlnBRJsMNz9EHzlC6zIK
	 GhFhDebY8Kt75V7fYoRWjAwrkhEcuCT/qxRG8fgr/gmatCUEVxh/+9d3g+D0JLq2AxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=3TKClrrH95oKF9Xf8agrRqoC3x4HGCD/2+OiJQ3Xvg0=;
	b=lD2smVyTfIdBsv+52lajxqAkmSiFa08OohxCVdsKGGCZ2QKVm9ghzY/mgjFlXlRYKC6t
	 Oun3o+qdOByHhLV9du+xIEh1kDJB0KBOVZ9ZhsawvK0WTg4GPpGUa0409Mhs1+umlG9Gg
	 mwbFwqKtKc520RfrjMkq57M1AHQ0sgoZTHxmmWOIlNZFjGHw//mEGgRDQMdWs4zcmRoHr
	 8C6mc2HhpR1gtTC+bfjV8+v1MNDjsfhbvWbdETvkfRtGAqXfrtxcx/y6i7bq9OWXBbfkS
	 NvhEnnWheOVMW6un4FyKKtU9RhJF4HaoFBdFRrxIlTR13swHElzIfWfs2NuIrsRcDkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=G70wxiOO;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821BF606A690
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821BF606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=G70wxiOO
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e47347279so308818f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797496727; x=1798101527; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3TKClrrH95oKF9Xf8agrRqoC3x4HGCD/2+OiJQ3Xvg0=;
        b=G70wxiOOTV7gHczOFUeryT6wL2OYTcx/fK41cMD4SXf2YN62vFz7SRwL55NqzoVfrd
         E4DDmKZ2ffNvBxpDlXSUrBwTf6iRXY8GkX0ywOfRNqkQDlD9NwvajC0+KKlCA9pv1y/K
         9S94RHMleHF79jluVwM5XvrXUQd5AaZVNSK/bvZETsUwfbUuXWF0tjMNj0RA299IChSj
         4LNT1ykgWIQe2XJ8HNtJTIG/MgSSMN9SQ7GWy35f2mesAAFIuwuZ8IB84xHjFsHXZ0uD
         EQWfGS46WmnuOUcDXy25/1KIhvbeRHu/GFehWNG4VEDB/ldPVAa1wmsKkQiEHwX7OV4Y
         PpTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496727; x=1798101527;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3TKClrrH95oKF9Xf8agrRqoC3x4HGCD/2+OiJQ3Xvg0=;
        b=QRNFyxfsQPDRA4EYixHvj2wrht5Dxpa0jK7Wn5BrXcC0M4x+OzOQpHOcVm4aIQZbOI
         m9eq8HlMEfHqoR1VvLW/XOsGIYR/WhdrGO91WW10d+QYYZL7WoJQXrtN8WEkO1HL2xwO
         9oNK2zl2g//qMmazKGU8yjW8+sg4XBGpzpRJBCakW/mVTY3IaMGdAzdm4jANOQ5dwr3z
         pgd3HrkxGNaKwY4kaea0hg+vJOd9dwR5hh2I1uTF/uD04IWbrGEbPK1vcnjHPRzQu3Gp
         AcR0CFooAZabbeXcLMUnqTORlaZQI7PvAzvqhR6lWkFRkVkJ33q+li2XceAk2/0o6E0w
         WQTA==
X-Forwarded-Encrypted: i=1; AL+hErFKEB+wWJK4DPS3jVUhoRqrGIIuSCi7mJWjQ7JPtwlfOP5dd7WD8U9kw6J9lnadvfQVm8fOHlEOrZ+3B0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnNtZJAim26dJTaBWDdynkpLYuK/7B08WCT7ARwX2m2GPuMehD
	pi5Xy0DiM5I9dvRimHy03Y/mFV4yEAid9wPiFExGA0x99BlzZ+DzurMkxzVy528xhtg=
X-Gm-Gg: AZFdTZdd2nkQBFBS5eb2O8hCsd55F3pEFBTv3ORiVGTU6cwUfHjPoHkmiVCQzk0G9TD
	E0EZgjwM58TdAUjSE4t5+p+SbiGwHH4lFbXzB50UCvAfzSMTcy1w45un2DcviJQTEfK8dsI0VC7
	Av/Kt6nUpkCH93p/ReiKswUa/0fnUTu2bSIuTeQGi2u4tLWmvbpiUZWa+3/oOmFRuI9u6aaTHxV
	a9W+X7tfxS+CYG8zqSqHflvcRfS9+ONM08IBeTFlVi5ksr2/H3sxkFJfkHShqtR45jFPklyrVBk
	1mmZ5O+YeSjza0rsuVOK5W/s+ZVMyHd2ups8zuflRwX+Nwql/JkKXLm3CxD8dQLlqCXsMhzGUOF
	fndBUA9wwNwnM5+DsIMxOhrJJUDbmgLnnF1lf4IyOrUoFN/6ZkYpJSbwwLEyg+qPurlb8TCm6kb
	2zBQSDrqgwR8glaFxcFK+GDruXAfmYYl7bwOc226T1anaKD9yYX4AgJE2RKjryV/qquPbNdq06b
	X+dPe1L994LNzbx6BKm1aHTe5Hbn/ZiSkoZEvtZZZWmB7wWkzRMwOAtUEtXitWFv1dy2Y8uBIhI
	wdMszOqIhPfmYa8ehpmZY5VQyY7dKQaxqtV3j5mu750r3Q24aMBwMLXf9p3diw2/+lzgs6k+YL7
	QWdzdp3aJiCfLIU/l11s4Lz+o3CfEKQ==
X-Received: by 2002:a5d:5f46:0:b0:4eb:b329:ea72 with SMTP id ffacd0b85a97d-4ec1cfe4c44mr2231731f8f.21.1797496726379;
        Thu, 17 Dec 2026 00:38:46 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec1eaea34bsm2655406f8f.21.2026.12.17.00.38.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:38:46 -0800 (PST)
Message-ID: <06fc090f-db11-4ce3-aca2-430a9131bcc4@linaro.org>
Date: Thu, 17 Dec 2026 09:38:44 +0100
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
Subject: Re: [PATCH v2 08/11] drm/panel: drop the orientation workaround from
 get_modes()
To: dmitry.baryshkov@oss.qualcomm.com, Andrzej Hajda
 <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>,
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>,
 Yannick Fertre <yannick.fertre@foss.st.com>,
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Philippe Cornu <philippe.cornu@foss.st.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>,
 =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>,
 Purism Kernel Team <kernel@puri.sm>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev,
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>,
 Linus Walleij <linusw@kernel.org>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-8-10f900a0d5c8@oss.qualcomm.com>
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
In-Reply-To: <20261216-drm-panel-orientation-v2-8-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 15:47, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Setting the orientation from get_modes() was a stopgap for the display
> drivers not calling drm_connector_set_orientation_from_panel(). It is
> also too late: by then the connector is registered and the property can
> no longer be attached properly.
> 
> drm_bridge_connector and the panel bridge set the orientation on their
> own, and the drivers using a panel directly do it when creating the
> connector now. The exceptions are sun6i_mipi_dsi, sti_dvo and the Tegra
> DSI, which get the panel only after the DRM device has been registered.
> That is a problem of these host drivers, not of the panels: at that
> point it is too late to attach the orientation property to the
> connector, whoever does it. None of the in-tree boards using these hosts
> has a rotated panel. Boards with rotated DSI panels on sun6i_mipi_dsi
> are on their way (Miyoo PocketGo S30, Miyoo A30). Romain Tisserand is
> reworking the sun6i_mipi_dsi driver to handle panel orientation.
> 
> Acked-by: Linus Walleij <linusw@kernel.org>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/panel/panel-boe-th101mb31ig002-28a.c | 6 ------
>   drivers/gpu/drm/panel/panel-boe-tv101wum-nl6.c       | 6 ------
>   drivers/gpu/drm/panel/panel-edp.c                    | 6 ------
>   drivers/gpu/drm/panel/panel-ilitek-ili9881c.c        | 6 ------
>   drivers/gpu/drm/panel/panel-lvds.c                   | 6 ------
>   drivers/gpu/drm/panel/panel-simple.c                 | 6 ------
>   drivers/gpu/drm/panel/panel-sitronix-st7701.c        | 6 ------
>   drivers/gpu/drm/panel/panel-sitronix-st7789v.c       | 6 ------
>   8 files changed, 48 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-boe-th101mb31ig002-28a.c b/drivers/gpu/drm/panel/panel-boe-th101mb31ig002-28a.c
> index c5f18e310b43..4c6813d68e0d 100644
> --- a/drivers/gpu/drm/panel/panel-boe-th101mb31ig002-28a.c
> +++ b/drivers/gpu/drm/panel/panel-boe-th101mb31ig002-28a.c
> @@ -318,12 +318,6 @@ static int boe_th101mb31ig002_get_modes(struct drm_panel *panel,
>   	const struct drm_display_mode *desc_mode = ctx->desc->modes;
>   
>   	connector->display_info.bpc = 8;
> -	/*
> -	 * TODO: Remove once all drm drivers call
> -	 * drm_connector_set_orientation_from_panel()
> -	 */
> -	drm_connector_set_panel_orientation(connector, ctx->orientation);
> -
>   	return drm_connector_helper_get_modes_fixed(connector, desc_mode);
>   }
>   
> diff --git a/drivers/gpu/drm/panel/panel-boe-tv101wum-nl6.c b/drivers/gpu/drm/panel/panel-boe-tv101wum-nl6.c
> index cf9f15fae272..6a16bc21f53d 100644
> --- a/drivers/gpu/drm/panel/panel-boe-tv101wum-nl6.c
> +++ b/drivers/gpu/drm/panel/panel-boe-tv101wum-nl6.c
> @@ -1666,12 +1666,6 @@ static int boe_panel_get_modes(struct drm_panel *panel,
>   	connector->display_info.width_mm = boe->desc->size.width_mm;
>   	connector->display_info.height_mm = boe->desc->size.height_mm;
>   	connector->display_info.bpc = boe->desc->bpc;
> -	/*
> -	 * TODO: Remove once all drm drivers call
> -	 * drm_connector_set_orientation_from_panel()
> -	 */
> -	drm_connector_set_panel_orientation(connector, boe->orientation);
> -
>   	return 1;
>   }
>   
> diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
> index 66bef06f2c5e..cf857b6a31f1 100644
> --- a/drivers/gpu/drm/panel/panel-edp.c
> +++ b/drivers/gpu/drm/panel/panel-edp.c
> @@ -637,12 +637,6 @@ static int panel_edp_get_modes(struct drm_panel *panel,
>   	else if (!num)
>   		dev_warn(p->base.dev, "No display modes\n");
>   
> -	/*
> -	 * TODO: Remove once all drm drivers call
> -	 * drm_connector_set_orientation_from_panel()
> -	 */
> -	drm_connector_set_panel_orientation(connector, p->orientation);
> -
>   	return num;
>   }
>   
> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
> index 0854c4cf7ebd..d026e3a2234e 100644
> --- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
> @@ -2938,12 +2938,6 @@ static int ili9881c_get_modes(struct drm_panel *panel,
>   	else
>   		connector->display_info.subpixel_order = SubPixelHorizontalRGB;
>   
> -	/*
> -	 * TODO: Remove once all drm drivers call
> -	 * drm_connector_set_orientation_from_panel()
> -	 */
> -	drm_connector_set_panel_orientation(connector, ctx->orientation);
> -
>   	return 1;
>   }
>   
> diff --git a/drivers/gpu/drm/panel/panel-lvds.c b/drivers/gpu/drm/panel/panel-lvds.c
> index 37f7498449ec..92d397b131ba 100644
> --- a/drivers/gpu/drm/panel/panel-lvds.c
> +++ b/drivers/gpu/drm/panel/panel-lvds.c
> @@ -98,12 +98,6 @@ static int panel_lvds_get_modes(struct drm_panel *panel,
>   					 &lvds->bus_format, 1);
>   	connector->display_info.bus_flags = lvds->bus_flags;
>   
> -	/*
> -	 * TODO: Remove once all drm drivers call
> -	 * drm_connector_set_orientation_from_panel()
> -	 */
> -	drm_connector_set_panel_orientation(connector, lvds->orientation);
> -
>   	return 1;
>   }
>   
> diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
> index 4455de340c34..09ecc9e47f0e 100644
> --- a/drivers/gpu/drm/panel/panel-simple.c
> +++ b/drivers/gpu/drm/panel/panel-simple.c
> @@ -390,12 +390,6 @@ static int panel_simple_get_modes(struct drm_panel *panel,
>   	/* add hard-coded panel modes */
>   	num += panel_simple_get_non_edid_modes(p, connector);
>   
> -	/*
> -	 * TODO: Remove once all drm drivers call
> -	 * drm_connector_set_orientation_from_panel()
> -	 */
> -	drm_connector_set_panel_orientation(connector, p->orientation);
> -
>   	return num;
>   }
>   
> diff --git a/drivers/gpu/drm/panel/panel-sitronix-st7701.c b/drivers/gpu/drm/panel/panel-sitronix-st7701.c
> index 31c56eadda12..651710f6a89f 100644
> --- a/drivers/gpu/drm/panel/panel-sitronix-st7701.c
> +++ b/drivers/gpu/drm/panel/panel-sitronix-st7701.c
> @@ -635,12 +635,6 @@ static int st7701_get_modes(struct drm_panel *panel,
>   	connector->display_info.width_mm = desc_mode->width_mm;
>   	connector->display_info.height_mm = desc_mode->height_mm;
>   
> -	/*
> -	 * TODO: Remove once all drm drivers call
> -	 * drm_connector_set_orientation_from_panel()
> -	 */
> -	drm_connector_set_panel_orientation(connector, st7701->orientation);
> -
>   	return 1;
>   }
>   
> diff --git a/drivers/gpu/drm/panel/panel-sitronix-st7789v.c b/drivers/gpu/drm/panel/panel-sitronix-st7789v.c
> index da6ed31d151e..4d28efeafd64 100644
> --- a/drivers/gpu/drm/panel/panel-sitronix-st7789v.c
> +++ b/drivers/gpu/drm/panel/panel-sitronix-st7789v.c
> @@ -361,12 +361,6 @@ static int st7789v_get_modes(struct drm_panel *panel,
>   	drm_display_info_set_bus_formats(&connector->display_info,
>   					 &ctx->info->bus_format, 1);
>   
> -	/*
> -	 * TODO: Remove once all drm drivers call
> -	 * drm_connector_set_orientation_from_panel()
> -	 */
> -	drm_connector_set_panel_orientation(connector, ctx->orientation);
> -
>   	return 1;
>   }
>   
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
