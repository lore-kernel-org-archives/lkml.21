Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797606671;
	b=qbh0/PTRp3mfpAPXDnWPv2T65pmXyM6CR+UE2TRotepJ+cpeoRqy1KmXstFR/BPQQhfx
	 tVIbTI3dfe7SM0BQQWrReLV6Ohk58T4QKtbtA76bKDlg2qFA100Tqb9r+49Beq7oOrJyf
	 /v3nqXTVvgIiFsYGctmVEC9Ybs9PQTS847/IFYH1YXe5HdUVXZM61G9v6g0sr5xxwLdv1
	 ZRnEMwk+zJ4/rzj7Z5/+5RA9E814AgEaC6HMR3z3gzptG/8yOXcuYxGVuLqZP3wot9jw+
	 m1Ob4O6xc1jEVCL5J2NCf8rDrlZ8A6m75jj5wPQkxads7wM3pkb3/feMsX64kKzuX7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606671;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=zg9WIB/uOnSb34KQMFglKAWVOM6yX8yKf9gGFK+ye/w=;
	b=c96SKNlKwqcImBah4J1EfuQjfR1xHoi46ylPaXt9sRbkL+Umu/fKcM8+5pRvhYT3B0kH
	 tzobwYbhJvs9H5oqwF3IaLdSjxZ4zYOsuMItRroF/dgWxceozJczmF2za8mJfysSgfXLS
	 HHsxUthg2evgvjZe68AjQmfmYQL17J9enW96VHPJ7KnsGItd5k0HvOqgBh6G6Dh3ltm+N
	 G2xfBqwQHpkK0hX9sCEdZk3tAPDoSl2OVcMXr1qljN6iaBGtxkAUewRxMFA+yyugkO4tw
	 IiAkoyla6MTTQyZCBqBZEF8/uiTGOPCDINGZBXKNAlpaPGNi3SuB2YCLdADMOwlLDdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dDKmFUhl;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Of1ElJnl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF67560A2616
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:10:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF67560A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dDKmFUhl;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Of1ElJnl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797606630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zg9WIB/uOnSb34KQMFglKAWVOM6yX8yKf9gGFK+ye/w=;
	b=dDKmFUhlfvpLq3hDIyARGEY2Kfg1vSNBvzJBHofxLOaIIShZxbJKjHVV6cH6whQKL0S50q
	MCGZsUicKygx0jLlSPW61ICtzOwh9fbpH/bS85SZkRYxVBfmXkXJ5AeB4i3ue3tu2qWjAz
	E73lKP2x/3rskeCxZ9i/gJZHiSsx8fE=
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-64-upn6BVMvNQqw5PJ8uMPGTw-1; Fri, 18 Dec 2026 15:10:28 +0000
X-MC-Unique: upn6BVMvNQqw5PJ8uMPGTw-1
X-Mimecast-MFC-AGG-ID: upn6BVMvNQqw5PJ8uMPGTw_1797606628
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67dad09bce0so1864348d50.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:10:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797606628; cv=none;
        d=google.com; s=arc-20260327;
        b=MsuW7hbAZacS/Jy9Mt6pTA0HF5EY/H5FkhQ86hT73xdtDWUDuj9I3wLb2x55FM9tDB
         AUzl5x2swft8rsRdhej8Xo0vBtoy7saR+Yr0HPzZkafJ08gVwHfnDlzDCJYjJVnHNWLI
         OKbvdQzzJyUMUbZk/dSp6Ugv+R6mPrIdbGqwqFfc9H/lW/2wgGLmNtTF8Ol8174JnU7h
         t5M7+Rt23Oa/jPcJos38XVoqKxAc/O9sjWQWzu7z2/tyPfpoqqQHIXfyL6sg8yuPx5I6
         EEFaziOzeoquWHixjE57V+9lw/8D5Zgm2f+hpDklcba+QxroDvveWHhuis3MWph/oguF
         XyYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zg9WIB/uOnSb34KQMFglKAWVOM6yX8yKf9gGFK+ye/w=;
        fh=LSt5Yj1mPUMPVF3iWjNTa0yaOAxMOvhcrWOQvJGgrls=;
        b=U7FzIcn0SQQ1zNX/FiflozcTsGVINOkmESbm+3bMLFoxOc5mJGkLMp2kS5fPMt5kMz
         k+F7WYNk7Fo7DjOJfrL4Pld0H6hItdgr8Hl0TTbvIB9wMxo+4bp72YOM7XVH1gBFy92q
         XlQe6jLRO3YE53lFZRquUgmusQJTd2j4xkzhmXkdUbnZqfJZdEYz3fWxiLNdRzrBJ0qP
         7qKk1It+gbXOtnzgHpDBOa7ESMFK03cr/NM6h0wgf5aKHEAQEhlOVQ5qH2hKyA4IOJ/p
         vCh+ECTVQp7ntf7IQODuE/5PbjY1HyU9Lqpy978COZ+Ny9LMh/dMZ58XBeW/+l0XKz2v
         4IIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797606628; x=1798211428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zg9WIB/uOnSb34KQMFglKAWVOM6yX8yKf9gGFK+ye/w=;
        b=Of1ElJnlTlVO3rAgt9UdHF1RhYDJlxBOjuV8GSoeL/sAht7vUf919VzU9KK9J1/Uh7
         NilqN0XULKqbmTKjeu59pMsdgVqcegjPjWFyj0toTsYBXX0IH9Vxaq7QXUkG28M/a17S
         AP52AJDru9vsU8Eu/uaLh35a4QkGOSL5J59J77fMYUfImXUViF9afBi/wRETaQI5sTpe
         Yxe1939Cz55yBeZJOIVOfiot1bfwbgLKVzbQMuesafya0VgUhTK6aQWTnKB4i1TF4x1r
         l5i6zSK67QbC3sQR/vN+W9myMgFHFQc5PRv4nzvdhZVIcvSYZ1sw84Zass/+mJzC/P5A
         NchQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606628; x=1798211428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zg9WIB/uOnSb34KQMFglKAWVOM6yX8yKf9gGFK+ye/w=;
        b=zeIiOwEn6iuJzUnQXlay6FHPPo8IoBXfMloS6lZ5d+zLRfFVZHI7UDJf52op6UdD+J
         03iAWKjDAwYUSzEDAICq2tr2meEieC1ItD+5FzKDYkJqmk/4JEZFdPyzQxZ+NS+q6SeY
         NbRBvw6dh9hDOMx/l1eRqHw/hzlJo46KqjkWKuqMUi8ft9rT59Xk/nXchDurXi+ZqnLq
         ODVZRvkMj0atWT4zUJTXwFbnRBQNyNvyGpHNm2f9/SQ6Pfq+Y7DfYPj6mBSw9GKqOxbH
         V/+BN2KhR4UnlK373qH82efMxh+TZKbBT0qBKg9H9OAmwk/r7SbXLBcMd+K69Zw4t+wP
         fctg==
X-Gm-Message-State: AB4q+uFLLJTWxZDCzUGaBpY22fYa9c9Scpgnh7RNQ5EzOCo71/qIm0h1
	BkhX2TYnprKa3aMviK2KKGUB7gGXuCxkKaGAxGTY7YIySHjO26SsAc/aoOkglk9QKsvXBmP6UvI
	iKejPcAhAHD1T3QF9YWo8WSt7xACutQHAtCP13n6tDmeRxMkE8gDYu+L0xUKvOXXMb2ztkBeVzH
	z94+sexFHzZX+38T2M3gObfaJ1OuKXruVGdr5aWc+c
X-Gm-Gg: AZFdTZd64ZetK/XmPXtw9OHvuGByDvqiqZuUhfKKy8XyY3/dbvOB7OF16bNIHakaz4O
	GqrWgbNdbwc5HqDJRB+MixI+/v09VAHapWY0YkPM07hLkWc9ctYMnwTwLqWlTsEOJWJa0Loi9+H
	vMcdHf4u4qSzzBDX7hrg5VEYns5ZvRzcjJQn4uxH4ZtueZyZykENRUgJ8h/k4SnmTw05c=
X-Received: by 2002:a05:690e:4199:b0:680:7033:95e with SMTP id 956f58d0204a3-680bd4a5172mr1726698d50.31.1797606627725;
        Fri, 18 Dec 2026 07:10:27 -0800 (PST)
X-Received: by 2002:a05:690e:4199:b0:680:7033:95e with SMTP id
 956f58d0204a3-680bd4a5172mr1726687d50.31.1797606627114; Fri, 18 Dec 2026
 07:10:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218144632.4102237-1-javierm@redhat.com>
In-Reply-To: <20261218144632.4102237-1-javierm@redhat.com>
From: Albert Esteve <aesteve@redhat.com>
Date: Fri, 18 Dec 2026 16:10:15 +0100
X-Gm-Features: Aa3M54pN9CVOCfPUecIQcWpEInb8TwvRaEguWQ_3XMkukI5atdZX4o0jHBBJqu0
Message-ID: <CADSE00Kz+J_SdaMZq4se6pyhgH6j7p32pQtK6=_rF0jJNK8dKQ@mail.gmail.com>
Subject: Re: [PATCH] drm/ssd130x: Use DRM_SIMPLE_MODE() macro to set the drm_display_mode
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: linux-kernel@vger.kernel.org, David Airlie <airlied@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 18, 2026 at 3:46=E2=80=AFPM Javier Martinez Canillas
<javierm@redhat.com> wrote:
>
> The driver is basically open coding exactly what the macro already does,
> so just use that instead. No functional changes.
>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
>  drivers/gpu/drm/solomon/ssd130x.c | 22 ++++++++++------------
>  1 file changed, 10 insertions(+), 12 deletions(-)
>
> diff --git a/drivers/gpu/drm/solomon/ssd130x.c b/drivers/gpu/drm/solomon/=
ssd130x.c
> index a6dbefb37b2c..ea800473b275 100644
> --- a/drivers/gpu/drm/solomon/ssd130x.c
> +++ b/drivers/gpu/drm/solomon/ssd130x.c
> @@ -2112,6 +2112,15 @@ static void ssd130x_parse_properties(struct ssd130=
x_device *ssd130x)
>                 ssd130x->dclk_frq =3D ssd130x->device_info->default_dclk_=
frq;
>  }
>
> +static struct drm_display_mode ssd130x_mode(u32 width, u32 height)
> +{
> +       struct drm_display_mode mode =3D {
> +               DRM_SIMPLE_MODE(width, height, 27, 27),
> +       };
> +
> +       return mode;
> +}
> +
>  static int ssd130x_init_modeset(struct ssd130x_device *ssd130x)
>  {
>         enum ssd130x_family_ids family_id =3D ssd130x->device_info->famil=
y_id;
> @@ -2135,18 +2144,7 @@ static int ssd130x_init_modeset(struct ssd130x_dev=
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
> +       ssd130x->mode =3D ssd130x_mode(ssd130x->width, ssd130x->height);

Since this is the only user, you could avoid the function altogether
and just do this:

```
ssd130x->mode =3D {
    DRM_SIMPLE_MODE(width, height, 27, 27),
};
```

Or is there any other reason I'm not seeing?

BR,
Albert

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
