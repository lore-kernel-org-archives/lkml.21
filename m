Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797752480;
	b=QCHZZZT+wzTaNNXWWRvlbNYnHKgtC6b5Nd4guO1crILdYSdQHJW6oDOgCSorh7NZFsnA
	 oGzCv5FWU20J+s7L3lbDOSKt592ybGHpEV6tzMj4y8d54nlD1plbCqtejd+ewBe0NQkwB
	 ygCuGCo8ceGGJd/WssrjAvLot7cGNm3aGPaFblgyWzzpoJ5HXJX8OdbLF+KXMdOUZTQfF
	 yFVYMUn3oHDouPakNxtZJ6P6JNMyMaT3Wv4v4M1hasOQZyYd/9QLMI6Nj1pGwlUe0KRcK
	 znXQd5pDHrUZ0Wrdx11ZKj1N9n+hBYQn7b+LTgXaTbIKMMb9QcF2VaeADnCuUB8XzSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797752480;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=YuNPXuFfyJilU4S1aA2IdQC9xBuX9TtbRryLaJOyKaE=;
	b=Hc7n74PPQKwuxunKbXAu9su9KpLfMkHHoFFg3bwNvlx9rwAc0uNHC76eZoDcs+kOluRG
	 rrsCrkytIArgd0VhV6UmkK6J44U2d39Ps5AbL2lVWL3wW1SsioE1B5+e3qWeDYrpeiRGN
	 DO+LXmwGiaxWOvGpt67zp4sSMXd1fgcpIw4uzurYwK/iTknf2oJR/lLt/MHzcF5v1fJRc
	 vcehs7Jw+YDpLRbo9I5BfDMCXy7NpD5b+pHYL4Opv80UUygotLR8Nxo5T59AOS/icU0UJ
	 zeJGu75FIOpP1tod20QMhh9Kkf0jXeEbK3FwQN2VXE6RKxQFn39uiI4JO5R0wuKE9aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fdA9WQw1;
	arc=none smtp.remote-ip=210.79.60.174
Received: from mail-m60174.netease.com (mail-m60174.netease.com [210.79.60.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37ACA606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37ACA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fdA9WQw1
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 718f772c5;
	Sun, 20 Dec 2026 15:41:08 +0800 (GMT+08:00)
Message-ID: <47583e7a-1f62-4dd0-9b5c-987d510ef45a@rock-chips.com>
Date: Sun, 20 Dec 2026 15:41:05 +0800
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
Subject: Re: [PATCH v2 1/3] drm/rockchip: vop2: Add get_dclk_rate callback
To: Alexey Charkov <alchark@flipper.net>, Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
 <CAKTNdwF2homhdaYdq85713LKsj2aDy0GyOp+61p2rj0UR_xkSg@mail.gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <CAKTNdwF2homhdaYdq85713LKsj2aDy0GyOp+61p2rj0UR_xkSg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29265b24303a7kunm3579eba32ed422
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTR1NVksYHxkaGR5IQx5ISVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=fdA9WQw1MKPQdWelFUuvO+VcejsNvB1Ay2SWPf4+SsSUrCR/cn5vpzRaQ1y7ipebwUyUKjEySpqxrhOBwzNOPVllh8fbAcH/Nni+lACCthDuH5G9mmYzsZJRsfIau0MYr1a+eUZxPQa6Bj35syW1Vl+DiAGz+XN+uP0AUfjyV6k=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=YuNPXuFfyJilU4S1aA2IdQC9xBuX9TtbRryLaJOyKaE=;
	h=date:mime-version:subject:message-id:from;

Hi Alexy,

On 12/20/2026 12:27 PM, Alexey Charkov wrote:
> Hi Chaoyi,
> 
> On Sat, Dec 19, 2026 at 11:33 AM Chaoyi Chen <kernel@airkyi.com> wrote:
>>
>> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>>
>> Add a get_dclk_rate() operation so each VOP2 variant can calculate
>> its dclk rate separately from setup_intf_mux().
>>
>> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>> ---
>>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.h |  2 ++
>>  drivers/gpu/drm/rockchip/rockchip_vop2_reg.c | 44 ++++++++++++++++++++++++----
>>  2 files changed, 41 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
>> index 1c2d7d97a6c2..a2909896ab28 100644
>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
>> @@ -270,6 +270,8 @@ struct vop2_video_port {
>>   * implement the proper behaviour of different variants.
>>   */
>>  struct vop2_ops {
>> +       unsigned long (*get_dclk_rate)(struct vop2_video_port *vp, int ep_id,
>> +                                      struct drm_crtc_state *crtc_state);
>>         unsigned long (*setup_intf_mux)(struct vop2_video_port *vp, int ep_id, u32 polflags);
>>         void (*setup_bg_dly)(struct vop2_video_port *vp);
>>         void (*setup_overlay)(struct vop2_video_port *vp);
>> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
>> index c44648e1bc0d..d17bfa54b516 100644
>> --- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
>> +++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
>> @@ -1564,13 +1564,13 @@ static unsigned long rk3588_calc_dclk(unsigned long child_clk, unsigned long max
>>   * DSI: mipi_pixclk <= dclk_out <= dclk_core
>>   */
>>  static unsigned long rk3588_calc_cru_cfg(struct vop2_video_port *vp, int id,
>> +                                        struct drm_crtc_state *crtc_state,
>>                                          int *dclk_core_div, int *dclk_out_div,
>>                                          int *if_pixclk_div, int *if_dclk_div)
>>  {
>>         struct vop2 *vop2 = vp->vop2;
>> -       struct drm_crtc *crtc = &vp->crtc;
>> -       struct drm_display_mode *adjusted_mode = &crtc->state->adjusted_mode;
>> -       struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc->state);
>> +       struct drm_display_mode *adjusted_mode = &crtc_state->adjusted_mode;
>> +       struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
>>         int output_mode = vcstate->output_mode;
>>         unsigned long v_pixclk = adjusted_mode->crtc_clock * 1000LL; /* video timing pixclk */
>>         unsigned long dclk_core_rate = v_pixclk >> 2;
>> @@ -1692,8 +1692,8 @@ static unsigned long rk3588_set_intf_mux(struct vop2_video_port *vp, int id, u32
>>         unsigned long clock;
>>         u32 die, dip, div, vp_clk_div, val;
>>
>> -       clock = rk3588_calc_cru_cfg(vp, id, &dclk_core_div, &dclk_out_div,
>> -                                   &if_pixclk_div, &if_dclk_div);
>> +       clock = rk3588_calc_cru_cfg(vp, id, vp->crtc.state, &dclk_core_div,
>> +                                   &dclk_out_div, &if_pixclk_div, &if_dclk_div);
>>         if (!clock)
>>                 return 0;
>>
>> @@ -2483,19 +2483,53 @@ static void rk3576_vop2_setup_bg_dly(struct vop2_video_port *vp)
>>         vop2_vp_write(vp, RK3568_VP_PRE_SCAN_HTIMING, pre_scan_dly);
>>  }
>>
>> +static unsigned long rk3568_get_dclk_rate(struct vop2_video_port *vp, int ep_id,
>> +                                         struct drm_crtc_state *crtc_state)
>> +{
>> +       return crtc_state->adjusted_mode.crtc_clock * 1000LL;
>> +}
>> +
>> +static unsigned long rk3576_get_dclk_rate(struct vop2_video_port *vp, int ep_id,
>> +                                         struct drm_crtc_state *crtc_state)
>> +{
>> +       struct drm_display_mode *adjusted_mode = &crtc_state->adjusted_mode;
>> +       struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
>> +       int dclk_div;
>> +
>> +       if (vcstate->output_mode == ROCKCHIP_OUT_MODE_YUV420 ||
>> +           adjusted_mode->crtc_clock > 600000)
>> +               dclk_div = 2;
>> +       else
>> +               dclk_div = 1;
> 
> This looks like a behavior change on RK3576 - should it be a separate
> patch, so that this one can stay as a pure refactor?
> 

Oh really? I just copy these code from rk3576_set_intf_mux(), could you 
please point out where the difference is?


>> +       return adjusted_mode->crtc_clock / dclk_div * 1000LL;
>> +}
>> +
>> +static unsigned long rk3588_get_dclk_rate(struct vop2_video_port *vp, int ep_id,
>> +                                         struct drm_crtc_state *crtc_state)
>> +{
>> +       int dclk_core_div, dclk_out_div, if_pixclk_div, if_dclk_div;
>> +
>> +       return rk3588_calc_cru_cfg(vp, ep_id, crtc_state, &dclk_core_div,
>> +                                  &dclk_out_div, &if_pixclk_div, &if_dclk_div);
>> +}
>> +
> 
> Best regards,
> Alexey

-- 
Best, 
Chaoyi

