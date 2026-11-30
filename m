Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045261;
	b=pTArX+2est/rJKwa3gJ8XB+bf8KXf0BKeDH5EQAIhaUnYb9LC4W4E8ryQFAfQ8aYwLPh
	 mFJHBJgj30RwpLUUtNsv2UvVzhPbTxVaL05Kqw0aGDXPj0kdePVRVL04N4CSlaRccYMB1
	 X4UMKyXBRn9sZvM7jg/PS5YNYAmtuqzHuuzyasSTWC+v7pvMIJVlLogJGqYqDyVxmDRDL
	 6GKXEtPIVTuUV5oSUlztZYm+8l3SO4QzELkfSLORIsPhYts7drou1BJ4JnXuc+eYbKXFL
	 wcaOWtJ4rPhCAXhMR4AJD+NdjGPVYc6WBkC4GRQ9MsWycSctRDD9UkBSXQH5UKDBhbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045261;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=bQZS/LefJVLMwJS8oU0P6OQ4r+UbNmgf7PjqgZG8iOE=;
	b=Ez5HGLk22d+1c3ianj0ttyO7RHkbvRm7mz6UdL052jss1b8bBSPFmhtsvBr8y1cXxfWb
	 9iHVK8naCVhIM3PjsC8Q5J75a/vfw03vhMmCF37XYhkJ65HT8o09/Zz1/jPqF5znA1bdU
	 sRdlEKL8hnC/eze8iOtpTszxorH/28PWCYGtwPcma/J3VVqWm2BWybXNmP/nZKm6puj05
	 Bm/HvUWTl8Sdt1SqjIdciOrzg+jC6gcE+jnTjxjD2DPjTv0OPS+Q5m6vEFo9ys0mA8oX6
	 MurycfRJhcD2dCgS+/+v/WOKGQMtUcHVZLsjNCn3IswPy4oV1RtQv+VvbLzapFhxpLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=u9iijtqf;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFBA2606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFBA2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=u9iijtqf
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7119E1650
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:27:37 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 0F8DE3F944
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796045260; bh=z5YBqDFVRVP5okACmEPpMS57LmIv1DRJTfLYmf7QZxQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=u9iijtqfZVE4gC+dahUn0KR1flroYzR0FwkmxJcw09mX2xQsbg7sERZf6acku6WyY
	 ryZ3E+qukIscpdw5SZsHViEQHOD+zcrK7iCwm78v+O/QpCTOhGYt/tVsk7MBhc2Q7/
	 ZAIpOzGftwP+TI/2rHixWjk2ri5FCAH7FZ5fbD3w=
Date: Mon, 30 Nov 2026 13:27:20 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Luo Liu <Luo.Liu@cixtech.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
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
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	Wuyi.Shen@cixtech.com
Subject: Re: [PATCH v4 3/4] drm/komeda: Free the IRQ before clearing
 dev_private
Message-ID: <aw15uJebkYGpkzmx@e142607>
References: <20261130025520.766762-1-Luo.Liu@cixtech.com>
 <20261130025520.766762-3-Luo.Liu@cixtech.com>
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
In-Reply-To: <20261130025520.766762-3-Luo.Liu@cixtech.com>

On Mon, Nov 30, 2026 at 10:55:19AM +0800, Luo Liu wrote:
> The interrupt is requested with devm_request_irq(), so it remains
> registered until the device is removed and its devres resources are
> released. komeda_kms_detach(), and the komeda_kms_attach() error path
> taken when drm_dev_register() fails, clear drm->dev_private before that,
> while komeda_kms_irq_handler() still reads mdev from it. The interrupt
> line is shared, so another device can raise it in that window and make
> the handler dereference a NULL pointer.
> 
> Free the interrupt explicitly with devm_free_irq() before dropping
> drm->dev_private. free_irq() removes the action and synchronizes with
> any handler in flight, so the handler cannot run afterwards.
> 
> Fixes: 2cfb1981dd0d ("drm/komeda: Make Komeda interrupts shareable")
> Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu

> ---
>  drivers/gpu/drm/arm/display/komeda/komeda_kms.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
> index 37388d45b31f..4fabe1aba25f 100644
> --- a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
> +++ b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
> @@ -334,6 +334,7 @@ struct komeda_kms_dev *komeda_kms_attach(struct komeda_dev *mdev)
>  
>  free_interrupts:
>  	drm_kms_helper_poll_fini(drm);
> +	devm_free_irq(drm->dev, mdev->irq, drm);
>  cleanup_private_objs:
>  	komeda_kms_cleanup_private_objs(mdev);
>  	drm->dev_private = NULL;
> @@ -348,6 +349,8 @@ void komeda_kms_detach(struct komeda_kms_dev *kms)
>  	drm_dev_unregister(drm);
>  	drm_kms_helper_poll_fini(drm);
>  	drm_atomic_helper_shutdown(drm);
> +	/* The handler dereferences drm->dev_private, which is about to go. */
> +	devm_free_irq(drm->dev, mdev->irq, drm);
>  	komeda_kms_cleanup_private_objs(mdev);
>  	drm->dev_private = NULL;
>  }
> -- 
> 2.25.1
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
