Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.224.82.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124384;
	b=PpHAvvvTkyczRCHG+I3sPaumkYVTobctijApFcjKveonzeHyI6DTP+HA6znf+R+c24Bo
	 M8U3iSFI4gSzzgUIN+HKPlbzMLTwcfc8Tm6h4eZCT29uGUrHvYANWZEbV3aLUFroP4Q19
	 JF3bFC1LikSqQxR8OETXTpsdGhloET3k7zKC7Y9reEwxlku0qT8Q5yd7dMidxON9nQMAX
	 rDvJ0+E8aR7/fcMVlgBzCK37hs9zCj8x6Vj/9Ow3+kJCpa66pLQknGoiVBU3yF/3pbiZ6
	 3q3N83By9FYa18r/odPDTw0lyPiIRT5Pa1C3tOyHeS8DbU0tF/UK5/2NCw+eS/DCXYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124384;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=CncEZOMd1IS9Joyp3jDRwuhZgX6LS5z4iP2Uy40AwcA=;
	b=Qgia0MRv+kO2ZF6SbU2mxsX5FXvE2+c/PtNrFP4/TcKi6ZycSo1CLCkZUFJeVbpXGtSF
	 fkfxCKyI2/o3/vW+8cJMrqqUnUt6h1YgMdE7RF3LI4lgP1ESJqGnTBP+mKsrQxB+3EltV
	 cU1RjiiHkQBAyHhNU95tNhSw4qDJdphLHI7MXo/vcJ44MG4YHaQ45+JyQRUO2fzztAWqm
	 pe5a9E6XM7MbuAIOK3oQLxIxXPOkiv4qLNWiimCiGGoNohk7tcFyXqMXtsQktYolwX4Xb
	 4gggQBLlkKDsdcAyt8Slay/cOSPG2XM89FvJYqqy2DWpayAgZZMpFpjLBgWflpuI/gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=f+4JCeBZ;
	arc=none smtp.remote-ip=156.224.82.238
Received: from mail-m82238.xmail.ntesmail.com (mail-m82238.xmail.ntesmail.com [156.224.82.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D001606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D001606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=f+4JCeBZ
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56ad7847d;
	Tue, 1 Dec 2026 19:26:10 +0800 (GMT+08:00)
Message-ID: <829289b6-a94d-43f5-85df-565f36a61166@rock-chips.com>
Date: Tue, 1 Dec 2026 19:25:54 +0800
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
Subject: Re: [PATCH RESEND 1/2] drm/rockchip: vop2: Reject double clocked
 modes on RK3588
To: aiyengar1990@gmail.com
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sascha Hauer <s.hauer@pengutronix.de>, Dmitry Baryshkov <lumag@kernel.org>,
 Damon Ding <damon.ding@rock-chips.com>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
References: <20261201-rk3588-interlace-v1-0-53b9a9153499@gmail.com>
 <20261201-rk3588-interlace-v1-1-53b9a9153499@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261201-rk3588-interlace-v1-1-53b9a9153499@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2315ae64003a7kunma65f3cbe14fd746
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSR4fVkhPQk8YQkkeGExNTVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=f+4JCeBZX+troVS93lsXYQqv+rXAFYXMA4nFkcaDQctd/Hapt0edVjNywsIS6kEEpxjtCPB5JIatfoABjU5kHLA75Fyy2tBqCVzsFRmodBW6aw/V8efhSjzxHLBTO+mQu/Hj6uZ7IIdxtd91apNE38ewyjEFT8A8rOkXAAnXWNs=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=CncEZOMd1IS9Joyp3jDRwuhZgX6LS5z4iP2Uy40AwcA=;
	h=date:mime-version:subject:message-id:from;

On 12/1/2026 6:25 PM, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> Pixel repeated modes (DRM_MODE_FLAG_DBLCLK, e.g. 720(1440)x480i) need
> each pixel sent twice. RK3588 cannot do that: DSP_CTRL.CORE_DCLK_DIV is
> reserved, dclk_core already runs at dclk/4 and the HDMI QP TX has no
> pixel repetition. The doubled dclk then sends a timing that does not
> match the VIC. Reject such modes on RK3588.

How did you confirm this? This is completely wrong.


> 
> Fixes: 5a028e8f062f ("drm/rockchip: vop2: Add support for rk3588")
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> index 76d151b8bc52..1458d8ae79d6 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> @@ -1581,6 +1581,11 @@ static enum drm_mode_status vop2_crtc_mode_valid(struct drm_crtc *crtc,
>  	if (mode->hdisplay > vp->data->max_output.width)
>  		return MODE_BAD_HVALUE;
>  
> +	/* RK3588 cannot repeat pixels: no CORE_DCLK_DIV, dclk_core at dclk/4 */
> +	if (mode->flags & DRM_MODE_FLAG_DBLCLK &&
> +	    vp->vop2->version == VOP_VERSION_RK3588)
> +		return MODE_H_ILLEGAL;
> +
>  	return MODE_OK;
>  }
>  
> 

-- 
Best, 
Chaoyi

