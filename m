Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656688;
	b=Y7uAbL3qhVXNoS55/Arvjd6BZWyc/usv8wathvkcH7aMnaYxollOiJvQzv9fNkB0dGxo
	 tTLe+UsFTQyau5kK9DRHQ+63hjTPgyfG5Yvh2b9S3QIyOrN9H5jFL/r6oDCysYHKpORSG
	 /wte7aZuS/YSyn+JsDKVwCHE912FVE64uf7GJurFamwatLXtiPORQ7IRG0wjN1Dgv1Cg7
	 8S4kEPP5RAi43eBlpmfJEu5zgoEJMG4uheXjjR/Ta1iVXvHCc27QDMWCWL5LuKNSxmAdw
	 M1FhiVqsl7SwJ09lyKYsAfEc9Ahmok5r5FZU+tMLkY8qKaeuLDmDOw03sBTDDsR9BSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4HqA7rfkGQWze0q2zKWIQBp95CiZuxwPay4QIJIrsLw=;
	b=LyNwFvOT3c4wdP5S7eHYVJsk0yOsMY/c77JwZ+1HZSc8L93jkMVjXRTxBGUgXH4FAcH9
	 2Nkp/AlIMQ6PZ76w0aDuHVNeWhJugPuNhRyrBn9Ft77807KoChdT3NvCvRxfxgFf80NOC
	 UQT0HInA+33AqHdC2tfKVX25YHMd/UQgawcyPlfNYISxgIwSuwS3IRXwv5U5OrFkox9GA
	 2/8i7BYx5MFuS40LIBHUPUY7ZsNXQrxXO4suCXgB1Zx5p7sEl0LqkaElGxvr4C+7qvHIA
	 tHDnngeVjNa2g499ZaURvAPctudUuuiQlEKSh1RudN/0pCHjKrTTDASSrzvtW9q51mA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPD2IcMK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14332606A698
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14332606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPD2IcMK
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so22446445e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:18:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796656686; cv=none;
        d=google.com; s=arc-20260327;
        b=UhfebbFIxqc+sQeGTNc7UMtLjze2gBvq7TDR5smoc8Q67Q7r7/SRymTEB1TGOixVDB
         1qc0QWn63T+OCCgaC7M8hoUirAESeGXnG6nbPvJUYkQTEbrz0xQM1YFEPwzU7eY51eo3
         n4YEDGiB60gazTJBvvTq9IZwMxlhMsdSMkKULEwnz83YZOMB3ukM5UHQWMjHphCRIlXh
         2ZCIuqV04B0/W7vTMtw+n76csXOJLVPtbvtMfXAKABPs61mN2w5cMVWiRz7qpBFqmCHF
         JN+E+EUB/nYkyYK+gcfH1tbqgqhFPAnHbRhc8UWTORn7STkneTWuqsLBlnyFVEZE0KCr
         NzUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4HqA7rfkGQWze0q2zKWIQBp95CiZuxwPay4QIJIrsLw=;
        fh=H7NWnwZalzuYpQh6ut07NL//bmCs4IkK2OnayPOL4NU=;
        b=oQdDW+XchAcFXNJ5K7XZiEzY7OZyc/BbfTtCfrvz5yhWPMQopC36j/VKdncw/l7OEH
         Qky5E80RS77fzz2hEcmZ2Tuq5+B6Kf+isv2R5JE6XKUoZZl79ZSmy1G2bWqqjbm6Z3lF
         AG096KlM8fSGvmkxCuTHZy24DfvnI2xdfUU/HpvwSRL0tIvUDtHJsX1qA9BG/FbBsFuM
         x3XIBQxyxy7llWx2eER2gaxSl+PhPAiWU9E9GZfl2y4kuVvjvc2/yhd57Z1PlVafnbtR
         HRcGtJURFZsglS0R5aZFlL25a4YtZCQBceqLGx/Gzx6rMrmZzEkrI9C465GMXUUv9m75
         Zuog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656686; x=1797261486; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4HqA7rfkGQWze0q2zKWIQBp95CiZuxwPay4QIJIrsLw=;
        b=CPD2IcMKf8bdr6PelgP+8L3qhImi6IYdD3aAQ+s0fJypn3g1MXiGD1dA/PTwZ8u4x+
         G1kUHqSKUWzc8hZ1WhoD9N4LE9gyIkMUab+K9Ng16ygB6/lqg9Ehu3eenSUQOCpF6fzR
         Neu2mygxVTukJWNIrNg+Vq5AHo08VEfICPzHB2rq7BkRZB5iSYA8MywDLMvb41PFlvzk
         QF8HOd6YNpkYMP+6EVpMETyLgRCFbJYmpm+i+aFzIQw+s2LRfkoiVB0nxae4a9/MA2Mw
         lqzIY7L9T+bZh2H1Qeczqh5vL2CoU8/U2llxsCqqeJqSyBSDgT1ELrK91kuL/WSqjHhy
         gT2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656686; x=1797261486;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4HqA7rfkGQWze0q2zKWIQBp95CiZuxwPay4QIJIrsLw=;
        b=MgpGgLVwLjj26hzn3WGvw5C+8Ay3+3FA3SR20LG5084BY6MLb3iNEeoXv21L+w24BY
         2GEujQv5l7PDNbre4rulEyize+hIvAP9AgSbOF6P2MIAecPgaA+Y0uTZnhZNRwGqLR8C
         oPYdNFJJGE9JWht8hTCA5DCRZzQDocZmca8/PSWOUsWmA7ofJ+nywbJDdu+BoV66tYbB
         oizIFUcf4+W60OHPQAG6TRwWuZa4RsS634UN+oj6RtvtBb+rbkkBNSq1OKGuhRW004G5
         ipdHV0hZcGpogj8Qzw+gFs11yMAbvL3FUr+/JFg5toR7lW+cOGpssCgTLsUXDaVH0eZN
         hY4g==
X-Forwarded-Encrypted: i=1; AL+hErHpAdoqIVh85Vb2lZ50g/Vtqc3LuqmPaxTGOUHfAhcb5Ni9Lb1m8Y78nXIzc1cF6KegG84BfMl6ReD3TaY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DmLgQWG+vAsXEdgoEXy4iizlJ1T6UrYdBc3GAu1w4W51AIF+C
	V6jX8T3tkAofxNdlSoT1CwFJOVeMI2HKFY0/LiRKbztsYC1SzJgGhyOL0SjzE5M6viFv9gIWVGw
	qIDbFqmoNvOUUseI7CBkECF3EJeiqV8CtK3NpWto=
X-Gm-Gg: AZFdTZfmEn2rXu7qRBESOFHJE/SjA+Rzf4jEhmSasFJD2fyCT/aK63G592w7foxLZ3/
	/Cp8Z8ck7z7ntAcQQ2M1lD+lRti5YM2SvNY9xTfQjyewTsr3C7X8hOJSutUesR27hMzk/L8cJVp
	FRipjSqCro/es0LGVFLFr5j8davpNd7XHyCw9p1Td9ZP5jXtpmWizRbhU26sD/EPWoRWqkcTCyd
	wRuO3sxKaRky3GwQziNh+OGd81Is7klPLQTzZwUlKphdH/utS6uFcw3wfxpZu8kFcmn4Es8ra4R
	Nhe+2NvryuHYEh9pMcNILwyCPPR1b9Ymp+rczsI/t1vFWTkH7aA2K/R8JmpANn1mH37PaOSkFDj
	LmptkqiluekC5zzC2TtwNsnQynRpf+3B0j7DL+AtBJsnLWUdLo7wAhmyQOASX+ltwZeqyoW7OC0
	v41EQArOa7wAQdnE0=
X-Received: by 2002:a05:600c:670e:b0:4bb:c507:3d74 with SMTP id
 5b1f17b1804b1-4bbeb8fd385mr204487485e9.30.1796656685754; Mon, 07 Dec 2026
 07:18:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-arizona-jack-remove-v2-0-1b6e02205b07@gmail.com>
 <20261207-arizona-jack-remove-v2-2-1b6e02205b07@gmail.com> <41f98fca-a732-40f6-8018-5c3eaedd114a@kernel.org>
In-Reply-To: <41f98fca-a732-40f6-8018-5c3eaedd114a@kernel.org>
From: Wong Steve <shyckless@gmail.com>
Date: Mon, 7 Dec 2026 23:17:52 +0800
X-Gm-Features: Aa3M54pt6tOBAutFX4StktKlcX3P5zuZeWlEmm3vUyzkGqHFnw-DPH01xs7W4Jo
Message-ID: <CA+X8SdiA91br9WSj7GxGbZ69SCcS=mnA4jBrBHw4BDcJ_jPt2w@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] ASoC: arizona: Disable jack detection when the
 component is removed
To: Hans de Goede <hansg@kernel.org>
Cc: lgirdwood@gmail.com, broonie@kernel.org, ckeepax@opensource.cirrus.com, 
	perex@perex.cz, patches@opensource.cirrus.com, linux-kernel@vger.kernel.org, 
	linux-sound@vger.kernel.org, tiwai@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> So it seems that the correct fix would be to add such exit callbacks
  > to all sound/soc/intel/boards/*.c drivers missing this.
  >
  > Calling arizona_jack_set_jack(component, NULL, NULL); from the codec
  > drivers is NOT the correct thing todo here. Instead the drivers calling
  > snd_soc_component_set_jack(component, foo, NULL); in the first place
  > should be the one doing the cleanup.

  Thanks, that makes sense. v3 will drop the codec changes and add an
  exit callback to bytcr_wm5102 instead.

  I went through sound/soc/intel/boards/*.c: the other drivers already
  clear the jack, in an exit callback or in their remove function. Besides
  bytcr_wm5102, only bytcht_cx2072x never does. Its jack is static, and
  cx2072x_set_jack(NULL) only disables detection without removing the
  jack GPIO it added, so I left it out. I can add an exit callback there
  too if you want.

  v3 keeps 1/2, since set_jack(NULL) goes through
  arizona_jack_disable_jack_detect(). It also fixes two problems Sashiko
  found in it: the HPDET IRQ is now freed last, so no new measurement can
  start while disabling, and the HPDET status latched while the IRQ is
  masked is cleared.

  Thanks,
  Suyuan

Hans de Goede <hansg@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=887=E6=97=
=A5=E5=91=A8=E4=B8=80 22:42=E5=86=99=E9=81=93=EF=BC=9A
>
> Hi,
>
> On 7-Dec-26 14:54, Suyuan Wang via B4 Relay wrote:
> > From: Suyuan Wang <stevewong@hust.edu.cn>
> >
> > The wm5102, wm5110, wm8997 and wm8998 codecs start jack detection when
> > the machine driver calls snd_soc_component_set_jack().
> > arizona_jack_enable_jack_detect() then requests the jack, MICDET and
> > HPDET interrupts of the arizona MFD with the codec's struct arizona_pri=
v
> > as the cookie, and keeps the snd_soc_jack pointer in info->jack. Only
> > set_jack(NULL) frees these interrupts and cancels the detection works.
> >
> > Nothing calls set_jack(NULL) on teardown. The component_remove
> > callbacks don't, and neither does bytcr_wm5102, the only machine driver
> > that sets a jack on these codecs. The interrupts belong to the MFD, so
> > they stay registered after the card or the codec goes away:
> >
> > - When the card is unbound, the snd_soc_jack in the machine driver's
> >   private data is freed, but jack detection stays active and can still
> >   report events to it.
> > - When the codec is unbound, its private data, which contains struct
> >   arizona_priv, is freed while the interrupts still use it as cookie.
> >
> > A later headphone plug or unplug can then run the handlers, or the
> > works they queue, on freed memory.
> >
> > Before commit 37dbabf14ff6 ("ASoC: arizona: Make the wm5102, wm5110,
> > wm8997 and wm8998 drivers use the new jack library"), jack detection
> > was done by the extcon-arizona driver, which freed these interrupts and
> > cancelled the works in its own remove callback.
> >
> > Disable jack detection in the component_remove callbacks. The component
> > is removed both when the card and when the codec is unbound, and
> > disabling does nothing if no jack is set. When the card is bound again,
> > the machine driver sets the jack again.
> >
> > The codecs register their component with devm, so on codec unbind
> > their platform remove callback runs before the component is removed,
> > and puts the micd-pol GPIO that the jack handlers still use. Register
> > the component explicitly instead, and unregister it first in the
> > platform remove callback. Card and codec unbind then both stop jack
> > detection through component_remove, serialized by the ASoC core, before
> > the codec releases anything else.
> >
> > Found with a static analysis tool and checked by hand.
> >
> > Fixes: 37dbabf14ff6 ("ASoC: arizona: Make the wm5102, wm5110, wm8997 an=
d wm8998 drivers use the new jack library")
> > Cc: stable@vger.kernel.org
> > Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
>
> Since it is sound/soc/intel/boards/bytcr_wm5102.c which calls
>
>         snd_soc_component_set_jack(component, &priv->jack, NULL);
>
> from byt_wm5102_init() it should also call:
>
>         snd_soc_component_set_jack(component, NULL, NULL);
>
> from an exit callback matching the init callback.
>
> The reason why it does not is because I'm pretty sure that the
> soc core code used to call snd_soc_component_set_jack(component, NULL, NU=
LL);
> on component remove / teardown itself in the past so various machine
> drivers did not bother with explicitly calling this.
>
> If you look at all the machine drivers calling set_jack() in:
>
> sound/soc/intel/boards/*.c
>
> then you will see this pattern over and over.
>
> I see in the newer drivers in sound/soc/intel/avs/boards/*.c
>
> that they all define exit callbacks calling:
>
>         snd_soc_component_set_jack(component, NULL, NULL);
>
> So it seems that the correct fix would be to add such exit callbacks
> to all sound/soc/intel/boards/*.c drivers missing this.
>
> Calling arizona_jack_set_jack(component, NULL, NULL); from the codec
> drivers is NOT the correct thing todo here. Instead the drivers calling
> snd_soc_component_set_jack(component, foo, NULL); in the first place
> should be the one doing the cleanup.
>
> NACK since this is not the correct fix.
>
> Regards,
>
> Hans
>
>
>
>
>
> > ---
> > Compile tested on x86_64 (W=3D1, no new warnings). I don't have hardwar=
e
> > with these codecs.
> > ---
> >  sound/soc/codecs/wm5102.c | 12 ++++++++----
> >  sound/soc/codecs/wm5110.c | 12 ++++++++----
> >  sound/soc/codecs/wm8997.c | 12 ++++++++----
> >  sound/soc/codecs/wm8998.c | 12 ++++++++----
> >  4 files changed, 32 insertions(+), 16 deletions(-)
> >
> > diff --git a/sound/soc/codecs/wm5102.c b/sound/soc/codecs/wm5102.c
> > index b52f1d30c3c0..38156a511f38 100644
> > --- a/sound/soc/codecs/wm5102.c
> > +++ b/sound/soc/codecs/wm5102.c
> > @@ -1982,6 +1982,8 @@ static void wm5102_component_remove(struct snd_so=
c_component *component)
> >  {
> >       struct wm5102_priv *priv =3D snd_soc_component_get_drvdata(compon=
ent);
> >
> > +     arizona_jack_set_jack(component, NULL, NULL);
> > +
> >       wm_adsp2_component_remove(&priv->core.adsp[0], component);
> >
> >       priv->core.arizona->dapm =3D NULL;
> > @@ -2117,10 +2119,10 @@ static int wm5102_probe(struct platform_device =
*pdev)
> >       if (ret < 0)
> >               goto err_dsp_irq;
> >
> > -     ret =3D devm_snd_soc_register_component(&pdev->dev,
> > -                                           &soc_component_dev_wm5102,
> > -                                           wm5102_dai,
> > -                                           ARRAY_SIZE(wm5102_dai));
> > +     ret =3D snd_soc_register_component(&pdev->dev,
> > +                                      &soc_component_dev_wm5102,
> > +                                      wm5102_dai,
> > +                                      ARRAY_SIZE(wm5102_dai));
> >       if (ret < 0) {
> >               dev_err(&pdev->dev, "Failed to register component: %d\n",=
 ret);
> >               goto err_spk_irqs;
> > @@ -2145,6 +2147,8 @@ static void wm5102_remove(struct platform_device =
*pdev)
> >       struct wm5102_priv *wm5102 =3D platform_get_drvdata(pdev);
> >       struct arizona *arizona =3D wm5102->core.arizona;
> >
> > +     snd_soc_unregister_component(&pdev->dev);
> > +
> >       pm_runtime_disable(&pdev->dev);
> >
> >       wm_adsp2_remove(&wm5102->core.adsp[0]);
> > diff --git a/sound/soc/codecs/wm5110.c b/sound/soc/codecs/wm5110.c
> > index 34a6ef555530..55f887eb33e5 100644
> > --- a/sound/soc/codecs/wm5110.c
> > +++ b/sound/soc/codecs/wm5110.c
> > @@ -2340,6 +2340,8 @@ static void wm5110_component_remove(struct snd_so=
c_component *component)
> >       struct wm5110_priv *priv =3D snd_soc_component_get_drvdata(compon=
ent);
> >       int i;
> >
> > +     arizona_jack_set_jack(component, NULL, NULL);
> > +
> >       for (i =3D 0; i < WM5110_NUM_ADSP; ++i)
> >               wm_adsp2_component_remove(&priv->core.adsp[i], component)=
;
> >
> > @@ -2480,10 +2482,10 @@ static int wm5110_probe(struct platform_device =
*pdev)
> >       if (ret < 0)
> >               goto err_dsp_irq;
> >
> > -     ret =3D devm_snd_soc_register_component(&pdev->dev,
> > -                                           &soc_component_dev_wm5110,
> > -                                           wm5110_dai,
> > -                                           ARRAY_SIZE(wm5110_dai));
> > +     ret =3D snd_soc_register_component(&pdev->dev,
> > +                                      &soc_component_dev_wm5110,
> > +                                      wm5110_dai,
> > +                                      ARRAY_SIZE(wm5110_dai));
> >       if (ret < 0) {
> >               dev_err(&pdev->dev, "Failed to register component: %d\n",=
 ret);
> >               goto err_spk_irqs;
> > @@ -2509,6 +2511,8 @@ static void wm5110_remove(struct platform_device =
*pdev)
> >       struct arizona *arizona =3D wm5110->core.arizona;
> >       int i;
> >
> > +     snd_soc_unregister_component(&pdev->dev);
> > +
> >       pm_runtime_disable(&pdev->dev);
> >
> >       for (i =3D 0; i < WM5110_NUM_ADSP; i++)
> > diff --git a/sound/soc/codecs/wm8997.c b/sound/soc/codecs/wm8997.c
> > index f4608c1f16bb..f497011c86cd 100644
> > --- a/sound/soc/codecs/wm8997.c
> > +++ b/sound/soc/codecs/wm8997.c
> > @@ -1077,6 +1077,8 @@ static void wm8997_component_remove(struct snd_so=
c_component *component)
> >  {
> >       struct wm8997_priv *priv =3D snd_soc_component_get_drvdata(compon=
ent);
> >
> > +     arizona_jack_set_jack(component, NULL, NULL);
> > +
> >       priv->core.arizona->dapm =3D NULL;
> >  }
> >
> > @@ -1166,10 +1168,10 @@ static int wm8997_probe(struct platform_device =
*pdev)
> >       if (ret < 0)
> >               goto err_jack_codec_dev;
> >
> > -     ret =3D devm_snd_soc_register_component(&pdev->dev,
> > -                                           &soc_component_dev_wm8997,
> > -                                           wm8997_dai,
> > -                                           ARRAY_SIZE(wm8997_dai));
> > +     ret =3D snd_soc_register_component(&pdev->dev,
> > +                                      &soc_component_dev_wm8997,
> > +                                      wm8997_dai,
> > +                                      ARRAY_SIZE(wm8997_dai));
> >       if (ret < 0) {
> >               dev_err(&pdev->dev, "Failed to register component: %d\n",=
 ret);
> >               goto err_spk_irqs;
> > @@ -1191,6 +1193,8 @@ static void wm8997_remove(struct platform_device =
*pdev)
> >       struct wm8997_priv *wm8997 =3D platform_get_drvdata(pdev);
> >       struct arizona *arizona =3D wm8997->core.arizona;
> >
> > +     snd_soc_unregister_component(&pdev->dev);
> > +
> >       pm_runtime_disable(&pdev->dev);
> >
> >       arizona_free_spk_irqs(arizona);
> > diff --git a/sound/soc/codecs/wm8998.c b/sound/soc/codecs/wm8998.c
> > index 9eb82d46346c..758f50ae145c 100644
> > --- a/sound/soc/codecs/wm8998.c
> > +++ b/sound/soc/codecs/wm8998.c
> > @@ -1301,6 +1301,8 @@ static void wm8998_component_remove(struct snd_so=
c_component *component)
> >  {
> >       struct wm8998_priv *priv =3D snd_soc_component_get_drvdata(compon=
ent);
> >
> > +     arizona_jack_set_jack(component, NULL, NULL);
> > +
> >       priv->core.arizona->dapm =3D NULL;
> >  }
> >
> > @@ -1382,10 +1384,10 @@ static int wm8998_probe(struct platform_device =
*pdev)
> >       if (ret < 0)
> >               goto err_pm_disable;
> >
> > -     ret =3D devm_snd_soc_register_component(&pdev->dev,
> > -                                           &soc_component_dev_wm8998,
> > -                                           wm8998_dai,
> > -                                           ARRAY_SIZE(wm8998_dai));
> > +     ret =3D snd_soc_register_component(&pdev->dev,
> > +                                      &soc_component_dev_wm8998,
> > +                                      wm8998_dai,
> > +                                      ARRAY_SIZE(wm8998_dai));
> >       if (ret < 0) {
> >               dev_err(&pdev->dev, "Failed to register component: %d\n",=
 ret);
> >               goto err_spk_irqs;
> > @@ -1407,6 +1409,8 @@ static void wm8998_remove(struct platform_device =
*pdev)
> >       struct wm8998_priv *wm8998 =3D platform_get_drvdata(pdev);
> >       struct arizona *arizona =3D wm8998->core.arizona;
> >
> > +     snd_soc_unregister_component(&pdev->dev);
> > +
> >       pm_runtime_disable(&pdev->dev);
> >
> >       arizona_free_spk_irqs(arizona);
> >
>
