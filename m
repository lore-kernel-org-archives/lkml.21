Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797119181;
	b=z9hS22MmWtN5F53/A/txAgnxErc66AOIOJxwnol+mWnVF46nWB0Fodp8PZ4YGF9YvyYl
	 Ffz8vkDAbnESXCUe7C3Nj2Slff+3H7nI+qIFXWFyziVfM6YQtt3clC9ge/q00ieRlB9em
	 cQsGTEHs3gvv+uWUoxKnWsVjq0mq+ySjQvNpW+SYT8SjOOOI6fEzvpU1oMhvhidmLloOK
	 ShSlQ5y+aBSOefcQl1iTDGvHkyskuvTa916u57jbwJ7b5EJ55ibIfud7/N+4cXyBr1koA
	 e3xYhryEFaoxu4JefDLSFfxbL/dVu0BAevE/WragdJachTOih/Hl/T9eEKQ8t5BAjQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119181;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=hxgi1L9dMnFb6xzxcC4OApT9kbCGWdK8dV+SaE+yfvg=;
	b=T6U4ulHOnYAqyn1QXMc9AcY55KdBwtppZTrbCS1cGlEK8lJ9nJSc3K61GJ4dnEJ7P6p8
	 ysALybe1R8u7p3Uodzb2e3YIY7UGCigzElAJL5dPEjfg+r1zWQcWJw94uCIciFEbgevS7
	 SwqwQN1sF1Z4oXryBz+s+ZzXkx34IK4+3rduPHhiw9BCZsusmGG+Qj+QfLYNhNZ9LYa/7
	 LvTz8hMSBmnOpE1nGiowHgtc8c7KOqu1AkGrUeBPcTNsj2vOwox4SKc4z8fFwe49SwVHV
	 LOHX/iqVoHlSGVtIVjLtJTivH5WZSF7aKmsvbyviyScCZQtX1uhxz3pROQYZWgjWfhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=gVWVNboq;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8486606A31A;
	Sat, 12 Dec 2026 23:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8486606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=gVWVNboq
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id D2009C59;
	Sun, 13 Dec 2026 00:43:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797119011;
	bh=6dizrt8UvFqQHVbJ7MFP3yGzIS0IWdnEc2fzeYQXt8E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=gVWVNboquVvGy8zV4BBlBXP3YXfoycaOHuAg4lBbWXAVl4dZTT+Brby/eHkIm/Vyb
	 cVYWpUhMHW7GSVrP6WXuIupueHh/i6tsBrBpXQHjbjTZ9YKCjAlXRNo3xeBfmyuPaf
	 V+M6aR8s4fJEPQ93DpP3jUWQkGYRyNFUz2pEX2l4=
Date: Sun, 13 Dec 2026 08:46:12 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Sandy Huang <hjc@rock-chips.com>,
	Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>, Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Alexey Charkov <alchark@flipper.net>,
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	kernel@collabora.com, linux-arm-kernel@lists.infradead.org,
	Ricardo Pardini <ricardo@pardini.net>
Subject: Re: [PATCH v13 16/23] drm/rockchip: dw_dp: Add system PM support
Message-ID: <20261212234612.GC1693850@killaraus.ideasonboard.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-16-0570a9844237@collabora.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-16-0570a9844237@collabora.com>

On Sat, Dec 12, 2026 at 07:26:03PM +0100, Sebastian Reichel wrote:
> Explicitly suspend the DP controller when the system goes to sleep and
> more importantly resume it properly after system sleep exit to recover
> USB-C HPD register state, which is lost when the system goes to sleep.
> 
> Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>

Did you miss my review of v12 ? Most of my comments on patch 14/23 seem
to also have been ignored.

> ---
>  drivers/gpu/drm/rockchip/dw_dp-rockchip.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c b/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> index 070d2a92e6c5..85f24128a614 100644
> --- a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> +++ b/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> @@ -280,6 +280,7 @@ static int dw_dp_rockchip_runtime_resume(struct device *dev)
>  
>  static const struct dev_pm_ops dw_dp_pm_ops = {
>  	RUNTIME_PM_OPS(dw_dp_rockchip_runtime_suspend, dw_dp_rockchip_runtime_resume, NULL)
> +	LATE_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
>  };
>  
>  static const struct rockchip_dw_dp_plat_data rk3588_dp_plat_data = {

-- 
Regards,

Laurent Pinchart
