Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609542;
	b=PH85eb6L043D1pJgHLRUAkRoqNNa/I0L4IaTqaVeKJw+DLpPgMISSUzaPIdHAzH0Fs+U
	 WO2lDotwWA1FycSkSbJtWdK3Wo87JDJhuymt5D+SZXQv9w8l3lZ2OkhpzPMVQj6P36b+U
	 3iblieh46e1vUNha87LrQ4DhyOiRRuWPiABrA7dBksL646jGKYxSlqBSGw2hY3LStTdmP
	 u0xrK51JSktjO2k0COBeSYeRqZJC22BKx7yM+TH4KwNwecsF32efMl4k+Me09XWr3R6G+
	 OAcZgSPQEPI9S/RUKbJCtTNz3pL9iOrV3io7CfJrCifwig2If6FTaqdV/0DREEQ+SHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609542;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=6kN/a1fUzx5ickFNbffRuNQ/SehkU+ZzTjJPEl+2LJc=;
	b=FNlqwS7ziPgl1klPD1cyF1PxURUzvJNzXM3eHZnbF6fU95a79DeAzrIXvsiT10+pL2D5
	 eeSUjjtD/4p3OdItlTn0kdWlKz+mL2UIrE8db/fGW1fzEGUaycv3rBgXXnGqgibJz+u18
	 yA8spVUNVkpkRYUmNww2wle+hObj7pTpcF5PoBCgGOtYWWCZAK/FjIcccQeLBmU2zSGOy
	 Q88DgKyeHJHzpasm8cG4kVAGvsCft7XGfsGvw1yr4NEJIpxTygVZ6WTnD2l5J4flbQZvn
	 5/ipZKYmLqnHi+/HeuxjsjqwYPVH+kitKth1rzEfGYzP7ps4NyPXqNRjUTj67rrp7qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=UIfrMZJB;
	arc=none smtp.remote-ip=160.236.53.224
Received: from mail-m16023653224.xmail.ntesmail.com (mail-m16023653224.xmail.ntesmail.com [160.236.53.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68FFD606A31F;
	Mon,  7 Dec 2026 02:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68FFD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=UIfrMZJB
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6feb7f837;
	Mon, 7 Dec 2026 10:12:08 +0800 (GMT+08:00)
Message-ID: <a37e8663-da4f-46f3-83d7-7845bb13a9ec@rock-chips.com>
Date: Mon, 7 Dec 2026 10:12:05 +0800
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
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308
To: thesnowfield@sakurapi.org
Cc: Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Damon Ding <damon.ding@rock-chips.com>,
 Yuanpai Zhang <ssp97@sakurapi.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
 <20261206-b4-rk3308-vop-v1-2-f686c327e0e7@sakurapi.org>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261206-b4-rk3308-vop-v1-2-f686c327e0e7@sakurapi.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa24e45d1af03a7kunma7f0b4e9428a97
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSBkdVh1OSkweSh5PTB1OT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=UIfrMZJBsWMBJKDccZ8sWHKFaCZXY+VtCtnM1CfSLHpgTJ9m4aZ5zsQBfiqLEQbUHZMjRZJP4Y3r8ar0fanm1c2bN23P1Qbsx1OP0xQUggyrguRNHN0fdISYXd5RVyQCPcCAyK+axTVObEgqK37ipRbgHQUVrZtF3RYywXcjpSU=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=6kN/a1fUzx5ickFNbffRuNQ/SehkU+ZzTjJPEl+2LJc=;
	h=date:mime-version:subject:message-id:from;

Hi,

On 12/6/2026 7:17 PM, Chiyuki Akatsuki via B4 Relay wrote:
> From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
> 
> Add VOP support for the Rockchip RK3308 SoC:
> - Internal RGB LCDC output interface.
> - WIN0 (primary, with scaling) and WIN1 (cursor) planes.
> - Max output resolution of 1280x800.

Why? I think the maximum resolution should be 1920x1080.

> 
> Co-developed-by: Yuanpai Zhang <ssp97@sakurapi.org>
> Signed-off-by: Yuanpai Zhang <ssp97@sakurapi.org>
> Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
> ---
>  drivers/gpu/drm/rockchip/rockchip_vop_reg.c | 40 +++++++++++++++++++++++++++++
>  1 file changed, 40 insertions(+)
> 
> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
> index 72301e0a3..ebafdae4d 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
> @@ -1234,6 +1234,44 @@ static const struct vop_data rk3506_vop = {
>  	.max_output = { 1280, 1280 },
>  };
>  
> +static const struct vop_output rk3308_output = {
> +	.rgb_en = VOP_REG(PX30_DSP_CTRL0, 0x1, 0),
> +	.rgb_dclk_pol = VOP_REG(PX30_DSP_CTRL0, 0x1, 1),
> +	.rgb_pin_pol = VOP_REG(PX30_DSP_CTRL0, 0x7, 2),
> +};
> +
> +static const struct vop_common rk3308_common = {
> +	.standby = VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1),
> +	.cfg_done = VOP_REG_SYNC(PX30_REG_CFG_DONE, 0x1, 0),
> +	.dsp_blank = VOP_REG(PX30_DSP_CTRL2, 0x1, 14),
> +	.dither_down_en = VOP_REG(PX30_DSP_CTRL2, 0x1, 8),
> +	.dither_down_sel = VOP_REG(PX30_DSP_CTRL2, 0x1, 7),
> +	.dither_down_mode = VOP_REG(PX30_DSP_CTRL2, 0x1, 6),
> +	.dither_up = VOP_REG(PX30_DSP_CTRL2, 0x1, 2),
> +	.dsp_lut_en = VOP_REG(PX30_DSP_CTRL2, 0x1, 5),
> +	.gate_en = VOP_REG(PX30_SYS_CTRL2, 0x1, 0),
> +	.out_mode = VOP_REG(PX30_DSP_CTRL2, 0xf, 16),
> +};
> +
> +static const struct vop_win_data rk3308_vop_win_data[] = {
> +	{ .base = 0x00, .phy = &px30_win0_data,
> +	  .type = DRM_PLANE_TYPE_PRIMARY },
> +	{ .base = 0x00, .phy = &px30_win1_data,
> +	  .type = DRM_PLANE_TYPE_CURSOR },
> +};
> +
> +static const struct vop_data rk3308_vop = {
> +	.version = VOP_VERSION(2, 7),
> +	.feature = VOP_FEATURE_INTERNAL_RGB,
> +	.intr = &px30_intr,
> +	.common = &rk3308_common,
> +	.modeset = &px30_modeset,
> +	.output = &rk3308_output,
> +	.win = rk3308_vop_win_data,
> +	.win_size = ARRAY_SIZE(rk3308_vop_win_data),
> +	.max_output = { 1280, 800 },
> +};
> +
>  static const struct vop_common rv1126_common = {
>  	.standby = VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1),
>  	.out_mode = VOP_REG(PX30_DSP_CTRL2, 0xf, 16),
> @@ -1302,6 +1340,8 @@ static const struct of_device_id vop_driver_dt_match[] = {
>  	  .data = &rk3188_vop },
>  	{ .compatible = "rockchip,rk3288-vop",
>  	  .data = &rk3288_vop },
> +	{ .compatible = "rockchip,rk3308-vop",
> +	  .data = &rk3308_vop },
>  	{ .compatible = "rockchip,rk3368-vop",
>  	  .data = &rk3368_vop },
>  	{ .compatible = "rockchip,rk3366-vop",
> 

-- 
Best, 
Chaoyi

