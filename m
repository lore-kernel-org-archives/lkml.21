Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798351510;
	b=myjE2xgADNmuFsGs3kVloEpiqj1t3HBt8d2KHKf/JqzF/4En7QOLr7v2tEZ79eBdZuN4
	 MGOrATbtayTP5t2nyNEXDCNUytSoGa9veDkNpfqXTXGQfczNBVrOvq1r5bvHaXC7JVVF4
	 kHLcOrZQP0QxMetUfXe5Ssnsnla6Lq82Ebi4mM4nxJOdbLQh5lD+E5omzO14iV5F8Lv0a
	 xGOfeT4p7KmomudzxgAltREb/Of+orjZfJDp5JNkC7xt8bRgDisuWYjqY/cvyKwkGsDnu
	 4Qt98JTjxlM8R9HLo/pqh/3g/PEo9HiuKCIt38Ol8GHbZvLQF2O/Adgl6oqrsK0VAmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y7CKMVs3d9o9NlvHSoigUpsEhSSel9yORUx9laSukOA=;
	b=IXCoYTjqesMrxd+ZynWbXK070la4+EX9EAGI/ek995ERpsy27/Uq8CUCBSdPB12DPufq
	 EDX2BOyXYnWwC2kZuJFr9o5TLtWi8K8h9ZZpRQ8VESSgLsYWFHMlUFGH2nQR0vrjG8glw
	 bYG8u5izcocmGR1kyNhD5gEDIa4cqAQlLPvCO+TgRfZR16rT3lGgnvvRDRbWEblopm2Gb
	 TbtTN9oLb5sxQuQpvDASMsCT/Xut07vI6cz+4/HphjDZ1p3EKkVHylT71i/iFwzV9ldrE
	 dDknflYQ3L9BJ50FFqAk6Wm/09LFJtOylleH4MZcM5pv0/eZdb4KOru4tSxJ+vdgpdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIjFGZ+7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CF9606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CF9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIjFGZ+7
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92661384fa1so22380626d6.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:05:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798351508; cv=none;
        d=google.com; s=arc-20260327;
        b=JmoU9LUxYKISYJgOktQMVqZuk4D/3NhLFyYjWys8zmFU480x1Z56nKWCx/x8WuT8jo
         svkeSQGxD7oa9IqXJ2qvQG3mdEkHnpkBTxi7thVV+m4BI50ybR84DzsDyla373eD2tZl
         tvkKnfxjwpgEamhJnrq//ESlH4TWdGwFS+H9SHSjfQ08jxYzdHiz43aK77FA6ybwPCeb
         Sw26zaCTTOPWLg1tyORuwMSKbAQc77jRj0ISQsVxgqlI2QPBtLKiLOsw7XZJlOrararf
         52sEllH7TgGUAhEI9f+4VXv+jMxExa7DyMYfQ9Eqd5WgTmI108qt+xwoMv0KipnEvH5N
         6nig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y7CKMVs3d9o9NlvHSoigUpsEhSSel9yORUx9laSukOA=;
        fh=PORy2yCA8k6LgvShbg64F6LHFizJwZ2TIf70qEMhlOI=;
        b=jFCYJppsephS73Sal5C1zq6Q2CQi7WGqVCeBTqCNkLRirgwKyXfpQWdX9hSBVIZyAh
         NOftGNDzNKaVoW1JqezHC/XpT7NSa94hh0Tg0uoSt+4/4uV0L7jLqGj4/DFcfcLAllAg
         lROpjGL3xJUXI3556sHeIrfzkqBhmDVfkLYQaRMep3dnAxvCZHhRXHjtvvSYr3RXIJSE
         A9lZVxk4cDzt1wZoHVUzvGTmKZSPkvaZ3RuD9jzWlpxrnRvxPPXm+SjjUJBSgRl70eqU
         5Y2qfI10hxhmgWr0pjg0cgWnlE+W4IbT+ucbgdfQIxfaAm4LUqGYMHXgR5KwfjSlpNCr
         TXjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351508; x=1798956308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y7CKMVs3d9o9NlvHSoigUpsEhSSel9yORUx9laSukOA=;
        b=BIjFGZ+7iK148xYY98SZVneamms8h2ics6isrHhPeSyJPUprjsB5yBkcyJ1gOlj0FR
         ksuPqQU7zBc1r6ONmVYZvCh7/NzMYYc2O8aXiJIrGyO7TU5YoZ7SvQ+Ehw6a2FvETsV/
         Z28sGb+410gPIq7cfMuhyGdKuwzCNJs4dY6I7XcSlk+HEjalC2GOyopY/0FZ+c9AxI6y
         Eq0keRWYveWW98QtVz5zb+0o72IGGMpvSUBH+K5u5rLJTI1fhXZ5jhdkIt9fgt8PfNLe
         G/GGOaUfUIQ5ZuYQ50/x/CD5LNA28Ax9200S0zUuWhaq+zn/rqxsrbeOLnHIESiWOiVm
         Yrtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351508; x=1798956308;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7CKMVs3d9o9NlvHSoigUpsEhSSel9yORUx9laSukOA=;
        b=MYjyBce9qs7sxwNrJ5A2bbj4tjyMjWL2CiCL5uWpVSm63oKNG4w78w7k75gr1gua6h
         E8khBstqPX/ayNaNbOnLXD5kI0LbXjixFeqK3qYAs5gL+IggndECadEHhkM867uMyvYU
         VmLR491LN7N+wjtfRnJF394Cerp1JDwNtVq7PiUfstWilxduNNx5v2CgKE57ajHh6IWE
         VwE0+pkmDg5Z8LIHxHS40/m833tdQE77pu8sFrmkfSxszDo1u0Q0YOBDgrAva14Tw1ZL
         e2gSopE5Sdubj7qaqjJx3gDLb9c7Juv9u/Gg5oDJOiqT1y299dH2j1TSNwHOF7+Pacux
         4SpQ==
X-Forwarded-Encrypted: i=1; AL+hErEUscZ7v9x1k9NMYVffm9iptaKAGt1j1KCS1NmuTnVJN4Q8RQqbA1YqPWeqn9YylaIdQsdnmTK8vmgKWOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEf91+b77B1Iv+RxdZyH4ya8iQ53/KFpfHccx73IQKfcebpSBBv
	qVqqd/yFxHWmwnWw2nixsB5IXwFXYiaP1x7R6VkTSDIEBXtE9SaowLhLXv6MFbUI5Y10SElbhzp
	t1CZgrdtzsSaGW9fLvLXwwHtw3V5ag7E=
X-Gm-Gg: AZFdTZcOJ3QXUrxUIFuKSAy3jKxfs5NbfXGF2FBTUa67m0d9u1cht28HhsuR9H8+etn
	yPveETipthsvkMkuW7xUsFS6fGBFyqwa3BlOebhYcN0ckmF5lPtC1aaPPasE7Z4W8O99/1PU3kK
	d5yzpjGF6t62uM7cV0NRvqmlfNAPpn23sUhNBbG/Mk3tG4eRoqa5bFQwvq6jXaRd7zPKxfOEcio
	1T0hL6KcxS6BaM9r0s/tLjOGPQVSjDnSLJIHVkDf8pn4y5zkzrhy5qWkjj6RICeZw6BUX6+7iMw
	pO1dM2nh56//dkjX7rbiBbeq8R9H5N/4qDSJf290ELoKp9TuvO5rgA5D8Z2dLXRhpMe14odOdiN
	c3VzilAbYinsyDp7FgUAjYORj4g0od9wkz0YHL11ThWPorsY9+NF8sM4=
X-Received: by 2002:a05:6214:490:b0:924:7c29:df3 with SMTP id
 6a1803df08f44-9249cf37cc1mr298112796d6.2.1798351508568; Sat, 26 Dec 2026
 22:05:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-lumia-12-mdp4-irq-postinstall-v1-1-934daf634b34@gmail.com>
 <ejkg2b3kk455lr7akybrd2iu6skotwxffb2atmalqsnyqmfxi6@jcu5hkmkyeqa>
In-Reply-To: <ejkg2b3kk455lr7akybrd2iu6skotwxffb2atmalqsnyqmfxi6@jcu5hkmkyeqa>
From: 512KB <0x200kb@gmail.com>
Date: Sun, 27 Dec 2026 14:04:56 +0800
X-Gm-Features: Aa3M54oflMYZYJ7J59hHoB3M9Hk6d_rbGtL0nKrbqsyeedMHJKPi2b7atE8uK4A
Message-ID: <CANBr_bpzDTEMVtjX7OUuqOvV8vv=NTVmyO5KQpx4PcWWvt0YMA@mail.gmail.com>
Subject: Re: [PATCH] drm/msm/mdp4: Enable MDP4 clocks in mdp4_irq_postinstall()
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>, Rob Clark <robin.clark@oss.qualcomm.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, freedreno@lists.freedesktop.org, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Jessica Zhang <jesszhan0024@gmail.com>, 
	Marijn Suijten <marijn.suijten@somainline.org>, linux-arm-msm@vger.kernel.org, 
	Sean Paul <sean@poorly.run>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

Thanks for the review and the note on tuning the Fixes-tag lookup!
I already sent v2 with Fixes: c8afe684c95c ("drm/msm: basic KMS driver
for snapdragon") here:

https://patch.msgid.link/20261227-lumia-12-mdp4-irq-postinstall-v2-1-b946ca=
a52b64@gmail.com

Best regards,
Bin

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> =E4=BA=8E2026=E5=B9=B4=
12=E6=9C=8827=E6=97=A5=E5=91=A8=E6=97=A5 11:19=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 27, 2026 at 02:11:41AM +0800, Bin Kong wrote:
> > mdp4_irq_preinstall() and mdp4_irq_uninstall() bracket their MDP4
> > interrupt register writes with mdp4_enable() and mdp4_disable(), and
> > mdp5_irq_postinstall() similarly wraps mdp_irq_register() with runtime
> > PM. However, mdp4_irq_postinstall() calls mdp_irq_register() without
> > enabling MDP4 clocks, causing mdp4_set_irqmask() to write
> > REG_MDP4_INTR_CLEAR and REG_MDP4_INTR_ENABLE while MDP4 clocks are off
> > during msm_irq_install().
> >
> > Bracket mdp_irq_register() with mdp4_enable() and mdp4_disable() in
> > mdp4_irq_postinstall().
> >
> > Tested on Nokia Lumia 1020 (MSM8960 MDP4).
> >
> > Fixes: aa80a4a5190e ("drm/msm: kexec fixes")
>
> Please correct the Fixes trailer as suggested by Sashiko. You might want
> to tune your AI to look for the actual patch introducing the change.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Bin Kong <0x200kb@gmail.com>
> > ---
> > Base: linux-next (next-20261221)
> >
> > Tool disclosure: an AI coding assistant assisted with auditing MDP4
> > clocked register accesses during IRQ installation and drafting this
> > patch; verified on real MSM8960 MDP4 hardware (Nokia Lumia 1020 RM-875)
> > running Linux 6.12 and rebased onto linux-next (next-20261221).
> > ---
> >  drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c b/drivers/gpu/drm=
/msm/disp/mdp4/mdp4_irq.c
> > index ddcdd5e87..35dcc31d2 100644
> > --- a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
> > +++ b/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
> > @@ -51,7 +51,9 @@ int mdp4_irq_postinstall(struct msm_kms *kms)
> >       error_handler->irqmask =3D MDP4_IRQ_PRIMARY_INTF_UDERRUN |
> >                       MDP4_IRQ_EXTERNAL_INTF_UDERRUN;
> >
> > +     mdp4_enable(mdp4_kms);
> >       mdp_irq_register(mdp_kms, error_handler);
> > +     mdp4_disable(mdp4_kms);
> >
> >       return 0;
> >  }
> >
> > ---
> > base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> > change-id: 20261227-lumia-12-mdp4-irq-postinstall-cee1b9b14413
> >
> > Best regards,
> > --
> > Bin Kong <0x200kb@gmail.com>
> >
>
> --
> With best wishes
> Dmitry
