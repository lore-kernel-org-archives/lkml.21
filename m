Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702224;
	b=jeBR6ilkSlrNp+3vZew+f/poNOedV5sw46YMVpmSVzjv/4d2yjPykftQAFuYGznPIi3e
	 4oTpHXrNVO4JTia0ppFLIvOmc1rper+jDutWej2eRd7QTcpqFb60/ZVDsYy9y8D+HIs5d
	 9N8xuq46u3AzHftWVPuEhWihcPFAamwQGscMnxYoOd27DFeKAPcDwO49rsFlMleDcHpcd
	 8UbKGF2saElbNj+A5ZZ8RZsxxWA1dhVGe6/acgqUdCD+BS2lySO6Q4g9h6XlXnlfm/vtk
	 iqZ1tw6IsGLU1S7iD/26sMEhuSyTsuD94pWzIE4lJA25dxYlK1btq96KEu4y2KcHO5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=Q5jPN8mBaw2dvf4EMtBHfIRaSL5aZEB/qDGMicDIiRs=;
	b=2+a5W/ilJOJ/Z3Xb8j0GsqyeEZzuUkIXcNEIJD0EgYfLnCCcvsb93uRGo0tH55Oc38V6
	 1nUJlE5KUU7nsk8mbQvjq477VJ58gOnHpn+MTqcbTD8IBjAg0Nns7KpU2rruGARvO4CVN
	 tbFFoMg4YzI1PpMSvHFgYFRqu7QoH5c+/y1JJZ8D4kVayqeJhGZB32sJJHUnTSZ6NtKpE
	 2J+mXOyRg+Xm1waG9uR1QQEXbcpO2MOByjne5T552fJ5fdWsMGte/CEvc1PwqIG4dcGNw
	 6LS5M8K6hfwBT0oJNNkFYV1n23kiNDJ2YzpQKOw2bgU8rN1Ij0iQhJspZmhSVopwcsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=evr8FUpp;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D68606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=evr8FUpp
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so7721525e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702222; x=1799307022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q5jPN8mBaw2dvf4EMtBHfIRaSL5aZEB/qDGMicDIiRs=;
        b=evr8FUpps+qyT/kIzT3MYpWVkV8R8CdqOj4Brsh6p8dZiaHmq3+kAlWuxhdxNARrbf
         IvxWI5BrOw807VZiKKG/tv7G0bwlp0jclJb5ajbn9rFfy83aTx0KU2w8n+0WGzRdXxPu
         OLs85qEFXgOX9hb6Rcv0ff+3TDUUftV7Pmhd/xwYoxqulaMTw++3j6s8LlBbsKwmLf0d
         Aphro1ickzJrLVKXdVAl1az2fE31AGFuQPboDPrSxTvWM5PEujmGjM8/bFcSpqCVHg+m
         5oN4tKUuizBJvbYzcYfWWYniZ4HQTkz0nTyIL+OTi3+nz0Fds7fCFrEqsitNL73MX3NS
         M5Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702222; x=1799307022;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q5jPN8mBaw2dvf4EMtBHfIRaSL5aZEB/qDGMicDIiRs=;
        b=Q93qYRtiI6/QO1BJMsCPGtCPvX1Qfe7V0wNcrvCToSN1EYhDyaaKpyZ/kaGtV9U2Eg
         w2f/nzCkV4XpkKqir7XAAH/rwvDUffs+159b1G2BBge73p0Xek1tTlcUcnGQze4ls+HW
         vajSWuO2nOMSV9bkAuhxTmmWGU3h1F1KokTmlC+5gu+Z7fwU30IXzjebbhdH/VzRkuSf
         OfrKJAr+bjOH5TBt+sBTGL69XDX3FZyjyBOHyR6Rh26ZpIfCeOUq7cWSaRiT9Zj5Tsxk
         54X3w4WfItNwbY3mL4tR67NWlSsAJlEzcdXAdYyEfAHhIOQpPTnYzdVOo2Zu832UDUdG
         G1xw==
X-Forwarded-Encrypted: i=1; AL+hErG8duZgWgooJxIpx30HQYNTbhH15XnVkPU13G6XNy8zhpc0JJOtpEzWOO1iHzTgj2h/UI3vUfb2uWZ40iQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEoAw0uyC2q0/H0BJ8kYq2XjchS4M8S4zK6xZsfuCFuOH7AzBt
	lc3J7kNEcHnWMEUex0z3OAsiCMS955RGl9RXjrsqdXDHVL4Kzmw52pg4
X-Gm-Gg: AZFdTZc+h7b321JR/NHOewDIOfMeoOSrRNJhUAMd+PYNCcVHtRbzBElbgTMzPuO+cJQ
	xURqaGHVlAm6DqXuvgi6wXMHNbMBFx2jSaqVLZmq+xxgvS7K/rq0ltViaTQvgjJzLsLFD1I5XKL
	C4u/3fOEJ2TUmCpu5H4agTdHQ7oRsgNxLY6xZO9ZAMEzTLpJ5IQTtnDw8Z4kjIvv1H8cQIznC/k
	kN52cOdKYCYcugKYWmMZMYVqJnWk0eLKpH4IwTYXIhiXeJ2Z+qwcmvlAPo/Xb/SGFbg4/rl3r9O
	25oJnsZ+Ls71JPlptIk26o8ht8dXQBiUtfm9F6+quqHfJlgghA5vAGDIIKBaOhZYAWzLSFxKkZb
	pAqgDVBdzg5AbAuzsB3OG8WwLPItwCQu/Q6hhJNwzL6lvxViOqjeM354Q1mlQEThxzrLuAGGbRI
	NG+8YFa6FF5Bi8+Sby6t8EA+WYuDkx0bASjEN9rMuoMqrRzj+hWzU5I0eu7Uz76LVBTGd6hlgck
	WvmWiMqhiVbZzyZ6zZFbye/UKWNWtKw0hiF4juOY4wIy7lHKBXFjJ3G+FDtmtc9t7I03DIBSS4l
	CRXblGeCkNIrbFnZ9amFbKJ5tKupwSre2A1Ep4YHfP7dGkdbXNTC
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr414974815e9.4.1798702221764;
        Wed, 30 Dec 2026 23:30:21 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm467084765e9.4.2026.12.30.23.30.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:30:21 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Hwangyu Choi <asdsxc@nate.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	=?utf-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito89@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/vkms: Register configfs last in vkms_init()
Date: Thu, 31 Dec 2026 08:30:12 +0100
Message-ID: <azYDwt-f1JGYBsGr@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227115308.1432-1-asdsxc@nate.com>
References: <20261227115308.1432-1-asdsxc@nate.com>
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

On Sun, Dec 27, 2026 at 08:53:07PM +0900, Hwangyu Choi wrote:
> vkms_init() registers the configfs subsystem first, and then creates
> the default device. When vkms_config_default_create() or vkms_create()
> fails, vkms_init() returns the error without unregistering configfs.
> The failed load frees the module, but vkms_subsys in that freed memory
> stays linked in the configfs subsystem list.
> 
> I hit this when I tested the error paths with fault injection (failslab
> with the stack filter, to make vkms_create() fail with -ENOMEM). After
> the failed load, there are two problems:
> 
> 1) Loading vkms again gives a list corruption warning, and the load
>    fails with -EBUSY:
> 
>   list_add corruption. prev->next should be next (ffffffffb9f7a1d0), but was ffffffffc0a6e0c0. (prev=ffffffffc0a6e0c0).
>   WARNING: lib/list_debug.c:32 at __list_add_valid_or_report+0x14b/0x1d0, CPU#2: insmod/1112
>   Call Trace:
>    link_group+0xb3/0x2d0
>    configfs_register_subsystem+0xc8/0x530
>    vkms_configfs_register+0x39/0x50 [vkms]
>    vkms_init+0x16/0xff0 [vkms]
>    do_one_initcall+0xc6/0x560
>    do_init_module+0x30b/0x940
>    load_module+0x5e9f/0x7f90
> 
> 2) mkdir in the stale /sys/kernel/config/vkms accesses the freed module
>    memory and gives an oops (needs root):
> 
>   BUG: unable to handle page fault for address: fffffbfff815ac17
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:kasan_check_range+0x194/0x200
>   Call Trace:
>    __kasan_check_write+0x14/0x30
>    config_item_get+0x26/0x70
>    configfs_mkdir+0x283/0xf30
>    vfs_mkdir+0x2ae/0x730
>    filename_mkdirat+0x3ee/0x5f0
>    __x64_sys_mkdir+0x6c/0xa0
> 
> Unregistering configfs on these error paths is not enough. Once configfs
> is registered, userspace can create a device with mkdir while
> vkms_init() is still running. configfs_mkdir() takes two references on
> the module, and configfs_unregister_subsystem() does not remove the
> device: it prints "Tried to unregister non-empty subsystem!" and
> detaches the subsystem with the device still in it. The device can then
> no longer be removed with rmdir. The failed load frees the module
> anyway, so the device points into freed memory. With the pending module
> patch that waits for these references [1], insmod never returns instead.
> 
> So register configfs after the default device is created, and destroy
> the default device if the registration fails. With create_default_dev=0,
> only configfs is registered, as before.
> 
> This can also happen without fault injection, when an LSM denies the
> sysfs node of the default device in security_kernfs_init_security().
> 
> [1] https://lore.kernel.org/all/20261207114202.3068-1-mjambigi@linux.ibm.com/
> 
> Fixes: 13fc9b9745cc ("drm/vkms: Add and remove VKMS instances via configfs")
> Cc: José Expósito <jose.exposito89@gmail.com>
> Signed-off-by: Hwangyu Choi <asdsxc@nate.com>
> ---

Could you trim the commit message down to the key change? Background like the fault injection and crash logs fits better in the cover letter — in the commit it's just noise. Short and sweet


> v2:
> - Fail the load again, and register configfs last instead (Oarora)
> - New subject, v1 was "Don't fail the module load if the default
>   device fails"
> - v1: https://lore.kernel.org/all/20261227043219.1238-1-asdsxc@nate.com/
> 
> I found this with Claude Code (Claude Opus 5.5) while it ran fault
> injection tests for me in a QEMU VM. It also wrote most of the patch,
> the commit message and the tests. I picked the approach, checked the
> code and the logs, and I am responsible for this patch.
> 
> Tested on x86_64 QEMU, drm-misc-next 5eb3613c6c87 (one build with
> KASAN, UBSAN and kmemleak, one build with [1] and without KASAN):
> - failslab in drm_sysfs_minor_alloc(), configfs_register_subsystem()
>   and drm_sysfs_connector_add(): the load fails, nothing is left in
>   configfs, sysfs or /dev/dri, and the next load works.
> - mkdir loop on /sys/kernel/config/vkms during failed loads: only
>   -ENOENT, no oops. Unregistering configfs on the error paths fails
>   this test, details in my reply to v1.
> - card held open during a failed load, with [1]: insmod waits until
>   it is closed, no oops.
> - The WARNING in drm_mode_object_unregister() when drm_dev_register()
>   fails is old, it also happens without this patch. So does the UBSAN
>   invalid-load in drm_connector_cleanup() on a normal rmmod (the
>   hdmi/writeback union).
> 
> Louis: Sashiko said the vkms_init() error paths need rcu_barrier()
> with your v8 15/42 [2]. In v1 I said only vkms_exit() needs it, but
> with v2 the load fails again, so the error paths need it too. Sorry
> for the confusion.
> 
> [1] https://lore.kernel.org/all/20261207114202.3068-1-mjambigi@linux.ibm.com/
> [2] https://lore.kernel.org/all/20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com/
> 
>  drivers/gpu/drm/vkms/vkms_drv.c | 27 ++++++++++++++++++---------
>  1 file changed, 18 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index f851cef..dcee3d4 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -222,12 +222,8 @@ static int __init vkms_init(void)
>  	int ret;
>  	struct vkms_config *config;
>  
> -	ret = vkms_configfs_register();
> -	if (ret)
> -		return ret;
> -
>  	if (!create_default_dev)
> -		return 0;
> +		return vkms_configfs_register();
>  
>  	config = vkms_config_default_create(enable_cursor, enable_writeback,
>  					    enable_overlay, enable_plane_pipeline);
> @@ -235,14 +231,27 @@ static int __init vkms_init(void)
>  		return PTR_ERR(config);
>  
>  	ret = vkms_create(config);
> -	if (ret) {
> -		vkms_config_destroy(config);
> -		return ret;
> -	}
> +	if (ret)
> +		goto out_config;
> +
> +	/*
> +	 * Register configfs last. Once it is registered, userspace can create
> +	 * devices that hold module references, and a failed init cannot
> +	 * remove them.
> +	 */
> +	ret = vkms_configfs_register();
> +	if (ret)
> +		goto out_destroy;
>  
>  	default_config = config;
>  
>  	return 0;
> +
> +out_destroy:
> +	vkms_destroy(config);
> +out_config:
> +	vkms_config_destroy(config);
> +	return ret;
>  }
>  
>  void vkms_destroy(struct vkms_config *config)
> 
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>

Thanks,
Oarora
