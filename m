Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116419;
	b=CTcAkcu1PE8vwDYlucSOL04rFwAfqIpRw8TxJxp8z3ZnMbZNinf6KcZkxP9zLWX/PUAH
	 eEN1Oc6xWy39ZokU8TBGrsyLE6JxwKiRECo8ViKddKK47Au+l7xebOuYhd3e/79SNyisk
	 UqBE9t+qUhBLzsqmX3ZJlHqAJGcI5k6UGiHvySKd8RjPdWbOCZkCzyrthBEp5n2bJ/ibQ
	 t5qMZEExApIeIsJzHxXUm5l+1+Nm43pEBI+PQ1FgIEUE3p7HgobO2j/SKUIh3TNON+5yO
	 Sn8ZsZu8Q5M2Gak7JKUEoHLM4s0qhExE2csTEH8P3qeZi00muK1rYYdqNQK/YasDlpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116419;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=03xA1lraU/k3VynWGWinNx8Q4mHRymiQkcNwQaKKmFs=;
	b=haxhcmJXlvEvgmEoqpCve3X2dMgqHJ0hYwVMpdwHzGyBsL+LznucPKlsjsgYciUcwk4o
	 PQPRaDwLMPN+AHb0IQfoO8Iu/B91e9XlC5DOdb82p14l/RMy+mUQApXGzvEa0k1XCPyrS
	 aIJfl66arS/yG/phzDxvkO3YZjS5/C53ifgKDqwJYOdKvUUzr6HxYGrbCOEDUJV7yg10Y
	 m0RLQQJRCJXaZsh5bQ7846kuZymYD2zNTuOcIaAJfFGABKD6/Zl+o9EHEc/eOWrFb1NX9
	 1gK2Llmkeo3Ojj3LUAVL0YR6ARfFFgoW2LipXUWX8eSaHcJvbQG0/KBjKwbmFp3P0GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=r3giA+Vh;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 301F4606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301F4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=r3giA+Vh
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 38A7414BF
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:13:35 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id CF8203F7D8
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796116418; bh=dJbCk+sEiYLLU0dcDg/MmU+afvdti93oetLyqsBrY2I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=r3giA+VhtROhHFauRjj7mGKIo8NMgW4JrP0LbpsPTdqrzY+0cPqbQjO0FZC9CdejX
	 snlX4ZyNw2nbDjuezsmQS4lko3sxgsKEwpuYnZL0Nn0jiZuK854cmlpj7D1gvT23V2
	 YU0KslHmlLlPdOgCdZ1QoC3iV9V+NVf4HMEDEYmo=
Date: Tue, 1 Dec 2026 09:13:18 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Luo Liu <Luo.Liu@cixtech.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Russell King <linux@armlinux.org.uk>,
	dri-devel@lists.freedesktop.org, Ayan Halder <Ayan.Halder@arm.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	Wuyi.Shen@cixtech.com
Subject: Re: [PATCH v6 3/3] drm/komeda: Free the IRQ before clearing
 dev_private
Message-ID: <aw6PrpQzB0cU2lYl@e142607>
References: <20261201032435.969586-1-Luo.Liu@cixtech.com>
 <20261201032435.969586-4-Luo.Liu@cixtech.com>
 <179611484744.647574.2802243177232479190.b4-review@b4>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <179611484744.647574.2802243177232479190.b4-review@b4>

On Tue, Dec 01, 2026 at 09:47:27AM +0100, Luca Ceresoli wrote:
> > The interrupt is requested with devm_request_irq(), so it remains
> > registered until the device is removed and its devres resources are
> > released. komeda_kms_detach(), and the komeda_kms_attach() error path
> > taken when drm_dev_register() fails, clear drm->dev_private before that,
> > while komeda_kms_irq_handler() still reads mdev from it. The interrupt
> > line is shared, so another device can raise it in that window and make
> > the handler dereference a NULL pointer.
> >
> > Free the interrupt explicitly with devm_free_irq() before dropping
> > drm->dev_private. free_irq() removes the action and synchronizes with
> > any handler in flight, so the handler cannot run afterwards.
> >
> > Fixes: 2cfb1981dd0d ("drm/komeda: Make Komeda interrupts shareable")
> > Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
> > Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>
> >
> > diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
> > index f55770511276..ebf4459eb209 100644
> > --- a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
> > +++ b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
> > @@ -336,6 +336,7 @@ struct komeda_kms_dev *komeda_kms_attach(struct komeda_dev *mdev)
> >
> >  free_interrupts:
> >  	drm_kms_helper_poll_fini(drm);
> > +	devm_free_irq(drm->dev, mdev->irq, drm);
> >  cleanup_private_objs:
> >  	komeda_kms_cleanup_private_objs(mdev);
> >  	drm->dev_private = NULL;
> > @@ -350,6 +351,8 @@ void komeda_kms_detach(struct komeda_kms_dev *kms)
> >  	drm_dev_unregister(drm);
> >  	drm_kms_helper_poll_fini(drm);
> >  	drm_atomic_helper_shutdown(drm);
> > +	/* The handler dereferences drm->dev_private, which is about to go. */
> > +	devm_free_irq(drm->dev, mdev->irq, drm);
> >  	komeda_kms_cleanup_private_objs(mdev);
> >  	drm->dev_private = NULL;
> >  }
> 
> The patch looks ok:
> 
> Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> 
> However it's better if you send fixes in a separate series as suggested by
> Köry in v4. But if you send them in the same series, at least have fixes
> before features. This is because in DRM fixes are applied to a different
> branch, so a fix after a feature patch might just fail to apply.

Yeah, but we're in -rc5 now and the fixes are not critical, so I'll push the
whole series into drm-misc-next. Stable will pick the fixes up once they get
merged into a public release.

Best regards,
Liviu

> 
> This was a suggestion for future series. For this series, I'd not add more
> noise by splitting this patch into yet another sub-series. oving it as the
> first patch should be enough.
> 
> Luca
> 
> -- 
> Luca Ceresoli, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
