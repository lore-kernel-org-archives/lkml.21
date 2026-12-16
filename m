Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409930;
	b=jSdwJMG+A7/A2/tIMdec/05+2Xh8OVipwoaMO132W5AqMQnq3cGM+SyiV676e1VMYZBL
	 Zx8+jsIuikLk+IGrffyjf38xqqY1lRzGbyRV09syhLhdH9sIwEcpGeuXWlDF1ex6tARDo
	 nFgWlRo1B1YfAvbwZOaM3P1YyLerHWqFj19zsFtg09giWhuUnrfyqZL5dSzAeE4t7y2n5
	 Nnb27Ox/PbTohPsKkjnCBnNrCkRQ0VFtKi/kI+bJnkGbPbVXy4e0SMnVZ2jiQ0wtET/+Z
	 ONtri5dG7IRy+6rJyPxqCoJtV9W8J27wE8MRQU0NYqR/ccNxjgFcGnhwC3S+e9gBb3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409930;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=BUlEtGayn6wTN2pCxUEessVm1BtXKdXbYi1IMY5pADQ=;
	b=5J6YJm/gIzYN9qANNtDd95FAix/HWFzGuLC+0TA1Z8Jp4w8jT1mLaIYyORHhhrR+VY2T
	 3GTXzBakAuVfgP7JnGYY68Cn3sJ1kGzmLnGay+yUa24Rn89DKR7jVTnNTkfUCYbaeuIqu
	 y1+GJL7lu0k2UySAsFCKriUuHIAJLRz1lBLl3fUYgEA1rX8pybinK79zwhFgIwqzkFvZ2
	 i0TX0mokrYV68fx7am+I/CMYJcFiF1W/NplfOJpPoGt2qvZoBsCdvlZzTcC8xwh4p5eTK
	 kXmLtbahgS2sYR6K7A3TUXTrnqqEELDE9vhmIcAii2mWe1l35zWoYFatOe5UBMq6kQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fRbOgyAj;
	arc=none smtp.remote-ip=103.209.128.182
Received: from mail-m128182.netease.com (mail-m128182.netease.com [103.209.128.182])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E30C606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E30C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fRbOgyAj
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7122372bb;
	Wed, 16 Dec 2026 16:31:57 +0800 (GMT+08:00)
Message-ID: <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com>
Date: Wed, 16 Dec 2026 16:31:57 +0800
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
To: Alexey Charkov <alchark@flipper.net>, Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
 <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27dfacba203a7kunm35a4229b923bfc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQ0JNVkJKHkweQh0dQxgYSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=fRbOgyAjXlXVKedEkJr1QGzsGqcs0r+YCy27nzlJeE3Fdx9bwoz7yEYY+1arVsDGd82egvM/rOQdr6qXWzzSeO4UIVY/c6gklc4RdinF7BJPR2JmmtMSKw2NjsHCoM5SAXVn8+69br+Bj3smfPYY8ACXzwK/wF//7dspqwjeCnY=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=BUlEtGayn6wTN2pCxUEessVm1BtXKdXbYi1IMY5pADQ=;
	h=date:mime-version:subject:message-id:from;

Hi Alexey,

On 12/16/2026 4:24 PM, Alexey Charkov wrote:
> Hi Chaoyi,
> 
> On Tue, Dec 15, 2026 at 3:44 PM Chaoyi Chen <kernel@airkyi.com> wrote:
>>
>> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>>
>> HDMI and DP generally require an accurate pixel clock, otherwise it
>> may cause display glitches.
>>
>> Let's check it in vop2_crtc_atomic_check().
>>
>> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>> ---
>>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 29 ++++++++++++++++++++++++++++
>>  1 file changed, 29 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>> index 76d151b8bc52..16c0e4ae24d1 100644
>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>> @@ -2053,6 +2053,31 @@ static int vop2_crtc_atomic_check_gamma(struct vop2_video_port *vp,
>>         return 0;
>>  }
>>
>> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
>> +                                       struct drm_crtc *crtc,
>> +                                       struct drm_atomic_commit *state,
>> +                                       struct drm_crtc_state *crtc_state)
>> +{
>> +       struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
>> +       unsigned long request_rate, round_rate;
>> +
>> +       if (crtc_state->active &&
>> +           drm_atomic_crtc_needs_modeset(crtc_state) &&
>> +           (vcstate->output_type == DRM_MODE_CONNECTOR_HDMIA ||
>> +            vcstate->output_type == DRM_MODE_CONNECTOR_DisplayPort)) {
>> +               request_rate = crtc_state->mode.clock;
>> +               round_rate = clk_round_rate(vp->dclk, request_rate * 1000) / 1000;
>> +               if (round_rate != request_rate) {
> 
> This looks overly strict. I'm pretty sure the VESA spec allows for a
> ~0.5% tolerance around the requested rate, so this check will fail on
> perfectly workable pixel clocks for weird display modes (i.e. not 594,
> not 1188 but some obscure non-round rate - I've run into a lot of
> those when sampling a dozen of different monitors my colleagues had
> access to).
> 
> Should the check be on a range around the requested rate instead? In
> my testing, up to ~0.2% deviation worked fine, but not necessarily
> 0.5%. This is important because we only use a table lookup for PLL
> rates in Linux, lacking the automatic parameter calculation that the
> vendor kernel and U-Boot use. We cannot realistically anticipate the
> parameters for every single obscure dclk rate that every display
> vendor decided to include in their EDID.
> 

Yes, the current implementation is still quite rough. The main reason 
I did this is that the HDMI PLL can basically generate any frequencies
we want . I will relax the requirements in the next version.

-- 
Best, 
Chaoyi
