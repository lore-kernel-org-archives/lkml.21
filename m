Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985864;
	b=Czyy6aLd1Thvc+x8KkR7cAgg1zOinxgn0EUR5V/VXugrN5Mr5hmJpbRYWBO4UotQFv51
	 ha8m2nFYSyKPtN/LvBkRMq1lekrFtD+O4bHYzDw+WtzEfDIsHnO15ojVj37IBzK90EZ2Z
	 YvCJOfKyQ8dcLSRANnKXeC7iXaDe4nbbNUAZECgUaYOLxAD2OHoW/PkJP9X+dQRIfYl4V
	 rme2VFt32GGiuxGj6CmzLprnO9zONT9X4nv0kEQeNsrupV1d0iLYHy2ac28xsNWibNx3c
	 8CWMYi0J7I3CE2PqGA7gMUZHjCXWoxXYc80tReE+ZP+PSiOlDPZkh+AMtzGFXrcglPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=eychHEzjlUOZqKKde3nAtK7AzrMNJv7sEE9siu/LXFY=;
	b=jEx4xiuv4oAago3bRQHYgsi7Zc8QlDvMRsWrKzrOjYQhJeS9zZaV2AA6sSsL3KF04T23
	 v82P+4lkMB2w0iixDlnJ4bx8foi2e55wpTU96EewOdzVYrTRy+w+Y6RV/OHoDWlcyq9tq
	 4fKH7KY2yBcNGpMSMWktOYqrimzaQOlp/WYm9wwtiw+Y9iXAs0gwkIZzLIDabCm/4iYCX
	 A3D1Zli7p313WPw7C6VFf1uc6JSy4rtrSU55XtjS6JmvkeG2Ck3mI3I5/876mYyo/tcVI
	 uWXLlLn1F71gpa/vDqYzTiTsVM9bihOETPvfUxBX6NMmC4bSufxBZIqK4/NwSOL7ENg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ot+0Y1XB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816B1606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ot+0Y1XB
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf7625cso748418eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:44:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985864; cv=none;
        d=google.com; s=arc-20260327;
        b=API4YOfYVLrR8fNUWqVaKLTKwkoJomMuwqr0vZSWoW8H0n6L2J1u+UGLjZ6cJfoyZ6
         wMfeOeHFivejM0lgTKIhqr2R6FtQz+YiqACsWIO5bwedX/Ove23CvaBTC/gLe6B6KP/g
         HX6eMy0jNvF8n/JbGKm1AGs/G91m8mCaCDtJbuHDnuBHnlvbIFue74J9qQq5RN4i+RZj
         cIcthf45zD3oCUqLeGFE4mKsLr38FS3osU3GVHyoSO1kbnei9XQZOm6s+emOnotzq3AQ
         hRPQ9W7VHKFxJIcJJG2k2xpKOJTPsXXB02rUJG/IjU+dl4EpFrA5p6zRgmVNEOLBZpcf
         2snw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=eychHEzjlUOZqKKde3nAtK7AzrMNJv7sEE9siu/LXFY=;
        fh=Z7+JIgbSb5YAYrQLPnnLIp3DgxniGUvgC2o4/MFRfOo=;
        b=hOzH1o6vtE8IozPnWCg5c4kSSo80Zfl5aniaakYz0ssKo/drBmmCia9es1OeVfH4Pz
         LyMUJ5HqjyMhrtIyAl/3XponNqeW7wgDHpPaV184n8qUNOXtQRb10t5yYrV3gpyB9Pnv
         SOqCOKre+rfWKbQgnzFrhtZ0edx7HocfqBCwKUE55UBXCfVc9v+Qgm1FMDegs8RIO7pt
         4ZoZMuWJKnnKMeVGZhuEfix1JbJOQbJ6JlCtnfHUXNQ6GjNIVOfz7xXwpJAr3WStyBTB
         qH6zSaWpuXvIRHHXbbwRp6AhUV5fRMPJa3ambU/tfLJKFmIr6NZhrFE4TXTSpNVk0/hU
         lOzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985864; x=1797590664; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eychHEzjlUOZqKKde3nAtK7AzrMNJv7sEE9siu/LXFY=;
        b=Ot+0Y1XBW6AWAAChs2wW5QVnfHCddiqfHzZDqSlhNQ4are//8x2KEHvDRAbEWfon8g
         NkJJPBTxjbtr87tbwfgrKY+eLE0pDd+3vuGpU3QlnkH8sQDbhIFTXOB/AJmsaCBWSTxx
         jwoLVLp+IMBLWMEeEJ/o8B5lSBpEq+boB5NEAZWQWFpzrmWAZgMJHjnhXrDQEyHVYbZP
         e0zMgHo43en6ZCwOywHVuZloBrNS2bDfhbn+LgDHhOTfrAbkaRhGvevmgL4/FF9qK478
         Y+MUwmmNcdm5J6AWEjZ9aBKKsHDrtOrkIGHTX3AVe9JpsiQFDmOHKMdjt3Q2ni0Hp4eQ
         doQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985864; x=1797590664;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eychHEzjlUOZqKKde3nAtK7AzrMNJv7sEE9siu/LXFY=;
        b=1SbpWT3GV8YjPQ+0ztnikmmiNRJzXGJo4aBUlmVgGMEbHP2m1nI09PNNCleO+Iq4Io
         j+nR7Ax8A6VcRNvMzkXTXz6R07/ILDYrHuvlljWNRt5MGR9emY2/TxQfqLQdkidhOhTP
         fhiDj4Kr5ok5sGGkw4ePKCRh2Z3Xs1yohoM1jSbW+bn7xgIU8heBySz930e/ZmOEmYD8
         QnAWCS0f6Vv0++idAdV/CfFyi4lY7Mr+WfJPLwB+65ZkLTYEBiQLC2V17laEwJ4rlyI1
         P4xeH6Cd+OWoPi72oRpydmijkxqoOG6CUZJkqU9MKGd3KgUW8h6XB5VdrDOCqTJG38sM
         vTjA==
X-Forwarded-Encrypted: i=1; AL+hErG49K2BtL/8AgVHKRzDfX3zg3ZOOt6dXPhoympVkmhThr0tL7yCndvd+0coPxrgzYCi33NFDyx4U/9WwGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxuFlzMlOS2LMUOHG/CBNPRJFFCOOIL8nTZn0bw9TcXclRwJK/
	3BJht8Dn2K6BZZcStUqIt7LcjOaJsXqSJA4jb9+BEf3h+uq3Vf5eI9uwm8VQhKNUt7bE1T9OeDt
	GbH15kwtIdph6IcYdZ9ZFfQnXJ+1Tp1A=
X-Gm-Gg: AZFdTZfhE2bow3OwZSH4CzWSHjaYYE7D7WLLRwMCtI05EqNscROlLd5eBUHihlwCNjC
	TKs0SWyaPNoF92PKVVEf2cyOfPVwW7FN/M7TfW24UovwJxxgGtr901Li5LkJO7gpfD7sgn+RJJw
	KK0lv5UbJZnKS2S5LPRwm7OZczkTyL0ZSLgEnbtu7iMkR0Rxy99GWYTvwQosYNuhH29P3sKMNj+
	I9Y9vBkg2fPORsBR0TrUCKoJkQ2jqwfOydgWaK/30fURv5Z+NSZs8mgo9M7M5CNtlVFD2IZBR25
	eIBbZ/l3eVJSojXK98wHiEypVBBLY6UWEwpPzpzSXay8XZj6y2gLVOPFR5iOXNKQ0Rf3/0f7xDU
	EZ216pvwuSPGTPFLrAsr8ZOac+dBx5T0yrkFOPOk9vP4e6x7fJF6Lvtr/Yd9xAY1Awl5F6g==
X-Received: by 2002:a05:7300:4312:b0:386:c6e4:5732 with SMTP id
 5a478bee46e88-389e34ca652mr2237667eec.3.1796985863436; Fri, 11 Dec 2026
 02:44:23 -0800 (PST)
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
 <20261120-etnaviv-gpu-freq-trace-v1-4-445fc6eacddf@igalia.com> <7ab4bc55cf16d34f76c7a4c8757e9a76aa0124ec.camel@pengutronix.de>
In-Reply-To: <7ab4bc55cf16d34f76c7a4c8757e9a76aa0124ec.camel@pengutronix.de>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Fri, 11 Dec 2026 11:44:11 +0100
X-Gm-Features: Aa3M54pJ5SgGB63VQeSb1RBPLmRY3zQLhoS2bvbJ_nZroxIOQBXovhu7kcWyRGw
Message-ID: <CAH9NwWcJ=8HcK59L+gCq6RmKH3K=vTSrZuXoh4NdRiFBD=NU4A@mail.gmail.com>
Subject: Re: [PATCH 4/7] drm/etnaviv: Don't change the clock of a suspended GPU
To: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, kernel-dev@igalia.com, 
	etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> Am Freitag, dem 20.11.2026 um 11:40 +0100 schrieb Christian Gmeiner:
> > From: Christian Gmeiner <cgmeiner@igalia.com>
> >
> > pm_runtime_suspended(..) only looks at the runtime PM status and takes
> > no reference. It returns false while a suspend or resume is in flight,
> > and nothing stops a suspend from starting right after the check. So the
> > cooling device can write the clock while the GPU turns its clocks off.
> >
> > Check gpu->state under gpu->lock instead. The state is RESET or higher
> > only after the runtime resume or the init reset has programmed the
> > clock. A GPU that is suspended or not reset yet only stores the new
> > scale, and the next resume or the init reset applies it.
> >
> > Take gpu->lock in every place that sets the state below RESET:
> > etnaviv_gpu_rpm_suspend(..), etnaviv_gpu_unbind(..) and the failure
> > path of etnaviv_gpu_init(..). etnaviv_gpu_init(..) also keeps
> > the lock from its state change until the init reset is done. Otherwise
> > a cooling request during the reset is not applied until the next
> > resume.
> >
> > Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
> > Cc: stable@vger.kernel.org # 6.6+
> > Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> > ---
> >  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 14 ++++++++++++--
> >  1 file changed, 12 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > index 0a28e21feb8b..c819f5fc4418 100644
> > --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > @@ -886,9 +886,12 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
> >           (gpu->identity.minor_features10 & chipMinorFeatures10_SECURITY_AHB))
> >               gpu->sec_mode = ETNA_SEC_KERNEL;
> >
> > +     /* the cooling device may change the clock from here on */
>
> Again, this comment describes one specific issue that is fixed by this
> commit, but really the implications are much broader: The GPU state
> should only be manipulated under the GPU lock to avoid all places that
> check the GPU state to race against the state manipulation.
>

Agreed. I will drop the comment here and document the rule at the
state field instead.

> The code change is very much correct, but the comment make the
> implications seem a lot smaller than they really are.
>
> > +     mutex_lock(&gpu->lock);
> >       gpu->state = ETNA_GPU_STATE_IDENTIFIED;
> > -
> >       ret = etnaviv_hw_reset(gpu);
> > +     mutex_unlock(&gpu->lock);
> > +
> >       if (ret) {
> >               dev_err(gpu->dev, "GPU reset failed\n");
> >               goto fail;
> > @@ -952,7 +955,9 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
> >
> >  fail:
> >       /* the GPU is not used, a resume must not set it up */
> > +     mutex_lock(&gpu->lock);
> >       gpu->state = ETNA_GPU_STATE_UNKNOWN;
> > +     mutex_unlock(&gpu->lock);
>
> This doesn't do anything. A single value update is always atomic and
> can not race. If we really fear a race of something against the init
> path, which I do not see right now, the mutex scope must be much
> broader to cover the identify and reset stages of the init, as they
> mutate the GPU state.
>

The lock is not there to make the store atomic. The cooling path
checks gpu->state and writes the clock under gpu->lock. Taking the lock
for the store makes it wait for a cooling request that has already
passed the check. Without it, that request can still write
VIVS_HI_CLOCK_CONTROL after the state went down.

But you are right that the scope is too small. In v2 the lock will
cover the identify and reset stages in etnaviv_gpu_init(..), and
etnaviv_gpu_hw_suspend(..) in etnaviv_gpu_rpm_suspend(..).

> >       pm_runtime_mark_last_busy(gpu->dev);
> >  pm_put:
> >       pm_runtime_put_autosuspend(gpu->dev);
> > @@ -1792,7 +1797,8 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
> >       }
> >
> >       gpu->freq_scale = state;
> > -     if (!pm_runtime_suspended(gpu->dev))
> > +     /* a suspended or not yet reset GPU picks up freq_scale later */
> > +     if (gpu->state >= ETNA_GPU_STATE_RESET)
> >               etnaviv_gpu_update_clock(gpu);
> >       mutex_unlock(&gpu->lock);
> >
> > @@ -1888,7 +1894,9 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
> >       }
> >
> >       /* the GPU is not initialized any more, a resume must not set it up */
> > +     mutex_lock(&gpu->lock);
> >       gpu->state = ETNA_GPU_STATE_UNKNOWN;
> > +     mutex_unlock(&gpu->lock);
>
> Same, single value updates can not race with anything. On unbind there
> is a very real possibility that there are still things in flight which
> might check the GPU state, so the mutex scope should probably just
> cover the whole function.
>

Will do.

> >
> >       if (gpu->mmu_context)
> >               etnaviv_iommu_context_put(gpu->mmu_context);
> > @@ -2031,8 +2039,10 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
> >
> >       etnaviv_gpu_hw_suspend(gpu);
> >
> > +     mutex_lock(&gpu->lock);
> >       if (gpu->state != ETNA_GPU_STATE_UNKNOWN)
> >               gpu->state = ETNA_GPU_STATE_IDENTIFIED;
> > +     mutex_unlock(&gpu->lock);
> >
> >       return etnaviv_gpu_clk_disable(gpu);
> >  }



-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
