Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411315;
	b=gXxQh70VF3C4J3490s3uJ/Zk79raSrobksePoQ+a5WIGabf3Ph1EDASkfCt3g8LaH9gm
	 xSp5bdoNlTlwVNSQ9acq2gpY3g7SMScGHCxHkj+sY3LXZTlYNRrbwR3/ddXOy4jWKqXPH
	 0hDQoriu47PZWAvVj/cy8/WluwFQ10RV4QTiMkBemgqiT4fV08HWwCq+72nQauMeq+rrA
	 nh/lrnpts3LAJ3UpOcc19QZz1pSAUbhywMpk7ntGBM07jb0XaThpdrEKyve9Fxuo50PGE
	 dJ3MK8bqTTnPwKhq2vQaVTnBoFtq54czS/qEjgg++86277VcTooV9Q/8jmuzuIlR5oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411315;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ziUj2PuMxYFLxWXv5zj/NwRXdO2lhUq0w2FhHDM4/OY=;
	b=WqcpAelnjNPVC2aJTdrk5segTRSfFzpuF5aMG71rgVXY2ti/oYYgCje12X+Beps7/Y8H
	 Vq7O1zh6BHbOboWhFNhmT3lSbKTvgR4rEoEpTjnPT9kM3zpou+B8MZS8WZU99r5dnvvje
	 JEC/y4eRHWJoipsSqwDeuqkeUSGDm5JPkeWf3bhQZqIs3b9XDrV8iN7mHtAxzH6xy/cpS
	 H3B3NSszN2U6sRvoML/qetX/b7v9GceKREDNZkpgFl1j1Iz1ZDHIUjwqjWIiJQ7QuhJYe
	 vS4elqvR2R936n2EhE8KsUQYDcB8jLfsFY8N5PcVFX9Q8xOcb6sNgl0Ugv3FceFKE+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EekKg5Zs;
	arc=none smtp.remote-ip=210.79.60.109
Received: from mail-m60109.netease.com (mail-m60109.netease.com [210.79.60.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26224606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26224606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EekKg5Zs
Received: from [172.16.12.90] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71234308b;
	Wed, 16 Dec 2026 16:55:02 +0800 (GMT+08:00)
Message-ID: <45b34d23-c108-4653-a2b4-5636a75f6284@rock-chips.com>
Date: Wed, 16 Dec 2026 16:55:02 +0800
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
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
To: Alexey Charkov <alchark@flipper.net>
Cc: Chaoyi Chen <kernel@airkyi.com>, Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan
 <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
 <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
 <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com>
 <CAKTNdwFvrrYvgkdETmgS96Vf42Pmp0+tFbo6hsJ2fPR50U1BgQ@mail.gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <CAKTNdwFvrrYvgkdETmgS96Vf42Pmp0+tFbo6hsJ2fPR50U1BgQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27e0fedb803a7kunmbf5cd26c929d4a
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGR0fH1ZPHkhNGRgfS0
	MeSxpWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=EekKg5ZsIcHztWZtg3CIcEbNnE+iGSP+REuIFAubJP3I8tOzLzI+o3wuVNtwg2xIRk49mR4XTjINvGQaG3Gs7nbvPncjsQvasenhiTfU+7T6Ki1KHSex9Z3cV0RKt2vJYkPVmHw4sl6OAiNrSQ/WzieSoinwQW3mhe7+Ye/8B2o=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=ziUj2PuMxYFLxWXv5zj/NwRXdO2lhUq0w2FhHDM4/OY=;
	h=date:mime-version:subject:message-id:from;

On 12/16/2026 4:41 PM, Alexey Charkov wrote:
> On Wed, Dec 16, 2026 at 12:32 PM Chaoyi Chen <chaoyi.chen@rock-chips.com> wrote:
>>
>> Hi Alexey,
>>
>> On 12/16/2026 4:24 PM, Alexey Charkov wrote:
>>> Hi Chaoyi,
>>>
>>> On Tue, Dec 15, 2026 at 3:44 PM Chaoyi Chen <kernel@airkyi.com> wrote:
>>>>
>>>> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>>>>
>>>> HDMI and DP generally require an accurate pixel clock, otherwise it
>>>> may cause display glitches.
>>>>
>>>> Let's check it in vop2_crtc_atomic_check().
>>>>
>>>> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>>>> ---
>>>>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 29 ++++++++++++++++++++++++++++
>>>>  1 file changed, 29 insertions(+)
>>>>
>>>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>>> index 76d151b8bc52..16c0e4ae24d1 100644
>>>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>>> @@ -2053,6 +2053,31 @@ static int vop2_crtc_atomic_check_gamma(struct vop2_video_port *vp,
>>>>         return 0;
>>>>  }
>>>>
>>>> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
>>>> +                                       struct drm_crtc *crtc,
>>>> +                                       struct drm_atomic_commit *state,
>>>> +                                       struct drm_crtc_state *crtc_state)
>>>> +{
>>>> +       struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
>>>> +       unsigned long request_rate, round_rate;
>>>> +
>>>> +       if (crtc_state->active &&
>>>> +           drm_atomic_crtc_needs_modeset(crtc_state) &&
>>>> +           (vcstate->output_type == DRM_MODE_CONNECTOR_HDMIA ||
>>>> +            vcstate->output_type == DRM_MODE_CONNECTOR_DisplayPort)) {
>>>> +               request_rate = crtc_state->mode.clock;
>>>> +               round_rate = clk_round_rate(vp->dclk, request_rate * 1000) / 1000;
>>>> +               if (round_rate != request_rate) {
>>>
>>> This looks overly strict. I'm pretty sure the VESA spec allows for a
>>> ~0.5% tolerance around the requested rate, so this check will fail on
>>> perfectly workable pixel clocks for weird display modes (i.e. not 594,
>>> not 1188 but some obscure non-round rate - I've run into a lot of
>>> those when sampling a dozen of different monitors my colleagues had
>>> access to).
>>>
>>> Should the check be on a range around the requested rate instead? In
>>> my testing, up to ~0.2% deviation worked fine, but not necessarily
>>> 0.5%. This is important because we only use a table lookup for PLL
>>> rates in Linux, lacking the automatic parameter calculation that the
>>> vendor kernel and U-Boot use. We cannot realistically anticipate the
>>> parameters for every single obscure dclk rate that every display
>>> vendor decided to include in their EDID.
>>>
>>
>> Yes, the current implementation is still quite rough. The main reason
>> I did this is that the HDMI PLL can basically generate any frequencies
>> we want . I will relax the requirements in the next version.
> 
> HDMI yes, but DP less so, as it relies on a system PLL for its dclk
> sourcing. Furthermore, our current defaults leave the dclk parents at
> a shared system PLL rather than a dedicated fractional PLL, which
> further complicates things for DP. In my local Flipper tree I'm
> reparenting RK3576 VP0/VP1 dclks onto VPLL. This has been working fine
> for some months in our testing, so I'll probably send patches for that
> after the merge window (though I can't vouch for other SoCs).
> 

What patch are you referring to? Do you mean adding some special
frequency points to the PLL table?

> For HDMI I would expect that this check always passes anyway - doesn't it?
> 

Basically yes. More generally, it depends on whether the parent clock can be
assigned to the HDMI PLL.

-- 
Best, 
Chaoyi
