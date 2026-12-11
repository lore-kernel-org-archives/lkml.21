Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995775;
	b=Es/b5DnUmptArnv388NCnoZ/ENhrJuOJsBAFx/NJpngAbXDYZwdZHIpG8U2lkTM+cyWo
	 gA2WRtheJmEJ44kGX6FQUj5m/PMxidNN1bCFlG2v7zZd0lo3ltU6Hf9GjEHmrgoWAc+D+
	 ZNVONqVVtyfpLtmVpEA4/etkEPJ0pUVx4R1Azf0FM21BXrDa0PLvyBAuMb6lszWWv36pb
	 ZpceaAbgN6FszjRjDy/x84MZRTUmV54zPrj/hKuApbGS2tnKAeiJGuN4l8G7NODz1w8Jj
	 jsa2C83PTLCQokzsNLdT8HliWNdt2+fAN5mi/8cXRDtnZvdtV+RWqn9mtJLxQSPpa3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995775;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qf6vgNIkMSOXIMmVgXRvQI7SDGDaDfbPrqgoVfqjBgI=;
	b=WS6jIe8DgJXDl+8PGIpEppsREMnpRd2mhyDR+RQeK5clhzMYK4fBwFD3DjZeQz5lz+Yb
	 ek8caPGLFROGR9cAp/+HvUB/in3dT9rdHYRWj0CT0SeLrtDqszQ0P1UH2QC5fSkQK6eqT
	 n5MIlNSOoNIU+pZkh3bPh8I2l3SbMFbovmKAKrD2CdXpYQYyA53fb0iDtCLdDjrQ7iYHw
	 65nNR6uCCkPxrrqIKk9fXV/K3T1QbdRnpGUdAwNkYPJ4Q65jZ3tI2nWcxhx/lDHxltUMY
	 nrmsJB4Po6NR0wLCCndS6dksQXEazWkQqL7c9Z/GAj/3QpMpXeCLnR+6UhkcjuuG8Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gh1rZXwp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=G8DeP5se;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDCA606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDCA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gh1rZXwp;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=G8DeP5se
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796995773;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qf6vgNIkMSOXIMmVgXRvQI7SDGDaDfbPrqgoVfqjBgI=;
	b=Gh1rZXwpIYVdsSjPgmLyT131bvIRbF9i5sNJSEYCgmujvmy7oo2GtOK3zhLegs8kaIxaEq
	k8/yinNiylfD06rkHozJD+Goi1Qt/jtXRRgJA5STElN2MEJ9s78dIUR6pOyPn/WuqdPDOD
	rZonpC0TTI+sAC4B+noNjJTGcEoNSW4=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-569-rdHnhIYfNSKRioRJU0SdOQ-1; Fri, 11 Dec 2026 13:29:31 +0000
X-MC-Unique: rdHnhIYfNSKRioRJU0SdOQ-1
X-Mimecast-MFC-AGG-ID: rdHnhIYfNSKRioRJU0SdOQ_1796995770
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so7728995e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796995770; x=1797600570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qf6vgNIkMSOXIMmVgXRvQI7SDGDaDfbPrqgoVfqjBgI=;
        b=G8DeP5se0EHyEwAtqOEOvFfVe9wYwJHmlzMrftfEwdoNojjjTl/GcWwMfFPoxCHhwA
         apCNOqtYhwlh1pdNl65mm6pkoN9JhOo81oax+5dwTlHlU35YR3SdhN2+stXzeUBoO8bN
         w6MtKi/2eRnBwTXn+cj751+NKObuNKNaV+6T/pfZ/imfjukDybxLsoY/KsCG9z0jjfSq
         +qmKMHuldKZwk747AZBhkfClMglQMqEU7psH5b8Gep3QFBJFImwi9PmngbZeJjFHxb05
         Essh6YBkwk3Y4MCyw59TmD1v6zSJKCWuhDEEvE7RRcv6pKPkfQB7HL8BxJGQT1SuSFH/
         VlWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995770; x=1797600570;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qf6vgNIkMSOXIMmVgXRvQI7SDGDaDfbPrqgoVfqjBgI=;
        b=v2K9k7krQTzJftNvl/H89OnCzhSurjsl26MWde65cxhb3wt8b82gFLDhnu3+dGpROQ
         pNlyEUeEw9P5HTGs5jSr14s6fR7wccyrPDNO69P5Br+KYQMbAKwp0IawQSLntyusN0mz
         r+fQx7/rrIhIx+uyG2qFvmvUF8cb+gYscQipcwiyDcsrmryycRGYlgsqt+u5XyDs7mhf
         jrglB7tx+F84D9zWLcVSfReFqwzPHVdOyJeCb0Ipkldmhie5JPh9Pu6p363oMbzU0MwQ
         Ydoy1oz2fSmdQ0VJKDsdyyQ7bFUftgJR4uHWhJWaxvU5S+1Nfya79sQBClUKLePKuyAr
         XLAA==
X-Forwarded-Encrypted: i=1; AL+hErFvQ3Rnt8RaUKBNiXuiGHKt2dvcwV4CNsjE5bL8lBdBh8+wbaYTxIVlHUyxYaawtdSueBCr1/RxVDsDmuo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+I8B/zglVsCEyAqfSJvYwN+Mc4cVb5diohf9CEZOY9YYWCtwEM
	qCy7mhwYuvyZUlPon0oIf4ev4YWcarENyn9QR89ugKRxCB47Fb3xLl8PM0Hmyovz7OtcL0lB2eQ
	QWK3ZYt6fKlFP9HLFar56yvlVojeuh7lf6jCO/6ud4CYE69ouEVyTG07R6ri/1XJPOw==
X-Gm-Gg: AZFdTZf+KF52AT+Bd/R738ajINA5HoqtAbQq9Sxap114iAA+dWtA4WWMlVJvDPyqOFx
	Mo6l4gT+JH8wcnwQ+DSCEHFMZvUgomgBEyZ24tYFZlracqySlIGXtyy0hWVqNpOR4/iHT1NcdsA
	+0ioRLedy6VjhI2nru3jlWZo1x8gQ2t6c3teIbZIwg5pzfh5hd3I0mYObg1suQSZ6TkQdRkPbPu
	5e/Z90wcOXgk+hUzdtD6E8AnVH+7b/b1xcKmu5wJ8r3Tqys5WgPAHM2FoKPoQUaz+mOXKb96LKl
	ywoOguMmLRm2u/hwF20HH9ZESeV2VTahv5t7uGoqI2K/3xIan+PmEmJ5TeJHqRxh3nij7vKwc7g
	4YBIBHdZfMIDQP4dWLd4U6aHRcUNr6CQxRyXIirtEj67QfrEVkrmMwID06PMxBdXxj5L8wdPF05
	U/ZAyg/viZMRC/bNOb37pW
X-Received: by 2002:a05:600c:5486:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bc27a34021mr51137725e9.20.1796995769989;
        Fri, 11 Dec 2026 05:29:29 -0800 (PST)
X-Received: by 2002:a05:600c:5486:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bc27a34021mr51137235e9.20.1796995769538;
        Fri, 11 Dec 2026 05:29:29 -0800 (PST)
Received: from ?IPV6:2a01:e0a:11aa:87f0:ea69:b2b0:2dae:5ef9? ([2a01:e0a:11aa:87f0:ea69:b2b0:2dae:5ef9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70df31sm70857385e9.2.2026.12.11.05.29.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:29:29 -0800 (PST)
Message-ID: <7f5f78f0-2d3e-4220-948e-34d99dde0c92@redhat.com>
Date: Fri, 11 Dec 2026 14:29:23 +0100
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
Subject: Re: [PATCH] drm/log: Give each drm_log console a unique name
To: Chris Down <chris@chrisdown.name>, Dave Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Javier Martinez Canillas <javierm@redhat.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Petr Mladek <pmladek@suse.com>, John Ogness <john.ogness@linutronix.de>,
 kernel-team@meta.com
References: <4392a1898f282679524976034d9d66ad5dd26812.1796960450.git.chris@chrisdown.name>
Content-Language: en-US, fr
From: Jocelyn Falempe <jfalempe@redhat.com>
In-Reply-To: <4392a1898f282679524976034d9d66ad5dd26812.1796960450.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 04:41, Chris Down wrote:
> drm_log_register() registers a console for each DRM device.
> Unfortunately, all of them are called drm_log with index -1. printk then
> gives each one the index of the console= option it matches, or 0 when
> it's enabled by default, so with three GPUs and console=drm_log0,
> /proc/consoles shows:
> 
>      drm_log0             -W- (E  Np  )
>      drm_log0             -W- (E  Np  )
>      drm_log0             -W- (E  Np  )
> 
> Their printing threads are all called pr/drm_log-1 as well, since
> nbcon_alloc() names the thread before printk has chosen the index. As
> console= goes by the name and index, it also can't enable the console
> of one GPU without the others.
> 
> This gets worse with the per-console loglevel series [0]. This series
> adds /sys/class/console/<name><index> for each console. With it applied,
> the second and third console above each print
> 
>      sysfs: cannot create duplicate filename '/devices/virtual/console/drm_log0'
> 
> and get no directory, so there is no way to set their loglevel.
> 
> Let's fix this by giving each console a unique index.

Thanks a lot, it looks good to me.

Reviewed-by: Jocelyn Falempe <jfalempe@redhat.com>
> 
> Link: https://lore.kernel.org/r/cover.1796617059.git.chris@chrisdown.name [0]
> Link: https://lore.kernel.org/r/axrdlRWteFEe_aDw@pathway [1]
> Fixes: f7b42442c4ac ("drm/log: Introduce a new boot logger to draw the kmsg on the screen")
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>   drivers/gpu/drm/clients/drm_log.c | 21 ++++++++++++++++-----
>   1 file changed, 16 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/clients/drm_log.c b/drivers/gpu/drm/clients/drm_log.c
> index 9df4217dc322..c9f145249e8b 100644
> --- a/drivers/gpu/drm/clients/drm_log.c
> +++ b/drivers/gpu/drm/clients/drm_log.c
> @@ -6,6 +6,7 @@
>   
>   #include <linux/console.h>
>   #include <linux/font.h>
> +#include <linux/idr.h>
>   #include <linux/init.h>
>   #include <linux/iosys-map.h>
>   #include <linux/module.h>
> @@ -29,6 +30,8 @@ static unsigned int scale;
>   module_param(scale, uint, 0444);
>   MODULE_PARM_DESC(scale, "Integer scaling factor for drm_log, default is 0 (auto)");
>   
> +static DEFINE_IDA(drm_log_ida);
> +
>   /**
>    * DOC: overview
>    *
> @@ -348,6 +351,7 @@ static void drm_log_client_unregister(struct drm_client_dev *client)
>   	struct drm_log *dlog = client_to_drm_log(client);
>   
>   	unregister_console(&dlog->con);
> +	ida_free(&drm_log_ida, dlog->con.index);
>   
>   	mutex_lock(&dlog->lock);
>   	drm_log_free_scanout(client);
> @@ -439,14 +443,14 @@ static void drm_log_unlock(struct console *con, unsigned long flags)
>   	mutex_unlock(&dlog->lock);
>   }
>   
> -static void drm_log_register_console(struct console *con)
> +static void drm_log_register_console(struct console *con, int index)
>   {
>   	strscpy(con->name, "drm_log");
>   	con->write_thread = drm_log_write_thread;
>   	con->device_lock = drm_log_lock;
>   	con->device_unlock = drm_log_unlock;
>   	con->flags = CON_PRINTBUFFER | CON_NBCON;
> -	con->index = -1;
> +	con->index = index;
>   
>   	register_console(con);
>   }
> @@ -458,22 +462,29 @@ static void drm_log_register_console(struct console *con)
>   void drm_log_register(struct drm_device *dev)
>   {
>   	struct drm_log *new;
> +	int index;
>   
>   	new = kzalloc_obj(*new);
>   	if (!new)
>   		goto err_warn;
>   
> +	index = ida_alloc_max(&drm_log_ida, SHRT_MAX, GFP_KERNEL);
> +	if (index < 0)
> +		goto err_free;
> +
>   	mutex_init(&new->lock);
>   	if (drm_client_init(dev, &new->client, "drm_log", &drm_log_client_funcs))
> -		goto err_free;
> +		goto err_free_index;
>   
>   	drm_client_register(&new->client);
>   
> -	drm_log_register_console(&new->con);
> +	drm_log_register_console(&new->con, index);
>   
> -	drm_dbg(dev, "Registered with drm log as %s\n", new->con.name);
> +	drm_dbg(dev, "Registered with drm log as %s%d\n", new->con.name, new->con.index);
>   	return;
>   
> +err_free_index:
> +	ida_free(&drm_log_ida, index);
>   err_free:
>   	kfree(new);
>   err_warn:
> 
> base-commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa

