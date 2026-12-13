Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142873;
	b=4agadGTe4wBT4NLtWQpo7bc5oAoHSQ2gxnH9+OqasksYt1SX2Tjqx/7IKbCdVutGUcgO
	 jLVOHiZbMCjqwk72yyawq276/hYaXQHGw4PHw65FlfAZ5Sknpe6jqo1q20BJHTU2Pz0T5
	 zKJ9j2ysKR6LwoJyydPSOjFmQ0s/hx5kTv0Xt0whldfQEapLeLzC8T7nKbZQ0xQ0X8ob4
	 luRaPOc+KRRAIcZ49kf7T4ZAmxf6vsOPd+S7C9SygRR9AmBadGm+a760Vdt4gT5nGx800
	 m5N0mcqoxgS5Lov/u5luZgWi/pJL5vQaQs9dJe3/uG/o/MCKA92hSTtZV/TyqeMdq/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142873;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=KCb4oqCecZxvdb9uB9oh8ilI1wkVc+SkhYKTNdnTeqE=;
	b=Zkq3m+jUMohDk9/E6sxEnFpEOeUqDvbRM+/i4fdhwsjns5KQUxL8NjATLuRDDoqUQcD8
	 mJyB/De8zzbYgTfXlRi3WcATXuwCtS09aXfqnn9JnZC6kOVUiDLrOjclAqSDDTcB0PFCC
	 Bpmd47Pc4aoWFokDz9thRnzh02f2nL5wyy0rCckOKucA5fJbx2eydNupEbEGCIhQaEY/i
	 RQ175qyB2C0DU/utkOaM2OYVib8a9NxWRhtzekbEaPyy7ytyF/LGc7tqnRto8G9N0BiRO
	 8egDailOcQxUCx38WedwKlswWb9Ta1XcyEiIamXUITXGmiYpScb3Si/cqHU379FFAeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=OucyUz1I;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AB8606A31D;
	Sun, 13 Dec 2026 06:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7AB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=OucyUz1I
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 66D2D229;
	Sun, 13 Dec 2026 07:18:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797142703;
	bh=m8hKTHEYk0J85kIvVc2qx6nFb5Otqq+46aw0yDI5opc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=OucyUz1IlGzYUGmBjL+DWn68IAGbSq1YnHhx8iJk94BNA2FEEvsk/pgbJ68eNzKQh
	 Vyj3phne5lfeKUXxO+3wu5AhkMFgrZCyz5Y3NF7IcXTsLSTcl/3OVr4HKUnxfhOzNn
	 MyINFAy8ijEvSby8LSyTZXQpNA7utpB+bRxMPuvA=
Date: Sun, 13 Dec 2026 15:21:05 +0900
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
	Igor Paunovic <royalnet026@gmail.com>
Subject: Re: [PATCH v12 14/23] drm/bridge: synopsys: dw-dp: Add Runtime PM
 support
Message-ID: <20261213062105.GE2111496@killaraus.ideasonboard.com>
References: <20261114-synopsys-dw-dp-improvements-v12-0-d42d3dc5bdd4@collabora.com>
 <20261114-synopsys-dw-dp-improvements-v12-14-d42d3dc5bdd4@collabora.com>
 <20261122152148.GC2881876@killaraus.ideasonboard.com>
 <ax2LoOcb78ToHyfo@saturn>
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
In-Reply-To: <ax2LoOcb78ToHyfo@saturn>

Hi Sebastian,

On Sat, Dec 12, 2026 at 07:14:50PM +0100, Sebastian Reichel wrote:
> On Sun, Nov 22, 2026 at 05:21:48PM +0200, Laurent Pinchart wrote:
> > On Sat, Nov 14, 2026 at 06:00:47AM +0100, Sebastian Reichel wrote:
> > > Add runtime PM stubs to the Synopsys DesignWare DisplayPort bridge
> > > driver. Support is not enabled automatically and must be hooked up
> > > in the platform specific glue code.
> > > 
> > > The early bits of the dw_dp_probe function are split into a new
> > > function called dw_dp_alloc, so that the platform driver can assign
> > > it before running dw_dp_probe. This is necessary because the runtime
> > > PM resume/suspend events land at the platform driver and must be
> > > forwarded to the helper once runtime PM is enabled in the middle
> > > of the probe function.
> > > 
> > > Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
> > > Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> > > ---
> > >  drivers/gpu/drm/bridge/synopsys/dw-dp.c   | 207 +++++++++++++++++++++++++-----
> > >  drivers/gpu/drm/rockchip/dw_dp-rockchip.c |   8 +-
> > >  include/drm/bridge/dw_dp.h                |   7 +-
> > >  3 files changed, 187 insertions(+), 35 deletions(-)
> > > 
> > > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> > > index b4eed4d0a520..4d61ca8f0174 100644
> > > --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> > > +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> > > @@ -329,6 +329,9 @@ struct dw_dp {
> > >  	struct dw_dp_plat_data plat_data;
> > >  	struct drm_bridge *next_bridge;
> > >  	u8 pixel_mode;
> > > +	bool usbc_mode;
> > > +	bool usbc_hpd;
> > > +	bool pm_active;
> > >  
> > >  	DECLARE_BITMAP(sdp_reg_bank, SDP_REG_BANK_SIZE);
> > >  };
> > > @@ -1466,6 +1469,11 @@ static ssize_t dw_dp_aux_transfer(struct drm_dp_aux *aux,
> > >  	if (WARN_ON(msg->size > 16))
> > >  		return -E2BIG;
> > >  
> > > +	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(dp->dev, pm);
> > > +	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
> > > +	if (ret)
> > > +		return ret;
> > > +
> > >  	reinit_completion(&dp->complete);
> > >  
> > >  	switch (msg->request & ~DP_AUX_I2C_MOT) {
> > > @@ -1681,6 +1689,13 @@ static void dw_dp_bridge_atomic_enable(struct drm_bridge *bridge,
> > >  	struct drm_connector_state *conn_state;
> > >  	int ret;
> > >  
> > > +	ret = pm_runtime_get_active(dp->dev, RPM_TRANSPARENT);
> > 
> > What's wrong with the usual pm_runtime_resume_and_get() (which
> > does not set RPM_TRANSPARENT)?
> 
> I wrote the bridge layer in a way that it works with or without
> runtime PM support.

Is it worth the complexity ? Do you expect a need to run this driver on
!CONFIG_PM platforms ?

> It is only enabled when the platform sets
> plat_data.autosuspend_delay. The RPM_TRANSPARENT means that the
> call succeeds when RPM is not enabled instead of failing with
> -EACCESS.
> 
> Note that the helpers like PM_RUNTIME_ACQUIRE_AUTOSUSPEND do
> the same. So RPM_TRANSPARENT is used throughout the driver and
> not just here.
> 
> > The pm_active logic seems overly complicated. Runtime PM is
> > reference-counted, if you need more than get/put, please explain
> > why.
> 
> The complexity is due to atomic_enable being void and me not simply
> ignoring the failed state and running into SErrors as a follow-up.

Have you encountered that ?

If .atomic_enable() being void causes complexity across drivers, then a
core change would be a better solution.

> See also Dmitry Baryshkov's talk at LPC:
> 
> https://www.youtube.com/watch?v=5Ell3CpdCr4
> 
> > > +	if (ret) {
> > > +		dev_err(dp->dev, "runtime PM failure\n");
> > > +		return;
> > > +	}
> > > +	dp->pm_active = true;
> > > +
> 
> [...]
> 
> > > @@ -2208,39 +2283,67 @@ struct dw_dp *dw_dp_probe(struct platform_device *pdev, const struct dw_dp_plat_
> > >  	dp->rstc = devm_reset_control_get(dev, NULL);
> > >  	if (IS_ERR(dp->rstc)) {
> > >  		dev_err_probe(dev, PTR_ERR(dp->rstc), "failed to get reset control\n");
> > > -		return ERR_CAST(dp->rstc);
> > > +		return PTR_ERR(dp->rstc);
> > >  	}
> > >  
> > >  	dp->irq = platform_get_irq(pdev, 0);
> > >  	if (dp->irq < 0)
> > > -		return ERR_PTR(dp->irq);
> > > +		return dp->irq;
> > >  
> > >  	ret = devm_request_threaded_irq(dev, dp->irq, NULL, dw_dp_irq,
> > >  					IRQF_ONESHOT | IRQF_NO_AUTOEN, dev_name(dev), dp);
> > >  	if (ret)
> > > -		return ERR_PTR(ret);
> > > +		return ret;
> > > +
> > > +	/*
> > > +	 * Disable IRQ a second time; this ensures the interrupt is only
> > > +	 * enabled when the bridge is attached AND runtime PM is enabled.
> > 
> > I's quite unusual to disable interrupts manually when runtime-suspending
> > a device. Please explain why this is needed.
> 
> It ensures there are no issues with spurious interrupts. Running the
> interrupt handler while the device is runtime suspended is a safe
> way into an SError. FWIW I don't expect any spurious interrupts to
> arrive, but it's also not very expensive to handle it in an
> always-safe manner.

Please document that somewhere then.

> > > +	 * Also register a devm action to restore the correct balance during
> > > +	 * device removal.
> > > +	 */
> > > +	disable_irq(dp->irq);

-- 
Regards,

Laurent Pinchart
