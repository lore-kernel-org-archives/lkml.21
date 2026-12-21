Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797868859;
	b=Ovb1gVuRHxngoRHYT+GnSs/+zkBbbDeN9pWsrTSwjNQOA4zL6K8bfg4tc//f542PVoQw
	 jV22v6Mho2Gt9aK3/g7njqww878e9k0N2Ab/cJRPoIqHEa0cLxsXvbUEow1/pT0RgrDti
	 BNhAA18Ow2enRlfdBX5ZPCXwH5zQcEXvTgKH0u9ubAVIm279v2Puvvo2f1bgndueduS0i
	 A7yjRqe2KJ1E0YZNkUh5T1FaNm5ngBzIN6OdaiwYKaqiFeoiBnT6j2Z9SktO2aR6vx1d9
	 unO5hV46lDxmxYg5eF50rOrfFAeYm+yuSwfCIWLPNTP2hiT0dzO9KpdUZdnKqP4zGRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868859;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=76Zhzu8pPsnSAiVvVUVmwGC4RG1SeiFzuSrIQZvY9hE=;
	b=tySR2dMRClXRt8QeF1Ju/M5lJpch9F0GKR4+RvzH4qfWmY2fTZWwlLWkOw31kQLjk9We
	 5srM5KWwcvOpx0R/wDgjdM1L4xXZPJ+hxllk9zjzM/HmIIoV1Jtp67V+7sv/AiBWh13S0
	 tcOBBwzECDR1WpGtGRD1XHkBKKuGjHtc49l5KcXIbGYsKwn3aKK0gMIL2Z7OhwWZCzfGR
	 CSssZX6Zaq9zfKQfcR7CKt7RLFwHKf8qIxoj7Ss94xKdCclL/W70npPJg9QMpJzQ/pkdF
	 BLYZM0O479YEaOHCFonTs+dk8IMq5bz5sBWpDmH6VnisY/9khbdLYwVpG/WXKJff5qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HVAMLLkx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R1GcFQuq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D84606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HVAMLLkx;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R1GcFQuq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797868858;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=76Zhzu8pPsnSAiVvVUVmwGC4RG1SeiFzuSrIQZvY9hE=;
	b=HVAMLLkxkH/h7dvB7wwmPfG6D4bAUNq8y3cBnuus63jqu85GiYsxAiQg7Oz6aDHKIIXY/A
	wZVFXZ0iG7LQ3oVO7oFQJtYNd78k21u9UEaU1KIeA976hN2vbzqf8UPd5KGdaWAJYkz9m9
	SxoMddI8yzKQbNQjKRQ/CGiD7fJZcPQ=
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com
 [74.125.224.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-547-FjkyDkX1ONmArq58kFQKlQ-1; Mon, 21 Dec 2026 16:00:54 +0000
X-MC-Unique: FjkyDkX1ONmArq58kFQKlQ-1
X-Mimecast-MFC-AGG-ID: FjkyDkX1ONmArq58kFQKlQ_1797868854
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-681e2b79a91so451602d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:00:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797868854; cv=none;
        d=google.com; s=arc-20260327;
        b=jd3bBb17MnTiastPRgH5wIHZY+eJipmtrJFUi3+cP3wz/DuhRK2gxc8BtWlyMTSkqt
         RdYYdecqUZomjO2Id5/Sofl1uYG/n2K7QuK/vFvotCsN3Nngw3pibzufpDUm45kiB6CQ
         +AruOKLLfWwaIkAkqfRTXpYKBfegFYnygZ74XxfTACU51DsIG4jNjZDhrGTFGja9TS4j
         pNJ4W67e0DZcl4ETH5dUppfn1KoEKFdVpXK/qixU9Y85LPQK3dRbAFZPn8F/QOdpXJx8
         k46AZnYo7uzrD0fs0Rl4jHvttr/gcqwHsR4XSH3s/ZtdAcbJ4J10eu7Ya3oqtZtIzgHT
         xepA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=76Zhzu8pPsnSAiVvVUVmwGC4RG1SeiFzuSrIQZvY9hE=;
        fh=LSt5Yj1mPUMPVF3iWjNTa0yaOAxMOvhcrWOQvJGgrls=;
        b=FsBILzPrC9GY52KRbORJEfMqcGnf4AoMuYR4xFZXZhO9w8jkD7SjXVUgqHBCDT995x
         dfweBal1Vt2inEhHHQHvVmdMWjeJOukkKmHw7BqCYy9sAYirEeGu44RF5GxKq2YqmKpI
         HAjTdcL7JMyQBx60vrP2mhVmyuQUfPawBwOTJsytXNT8/OGUzXk5RLb5/1shH78s1u9M
         7x0euwjUuEvmvsm0x+aAet0OmMf55jc1hMjlmjdnYQp/amcx268IdLpuJHY18TLmeSAD
         3V+Bfvf3yUzL3MBrIE74OHWhUlFn7pmtpIxA7Osm++1pZ6ZaVDRc3oDVsDUOUIJ6IB+r
         cr3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797868854; x=1798473654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=76Zhzu8pPsnSAiVvVUVmwGC4RG1SeiFzuSrIQZvY9hE=;
        b=R1GcFQuq6OHMzo+rc72+mrLYtMwdIRA2ZSdiGOlITQN5PSs3Qbvgma4jkAeNNql4WK
         WJDZgBG7bBOjbNHIr7axst6AQB0FDi93/97gwgooVvkcOvJcML67tMww/l7Dzke/npoU
         wsx4cPl5hhrbAjyXd5jJg0DTmt6BY30NU92YWEjW1shRy5nWN7zsd7nxhcvYb/2boyM6
         p8DB8qY0NhcqH9/GWWaV3INdNEILTXv+tUbXbdr13NuAAGAcN/IVepw9fINcc/H3ZyKP
         b+KPgEVYJLj7mQlwlZD6xduKztlYbm38ilUklwU8SVRftzbP+55lhlUBQZAc7yJfp9BC
         bIbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868854; x=1798473654;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76Zhzu8pPsnSAiVvVUVmwGC4RG1SeiFzuSrIQZvY9hE=;
        b=dI1bWfnBa5DdaAdrAbPRDATJlQSHPWj0Zx3bsaUXngJwDAo6kAjQrEyJf9m+Nbss96
         lmmrj79dmLBAFmsUbpMvFDUEkIoIv4BlVEZLjjfKmSiMcFin7BhPmZGeTUOErt1KQY//
         cslXecw0dK/5jsneiLav40EZVb4TqmJ5pEhHUa8tiDf1X3CfMhl312mGzM62SYeCL1m5
         sMqi/I+piyWVw3/+kzLAplmbZfUqPLB2ZOz1ooTIZ4nFyBXo6pXPCLIzI7t5TbjrqMVp
         QLxSSMctu8Ujp3c6b5boCkRloVHNKx6V9qupldzEKbUCGKcPUfss9qrAChHWigA1xL8y
         kcmg==
X-Gm-Message-State: AB4q+uG+l3oO4/URVfcZW5a3XBVOUCllCJ/A1XpaRbg7mX4FY8pOhXpX
	Sgyi8aZZUuV6NVCbz3IuTRyyLsdKkC0PV8lo2MIBS00ai+HWcCh8vAvfLW3FM/W+RspyvlcJXbM
	JwLSuNUTNdyEqa5XWyBXXLX4eQWsb4ubjPLEvOZsWCxeFivhZdCKir9ZT2hFvuL15dyaW7PG+/u
	Q+Eq19U6PXH+6N29zHVoGCY1GtEjUcJdMbQ2U8gFT4
X-Gm-Gg: AZFdTZepdr0D7C9mSu1HFTnEaDseRYGAPmbZEX7P/6tMWJ6UG2CuMw/Z+Bi4E6Ote3j
	5bdX31OF//nEall5gDC/lr4F/x8eXOIWTPL868+yXkTYnJ8A1BT5DmJfVr8veAc+em5lxwo3ZDU
	Icc7strDshUA1v8izA37o5+g8T6cbKXtkXsuCr+hN6USyDZRrqt9pAUT0C6z77oOlts1I=
X-Received: by 2002:a05:690e:11ca:b0:682:552:d5c4 with SMTP id 956f58d0204a3-6820552ef06mr427367d50.98.1797868853632;
        Mon, 21 Dec 2026 08:00:53 -0800 (PST)
X-Received: by 2002:a05:690e:11ca:b0:682:552:d5c4 with SMTP id
 956f58d0204a3-6820552ef06mr427332d50.98.1797868851558; Mon, 21 Dec 2026
 08:00:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221155752.2331589-1-javierm@redhat.com>
In-Reply-To: <20261221155752.2331589-1-javierm@redhat.com>
From: Albert Esteve <aesteve@redhat.com>
Date: Mon, 21 Dec 2026 17:00:40 +0100
X-Gm-Features: Aa3M54r3NLABdxCAh4f5O6zHJbkL-uIhd-09-E_79Cfwvqu8_Pk_lRiurhcNmsI
Message-ID: <CADSE00+H9qmJHfGbDmY1ijmNvqj4n+TBjRQs=5Og8kfixcYsgg@mail.gmail.com>
Subject: Re: [PATCH v2] drm/ssd130x: Use DRM_SIMPLE_MODE() macro to set the drm_display_mode
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: linux-kernel@vger.kernel.org, David Airlie <airlied@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 4:58=E2=80=AFPM Javier Martinez Canillas
<javierm@redhat.com> wrote:
>
> The driver is basically open coding exactly what the macro already does,
> so just use that instead. No functional changes.
>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Albert Esteve <aesteve@redhat.com>

Thanks!

> ---
>
> Changes in v2:
> - Drop helper function and just use a compound literal assignment (Albert=
).
>
>  drivers/gpu/drm/solomon/ssd130x.c | 15 +++------------
>  1 file changed, 3 insertions(+), 12 deletions(-)
>
> diff --git a/drivers/gpu/drm/solomon/ssd130x.c b/drivers/gpu/drm/solomon/=
ssd130x.c
> index a6dbefb37b2c..25f5bf795bca 100644
> --- a/drivers/gpu/drm/solomon/ssd130x.c
> +++ b/drivers/gpu/drm/solomon/ssd130x.c
> @@ -2135,18 +2135,9 @@ static int ssd130x_init_modeset(struct ssd130x_dev=
ice *ssd130x)
>                 return ret;
>         }
>
> -       mode->type =3D DRM_MODE_TYPE_DRIVER;
> -       mode->clock =3D 1;
> -       mode->hdisplay =3D ssd130x->width;
> -       mode->htotal =3D ssd130x->width;
> -       mode->hsync_start =3D ssd130x->width;
> -       mode->hsync_end =3D ssd130x->width;
> -       mode->vdisplay =3D ssd130x->height;
> -       mode->vtotal =3D ssd130x->height;
> -       mode->vsync_start =3D ssd130x->height;
> -       mode->vsync_end =3D ssd130x->height;
> -       mode->width_mm =3D 27;
> -       mode->height_mm =3D 27;
> +       ssd130x->mode =3D (struct drm_display_mode) {
> +               DRM_SIMPLE_MODE(ssd130x->width, ssd130x->height, 27, 27),
> +       };
>
>         max_width =3D max_t(unsigned long, mode->hdisplay, DRM_SHADOW_PLA=
NE_MAX_WIDTH);
>         max_height =3D max_t(unsigned long, mode->vdisplay, DRM_SHADOW_PL=
ANE_MAX_HEIGHT);
> --
> 2.56.1
>
> base-commit: a6ac56fcde885c92659d3d5061b3eecb5d284af8
> branch: ssd130x-improvements
>
