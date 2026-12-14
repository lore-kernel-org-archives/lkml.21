Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248960;
	b=qG+amwZIBoS7ivTAzDUi1XjOq45ntNQiPyDJuvBrmf1ZAM6Z/ThhVQcWDPZY3m+oUZMj
	 sVQ1QIGsbNoHgHZKc3eg0qNcyUbClLbeedQHyaGw4KuR0sBT5+2ySpGIIkyQQ5ZKXaYN7
	 SIebB5q3w2eauj6Nh5dvURf88tIuxg6pbk59QK7Sh3Ig9kW6GZiMd8btKRMVod6y0Xubs
	 RtoybzCFsvwzhNz0luU7BLI5rU4wKUdl9uIDln2l/lrbEw14PManPGHO4m0rTssoKizZ4
	 GOHbWqW4bEhVZ5u9UTIWNyf5ij3QaPevndm7tuZRiyK8EOCyITmQdK54EKq0E14HZ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248960;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=R9CntHveFQ4fL9xosook14aaW7TmVIj2KsnsMUHfWz8=;
	b=zo8eU5XCqGICUfMUQvm5BstuJnvVMENwgKM6H0IsjGHj5qExxNRi2Gn2FpttI10+0ZN6
	 HYLM/YNzrva5FgOmPJm0/An5nwvPrJH7nl69wH+xpxrzZZ4KnBit0wYKWtPnbkk3VaUFk
	 O60I/RIAprPmxMifh5fioNEU3TsFViw6xsdn9HuQZIa9VufSlFeWMkyypv2McE7n8jHEp
	 Ni5P+RxLPCelxgKd2fnSRocMO93X1U9NvhZLF1ILWqV9WEfzNPFANWWVFjoznnCfuxeV1
	 2RJBdgKidg08SMDWjkioXq/IzisN/fsfWlN7T8wi1D6pZ6pZLb580arIv7QgM35xzhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="XNP7F/yG";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rBIGP+Dj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0336A606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0336A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XNP7F/yG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rBIGP+Dj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797248957;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=R9CntHveFQ4fL9xosook14aaW7TmVIj2KsnsMUHfWz8=;
	b=XNP7F/yG0lz94rWNTYPpNw4eIUB2v5CfN4wCu40HjVq0d5+M47VGytq8muSDv8/7qF7zl2
	gc260a4cja0SQsfXHySas6okO5msUHICWcouFbTBeGbEm2OwrxM5JDVKOWkgt/1td6So9n
	hx/61Ut86KiozCquePjawqhmVW+Ct88=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-635-ayLVRfGcN0eruuCmxUX0QA-1; Mon, 14 Dec 2026 11:49:16 +0000
X-MC-Unique: ayLVRfGcN0eruuCmxUX0QA-1
X-Mimecast-MFC-AGG-ID: ayLVRfGcN0eruuCmxUX0QA_1797248955
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc2ca01c9dso19995965e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797248955; x=1797853755; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R9CntHveFQ4fL9xosook14aaW7TmVIj2KsnsMUHfWz8=;
        b=rBIGP+Djk2fukIV0xd5l2sjrWua4f2DdpFg2V5PAmsuHovSzbykYAQSDNTh8XVtFg3
         oAF6Exyyh0hBCorW3DCap1Hj7Pouw98duC0Alhlt5guRLsW7+4toOF5cMDooG/i0friO
         xxfNrKIMU/lxFeVaCgp92atzt0s46r8D//kox3zuWRuxip7zmNkG+gJlTQJnAHg9UHgx
         JX/6/UbxNUBsMMQTTNcaEkIOWHyebxGw3UOhhclsPoDnaKHcoBawFEjBfy5OJkTKmTI/
         xAIwhLIKLY0GmHMd6BDnygU1LbTVhsTc0Gm2V7WBR6gkAVKaSsTfQWMG1viBmq7dbNzK
         ca4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248955; x=1797853755;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R9CntHveFQ4fL9xosook14aaW7TmVIj2KsnsMUHfWz8=;
        b=FlT5FsJw+gXY9VLUCrb/VKXww7wvbjm+iciLQcW+1r9pZlGp02wlqWdWi1M/bNrPWf
         F+kzJR2YKrEhRMqrw4IAwAyNxMdbtLRpEYp58dzg8Gm/8uxz8HGy8JBh2tAiMOMPr7XK
         urMw5IscWvkjZ7HUJXuEhOGfVRy3bfcnKfnjcKwPJpRyi6wPeLySoREndxFMxk7aX1I+
         czQh7sYuIeNwxYSyTErN9+USwoRC6Cv3h5pLYs9O77fdWFtQJL/rdeuMT6cZnihgSc8X
         vXYam4DAbILjMtbb51DA22Pz7R1n3tQX4wc/UMSuwNG+tAJ7YC95WfNFau0SHMVtU6E9
         16Zw==
X-Forwarded-Encrypted: i=1; AL+hErFKyHGQoDWWk4N3WXAqlV5bwjO5wTW0ZlWjTCsAWpaj2X99bup3Ngi1EN06qnjxLPNs0TbCGiPto6QHwqQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sjcYVKrH4t+howzb32buuEbrf8QLqd8OCL9M+YUsv0Zdp5fmk
	cv/qrO/xbPkB0c/WB9BZusXY10xSFka4wLy3FMS5BWlstCWKal1Z2ISyahxqOff/SYVaWBud0zo
	bbS10A0wALuWnZMModn0cbHN01eNQuRy+GR4VnwAgVvYpjD5BL3oW1zhsMVb9QX/KDg==
X-Gm-Gg: AZFdTZebHwokX7hrn87jaZ1wUpOTPMkGv1EuTKZmmit3dutvMeTZ98Bbjeo2bSs9uy5
	eJCxDGHhjR14BlU9kh5gpPI3XC4WuJm9LqRr/1vJg5cNzI4hafiOF/c1c2Kz2RAALOuCrBrsbNW
	pVzeGXbElw1greB3AFXlOfZ/AytCoSYLHz0NSaSUQRnETCyCh4rtJqV6LbmmgQJj13ZNbWy/bjD
	E47ozRIqFbw2PMaYeGF+cDyPrWZZXr1qVbTbh6dIKjCRzmEuwUNSysbAv2uHW37ARa6wMgYzP9Y
	A4P4ktG9X9PNb0bKNK73/v7Ijcvo0CDOTZUNZOLaGaIEg2f8kqgaxbgGhGDIwRjkjO7Eu7KoZKc
	sCEN2iiIZ0nltYPLJjOs0gFZKFgKMbgBzZtEoZlyeQB96oky1prhlzQxeJIu1ocSEju9asF1Z0O
	thTkodcJ+dBrM4Pj7YdEWVv7Zt7m/OnZZQ46HvW38=
X-Received: by 2002:a05:600c:1c06:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bcc059a604mr69594875e9.9.1797248954758;
        Mon, 14 Dec 2026 03:49:14 -0800 (PST)
X-Received: by 2002:a05:600c:1c06:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bcc059a604mr69594385e9.9.1797248954192;
        Mon, 14 Dec 2026 03:49:14 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd84d3c197sm41756935e9.9.2026.12.14.03.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:49:13 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Mikhail Rudenko <xyzzy@yandex-team.ru>, Ard Biesheuvel
 <ardb@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Thomas
 Zimmermann <tzimmermann@suse.de>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Peter
 Jones <pjones@redhat.com>, Helge Deller <deller@gmx.de>, Hans de Goede
 <hansg@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-doc@vger.kernel.org, Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: Re: [PATCH v3 3/3] video: aperture: hand off EFI earlycon on
 aperture ackquisition
In-Reply-To: <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
Date: Mon, 14 Dec 2026 12:49:12 +0100
Message-ID: <xlv1tskgnkuf.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Mikhail Rudenko <xyzzy@yandex-team.ru> writes:

> With keep_bootcon, EFI earlycon can keep writing to the firmware
> framebuffer while a graphics driver takes over. Add a handoff option
> that unregisters it after framebuffer/drm device successfully acquires
> its aperture or when a conflicting-device removal helper is
> called. The option opt-in, default behavior is preserved.
>

I think you meant "The option is opt-in" here?

> When handoff option is effective, unregister the EFI earlycon when a
> graphics device driver ackquires aperture (unless it was unregistered

Is acquires. You have typos here and in the subject line.

> earlier).
>
> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
> ---

I think all this makes sense.

[...]

> @@ -240,7 +241,13 @@ int devm_aperture_acquire_for_platform_device(struct platform_device *pdev,
>  					      resource_size_t base,
>  					      resource_size_t size)
>  {
> -	return devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_platform_device);
> +	int ret;
> +
> +	ret = devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_platform_device);
> +	if (!ret)
> +		efi_earlycon_unregister();
> +

The only thing I don't like that much is to have calls to EFI earlycon
specific helpers here. I know that efifb is the only framebuffer-based
earlycon but what if in the future a DT based or something is added ?

Maybe instead the aperture helpers could track an earlycon console and
provide a aperture_set_earlycon() or similar helper to allow earlycon
drivers to set a console that needs to be unregistered ?

Then efi_earlycon_setup() can do something like:

        if (fb_handoff)
                aperture_set_earlycon(device->con);


and then the aperture helpers just call to aperture_retire_earlycon()
that will have the logic to unregister the earlycon set:

static void aperture_retire_earlycon(void)
{
       if (aperture_earlycon && console_is_registered(aperture_earlycon))
               unregister_console(aperture_earlycon);
}

Or maybe I'm making this more complicated that it should be and we could
refactor if we ever have another framebuffer earlycon besides efifb...

Anyway, I agree is a good idea regardless of how is made.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
