Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496777;
	b=iHLzVWvXW+BfA6ezpY0qmmUFr73ofQ7MCIUelMvKliV61cRHkN0DjAUJu7zNbxvEIw34
	 4RjlHjTiWEcPQwsRftE+ZmDn8zGF3y2+XK7a7VoXb1RH6k9rjQSuD3LcZmgfBgTgdWJG9
	 oZ0A/oVO+TdRjB9yNWHvNI9DknCFzsAcK8FS/P6c1SBOUd3tvnKIyly79IUHBo9GCcUUw
	 ETxlSj5f/mXdVTOuu+dVtmIGusa4rKqpVOJJHs2gE1rzjU5x/MV+NO1aj2/3lVtdg6I//
	 tgEPOu6mOobi6d/qe1S6BD1T9ZXOXI2XY7q/aaTTb/mh8DEmNjK0csaHqzUzGI+oY7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=H/R0vr4z5Xjw71ixMuj33kBb06XNKkq4o1fXVQSx9Cw=;
	b=5RginyFWv8ODDsp/gGSqDTAOY6MC6QpNi2JN7nKcoJFK+H0kLPSLCtkEJ5iM9tZHyqDW
	 uw0VO7qD+mA731CpTpNsPw9Z7PD1VBx+TqiPLGkIDs+HYJfkdCUkDzhhvW6CiIFIezo22
	 84jvdF/QMiaRo3EaXYZMMlZKGQDb8GnFeOc3W+4+TGLAWpJV9W72I2EWiVXHOgbGDtXRu
	 2LTfAP/bzMpqCpxSnw/OUQQ0Bgp16saJ1aZ/W+Ieg/7Q6VZEkof765vtRKhV1ahE7BKv3
	 292Fs4NojwuqD8jqVw7GnYAyePKR+59Lao/k4Ni58M5PWFsoV4ejSfTgryCwOUMyrRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FjEdmmk6;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565F5606A6AC
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 565F5606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FjEdmmk6
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so4538465e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797496772; x=1798101572; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H/R0vr4z5Xjw71ixMuj33kBb06XNKkq4o1fXVQSx9Cw=;
        b=FjEdmmk6Bu7/fkEGh2QRBt41h32GIzVVv3HwTN61jbyGQ0bITv55opxbFQxxtTph2K
         Ce5BsfrVvr9i7zKxGBDg7hCRZgVKGDuKHMyQuH/3GfF8S/mQm0wVKz5IG35EQ3mGQGlg
         4iusbM+WcHs9OZgLp5bqj3RAJTA7y3hXsPUNlZ4koryYYe5MWolqe3F7O8y+hME+zafs
         jxo+mpKBV/FrovovJi8M2U7f+Ux2XMjm8DB+zsgd/bnto4DQXkpcWlXysns0o19IiFUb
         4qne07aPQmeUdg3c2XGsbh0/M/L9SN21DZam1rjaE2KyhAj+0hd/2U6UlcJ/uNEWS/8A
         ZRRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496772; x=1798101572;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H/R0vr4z5Xjw71ixMuj33kBb06XNKkq4o1fXVQSx9Cw=;
        b=NCTh4rdycCN0sgR1WYftycMChA4RLI075p3yOa3+xWFmLjP/Vq4fKIcTuOYJ+3qPOU
         b87LYCuDR3XdE6c9PkM6TVgWKxD8l7qXNOLSwazk878wTUvyQkX8Eoxz4vLkPUMKj+qI
         XExQ9ZBMcNyHrZNTVwLBVGUZCF2Jl6pNH/BaKd9HVjGxjZ8Osj0sCmVg0aNCi+o7N4yP
         mlsyOfkZZvvtG8QVN7sQtJpQ/qX+CGnhKR2cGuMg5c7mkITpT8bhEjNAKQdjAvonXO5C
         VRcGlkSSJoNFhuvK9WTu9be07WZprAC1SggSX8rVXNnGyxc8wog5sjMDu4o7oMcL/UFx
         NxBQ==
X-Forwarded-Encrypted: i=1; AL+hErG2C4y1vf9URMBEYYxYrEmdOcIGbt/qv5Ju4gCs0W+ssvFCiCIo7cKhSMLUl2TzbIsN77iLe6R+J1gIh+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGEvzwmNC5zlGqElhsf+rSBsL0KV3of4Pg+g14SoTD7f5hLmT+
	j1PjgCITFuI+AUElhLJylt4Aj4dDkWLTUqNRVrCatx3H3k4nbdqTe/63xUfQe0rdrV0=
X-Gm-Gg: AZFdTZecHPlbgg9CvZBdVLFDDbV9H0kDDBjrrc5sApzoliIrkrhK95tULi8+aTF8U8A
	jHTDlQBbSXhQG7ri2qI7ykTQ42gixH/QsHRyKALcyXBpA9KM3uIcaoF16ixy9WlWup+0E+1YLTm
	KaF4vjxIwgpfiwgZMaVOxwHaVTcrK18LwdiG5dMydIQhqrzmbsNeH8U3tvswz5RXmBMEWRkx8dy
	ARZ5raCywLiGTouDowEYVS7uFKqVFM8Z2tVX60JxA3+JMSx95yqVfiWXl7/b3lSEJws4dAgk5ad
	AQNMxOgra0t2sOqwYlxTOusOLRxeVshjywT2c/UoiQcgNPTRf0KGeHHoNhncT0bdmLuJtA7KWyr
	GtyJ1myG2IxUPmv7N9sMZBDk0cjTt7yKQ/gzUqdk9Nu9ETFg8nMKgnqxnU+dMclmtIMt+oyDX89
	WLSbic9UeeXxA/Nhi2CQmi7MyRQgGoGTuaIQ0cFa7N5kt88TxE7GMRQnhVtecXjnRIJRit8e6Ia
	C6E5kWHOD597zt1Ty6A94Ug0pRxDz2yZ+942cUPd2OYPgr0c1OfMKeGDNRWF67GgXF4Mserk7e3
	63ibqXbDIJPCBh5t6z9s1KcujqxfuGFLtRpyZ68q7n0tg4KD5GYKxOUqtGpF4y/LUnng5CFmf6z
	FbqXxnntXWA2zZsf29snPmrFAu9yYwQ==
X-Received: by 2002:a05:600c:c173:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bd9e0b40c4mr16058135e9.7.1797496771905;
        Thu, 17 Dec 2026 00:39:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm246423715e9.2.2026.12.17.00.39.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:39:31 -0800 (PST)
Message-ID: <13530f6d-3f91-4ba5-be77-a64ac7d18957@linaro.org>
Date: Thu, 17 Dec 2026 09:39:29 +0100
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
Subject: Re: [PATCH v2 11/11] drm/panel: remove the get_orientation() callback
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
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-11-10f900a0d5c8@oss.qualcomm.com>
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
In-Reply-To: <20261216-drm-panel-orientation-v2-11-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 15:47, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> All implementations were copies of the code that lives in the panel core
> now, and none is left.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/drm_connector.c | 9 +++------
>   include/drm/drm_panel.h         | 9 ---------
>   2 files changed, 3 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
> index 91a0d4ad409f..39655dc4a4ba 100644
> --- a/drivers/gpu/drm/drm_connector.c
> +++ b/drivers/gpu/drm/drm_connector.c
> @@ -3387,13 +3387,12 @@ EXPORT_SYMBOL(drm_connector_set_panel_orientation_with_quirk);
>   
>   /**
>    * drm_connector_set_orientation_from_panel -
> - *	set the connector's panel_orientation from panel's callback.
> + *	set the connector's panel_orientation from the panel.
>    * @connector: connector for which to init the panel-orientation property.
>    * @panel: panel that can provide orientation information.
>    *
>    * Drm drivers should call this function before drm_dev_register().
> - * Orientation is obtained from panel's .get_orientation() callback, falling
> - * back to &drm_panel.orientation if the panel doesn't implement it.
> + * Orientation is obtained from &drm_panel.orientation.
>    *
>    * Returns:
>    * Zero on success, negative errno on failure.
> @@ -3404,9 +3403,7 @@ int drm_connector_set_orientation_from_panel(
>   {
>   	enum drm_panel_orientation orientation;
>   
> -	if (panel && panel->funcs && panel->funcs->get_orientation)
> -		orientation = panel->funcs->get_orientation(panel);
> -	else if (panel)
> +	if (panel)
>   		orientation = panel->orientation;
>   	else
>   		orientation = DRM_MODE_PANEL_ORIENTATION_UNKNOWN;
> diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
> index 23170f806ded..0e208a68d056 100644
> --- a/include/drm/drm_panel.h
> +++ b/include/drm/drm_panel.h
> @@ -121,15 +121,6 @@ struct drm_panel_funcs {
>   	int (*get_modes)(struct drm_panel *panel,
>   			 struct drm_connector *connector);
>   
> -	/**
> -	 * @get_orientation:
> -	 *
> -	 * Return the panel orientation set by device tree or EDID.
> -	 *
> -	 * This function is optional.
> -	 */
> -	enum drm_panel_orientation (*get_orientation)(struct drm_panel *panel);
> -
>   	/**
>   	 * @debugfs_init:
>   	 *
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
