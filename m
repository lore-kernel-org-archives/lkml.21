Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798500294;
	b=rCbdUEizSwDrVd33wIA5dJDeNA50GF3cQYi2DKlI6mYFo0XQwFMcrKVyD/QX6DntFvDw
	 EtGSRrDgK4GAELIEb1fo5VGhCRG+mw+//DegraWG4l98FZ2lHBE/tIsf/uvknKxpuoR8G
	 xCgs/xliskjlZvoSsgx896BI2CzgKuKtjHLr1DHjtbaUD/BomYyGYe8A1mHd7BkUY5SJm
	 mn6KERy0tFm9kevUMSw7RSH4Ov9jri2cle3KfDK2MHVeycYMIj8eilWAvcmPT52GwHEnJ
	 HahpzyTeqwpXRYcqTmNjfeYPpsVN7mFXdZZvRCc1po2bhaDAEdMAM96n/qd578bXqPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=q+4Xo8+uhU7IY+IzyyIcnHs38kYkT2rTg8V5HckJYZk=;
	b=UXxSucOSDSaJM+X2fbLb37Y7hmt5k98w3E2n7jWAM/1Zku/JC4Ji6PbPKSgGio9n6cDC
	 hIgT7Eb5edJVkk+thwYmE1TgHMuuo330aS+Z18tGPTjDIdK/+1ogognpLnDNiOCag5l1K
	 B60Boqm7FLUbqkQM3BpZkDZzJ379jBNK7rwHaaXjY8SvGzWhG2brigpeetLzVluHxrev/
	 bMSwhHc4WGsAA1+VMei0TgvF42UpU5QH/kB3gYYy2R7r2I1nS4OboRR1Lx7pV57514ctg
	 Pu0Dh3QfIoBsezuFvyLucngEK5SY1ZipQsJgIu5LZg0GJ4iEMFeYTBkvNI2UxeGN/6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXd59G3X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF23D606A330
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF23D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXd59G3X
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7dd8bc634c0so1446277137.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 15:24:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798500293; cv=none;
        d=google.com; s=arc-20260327;
        b=a2zwoUwIzgXCCYxnzmMCEhkLu1ScyO+eJKr/lBmyzi7zI8+xH+liGf2Pu3F2daQcno
         JbPNOyHeHpm6tMuKe4dKlOFvQ6R/qNAKr6A+n9Ccr7UobR71MroC9YWDZs6cYNABgzUL
         3Sjier5/hVFkEx2HjvD8ltQqi7DUfy4Ae4XX0p5ovNFMVRPHohtd9l4VcpLon36RW1xu
         iwod7J/9ZNfmRwY6H/94dFXPujVTHJnEhLpfWfYofFjIFvIgbA0u55Wod4TCGy23lb9n
         ZjnZmweQbmAkxisi3Z/HFottPY2eWaVZrwLKgtlCQvtYNFhMY2crE4g+UzVxmHtIU5dB
         q3sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=q+4Xo8+uhU7IY+IzyyIcnHs38kYkT2rTg8V5HckJYZk=;
        fh=LpckyX/yEFb3fY8cneyQplP+l1VI8rlQ9wkTtEduccE=;
        b=VBZt+dXlyWTdq2qxr0pbvRF/DwZ7wyeau3xkUyaCBV0W6c5AN6cRLoo6uomyCV7Pyk
         2RaL20lY8Sln1g7ElgGI2py/j8zV5qFxOUrdncX9OH6DyBeLnXUBv9UlIMlv9RBS0lxD
         k4V/1jouid863FmvyaYp7uyzP+CVFMdEk9IjZs4URPs+Tr1I5nRBXOPJGsgRKJ6xaFcb
         mP/InCYV+CNoo4+UFPAfAE6lxYbHageYuPdaYHz0+6it/2r3BQR5jCVM938G3qhL+kar
         jLI/PY2GTFzPgnw1sF2D7KLzDFbr+MnCxgy7bFzWK/7kMLkcHpG/S6A01lbrnCxMp5qE
         wxVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798500293; x=1799105093; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q+4Xo8+uhU7IY+IzyyIcnHs38kYkT2rTg8V5HckJYZk=;
        b=iXd59G3XDOt27jPiji1tisjH8lP8ORLOBE8S1206/0aT+QTat8SHurc35PSiC9Y4Y8
         jOV2Tt5NztC6KgKNJsawljKL6XhuLwri91J2JAmcnfjEOo4zIsaaGA+UKCYNL3H78ban
         OSzgI0XJ8ulWEM2SBuHHEBTZj0OIy63S73Bulccr3pVNDpzThFsXiIZde6XhJu2OI6L/
         bIvPgCDmNpaIns6V5RIh2svIE+ExzWZTUabHKv38teWWqAFiQsNe9fkmk/BKC+tomsyc
         dH7cq9W+PL0imNtm9OcFZGCW2avA4XpXZKmL1Fg+xqRryCYjTvnjUVZRO1SXQ+L11j1f
         UhzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798500293; x=1799105093;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q+4Xo8+uhU7IY+IzyyIcnHs38kYkT2rTg8V5HckJYZk=;
        b=hGlj3+4tw4XFgFCIR8zMGnLzMX32mQcwlZMQOqXhUj7sIP0RYLhDmioTnWwwXiOuCF
         JXTOQ5bS4pGKrpQYxK5tiwclAMQTTshV9rIJfuWsvkq+mqMUBx1qWUKSgUWQxYBANb4C
         D7Mt0ZhK96eCEIeh1qj9b6P7nA/xiwZQiQuneQg6+yNCyOy799eWTL3eDH5n7/uHLUA1
         G+smxtFaZiVvh21jXccy6LI3BMRGocfbXjy+PzorNPfTBqvbNb5tUhPklSM9Ic12NBBC
         44ki5MnPHG3/Agh/eoUTKNNzEmkwp5+VP6+A3Se8jioLhlxIbhkjVjgjbka3ZTkOO5e2
         xq6w==
X-Forwarded-Encrypted: i=1; AL+hErHG1mv9vcmJh8bk3cc+cbSj4b/vCsF/9A9SSt/+R2ghTtzNSZPGSHHTYNT9qADdTBoJ5mrfufgEBE6Uj6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXq0VaM0Y2BsOsvoP0Wggp/Frxce5BZYTUCHo0zzCLhJHf/y8M
	QaB103zQ91qYNeQZcC3puy90ND7BAPmUn0HskePgvhjIkmxilr82apvyGdK9fHpnDZv1PvLY81j
	Pm7BawiuTjYb+GufE0gfB9OuMZQx4p5Q=
X-Gm-Gg: AZFdTZdm+HAFF8a5YD5QfqRn3bdjM3jOyNEoR05t9RQC26QYO7QpJydIPkaWbZ+qZTV
	NrRlPuxJAVK/CSUiTBkkzyueogAStlZqCsWm3f0R8UWm+F2xlCJgyhWrZf+dGJWWD9nOZYaN5TL
	W8djp8JLbGnVdJcfA6/KfMebnw3aVocJ2Jg/sWlKQMZOb/pePpIcZC5AdQnodz/2fDUb0UEetCI
	NgmJghQOwQQBnJ6CZcdPRY3o1SAm207RlVg1q7HSkX7ZCFq1Dso+bOy0fkUp2WExdHelvgSrqBz
	LIMOJrLmaDo/PeBpcA7Tbs1Byoam+5coHGLXB9uK93dUVsLazewY5A5K7vgcqvUh+vXpJhkTZdL
	86JiVPfNI8ySk0S9xyeNtEikGU1i7pHNBytTvBgmXkSbCEhhMfZc9/p5Zz0957NDnvv9h87tCqz
	AM9GHqlN70gt1WZfvqxPr5JIgTcqhOG4mzhRgJMRpR3B8fR78+5QUw0w==
X-Received: by 2002:a05:6102:3f0c:b0:7cc:a3a4:2a04 with SMTP id
 ada2fe7eead31-7ddbfe5c9f8mr5096041137.3.1798500292585; Mon, 28 Dec 2026
 15:24:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228224747.1196706-1-zack.rusin@broadcom.com> <20261228224747.1196706-2-zack.rusin@broadcom.com>
In-Reply-To: <20261228224747.1196706-2-zack.rusin@broadcom.com>
From: Martin Minkus <martin.minkus@gmail.com>
Date: Mon, 28 Dec 2026 15:24:16 -0800
X-Gm-Features: Aa3M54r6yzQj5AbLBwcWm7ha5REAh63Qss8fidsItM_THubOvJnUhZjNHFWlmVM
Message-ID: <CAE4EYqPkRpjei0XBQcBdRnevFBpUKOwcDTNXuZKveNq2wVu1ZA@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/vmwgfx: Reset the device on probe if it is still configured
To: Zack Rusin <zack.rusin@broadcom.com>
Cc: dri-devel@lists.freedesktop.org, bcm-kernel-feedback-list@broadcom.com, 
	linux-kernel@vger.kernel.org, Martin Minkus <martin.minkus@sonic.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Zack,

Tested with an unpatched old kernel (AlmaLinux 10.3, 6.12) and this
patch only in the next kernel (7.4.0). The old screen target table page
stays intact. Without the patch it is overwritten. Details are in my
reply to patch 3.

The page was filled with the test pattern before vmwgfx was loaded, so
for that page the result also covers the time between pci_set_master()
and the reset, which the review bot asked about.

Tested-by: Martin Minkus <martin.minkus@sonic.com>

Thanks,
Martin


On Mon, 28 Dec 2026 at 14:47, Zack Rusin <zack.rusin@broadcom.com> wrote:
>
> kexec doesn't reset the SVGA device, so the next kernel's vmwgfx finds
> it still using the previous kernel's object tables, in memory that the
> new kernel now owns. Setting up new object tables can make the device
> write cached resources back through the old ones, and unhiding the
> display while the old screen target table is still defined makes it
> reset that table, which overwrites a page of the new kernel's memory.
>
> If the device is still configured at probe, write 0 to
> SVGA_REG_CONFIG_DONE first, which makes it drop its object tables and
> guest-backed objects.
>
> Fixes: 3530bdc35e99 ("drm/vmwgfx: Add MOB management")
> Reported-by: Martin Minkus <martin.minkus@sonic.com>
> Closes: https://lore.kernel.org/r/20261222222511.3490860-1-martin.minkus@gmail.com
> Cc: stable@vger.kernel.org
> Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
> ---
>  drivers/gpu/drm/vmwgfx/vmwgfx_drv.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> index 0f101aedb49a..78fa6a59a24d 100644
> --- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> @@ -995,6 +995,15 @@ static int vmw_driver_load(struct vmw_private *dev_priv, u32 pci_id)
>                 goto out_err0;
>         }
>
> +       /*
> +        * After a kexec the device can still use the previous kernel's object
> +        * tables, which are in memory that now belongs to this kernel. Clear
> +        * CONFIG_DONE before changing display visibility so the device drops
> +        * them.
> +        */
> +       if (vmw_read(dev_priv, SVGA_REG_CONFIG_DONE))
> +               vmw_write(dev_priv, SVGA_REG_CONFIG_DONE, 0);
> +
>         dev_priv->tdev = ttm_object_device_init(&vmw_prime_dmabuf_ops);
>
>         if (unlikely(dev_priv->tdev == NULL)) {
> --
> 2.53.0
>
