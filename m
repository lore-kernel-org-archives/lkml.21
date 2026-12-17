Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496764;
	b=e3qcOQTZpPyBsZzIpD64r4G8imhFvKmBYctruzFmlXbGbdKNcOohtWPq7Y/Fj2H5tStr
	 mJjycNjWNvChm8/5dAQCxVG3e7jpvuKi54D0iX/FR2vAbWJj08Fb9MG6VfShaaCGOQHiY
	 7N5SftajbD6jt8ga1bGIe/ZsO4fSUJpweau+gCyBx0e/JWWAOw4YqTgOiK1b0fgduVTuk
	 /WguXYvAsqtmU5nJlqZSHrj5jnGaqpedYhkJSkdVChG7pW0/ELfjDPmSQstqsQwE5lH4j
	 ZRqPmJetEjiqy7OjrwTVqHhlhTY4QNp2awAYE3Wz1+F56BcYWtYtD9PmubECcpShakw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wzTMJGJYxwkoIdVRXtLL/YYIwjqwyHGUonNPjPAB5Cs=;
	b=sxeH8xARh0xjZ09OoZ2tTd6sbsUgReGx0kTcEQsHGd6OmWVPVT93KcUducDcfwensR6v
	 EySTDQ6F8hz9MPfdHJEUAVMky8dFD+pzXSyozITEDNS7Uno8SNJDQDFNTjfc+E+ng/3HM
	 6Q53h2FrM68/5MAsakrPzj3tBY9+CCA2ZIDmRjKRXvUc46XaW0sKKIuVcSwH/gZw5icg5
	 +xASE/atRjJ06Qz8vr/RPXcRlISpln5c7OY8D/ErMGaXMdsDQ698jFhufqM4yPuzvynjD
	 CYWrIbY3O2+ERF+h9k/S5QJ108kIMKo1CL6QVRkc3qG1aASRn8wolZ6jFOfgRu2YTKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z2GgLbGQ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744F6606A698
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 744F6606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z2GgLbGQ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso196410f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797496762; x=1798101562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzTMJGJYxwkoIdVRXtLL/YYIwjqwyHGUonNPjPAB5Cs=;
        b=Z2GgLbGQxzG1ecvs6pGhxm8QAlZV1dYowcnl6mWsOhItJgjRlGRi74O1n//2fXdAzQ
         eOwkg56hNYb27QTAsRY+z1zr5BMCn5RCsjkrvJnIEZr0DU5nQcw+FDInLsP06ju/CH98
         6zZLKQ7BoQHbCmJ3FY5jNNJSrtmdvxWD7xQpgSIe87UYdGfYXj5WPC9x6yOOcpIIqM/y
         3ikOdUYySkn5IH09F9943n9VJnOENgbZYO7ZdHdlWsul9wADaiFSW8d2pe/hvTvl8rfC
         cfq0ohfSxglwQJ9pDHam3CW69HVaQa/sSkzCt3QoI53a4bZrjPyAHmHdR6FkvvB1qaCZ
         EFkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496762; x=1798101562;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wzTMJGJYxwkoIdVRXtLL/YYIwjqwyHGUonNPjPAB5Cs=;
        b=RdFOqVHHNZwZSWJBvI1iQQd5GG0vOruN55ALt6xTD7v8n/MSmdLC4Qp5jmHwgTpWbK
         ZqT067RVfEXFuqlVhhZLa6Wk/apz3HmCgJMVLCHhNNakOEZat9QWuW+JkXQNZ8SskRXh
         HiCywyYdVfGpzYVEvr5sHwtdzdaT9UDhmUQTF0GYOTepIGfyCaROAtJuDQB5L3jBmQrE
         dFvrLP+QKqVK1a8LoYZsF4kjojWjPgwkyxCMMpjb+4Y068PjYCAIQLZxkDFcSF8G4OQ0
         FjNV+ig8BURN2cnBU4bY7JkzfT0DyLjOCA0YWjrmuH/GE77SwfOOtnskF84OFXNY4k2a
         0ZDA==
X-Forwarded-Encrypted: i=1; AL+hErE9xPUj1rTvE5xpJ1tqm6Aj7lX8Rat2ilUbpeT4bC3jGAWDTqltEhtspreOHc70+OyA+780hNHbjukBbJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLJ+KRR4fZc2xK3+iPI/SLoDzlNfGcpZhVeq63bfqAemEn7hpA
	IWNWEQM9ucF3KXgiPdBioXjdccdkROiotlqhMvALwJjnonmvhLhShRnUtNIQKiaWV9g=
X-Gm-Gg: AZFdTZcHnstE9gmHXR/TimQr5p12MWBvbAI/8r828fUYgITrOiHeV8mmC9Zn0nKaIun
	c3BHxMwjy1S3j8GMYUH/M2pWAPsQSeQR50ix11a08G+7ozI76KDy2KoPNZrpDodbpnarNMdCfbn
	UhPK5U4W1ID9makz0iAWQKrwIWbNKO1Yr7z78yMTmSMVVRucbnnkzAG9Sy4uok3eIY6ZJn6o29I
	hPG2nSArGLQXcTskiQY+NIsuhNkyz5fgHigSEYs/QHaele8yjrIZMm+aFj4pFNzPoA5seaV3OET
	yjf3eWoPQ9dJJ0Oj4QoZf/uBMIMoCiy2unF0tolDfTXh0koIrsHEnU9EOSjNB7H35Whh8EMfoeP
	HyDFwV8E5zIkUP1472g289id5fUm5F5146VRuBdkPC80ffKNivlQdRX5BM0C4+DBoKpMeBfRwaF
	fyXP3vjuMIIn1bAgoGigiCsmPln1Lc6v5PcEVyNGB1+EUgsS1h4Nf9MynhgWJW3sbR+vW/ceWhr
	HfEBlTVaTY9ldFEeYjwVIuEcH/IU/EWbEl/hKchbsODOFEIfPwd7zupgEVcqydoHFNtz3LmSvUr
	NE3/dxcKvwPQOOBJ+LgdPkn74m2U/LWyNWFNwinCPVW26w5COuJA44+ireTd49K/jR9McHh2X+s
	Zkdtro973/RKefT3gCxK+MWQDdd919Q==
X-Received: by 2002:a05:600c:4e50:b0:4bd:993b:bc0d with SMTP id 5b1f17b1804b1-4bd9e0fc6dcmr20290535e9.35.1797496761773;
        Thu, 17 Dec 2026 00:39:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm200497265e9.9.2026.12.17.00.39.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:39:21 -0800 (PST)
Message-ID: <f753d73a-159c-4960-b5b1-49c9e1c32af0@linaro.org>
Date: Thu, 17 Dec 2026 09:39:19 +0100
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
Subject: Re: [PATCH v2 10/11] drm/panel: use the orientation from the panel
 core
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
 <20261216-drm-panel-orientation-v2-10-10f900a0d5c8@oss.qualcomm.com>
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
In-Reply-To: <20261216-drm-panel-orientation-v2-10-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 15:47, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The panel core handles the "rotation" property now, so the drivers' own
> copies are redundant.
> 
> ili9881c keeps overriding the value for the 180 degree rotation, the
> panel performs that one in the hardware. The -ENODEV exemption in
> renesas-r63419 was dead code, drm_of_get_panel_orientation() never
> returns that.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/panel/panel-anbernic-td4310.c       | 14 --------------
>   .../gpu/drm/panel/panel-boe-th101mb31ig002-28a.c    | 19 -------------------
>   drivers/gpu/drm/panel/panel-boe-tv101wum-nl6.c      | 16 ----------------
>   drivers/gpu/drm/panel/panel-chipone-icna35xx.c      | 16 ----------------
>   drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c   | 16 ----------------
>   drivers/gpu/drm/panel/panel-edp.c                   | 16 ----------------
>   drivers/gpu/drm/panel/panel-elida-kd35t133.c        | 16 ----------------
>   drivers/gpu/drm/panel/panel-focaltech-ota7290b.c    | 17 -----------------
>   drivers/gpu/drm/panel/panel-himax-hx83102.c         | 14 --------------
>   drivers/gpu/drm/panel/panel-himax-hx8394.c          | 16 ----------------
>   drivers/gpu/drm/panel/panel-ilitek-ili7836a.c       | 16 ----------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9488.c        | 14 --------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9806e-dsi.c   | 14 --------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9881c.c       | 21 ++-------------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9882t.c       | 16 ----------------
>   drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c    | 13 -------------
>   drivers/gpu/drm/panel/panel-lvds.c                  | 15 ---------------
>   drivers/gpu/drm/panel/panel-novatek-nt36523.c       | 16 ----------------
>   drivers/gpu/drm/panel/panel-novatek-nt36850.c       | 15 ---------------
>   drivers/gpu/drm/panel/panel-renesas-r63419.c        | 17 -----------------
>   drivers/gpu/drm/panel/panel-simple.c                | 15 ---------------
>   drivers/gpu/drm/panel/panel-sitronix-st7701.c       | 14 --------------
>   drivers/gpu/drm/panel/panel-sitronix-st7703.c       | 14 --------------
>   drivers/gpu/drm/panel/panel-sitronix-st7789v.c      | 14 --------------
>   drivers/gpu/drm/panel/panel-visionox-vtdr6130.c     | 16 ----------------
>   25 files changed, 2 insertions(+), 388 deletions(-)
> 
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
