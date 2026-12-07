Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.224.83.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606420;
	b=DgsBxdjUhuu/XoODtgtAMMqKgmApVoOGrWAOuJMQQ9lJs1+D6sz34XtoUVn0bpGnvyuu
	 nfh6MmZuA7TipwVSY/UoXabCWFk6fh5sdASaAheZ7hQ5L9Ax6X6jCVyY+UuRwzziUFWN/
	 oLFPaxV+xQAirHZXDXCwaG0ZIFNhA1/MfD4HNtrCrAwUmVgyf+zNhc3rHDYQGbxAN8kaG
	 h2LYoriImuvxikSKQ8cIHPw2hMXtLrkOg2HTR2FmRL0c8i5UYChiYsei55+iCNbLgl0Xt
	 D4wi9JKShQGndRfz0O5vzwE0Egn23vRwzwvHmvuHq0nxDQzZCTZZ970UugTulCeXCJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606420;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=38ZYj8Wyja/UFHgtJeD1C9Od7iFMPlWeyVfq2J5vX9I=;
	b=D3RD74Qua8nnuXhoEcHV+zRcrseMc/YBqK6zlwwrN4ABhRDerYm4KCVRj1v4hc4e1dkB
	 fMUFEFUTXhjbfy1QPrIcqmBvbeXtiR92lrgiTDusBYP5CUAC2B3O8bMohxcSgZ9ES9Bsj
	 RTm4ZvKYmsXYcSvGMizR7TgYXpcfK/NO3SQYooDQhtSFH37Z1VaL9rk75mOEOO5NBb9Ff
	 FzYUEmJ1cbfT8I8wnZyWl1ckF8/QmqHgJiMJwKfaEjXsNxl6iyCWige3GkAsrvy5TdDEg
	 va4uL7Epsrn+Om5pULxNBNPJJdwgzfFtZzvYZ8JUTHBxwBPjaFACSJYSxNx/aPlmMVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Wk9C2+TD;
	arc=none smtp.remote-ip=156.224.83.230
Received: from mail-m83230.xmail.ntesmail.com (mail-m83230.xmail.ntesmail.com [156.224.83.230])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B1C606A31F;
	Mon,  7 Dec 2026 01:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Wk9C2+TD
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fe948dd1;
	Mon, 7 Dec 2026 09:20:07 +0800 (GMT+08:00)
Message-ID: <2e9ed775-293e-4b65-98ee-5b7b1634cc95@rock-chips.com>
Date: Mon, 7 Dec 2026 09:20:04 +0800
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
Subject: Re: [PATCH 4/5] drm/rockchip: lvds: Add RK3128 support
To: matemolnar88@gmail.com
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, Albert Esteve <aesteve@redhat.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel@vger.kernel.org
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
 <20261206-rk3128-lvds-v1-4-09543f8e1e9f@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261206-rk3128-lvds-v1-4-09543f8e1e9f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa24e1633dc03a7kunm4690fa0b41a389
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSU1OVktDHktLSx5MHRgdSlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=Wk9C2+TDDrQAHBHeWCi46DhtPF6VYwnWNToUFxI9ML3jenlxTnGE0AL04jLIXRXuOYK9eo44oKSelYgTrYMrGeqwv00ibl7yeeq7Nh070nRzKbomaPcDT0IkmTuYsuTB2zaBxq/cIO9f0RsUu/H3HXB+gBCh4NI2/0BpuxQ9shQ=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=38ZYj8Wyja/UFHgtJeD1C9Od7iFMPlWeyVfq2J5vX9I=;
	h=date:mime-version:subject:message-id:from;

Hi, 

On 12/6/2026 11:08 AM, Molnár Máté via B4 Relay wrote:
> From: Molnár Máté <matemolnar88@gmail.com>
> 
> The RK3126/RK3128 LVDS transmitter works like the PX30 one: the
> serializer is part of the shared MIPI/LVDS Inno D-PHY, and the LVDS
> mode, P2S, MSB select and data format bits live in GRF_LVDS_CON0. There
> is only one VOP, so there is no source select. The register layout comes
> from the Rockchip 4.4 BSP rk3126_lvds_enable().
> 
> Move the D-PHY setup out of px30_lvds_probe() into a helper and use it
> as the RK3128 probe function.
> 
> Tested on a Denver TAQ-10162 tablet (RK3126, 1024x600 LVDS panel).
> 
> Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
> ---
>  drivers/gpu/drm/rockchip/rockchip_lvds.c | 73 +++++++++++++++++++++++++++-----
>  drivers/gpu/drm/rockchip/rockchip_lvds.h |  6 +++
>  2 files changed, 69 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/gpu/drm/rockchip/rockchip_lvds.c b/drivers/gpu/drm/rockchip/rockchip_lvds.c
> index 231258974..a187e1caf 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_lvds.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_lvds.c
> @@ -422,6 +422,43 @@ struct drm_encoder_helper_funcs px30_lvds_encoder_helper_funcs = {
>  	.atomic_check = rockchip_lvds_encoder_atomic_check,
>  };
>  
> +/*
> + * RK3126/RK3128: the LVDS serializer sits in the shared MIPI/LVDS Inno D-PHY
> + * and its mode bits are in GRF_LVDS_CON0. There is a single VOP, so there is
> + * no source select.
> + */

Drop this comment.

> +static void rk3128_lvds_encoder_enable(struct drm_encoder *encoder)
> +{
> +	struct rockchip_lvds *lvds = encoder_to_lvds(encoder);
> +	int ret;
> +
> +	ret = pm_runtime_resume_and_get(lvds->dev);
> +	if (ret < 0) {
> +		DRM_DEV_ERROR(lvds->dev, "failed to get pm runtime: %d\n", ret);
> +		return;
> +	}
> +
> +	regmap_write(lvds->grf, RK3128_GRF_LVDS_CON0,
> +		     RK3128_LVDS_P2S_EN(1) | RK3128_LVDS_MODE_EN(1) |
> +		     RK3128_LVDS_MSBSEL(1) | RK3128_LVDS_FORMAT(lvds->format));
> +}
> +
> +static void rk3128_lvds_encoder_disable(struct drm_encoder *encoder)
> +{
> +	struct rockchip_lvds *lvds = encoder_to_lvds(encoder);
> +
> +	regmap_write(lvds->grf, RK3128_GRF_LVDS_CON0,
> +		     RK3128_LVDS_P2S_EN(0) | RK3128_LVDS_MODE_EN(0));
> +	pm_runtime_put(lvds->dev);
> +}
> +
> +static const
> +struct drm_encoder_helper_funcs rk3128_lvds_encoder_helper_funcs = {
> +	.enable = rk3128_lvds_encoder_enable,
> +	.disable = rk3128_lvds_encoder_disable,
> +	.atomic_check = rockchip_lvds_encoder_atomic_check,
> +};
> +
>  static int rk3288_lvds_probe(struct platform_device *pdev,
>  			     struct rockchip_lvds *lvds)
>  {
> @@ -456,19 +493,11 @@ static int rk3288_lvds_probe(struct platform_device *pdev,
>  	return 0;
>  }
>  
> -static int px30_lvds_probe(struct platform_device *pdev,
> -			   struct rockchip_lvds *lvds)
> +static int rockchip_lvds_dphy_init(struct platform_device *pdev,
> +				   struct rockchip_lvds *lvds)
>  {
>  	int ret;
>  
> -	/* MSB */
> -	ret =  regmap_update_bits(lvds->grf, PX30_LVDS_GRF_PD_VO_CON1,
> -				  PX30_LVDS_MSBSEL(1),
> -				  PX30_LVDS_MSBSEL(1));
> -	if (ret)
> -		return ret;
> -
> -	/* PHY */
>  	lvds->dphy = devm_phy_get(&pdev->dev, "dphy");
>  	if (IS_ERR(lvds->dphy))
>  		return PTR_ERR(lvds->dphy);
> @@ -484,6 +513,26 @@ static int px30_lvds_probe(struct platform_device *pdev,
>  	return phy_power_on(lvds->dphy);
>  }
>  
> +static int px30_lvds_probe(struct platform_device *pdev,
> +			   struct rockchip_lvds *lvds)
> +{
> +	int ret;
> +
> +	/* MSB */
> +	ret =  regmap_update_bits(lvds->grf, PX30_LVDS_GRF_PD_VO_CON1,
> +				  PX30_LVDS_MSBSEL(1),
> +				  PX30_LVDS_MSBSEL(1));
> +	if (ret)
> +		return ret;
> +
> +	return rockchip_lvds_dphy_init(pdev, lvds);
> +}
> +
> +static const struct rockchip_lvds_soc_data rk3128_lvds_data = {
> +	.probe = rockchip_lvds_dphy_init,
> +	.helper_funcs = &rk3128_lvds_encoder_helper_funcs,
> +};
> +
>  static const struct rockchip_lvds_soc_data rk3288_lvds_data = {
>  	.probe = rk3288_lvds_probe,
>  	.helper_funcs = &rk3288_lvds_encoder_helper_funcs,
> @@ -495,6 +544,10 @@ static const struct rockchip_lvds_soc_data px30_lvds_data = {
>  };
>  
>  static const struct of_device_id rockchip_lvds_dt_ids[] = {
> +	{
> +		.compatible = "rockchip,rk3128-lvds",
> +		.data = &rk3128_lvds_data
> +	},
>  	{
>  		.compatible = "rockchip,rk3288-lvds",
>  		.data = &rk3288_lvds_data
> diff --git a/drivers/gpu/drm/rockchip/rockchip_lvds.h b/drivers/gpu/drm/rockchip/rockchip_lvds.h
> index 2d92447d8..1a2d639cb 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_lvds.h
> +++ b/drivers/gpu/drm/rockchip/rockchip_lvds.h
> @@ -109,6 +109,12 @@
>  #define LVDS_VESA_18				2
>  #define LVDS_JEIDA_18				3
>  
> +#define RK3128_GRF_LVDS_CON0			0x150
> +#define   RK3128_LVDS_P2S_EN(val)		FIELD_PREP_WM16(BIT(9), (val))
> +#define   RK3128_LVDS_MODE_EN(val)		FIELD_PREP_WM16(BIT(6), (val))
> +#define   RK3128_LVDS_MSBSEL(val)		FIELD_PREP_WM16(BIT(3), (val))
> +#define   RK3128_LVDS_FORMAT(val)		FIELD_PREP_WM16(GENMASK(2, 1), (val))
> +
>  #define PX30_LVDS_GRF_PD_VO_CON0		0x434
>  #define   PX30_LVDS_TIE_CLKS(val)		FIELD_PREP_WM16(BIT(8), (val))
>  #define   PX30_LVDS_INVERT_CLKS(val)		FIELD_PREP_WM16(BIT(9), (val))
> 

-- 
Best, 
Chaoyi

