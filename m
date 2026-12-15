Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331159;
	b=wU70ImGOwrgZb4/gemlAHFAXgZCfuLXsdGGNYId7cAJ0w+7eBlKcXjvhhXDNg3Zibnru
	 ENfXGjOM/woF6iwo+Vr82vw2zzUgPtr7v/p6cX9GbUieNGAQArj2C4AqqTBYpS+DpuFAc
	 G4kZnhQl9jHn67S2gS7yhVIoad0BDBbOyarufcMEcXeEkApAIabbB+dwJ3rcmzhRt6pJv
	 mIVwwl/p6rxh5tTxRbosf3nhVcGCKZQTtrKWq6gn/QAIOm106bShi79SMAt3kl3ksMBGG
	 1nJRGqZWtKRpzndV3qiREken7pSUc2P8okml25anKRqNBXPaDnfq89zIxYAKYHgcFUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zT8vNjSEDznpEJ86cO2LxMT7DZMXuUo5c31hUd55L/4=;
	b=F/Z36zrSXfsje4Fkg3aJQaOpCwggxidzQLsxa+GgoZ28P7glnQhH0/IFvU/XTdl2ihZW
	 O5LB32HRs50OMJRSWSdkMRA5+f1pOfG4uTZdE33MS/8Dxt9rRthxNaeZC8jfusDHbwaeR
	 aWBXeyTYGEdSJtLYIlDmxWr+pzh5AsV2XfMcwmpbx0rpA6rjV6qp6mqDzMI/lyUDelt8g
	 sLvVqFxKHw2D9xueTA9Ew9SypFdPZC/Fq85LwUqaOOH2tLN/s8Ogp/M8JUx9yHtND6CGn
	 GKTfxuu4o3avVVTE0H39gEdfrmStEt75V2l2xWDdPFtHWPaJ/S2z2wT3Ifr0sXdaMFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LgPOV/D7";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F812606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F812606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgPOV/D7
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so5570565e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331157; x=1797935957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zT8vNjSEDznpEJ86cO2LxMT7DZMXuUo5c31hUd55L/4=;
        b=LgPOV/D71QM2ryjOGkP4zKIPvqFWro0zRbJGHUDNrNe1LZn/czT1ePsTg6tVao3T1b
         5xc+Jxh5Qx2oOLxx2kelABP/dr+t5fNNHFAZXb2NVRY6Traj9w0OCYzG+flkTk7f7TUh
         U5+m61fwLiT5xGkIsiY2ixAPUMF6+CBRem4btLjjl0Tzdk5hncJTm56vR1bE2+q5cKBo
         soEpBB0Qet/A5Tr7qx57dWY1Z3xFp5oC4RNUcn0zCoM+7kmVdGtq0ORB/bqH5+VhwcSn
         v3lw0FTwPsqJnaqSdwziJh/8CkgBk0bOC/ckndx38/BuCr0Vm1Qju119a+/KQXRgL10J
         GGQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331157; x=1797935957;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zT8vNjSEDznpEJ86cO2LxMT7DZMXuUo5c31hUd55L/4=;
        b=sbtnLM9k8/WDPNUHGRSv1Xe/RK2H5KWOVQbqy7onDUoZozS5q23IZWDY5C7q+EWNOS
         3mdkmbg21ykXA/2P6xEJJP5ijinhcCjKvaBZR6p+Hq3u2bD0hHiLUWNYsfigm6pNnM4a
         DIN9eXU6FbAE09GOm6NeYtt7RCl9OkrJDcJv7FVb5nJnfDOgUh/uEkLUCcd1QZXmqeEv
         zrgPEYQ+oKsV+7LwiVQgNwVnbkjw2qNDin2ibrUnwAgHRXyHUS3blSSuNrIYuh0WTm2D
         c7NPryfT+xFuEpr/qDJf42VDM0mLDHQZchXY59L+XoLyr86QU1AqSOshwL1s1IZN+KWU
         VeSg==
X-Forwarded-Encrypted: i=1; AL+hErE3SLr03Ga9OMhLJWCAxp67PzYpZrP2b7ELjzIHQkBInFgBozNM/lrgV6bprycWLp9vR4cBjYp72EJfrxY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WRWOMC8IH8lGGfQuXmmIeO8BvvvHGz8CfVx4Tl23Tm/3TQ0La
	34u+LVelAr61Eu8GpxXyg0RE0T68rBfLJW88Adi9cSnFS9SFxSj6Le0=
X-Gm-Gg: AZFdTZfBCjQ6HkU0pwjFfYSNOMS2/8uPwYZQcpFOhSY+fAOvXQ+mPMPyuaLgl29gwmg
	M3TFV0KtGk2TWqYCc+Qw7gP/ncvxTvmEEEru4p4PorwdBFPW24v0lCAimBQIbM6Jw1KKqj5X7Eo
	NuI0gvEEbSinhNybBk3+ygzSanm5XWbfY2hzFjDHgEk9w+f/itNdtBp28PjkiRs+cW8FGhJTESD
	KEvLM2cTBF6JTnM/jlREGgaGJEuwQdrvH1Aqdv4ALnngIGWMJMrbWK5ZP+Ess4gbw14aRJz9nGi
	2NyXJ+yB0Q/t58aFb0GJRK4MT6ZXxRcvLu2p8xmZIh87DY5KIskEdJ4fMmMxqIVvOiM4JITkLom
	4Cn8MLyEkSpgN5NjCAI6VMU6ggCdCEMmLHmNBLVk55ZIZeLBJuA7MX2nM9Vy9vFtnf2Z6lm/jYQ
	wK1oo1fflfzw3O9P4grAbR39J6LVZb2nZsjfkj2D6Bz9ijB0GsY1mICjUN/MQ/QHmuIPeTot8yq
	dT+TyMj7eVlAF/j40RdvkGOMecSoMSZ5IRnOvoQ5okEEraHBE4j578a2DVUZ1CVsS5K63Lzxrpp
	FuIFr4nbJvEfjyvBEeUWDVh92X4gEDlblv2IpZVlBBMw7v+zE6Q1voE7LqrMhEfgsJYUDTp9oFj
	oKxZFpKztg0EQ5ougu5IN0CogViQZ3DrYGVQYf5I3
X-Received: by 2002:a05:600c:6298:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bc368d8cd1mr166083515e9.35.1797331156916;
        Tue, 15 Dec 2026 02:39:16 -0800 (PST)
Received: from gm-5411 (host-94-89-17-99.business.telecomitalia.it. [94.89.17.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm72021595e9.7.2026.12.15.02.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:39:16 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: chaoyi.chen@rock-chips.com
Cc: Laurent.pinchart@ideasonboard.com,
	airlied@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	gianfranco.mariotti94@gmail.com,
	heiko@sntech.de,
	jernej.skrabec@gmail.com,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	luca.ceresoli@bootlin.com,
	lumag@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	neil.armstrong@linaro.org,
	rfoss@kernel.org,
	robh@kernel.org,
	simona@ffwll.ch,
	tzimmermann@suse.de,
	u.kleine-koenig@baylibre.com
Subject: Re: [PATCH v2 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver
Date: Tue, 15 Dec 2026 11:39:13 +0100
Message-ID: <20261215103913.10914-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <a6e2b934-02bd-4591-9dfb-5c1387b73fbd@rock-chips.com>
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com> <20261214183334.133780-3-gianfranco.mariotti94@gmail.com> <a6e2b934-02bd-4591-9dfb-5c1387b73fbd@rock-chips.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Chaoyi,

On Tue, Dec 15, 2026 at 02:30:12PM +0800, Chaoyi Chen wrote:
> > +	usleep_range(10000, 11000);
> > +	gpiod_set_value_cansleep(rk628->reset_gpio, 0);
> > +	usleep_range(10000, 11000);
> > +	gpiod_set_value_cansleep(rk628->reset_gpio, 1);
> > +	usleep_range(10000, 11000);
> > +	gpiod_set_value_cansleep(rk628->reset_gpio, 0);
> > +	usleep_range(10000, 11000);
> > +
>
> Wrap this code with if (r628->reset_gpio) {}

Makes sense, that also avoids the 40 ms delay when reset-gpios is not
present.

> > +static void rk628_cru_init(struct rk628 *rk628)
> > +{
> > +	unsigned int val = 0;
> > +	bool mcu_mode;
> > +
> > +	regmap_read(rk628->regmap, GRF_SYSTEM_STATUS0, &val);
> > +	mcu_mode = !(val & I2C_ONLY_FLAG);
>
> The mcu_mode is very likely 0? In this case, no additional read is needed.

True, when driven from Linux over I2C it is always in I2C-only mode, so
I'll drop the GRF_SYSTEM_STATUS0 read and just check rk628->version.

> > +	if (rk628->version != RK628D_VERSION)
> > +		return 0;
> > +
> > +	if (adj->clock <= 0)
> > +		return -EINVAL;
> > +
>
> Do we really need this check? It seems no one does that.

Agreed, mode_valid() already checks the clock range so I'll drop it.

> > +static void rk628_bridge_atomic_disable(struct drm_bridge *bridge,
> > +					struct drm_atomic_commit *state)
> > +{
> > +	struct rk628 *rk628 = bridge_to_rk628(bridge);
> > +
> > +	if (!rk628->powered)
> > +		return;
> > +
> > +	rk628_lvds_disable(rk628);
> > +	regmap_write(rk628->regmap, GRF_SCALER_CON0, SCL_EN(0));
>
> I think it's rk628_post_process_disable()? Add a simple helper inline
> function for it?
>
> > +	regmap_update_bits(rk628->regmap, HDMI_RX_DMI_DISABLE_IF,
> > +			   VID_ENABLE_MASK, VID_ENABLE(0));
>
> And rk628_hdmirx_disable()?

Will add both helpers in v3.

Thanks,
Gianfranco
