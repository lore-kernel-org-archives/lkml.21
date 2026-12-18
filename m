Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608314;
	b=uX6/Ms0faDLh3bKbnQLNbtsGca9l1vaVugxO42AE2JV3jBlbZO4g1/H+MljkZ22qb/2U
	 iL9IbWl7ZuO2IVfaYjko0Q2Zk1Zj61RU9djzPIMDIm3NRx3i2OHjOcIEipM56p47rrgWH
	 Xs0R8af0/OlyRVZzw12wPATPqRzTAepv/ftkvYjwiNad3ExgP+Tcch9B8TEZiPVQp7vxR
	 sncLmUeZyGO3v0d2UNnK6i5AElHcyTApacywAhpneWEytkPtFHkaFEEVipjiUz1tdOyzh
	 xaxlTrjoSi3mrxuVZ1rcSEfByEQhLXja6aTB5/EwoER8mra/wFBHj7gEWzu+ujC7u6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608314;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=lo9wZe1TDjJt2kRbDtErM0F2xx1jj54k7gwX0qCab0o=;
	b=jajO1ls7E/ZF5Z2VuqgBPW152oCc2FCsXrpyPwUHRKBBriWPzUbiTPle/rc2NNO0NzAC
	 Yzs/CJRvAmpl6taMaDc4CJX4GKW/WNlFgCG9jUr+cbeDdJNnojraYi+I+1LRV+sDKNXp+
	 wzBNpBWRy4w8VhyR6bxhyozlDb4FFqZOLIZswX8CHzfn7zOri34xUc+0DdVNTii47U68Y
	 PUPTsKW1rGJ7Qjs9ZajWFXzYRO9i0Tziq6fZ836dNpWf8+kEscBEiwwYuMi8jUmVcVc6t
	 qPGUCw25F8RO71qYDGCPkncJ6numrT6ESoQj+AnjqLrIbasL+QXrydWuhxJIss61xzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VADNzyo6;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Jhu0s6lC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B280C606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B280C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VADNzyo6;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Jhu0s6lC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797608312;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lo9wZe1TDjJt2kRbDtErM0F2xx1jj54k7gwX0qCab0o=;
	b=VADNzyo6wO0EUVgGKNbqXgFGHKIUumvgC3o3Gl59rMbrJqQ15vrEML98FDPU9PheIVq5nT
	0ZlBRUVeWurnH1CnPNtmALDhhotwSQZykPGtKVGL9r5VS744BP7n4uErN5IMpyScrVbs07
	tm9mEsaxjgzEoQ9QqcPfq3H3MjbIKDA=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-70-Ot-8sXJrMx6K-snPULWXeQ-1; Fri, 18 Dec 2026 15:38:28 +0000
X-MC-Unique: Ot-8sXJrMx6K-snPULWXeQ-1
X-Mimecast-MFC-AGG-ID: Ot-8sXJrMx6K-snPULWXeQ_1797608307
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bd84319f38so15426475e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:38:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797608307; x=1798213107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lo9wZe1TDjJt2kRbDtErM0F2xx1jj54k7gwX0qCab0o=;
        b=Jhu0s6lCGgC4VtZ3i85tFcyraw9GpSw8Iws0V1tdWXKziszQYbDtxTOiIc37fMC5DW
         3PntOh7s3Pfx/EGLhng0i7s6Bn36ClI7fi55Njuhwc+fSM444dyvnAbi/QchGcdG52aI
         GmdorSoMqlfeOsu14kPEtYa/QxqFClWK4LinC5oW3GQXEnaBpmv9BsWv78bAau4NhZ7f
         X6qBibXgDf+74SPqrxnpai7Q0lqyA3fZdhuQB+lHG6dM15ZdcqKQs2iyyg/KAabnlfHm
         Bp7EbPjhwOSWq5KNTcKQUCYPYhQIlaFJhI851ipwsOl+LCkIlsX72v8afnlPnHedZz0O
         jfFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608307; x=1798213107;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lo9wZe1TDjJt2kRbDtErM0F2xx1jj54k7gwX0qCab0o=;
        b=yZ5vxaG4TuP0NKzd0Ean9DeGBUk3oQqkCJ8gv58XsTw9UEAXG4p+K+Ojj9wzTaBBw3
         2Ot+odOebF3LP1mYOESTMzyVTTUzuvA0zi+74rTVhRxZvTbhGtxKba6pSW4yydsx0PAW
         nZZnPq79tgtoW/RDyc5a/Uw21JYktuci18Oqr5ZenDs1eXJlFKAjMyll41dZ7ArV5+IB
         uGDK57gBw7tvaW485QduOQ36vaWhHuFjcV06uTxBQPDKf7cZrlWcWyO2MS2WLYEaTXC+
         koBBK1jNHGrdO1ul9pP+Wi3m1oofkfOFr2cv1ATSfr/bFpwnCsc/WdLGEHlW09dICg3A
         EPKQ==
X-Gm-Message-State: AB4q+uF9dHxFCpCFs5AKVefOnnqRc0WTg0EILSiV8hPMMnKSYjOLRJC6
	7TWkoBwoP230xWbEZH0B6Uor3m7znrY7TcxY/VOiLM2TTaaYfCJkOvLk2GHTeALbckoByKeqkXv
	oHKqrO3fm32/HreATPUPyGVIQ94B6dDZ87AUnEpcsHdk+0IG9G2O04P1kWV3ltOgIAQ==
X-Gm-Gg: AZFdTZfyA7/IU20s0bBa6A5EPij2djMEIzY/qgOFnJyCxDeqjaNKv1yVW0KtcWjVlS5
	SOFOWDx9mmmYweNF5vC0Rwrg8uEtYCN4bQQ2+DjBkLcXZLeOsZFfLioqtx372jrtrBfk+fthngB
	mhTnnFvHB0RDrkOQa/s+xDeGXiTZEmpwRmqCQtOHm1CrIj8l/eWRwvRt7X63YwIH/pp7zDFZ6iC
	Ox/EXOIldT/RKMofOs06O0Sif71QVYydNk1AVrb1naXYYpHNU3C3j5CzyeBDBf7lIW64UfKQ/xT
	CY0NaJvvcJBezOJMSJLq3fE/c4/jWBAZcVORZ1rZJkDBkRgCQlXUgxsBch8aXYbCzJ/uAaf1JJ3
	CQxnjBwZFj8L5v7kvje66f+LNxWbr8Wlz11fKVt4m9VnElG2afHJ0R4Q9Rmk5NNICs/ES03OVE6
	pWx8HoIpwQlWzL5pixt1Cyy/6rTjbPmTNeRY4INwQvC/6LX4vhMQ==
X-Received: by 2002:a05:600c:34d6:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bd9e114184mr106325335e9.19.1797608307269;
        Fri, 18 Dec 2026 07:38:27 -0800 (PST)
X-Received: by 2002:a05:600c:34d6:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bd9e114184mr106324715e9.19.1797608306718;
        Fri, 18 Dec 2026 07:38:26 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a9581sm4181125e9.4.2026.12.18.07.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:38:26 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Albert Esteve <aesteve@redhat.com>
Cc: linux-kernel@vger.kernel.org, David Airlie <airlied@gmail.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann
 <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/ssd130x: Use DRM_SIMPLE_MODE() macro to set the
 drm_display_mode
In-Reply-To: <CADSE00Kz+J_SdaMZq4se6pyhgH6j7p32pQtK6=_rF0jJNK8dKQ@mail.gmail.com>
References: <20261218144632.4102237-1-javierm@redhat.com>
 <CADSE00Kz+J_SdaMZq4se6pyhgH6j7p32pQtK6=_rF0jJNK8dKQ@mail.gmail.com>
Date: Fri, 18 Dec 2026 16:38:25 +0100
Message-ID: <xlv1cxqyoaz2.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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
Content-Transfer-Encoding: quoted-printable

Albert Esteve <aesteve@redhat.com> writes:

Hello Albert,

> Hi,
>
> On Fri, Dec 18, 2026 at 3:46=E2=80=AFPM Javier Martinez Canillas
> <javierm@redhat.com> wrote:
>>
>> The driver is basically open coding exactly what the macro already does,
>> so just use that instead. No functional changes.
>>
>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>> ---

[...]

>>
>> -       mode->type =3D DRM_MODE_TYPE_DRIVER;
>> -       mode->clock =3D 1;
>> -       mode->hdisplay =3D ssd130x->width;
>> -       mode->htotal =3D ssd130x->width;
>> -       mode->hsync_start =3D ssd130x->width;
>> -       mode->hsync_end =3D ssd130x->width;
>> -       mode->vdisplay =3D ssd130x->height;
>> -       mode->vtotal =3D ssd130x->height;
>> -       mode->vsync_start =3D ssd130x->height;
>> -       mode->vsync_end =3D ssd130x->height;
>> -       mode->width_mm =3D 27;
>> -       mode->height_mm =3D 27;
>> +       ssd130x->mode =3D ssd130x_mode(ssd130x->width, ssd130x->height);
>
> Since this is the only user, you could avoid the function altogether
> and just do this:
>
> ```
> ssd130x->mode =3D {
>     DRM_SIMPLE_MODE(width, height, 27, 27),
> };
> ```
>

That makes sense indeed.

AFAIK a compound literal assignment needs an explicity type, so you meant:

       ssd130x->mode =3D (struct drm_display_mode){
              DRM_SIMPLE_MODE(ssd130x->width, ssd130x->height, 27, 27),
       };

> Or is there any other reason I'm not seeing?
>

No reason. I guess is just that this convention is not that used in DRM
(or at least I haven't seen it that much), and most drivers use helpers
even when there is a single user.

I like your suggestion though and will change in v2. Thanks!

> BR,
> Albert
>

--=20
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
