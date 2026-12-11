Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985455;
	b=WR6JKRsXP96qIFqZMhdXjrJlKlvqZlkkaW18f5qCfYNT2oN0cIAtEaRneIlCQRY+U8L+
	 gnMGAzzlgYH1npeFWypjz0+cEaiaC5O/sz2Yt3Qej/FP2C8QPMbPp1yy8o7yuADfJe6f8
	 pYTKnI/jBNp9iJUPWP5HNp8ChPnnedalyDSPOBSDJH0WJSB0/tc848IC7GQiokjHgQRkB
	 UaxaIUOm9le5HkbrAmwA2ykdgQl2PyTH5dVkGF4kaCxIFcnLpMEzpaH7DvrIgI9dPrGjo
	 sHK1xTnLwrkxPE+RsLt7Kfygzy+csT/HYN/SOXl6r6iylBFX7jtx2jQJzF9xA3ETgrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=knkLYZjE6TnldwpeVH2PTNobYLeA/kgBTRHL8OErWns=;
	b=UTvJ/DIvAXzKsZ/DJV/MCp+rtcLwM+7lkx/6iVVTwjOLSCjXpXZ513AgXdrRWkYIpu/M
	 ZGgEfegdRD8HbkWzMOh396pe6QgLtEjTQKG5a5Bdx9/JTun4lOIjega6xQRQLpbJZp9ZD
	 Ufuw/YNbzFU3Gv4sE7FP6dzvRFlQeNr3Vviw3Q4WLGyiUiYIHEfSlPugidNEXcSbEuag+
	 WnczrT1TsG2DDnF5e88D/1cPfI3kxoA7UCkz0NTFjCxt82adB84gfSdGVJfU6NXRdcz1R
	 R4ie0gQ5DQoFCp6rQsw0KCQRDhciz6K4aLLCS+O1pZsAvuVeEYw9LDnfwgi5joQZ+/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2z64gj6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DC3606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2z64gj6
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso743728eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:37:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985454; cv=none;
        d=google.com; s=arc-20260327;
        b=sdq8K0APkLh9kwOq39yBOfUA6RFwrrxHxLwOeh7BRiJDi0UkEadQu7OqGI93rczxFQ
         Ior88ufk5+b7AZHdZwlDdC6YCMcMbiYALvJJ1M6BurAA5U1t3kmbu3vhFOcuBPiqkgwh
         SafpoZHrzlIFDGuS788pLq4hw3e4vzcrE8zFNKIFnpiDhDn3CN56bdrppXTNUd0igf07
         QuI2WSRNgLyaTZ2zbRYV27zJJy4JrX7vhDhQ75G9EhmTSk3DJY0x1kG8XMyqGVivEKL0
         kNxZw3jhDNK0aOYT/DDyLLHGR0kflGWt9a9Ih2/trNi4yhh4stARBhRGViMlsVfhTiqv
         We2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=knkLYZjE6TnldwpeVH2PTNobYLeA/kgBTRHL8OErWns=;
        fh=ihG3zLaj98QMF2G68bElksBmW26tVmg2kalzvXffWwU=;
        b=sIsnit1G3J1Dk5hP2DRRL3Ub8JWC00Fn01SWICRd33MfSpzn7g9wONpiEk6HTTbCsg
         GyAsLVOA9pp5P/TSdj94LGX6KL7P6FRpFv/gw8DXmIXtuhvj3310T7cAGtiV+AAkSb+b
         0eet/uMJqyeCmxfe2/qnGcsgnxq9n1axs2NIQBYLskR+5Uo0GYKj772xv4subU1/3l2g
         P05CKL7yI0ljNOoJLlyQN2lo96+34Pe+tbL47NpuyYtqW4fFvtx5uPHLBfhHZHGyQXJy
         wUyHHTuwexQgfRVHhtSqLJ6mXyFcbvZz9emBxZKJjOMYhDIE5SmC1qebrpzADJTfzAVq
         ChFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985454; x=1797590254; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=knkLYZjE6TnldwpeVH2PTNobYLeA/kgBTRHL8OErWns=;
        b=s2z64gj6XEabOPDXA1JtEjLD3RQYJcayWHl8vVZ9g7+JBYLVayQhweQV0X1aQbEoVo
         vStFksHAlDtzg04x1+/Fx8frEAdvCwXYNqLcnF2WhvxDmJxmPpnoTigz5Zz4iLhlTrAM
         dO9WWpVcZNVp63fIu0T93NSRb0zZ+Wljp9X3XJsDcspN+Hmthk/crB4Gd+oCdi7R4kTU
         oNqMda/CKmdzvHMPCOIGD5itHjvlXaDmUnbMqZz11ZKIAHkPxOXZW486yeXvIi81E88/
         cON3rjSsobeU1dHc6aif744g0GDwqN+N5lWBezasCi+TmwLXSUu8tgK4eZq++MWafRHp
         NptQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985454; x=1797590254;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=knkLYZjE6TnldwpeVH2PTNobYLeA/kgBTRHL8OErWns=;
        b=vCjq4hCYXW8I+6jEl1PlMUmgIuquDpoBT1CiG9HWJMNMW/o8ZcKneQh9iHN2PChN32
         75JEXWDkfXxnBINWcWAsgheiPhlYN5EzQZEH+vhycbjbyiWrV9F8oHEm3XPpSlmOOTDa
         0t+ZqM66go97Us6lcj5UlVhxEi+Epnfu88uWJYZHA9CzxqMY+O9QYH+WvRI6iLd/KOJm
         5gECJOUXAPOncxBVhkJOk74g83ihzqw7dq+JpRq/15wySdEUDLYVZvzQsGOgWwjwj4Vy
         wom8n9rlcLlSpjl5KJpo57RHf+30mfo1y4W1bxzmCc8QDCjftK8UL66PWbIXZcNsTyZG
         Ry1g==
X-Forwarded-Encrypted: i=1; AL+hErGxGAS5SvwWhZca8tqzt6s2DljZrvXxJXJFPk30KTHEqpMIOwYFtfULLjYECuXkIR+hEpDgLwBG48U65/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFxrhg3NlRrm77N38AIB5ZMSsN//iMukNM/IYF039Cuc+aUJTg
	u9D60JtVVMrLFGCAtnKPNqgnc9bnQEuIvpURygmrA7P0wYo6ckvQOzqF68yI2kkK/AO4I3KWw4w
	KnOT/iIwUzmSoWxoS2gtc4cEPCfzVuJ8=
X-Gm-Gg: AZFdTZcYT09BwBC1OEZ+WZ4uCc5wNOAbS7gg5P/v5Bhw05TRiH0rKCPfDZZWxoQf5Zt
	xK3cH2mj05b6WhNuAG18S3UCfRmAA7YID5xJd8uK41RheJsnzAzeT5hTlYc4E23rT3fT9ujGC+f
	FhDosot9FkHX1NZJD9tn7aLPEM/MnGjZ8mULJxwWOZrEft6ccLo+YtSZwvHgXFKg8KMHpJBQ8wb
	zPFeDz8rEOzyoDiN10A4aTotWhKgblpYCQ2keywgxmQTVQw6Hplk8tkIG5vBph3TTKFfDlfJndd
	A75tX7u1vBSdnqRMRJlRKFrP1LC80TAceZwYMr0P4ENTkEA9pfWoZG11N6jDESoJ/DnTCVtHPk+
	6oaHtcLJv7ZWPH+lUShM0MPphsHoHzVTBam+LAGuwkwTRCQpP4y/D3rZ5hJ2sDswzT0WlyQ==
X-Received: by 2002:a05:7301:4184:b0:387:43db:4d5 with SMTP id
 5a478bee46e88-389e34ca79bmr2381779eec.2.1796985453567; Fri, 11 Dec 2026
 02:37:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
 <20261120-etnaviv-gpu-freq-trace-v1-1-445fc6eacddf@igalia.com> <33cecbe10f52b5af38e2cf965b75e65ce51b69fb.camel@pengutronix.de>
In-Reply-To: <33cecbe10f52b5af38e2cf965b75e65ce51b69fb.camel@pengutronix.de>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Fri, 11 Dec 2026 11:37:21 +0100
X-Gm-Features: Aa3M54qzKZyjjxvqcXP4iC4pIPDYG2HAEDzTK-EGV1pdWlBInSLmbN7zQOUQt6E
Message-ID: <CAH9NwWdEHARViba8R=E6d-Q9qYiB4uRccciW7Nh91N5_UD1s5g@mail.gmail.com>
Subject: Re: [PATCH 1/7] drm/etnaviv: Don't set up a GPU on resume that is not initialized
To: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, kernel-dev@igalia.com, 
	etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Lucas,

Thanks for taking the time to review this series!

>
> Am Freitag, dem 20.11.2026 um 11:40 +0100 schrieb Christian Gmeiner:
> > From: Christian Gmeiner <cgmeiner@igalia.com>
> >
> > etnaviv_gpu_init(..) can fail, for example for a VG core with FE2.0,
> > which is ignored on purpose. The device stays bound and is runtime
> > suspended and resumed later.
> >
> > etnaviv_gpu_rpm_suspend(..) sets the state to identified without
> > looking at the old state. So the next resume programs the clock and
> > runs etnaviv_gpu_hw_init(..) on a GPU that is not initialized. An
> > unbound GPU keeps the identified state as well, so the next bind sets
> > it up before it is reset.
> >
> > Go back to the unknown state when etnaviv_gpu_init(..) fails and in
> > etnaviv_gpu_unbind(..), and keep it in etnaviv_gpu_rpm_suspend(..).
> >
> > Seen on an i.MX6Q with its ignored GC355, and with its GC320 on every
> > bind after the first.
> >
> > Fixes: 647d817d8071 ("drm/etnaviv: better track GPU state")
> > Cc: stable@vger.kernel.org # 6.6+
> > Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> > ---
> >  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > index 6a4aab75ebba..2a15ae6135f5 100644
> > --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > @@ -951,6 +951,8 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
> >       return 0;
> >
> >  fail:
> > +     /* the GPU is not used, a resume must not set it up */
>
> I don't really like the resume part of the comment. That's the issue
> you are fixing here, but the GPU state is supposed to be a global
> thing. Maybe just say the driver should treat the GPU as in unknown
> state if the init failed?
>

Agreed, I will change it in v2.

> > +     gpu->state = ETNA_GPU_STATE_UNKNOWN;
> >       pm_runtime_mark_last_busy(gpu->dev);
> >  pm_put:
> >       pm_runtime_put_autosuspend(gpu->dev);
> > @@ -1874,6 +1876,9 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
> >               etnaviv_gpu_clk_disable(gpu);
> >       }
> >
> > +     /* the GPU is not initialized any more, a resume must not set it up */
> > +     gpu->state = ETNA_GPU_STATE_UNKNOWN;
> > +
> >       if (gpu->mmu_context)
> >               etnaviv_iommu_context_put(gpu->mmu_context);
> >
> > @@ -2019,7 +2024,8 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
> >
> >       etnaviv_gpu_hw_suspend(gpu);
> >
> > -     gpu->state = ETNA_GPU_STATE_IDENTIFIED;
> > +     if (gpu->state != ETNA_GPU_STATE_UNKNOWN)
>
> The GPU states are ordered, so I think it would be clearer to write
> this as
>

Yes, that reads better. Will do.

> if (gpu->state > ETNA_GPU_STATE_IDENTIFIED)
> > +             gpu->state = ETNA_GPU_STATE_IDENTIFIED;
> >
> IMHO this better tells that the suspend drops the GPU down into
> identified state, when it was in a higher operation state before.
>


-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
