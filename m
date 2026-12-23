Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.224.83.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028396;
	b=FaW0tSzT4LsC2NJffprIjuAqEKLJX/o3k9LzT5FnkrE1GaQ4qlLjTdfrSoc5DKG04qwo
	 lfdN+f9zB4rZw9QdS/P3yTLfbEh/d/GN0QpJj8SopUdXR1MfyP17DttAejA6q4Tbzb8YC
	 DtHJfYTU/qlTXS4KR9l6Cy5C67yuqTblORn2ToksrTQbIDKZgRfo4hvEuLesElmQ5SI67
	 qH3cm51YSGApfdCGrfahNC7zGSr3Vbh1AjQBu6HjRZ7Ma9Sb5xXl1fnfBILEQjY0zm527
	 KKuH3Gl/UJFp5w4rSJNp0IgfRz5XOzmb+e7O7VVBI51Xk4AtgcQ7DUJUFgsr3stPvbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028396;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=5T6s5bqu1kG1NjQvsvgzoeEKkjQaRyQRGUxygoZ8WE0=;
	b=GqpA/8W9SZuNgPw69dN+C6zE0uWCz51rYWplWMurg42TxOSyGhuHbbEN4TocnlMy5emW
	 vdIagOwW/NaSIIt3+yQ/nFjbNeQ4RRKdSunyC9RaRYeRIm6jl3eAPGlheC/3k9oy+ykyi
	 5mBjY5idTg2U4i+DG46pMIpesvCj1VZOq3z5HaRFjC46CtX3H81L7D79VZiZegNWhpu/e
	 52gV5VP1ele0hfS0ul75h8PrxpUh2adqGzK5YH4zWXi+ltvOzX4AOuV1YULyKIWERFib/
	 tHuZQ+JBCObTQyOU3P0t5VNYO0y75gC6DZljZFH8aHHnSufrdQ7WPL47+7JXyzim/Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=AEXugoVu;
	arc=none smtp.remote-ip=156.224.83.143
Received: from mail-m83143.xmail.ntesmail.com (mail-m83143.xmail.ntesmail.com [156.224.83.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68393606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68393606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=AEXugoVu
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71fe4d2d5;
	Wed, 23 Dec 2026 20:19:40 +0800 (GMT+08:00)
Message-ID: <0732a306-a321-48da-b3ba-07fab4cc3604@rock-chips.com>
Date: Wed, 23 Dec 2026 20:19:39 +0800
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
Subject: Re: [PATCH v3 3/4] drm/bridge: analogix_dp: Make the platform
 power_off callback return void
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
 <20261207154227.574409-4-n.zhandarovich@fintech.ru>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20261207154227.574409-4-n.zhandarovich@fintech.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2a2d7c81803a8kunme88ce2de3565b0
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTx4eVkJNGk5CGU9LSkseGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=AEXugoVuABAvooyycDWG7yUcrSr5zG6iywjoRg8NWlXtU/tLZPXZOUsxarhC8ifOl3A/PuXB55lWJrLDsBG1qfRAMFgxi+PTIJgI2NVEVzMRTgTfsLyR4YwdReszKYeE1WtSdXfPPQJJtChyixxhLKLx70UlcvH71LH/OSb9dLc=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=5T6s5bqu1kG1NjQvsvgzoeEKkjQaRyQRGUxygoZ8WE0=;
	h=date:mime-version:subject:message-id:from;

On 12/7/2026 11:42 PM, Nikita Zhandarovich wrote:
> The Analogix DP core ignores the platform power_off callback's return
> value, and the Rockchip implementation always returns zero.
> 
> Change the callback type and rockchip_dp_powerdown() to return void.
> Keep the existing register-write error logging and clock cleanup.
> 
> Suggested-by: Damon Ding <damon.ding@rock-chips.com>
> Link: https://lore.kernel.org/all/ef8e2289-4118-4437-9822-d5d141021cc9@rock-chips.com/
> Signed-off-by: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
> ---
> New in v3, added at Damon Ding's request.
> 
> Requires Alexandre Marquet's Exynos pipe-clock conversion [1] or
> Marek Szyprowski's alternative [2], which removes the Exynos platform
> power callbacks.
> 
> [1] https://lore.kernel.org/all/20261206-drm-misc-next-manta-auxbus-v2-2-390b739ce0db@a-marquet.fr/
> [2] https://lore.kernel.org/all/20261119223843.3694307-1-m.szyprowski@samsung.com/
> 
>   drivers/gpu/drm/rockchip/analogix_dp-rockchip.c | 4 +---
>   include/drm/bridge/analogix_dp.h                | 2 +-
>   2 files changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c b/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
> index 8b24918cea64..d02701f5be73 100644
> --- a/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
> +++ b/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
> @@ -156,7 +156,7 @@ static int rockchip_dp_poweron(struct analogix_dp_plat_data *plat_data)
>   	return ret;
>   }
>   
> -static int rockchip_dp_powerdown(struct analogix_dp_plat_data *plat_data)
> +static void rockchip_dp_powerdown(struct analogix_dp_plat_data *plat_data)
>   {
>   	struct rockchip_dp_device *dp = pdata_encoder_to_dp(plat_data);
>   	int ret;
> @@ -166,8 +166,6 @@ static int rockchip_dp_powerdown(struct analogix_dp_plat_data *plat_data)
>   		DRM_DEV_ERROR(dp->dev, "failed to set edp mode %d\n", ret);
>   
>   	clk_disable_unprepare(dp->pclk);
> -
> -	return 0;
>   }
>   
>   static bool
> diff --git a/include/drm/bridge/analogix_dp.h b/include/drm/bridge/analogix_dp.h
> index 6033137b651e..1ddc51d76b16 100644
> --- a/include/drm/bridge/analogix_dp.h
> +++ b/include/drm/bridge/analogix_dp.h
> @@ -41,7 +41,7 @@ struct analogix_dp_plat_data {
>   	const struct component_ops *ops;
>   
>   	int (*power_on)(struct analogix_dp_plat_data *);
> -	int (*power_off)(struct analogix_dp_plat_data *);
> +	void (*power_off)(struct analogix_dp_plat_data *);
>   };
>   
>   int analogix_dp_resume(struct analogix_dp_device *dp);

Reviewed-by: Damon Ding <damon.ding@rock-chips.com>

