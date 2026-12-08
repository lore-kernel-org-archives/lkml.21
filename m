Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.195.24.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697633;
	b=s/X4jOJLk9O8WlsiP/CtYhpuw938ntYv87OxdyDNzjj/0r9oNUzC3A6UjF1LvfGnPf62
	 MC+wgfnfR5ErH+w0nOBpcEV/5bwkPFi/UCDLXpxRfnkkIvVMUJ8Rn37NMDQKVAr7BgYCi
	 S55CSzDekrkfSMkcSnaRJ1g2b25eqxltjtOHvrszCiH9O9UYQYjRLIqVc4jyi353IJgyE
	 orJQDKi8AsmlV9iSv2+GGLvFOPZUL8BG4UWyR8P6Wd6e9wwtu5ys9JwvOSc2ZMRJKxz+1
	 HpgNoEuvFrXhtgWki3MitZAecN7Z/tZh54s6aWp/qfjRJj/jK+0BwlbLcejXaKqn3xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697633;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=RQcERpqVDt4XiWg/+bo+v5uc5LQMIpK0hJxxBWqcl/g=;
	b=4o4htPjGZuIAdAUug1uH/KBon8Ft73sUWxMoqilGQspzy6ZRxyVnfqlCMEppSCkgBAKT
	 nkwuAdMNVU+CKWVIaE4+b0EW1XVCn32SHI/P1xaHEQM+97Ivqk+kRPRJw6ZDEn8TXHG4W
	 9wZX5tBJeYz/MikfJ9LvdsStjLVqBf3jjpTBrx3WNgDHjOSF6NjcbRnBKH19ozg90w5Z1
	 k5cAsYBfih6tbzYW4mncg/Zs9xLh4XQKKxVvbS1tryYzbLMk2c5dQ2VaoGNYwlJpRC8A0
	 CslRVadPIumpHQuwtEiWzIYJdwAtvTXwblsDFUsHrQ3j/4Ao9siaV+d8ZaMdt99Ya/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MCyMQvPR;
	arc=none smtp.remote-ip=45.195.24.21
Received: from mail-m2421.xmail.ntesmail.com (mail-m2421.xmail.ntesmail.com [45.195.24.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B60C606A335;
	Tue,  8 Dec 2026 02:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B60C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MCyMQvPR
Received: from [127.0.0.1] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70151bd16;
	Tue, 8 Dec 2026 10:40:20 +0800 (GMT+08:00)
Message-ID: <44c477b2-e311-4522-ad44-370e8b1b0dbf@rock-chips.com>
Date: Tue, 8 Dec 2026 10:40:18 +0800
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
To: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Cc: Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Damon Ding <damon.ding@rock-chips.com>,
 Yuanpai Zhang <ssp97@sakurapi.org>,
 dri-devel <dri-devel@lists.freedesktop.org>,
 devicetree <devicetree@vger.kernel.org>,
 linux-rockchip <linux-rockchip@lists.infradead.org>,
 linux-arm-kernel <linux-arm-kernel@lists.infradead.org>,
 linux-kernel <linux-kernel@vger.kernel.org>
References: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
 <20261206-b4-rk3308-vop-v1-2-f686c327e0e7@sakurapi.org>
 <a37e8663-da4f-46f3-83d7-7845bb13a9ec@rock-chips.com>
 <1a2507ef625.222204e0226351.605676303231942560@sakurapi.org>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <1a2507ef625.222204e0226351.605676303231942560@sakurapi.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa25386000903a7kunm56f2afbc5782e1
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHUgZVkhMQk4eTxkYGhgZQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=MCyMQvPRemR24LE8wtrfeEmgbFXI/S9JoJdVtXSyMarf50nCItvUhbhEudA1uymfWVR+CSu9Cc6Sqplews4qNBdyyxSt2GGraEjfD0nNTnnvynrlNgdj5xDA5ULm0/t4K6e1WjYO5pyYCpUoyUp04oMqJhNtpwqFNodp1ZyCF9I=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=RQcERpqVDt4XiWg/+bo+v5uc5LQMIpK0hJxxBWqcl/g=;
	h=date:mime-version:subject:message-id:from;

Hi,

On 12/7/2026 8:33 PM, Chiyuki Akatsuki wrote:
> Hi Chaoyi,
> 
> Thanks for the review.
> 
> 1280x800 is came from the VOP chapter in the RK3308 TRM-Part2 (Revision 1.1, Aug. 2018),
> although other sections of the datasheet/TRM mention 1080p.
> 
> Since there seems to be an inconsistency in the documentation,
> could you confirm whether the RK3308 VOP hardware actually supports up to 1920x1080?
> 
> If 1920x1080 is the actual the limit, I will update to 1920x1080 in v2.
> 

It seems there are two chip variants: RK3308/RK3308B

The two seem to differ in terms of maximum resolution, but
unfortunately I can no longer find the records.

Since 1080P has been used in downstream kernels for a long time,
I think it should be fine to use it.

https://github.com/rockchip-linux/kernel/blob/develop-6.12/drivers/gpu/drm/rockchip/rockchip_vop_reg.c#L1807

> Best regards,
> Chiyuki
> 
> 
> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> To: <thesnowfield@sakurapi.org>
> Cc: "Sandy Huang"<hjc@rock-chips.com>, "Heiko Stuebner"<heiko@sntech.de>, "Andy Yan"<andyshrk@163.com>, "Rob Herring"<robh@kernel.org>, "Krzysztof Kozlowski"<krzk+dt@kernel.org>, "Conor Dooley"<conor+dt@kernel.org>, "Damon Ding"<damon.ding@rock-chips.com>, "Yuanpai Zhang"<ssp97@sakurapi.org>, <dri-devel@lists.freedesktop.org>, <devicetree@vger.kernel.org>, <linux-rockchip@lists.infradead.org>, <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
> Date: Mon, 07 Dec 2026 10:12:05 +0800
> Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308
> 
>  > Hi, 
>  >  
>  > On 12/6/2026 7:17 PM, Chiyuki Akatsuki via B4 Relay wrote: 
>  > > From: Chiyuki Akatsuki <thesnowfield@sakurapi.org> 
>  > > 
>  > > Add VOP support for the Rockchip RK3308 SoC: 
>  > > - Internal RGB LCDC output interface. 
>  > > - WIN0 (primary, with scaling) and WIN1 (cursor) planes. 
>  > > - Max output resolution of 1280x800. 
>  >  
>  > Why? I think the maximum resolution should be 1920x1080. 
>  >  
>  > > 
>  > > Co-developed-by: Yuanpai Zhang <ssp97@sakurapi.org> 
>  > > Signed-off-by: Yuanpai Zhang <ssp97@sakurapi.org> 
>  > > Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org> 
>  > > --- 
>  > >  drivers/gpu/drm/rockchip/rockchip_vop_reg.c | 40 +++++++++++++++++++++++++++++ 
>  > >  1 file changed, 40 insertions(+) 
>  > > 
>  > > diff --git a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c 
>  > > index 72301e0a3..ebafdae4d 100644 
>  > > --- a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c 
>  > > +++ b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c 
>  > > @@ -1234,6 +1234,44 @@ static const struct vop_data rk3506_vop = { 
>  > >      .max_output = { 1280, 1280 }, 
>  > >  }; 
>  > > 
>  > > +static const struct vop_output rk3308_output = { 
>  > > +    .rgb_en = VOP_REG(PX30_DSP_CTRL0, 0x1, 0), 
>  > > +    .rgb_dclk_pol = VOP_REG(PX30_DSP_CTRL0, 0x1, 1), 
>  > > +    .rgb_pin_pol = VOP_REG(PX30_DSP_CTRL0, 0x7, 2), 
>  > > +}; 
>  > > + 
>  > > +static const struct vop_common rk3308_common = { 
>  > > +    .standby = VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1), 
>  > > +    .cfg_done = VOP_REG_SYNC(PX30_REG_CFG_DONE, 0x1, 0), 
>  > > +    .dsp_blank = VOP_REG(PX30_DSP_CTRL2, 0x1, 14), 
>  > > +    .dither_down_en = VOP_REG(PX30_DSP_CTRL2, 0x1, 8), 
>  > > +    .dither_down_sel = VOP_REG(PX30_DSP_CTRL2, 0x1, 7), 
>  > > +    .dither_down_mode = VOP_REG(PX30_DSP_CTRL2, 0x1, 6), 
>  > > +    .dither_up = VOP_REG(PX30_DSP_CTRL2, 0x1, 2), 
>  > > +    .dsp_lut_en = VOP_REG(PX30_DSP_CTRL2, 0x1, 5), 
>  > > +    .gate_en = VOP_REG(PX30_SYS_CTRL2, 0x1, 0), 
>  > > +    .out_mode = VOP_REG(PX30_DSP_CTRL2, 0xf, 16), 
>  > > +}; 
>  > > + 
>  > > +static const struct vop_win_data rk3308_vop_win_data[] = { 
>  > > +    { .base = 0x00, .phy = &px30_win0_data, 
>  > > +      .type = DRM_PLANE_TYPE_PRIMARY }, 
>  > > +    { .base = 0x00, .phy = &px30_win1_data, 
>  > > +      .type = DRM_PLANE_TYPE_CURSOR }, 
>  > > +}; 
>  > > + 
>  > > +static const struct vop_data rk3308_vop = { 
>  > > +    .version = VOP_VERSION(2, 7), 
>  > > +    .feature = VOP_FEATURE_INTERNAL_RGB, 
>  > > +    .intr = &px30_intr, 
>  > > +    .common = &rk3308_common, 
>  > > +    .modeset = &px30_modeset, 
>  > > +    .output = &rk3308_output, 
>  > > +    .win = rk3308_vop_win_data, 
>  > > +    .win_size = ARRAY_SIZE(rk3308_vop_win_data), 
>  > > +    .max_output = { 1280, 800 }, 
>  > > +}; 
>  > > + 
>  > >  static const struct vop_common rv1126_common = { 
>  > >      .standby = VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1), 
>  > >      .out_mode = VOP_REG(PX30_DSP_CTRL2, 0xf, 16), 
>  > > @@ -1302,6 +1340,8 @@ static const struct of_device_id vop_driver_dt_match[] = { 
>  > >        .data = &rk3188_vop }, 
>  > >      { .compatible = "rockchip,rk3288-vop", 
>  > >        .data = &rk3288_vop }, 
>  > > +    { .compatible = "rockchip,rk3308-vop", 
>  > > +      .data = &rk3308_vop }, 
>  > >      { .compatible = "rockchip,rk3368-vop", 
>  > >        .data = &rk3368_vop }, 
>  > >      { .compatible = "rockchip,rk3366-vop", 
>  > > 
>  >  
>  > -- 
>  > Best, 
>  > Chaoyi 
>  >  
>  > 

-- 
Best, 
Chaoyi
