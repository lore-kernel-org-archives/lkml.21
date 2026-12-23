Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.126.93.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028547;
	b=Ndnr3ilUAc7G3GS5oiQQ4SNiEIwqiyfhbI0tJizQpt7GbgbIGLfEO0TJSoISvSOspVDZ
	 vPcrAibUkDjraofQc7+KDr/o2wnB30vzRP2uCov3QSClaoTyl1qTWlUTQ5hScBGKZa6rS
	 Bww4nv3/radY/HymTeJu4sYcjrWYTw4Jml0hBlQRs5mj6jzvWN4ECPuKYNdvhQrMwHG28
	 QyRP4cvM29jsmgRN01j1JIydxu1ccuXxVuQYq5beKvUP/oxWzNGTYkZar9F6owIffWrMI
	 E0yMZmtaQi3MN6HwQlqYkIs5kGecpJL5ISHvcEo4e6TLddoPq99rnQiEGhJMXCey54g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028547;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=4t3rf+MDerOE4C6m3DBL8yutrzJQ1xoGN5Ly7HAyEq8=;
	b=ShWSgrBMUfmYf7MhcCBLPk44MH+bPNizgWWdHl9PH8J02ZrxmmoIxwdFpSO0ohnqksLv
	 KWZNZHpmNc8CAX9LhBQ6SUHny7KgLwxVBpgjcCOjtq81YlZ/QTlku4ieTg9wXX7cGiD8M
	 iCighYDaYHHxTFJGGbDt4kxKxvxT92rB+JH4z6g5ceLkpzPmQsgwBxz8SCcb1TV3S+I5z
	 RxcazSQXZ9I0k62ViFjIT/GAp67OxneKkl/3ZxpQ0XlPF1hWEQGqYzFIo8bq8iq3XMvX2
	 zY0OCzIptooME7tJLSRi2K5YXX0YLMKph8xP+USsem2Wab2Emvkiu3+WbSpEC9eTsog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ii+9VO2L;
	arc=none smtp.remote-ip=103.126.93.59
Received: from mail-m9359.xmail.ntesmail.com (mail-m9359.xmail.ntesmail.com [103.126.93.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35ACB606A33F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35ACB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ii+9VO2L
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71fe5c2d7;
	Wed, 23 Dec 2026 20:22:16 +0800 (GMT+08:00)
Message-ID: <66dda457-7d94-4c19-993f-5f479f5065dd@rock-chips.com>
Date: Wed, 23 Dec 2026 20:22:15 +0800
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
Subject: Re: [PATCH v3 4/4] drm/bridge: analogix_dp: Propagate errors from
 runtime resume
To: Nikita Zhandarovich <n.zhandarovich@fintech.ru>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Alexandre Marquet <tb@a-marquet.fr>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 lvc-project@linuxtesting.org
References: <20261207154227.574409-1-n.zhandarovich@fintech.ru>
 <20261207154227.574409-5-n.zhandarovich@fintech.ru>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20261207154227.574409-5-n.zhandarovich@fintech.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2a2da28fa03a8kunm19169f6935698a
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCShoYVk4fHR1JSklJTB5JSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=ii+9VO2LJZmlibaCNMK157uV1SdUa+IwPGLT7c3/EBbktURFPbxqvPqj2Hru+P73mZWdUgaDBqQO8l9V50IqsANvqSWOEqbG6TbC0xGvdZmagQ8ezA4TA8z+rzI4Kb+Mqzfb0cQRMAr04wPETXH5cHYzLI5DsX6cbtf+REMpWqg=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=4t3rf+MDerOE4C6m3DBL8yutrzJQ1xoGN5Ly7HAyEq8=;
	h=date:mime-version:subject:message-id:from;

On 12/7/2026 11:42 PM, Nikita Zhandarovich wrote:
> Stop controller initialization when platform or PHY power-on fails and
> return the original error to the resume caller. Unwind the platform
> power callback only after it has completed successfully, then release
> the controller clock. Do not call phy_power_off() after a failed
> phy_power_on(), since no successful PHY power reference was acquired.
> 
> Also stop and unwind platform power if setting the PHY mode fails.
> 
> Fixes: 73f613908eb1 ("drm/bridge: analogix_dp: move platform and PHY power handling into runtime PM")
> Fixes: 2c0883459ed6 ("drm/bridge: analogix_dp: Add support for phy configuration.")
> Signed-off-by: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
> ---
> v1 -> v2: Improve on chosen Fixes: tag to mitigate Sashiko's concerns.
> 
> v2 -> v3: no code changes.
> 
> Depends on patches 1, 2, 3 of this series, also on Alexandre Marquet's
> Exynos pipe-clock conversion [1], or Marek Szyprowski's equivalent [2].
> Without [1] or [2], propagating errors from old Exynos power_on() step
> may break AUX access. Neither [1] or [2] is a part of this series on
> purpose - therefore, these 4 patches must only be applied after
> improvement [1] or [2] is committed.
> 
> This is an updated version of the patch suggested by "Pengpeng Hou"
> <pengpeng@iscas.ac.cn> in [3]. It takes into account issues brought
> up by Sashiko, specifically, an issue of possible unbalanced clock
> disables. Development used Marquet's v1 conversion; its code is
> unchanged in v2 [1].
> 
> [1] https://lore.kernel.org/all/20261206-drm-misc-next-manta-auxbus-v2-2-390b739ce0db@a-marquet.fr/
> [2] https://lore.kernel.org/all/20261119223843.3694307-1-m.szyprowski@samsung.com/
> [3] https://lore.kernel.org/all/20260828091334.5793-1-pengpeng@iscas.ac.cn/
> 
>   .../drm/bridge/analogix/analogix_dp_core.c    | 23 +++++++++++++++----
>   1 file changed, 19 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> index 9d77c1d54a6d..3326b51aaeb5 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> @@ -1538,15 +1538,30 @@ int analogix_dp_resume(struct analogix_dp_device *dp)
>   		return ret;
>   	}
>   
> -	if (dp->plat_data->power_on)
> -		dp->plat_data->power_on(dp->plat_data);
> +	if (dp->plat_data->power_on) {
> +		ret = dp->plat_data->power_on(dp->plat_data);
> +		if (ret)
> +			goto err_disable_clk;
> +	}
>   
> -	phy_set_mode(dp->phy, PHY_MODE_DP);
> -	phy_power_on(dp->phy);
> +	ret = phy_set_mode(dp->phy, PHY_MODE_DP);
> +	if (ret)
> +		goto err_power_off;
> +
> +	ret = phy_power_on(dp->phy);
> +	if (ret)
> +		goto err_power_off;
>   
>   	analogix_dp_init_dp(dp);
>   
>   	return 0;
> +
> +err_power_off:
> +	if (dp->plat_data->power_on && dp->plat_data->power_off)
> +		dp->plat_data->power_off(dp->plat_data);
> +err_disable_clk:
> +	clk_disable_unprepare(dp->clock);
> +	return ret;
>   }
>   EXPORT_SYMBOL_GPL(analogix_dp_resume);
>   

Reviewed-by: Damon Ding <damon.ding@rock-chips.com>

