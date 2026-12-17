Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496791;
	b=TcVbfmSrKPl285C8WBqbYShQ9n4ZAOHzxNCb+iKkC8O3sAwdCL3axjnOqV67g8uA5qNW
	 rj9ONd+diBc9V6D2ubpXgZ+ABGf17+FMX7pkzH2LLHSwqMNudcCwt0VQo6U0ZXOjEW8+u
	 GooLbWD8JXDrwa4ShKQvvOLg3O4hI///mcoqAzmR+vC+Hn68XP8O6z8GD60HfNBSGGlTg
	 UvxrizqgiUKl+avPaNjy2osYj2ofrecD+25L+/PC6r3ld4Yy6EXgix8KDOtCpYnszZ7Up
	 WvvO6RITRV+teeSvla6/Ul0Q8im8Dfii49zBApksqYDt6FKc+uUfX2CYfxutPV3s8+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XTVEp3k7zC7lq1NHo1ktrl07AORi4/fe78vZp89DMTs=;
	b=sXdIs9Lj2xEU0uDO01juxshMaDShyTN0l4cS3z4w/CxhMjqE+qIwaUgtUO/RxbFGaqjA
	 sjDCPVfAcxcYc9q2EjO8Ugz91tNX9X3P9WwuH3v9aglXXydXxySbOLmwPz7DPBaWKTMw+
	 m6iz2MTGM7JkdPxbzH7G+/Dw11HzrsYlNBYhwytF61f36VFjhk/gYGoMn2AsC1AMbRMVr
	 0tsnpfPZIwXBQ0Sde4lM4/LJJR7m5MbBGzrHeux4tVFxJkVWjSqpMDDLRxOhbcjq5jA4s
	 pXMg0C0ETy9jqiJ8NYJD6w/TOAdZY8FyM/donQi4jHXbBfm6IRslyc8mpQyDxZ13rOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gvBRX09h;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B4D606A687
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B4D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gvBRX09h
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-49d05d51553so3088305e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797496783; x=1798101583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTVEp3k7zC7lq1NHo1ktrl07AORi4/fe78vZp89DMTs=;
        b=gvBRX09h1c6dUuAq/NcdPaqqJrPEK8WsjcECCc66X2OyVPMNYmiTSDGaooAv5oxEsJ
         ysfifQHEU33dtb9Ydb6/48mLyWrIy7OqVpUrPvWPPfpYRA/2zLxmflqzYO0XWtQTN/KY
         9GmJ2UMCrj8vHWaO7CQpORhOz+ECxV6rX0tPXAk5xyZXBySOA1jYvwHhu3nJyOXLAkuV
         7+8AXz91yg4bnhsrHN2B44Y4qt1yBXD7pbjFI/jKYL7pzFsbyB9V2G69Znwl50/qGloa
         oe51kS5gslq64ixfJbX4suhnYTMCoyVONWBMfgwYJAG9EcSV5LFP2jUMVvJP3j2TegTP
         oZrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496783; x=1798101583;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XTVEp3k7zC7lq1NHo1ktrl07AORi4/fe78vZp89DMTs=;
        b=pVQG2fqe9XsqyWbcPP0+ZuHUE+jA/6Quqn16jSptT5YzZbzIYp/KPFtq9fDGraUBcv
         dm5FGZIIo4D107YVxHdhLVtgBpacguQDL/Wo2cmwEbAO8U+rOuMj2FWZlE70n1+eL+c8
         GQ6BxX0PaeKelFmIS7FEWdxeTE746yWP5KdtuL0aq6j3Vx1yC/Dsn57J0j9iYUyvanVR
         EkncErtxfL/05PRIqAnlm7FfDMRrcbKsexd7UgBWF5a04H7HEaEWypjdBnY9GxU84y43
         9/ertM/R7C4nb9zA9VmE6uakaJATxzSHeN7dJQ4myx8KaQ7SE7tJApfrnSztesQAHt/A
         Jzmw==
X-Forwarded-Encrypted: i=1; AL+hErHLhCwk0Qz8pft6MTRiEVDhtWGOcpX4iWK3wNswjBVGPpvFJMHg3lexrlSckSYoG7YDX/RBWo2YgGNFeU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKntKFUzKnbfxDzzhAHQsuuLAU/JlbPNPHmv8A/0Bs8zMQNxjf
	xFphoxdHTer4NbkySAsi24BHKgBXH4de/mPN1x4tUFfgKcN6LCmuWB8VhUs7VuxHVd8=
X-Gm-Gg: AZFdTZf8VixmeBSCmegL1SO11/JvEQ+ylTMw1vJZLjAROVf099lBlti6/s/5p7L3oat
	bR21xsOxTfmDpnGX7qBssywRJxhyCyL81ICOeD6SiK1W/TUaXoSfFpcsLHIHJeplmK6eN0GZgFO
	oc4CjzIDEyuf1GO8GTynYM2SsvtvzyQ/uDwZ21YG4VKEzhOhf35XlWIDeVXTDanjHs4PJWw1iKE
	R0l2r6zJzI4AIY26yxZc2ShfRxBLl8wI8N+BJ3rgVuO+N2mm536w/S7VBJLYxU39LFz/a7NaLJi
	GhOk4OzRURAIxij9Y4v+vQoYL7ys08bRxNCFUKnIIBdM7bEKY/izzMVO8fzKw0Z7hmPu7fdi52M
	qplpHLqAc0In9ZLedqU3iOVjBeMDDdOQM/IH5g0lqHGt8GvOtSjFy0aKONXzqrWZV3dAEhESiXl
	joIEI599Y9/t6pB0IpxRwqDstaVQqGDR8RilA0f7Rzj63EPL1StI+a0eDsQlT/PhEGbXID/6Msi
	Dyi2WrNh2R2G+w24oTCm4UUHf1yfL/Nlwnzic3xSMa9teVwRhPFlbF1kROByFAzjCwvdhj+5/y7
	c4VmpyEqtdzbIh7O5+hLlSmTrlJIg3vrOK3VKMLk9q6y7IkduwrvCBTk1MdT09uVnqBtaz2+rvB
	FOVMJzq7GjYZ9Hn1hjtPnEL1oks3qaQ==
X-Received: by 2002:a05:600c:4e54:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bd9e0bbae2mr18213825e9.16.1797496783385;
        Thu, 17 Dec 2026 00:39:43 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93496beasm73472345e9.5.2026.12.17.00.39.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:39:42 -0800 (PST)
Message-ID: <4a019e11-3a72-4af7-b94e-9569b87afc90@linaro.org>
Date: Thu, 17 Dec 2026 09:39:40 +0100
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
Subject: Re: [PATCH v2 01/11] drm/bridge: anx6345: set the panel orientation
 on the connector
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
 <20261216-drm-panel-orientation-v2-1-10f900a0d5c8@oss.qualcomm.com>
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
In-Reply-To: <20261216-drm-panel-orientation-v2-1-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 15:47, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The panel is used directly, without the panel bridge, so nothing sets
> its orientation on the connector apart from the workaround in the
> get_modes() of some panel drivers, which runs too late.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/bridge/analogix/analogix-anx6345.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> index 0cff9ff0265a..9baa1c446f59 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> @@ -525,6 +525,13 @@ static int anx6345_bridge_attach(struct drm_bridge *bridge,
>   
>   	anx6345->connector.polled = DRM_CONNECTOR_POLL_HPD;
>   
> +	err = drm_connector_set_orientation_from_panel(&anx6345->connector,
> +						       anx6345->panel);
> +	if (err) {
> +		DRM_ERROR("Failed to set panel orientation: %d\n", err);
> +		goto connector_cleanup;
> +	}
> +
>   	err = drm_connector_attach_encoder(&anx6345->connector,
>   					   encoder);
>   	if (err) {
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
