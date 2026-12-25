Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798231439;
	b=1iivQmegXXXyOcdztyhyncx9MPZYYLnvZlurQdZh5x9kiysA4moc8C56PCMWSvVg0WdL
	 xOjElpM/POyIc8Cg2fW89Np0bIIbBI5M+brd/RpzUYHEQ+GWKuWRK83e/oXJd5j4Pv7WU
	 aakcMlbit1+Rk6RNBjMjnwe5Pf5Xazmdt1wId4QnZSjCUBDgb81e9SsgsB+gdk5L8PmKO
	 l68h+MWtotNSRharhf8UtlCzIckueQnDf9GUWyhamsJAsWqpTDUvzGeRhtgLGwUgcWizX
	 apQC7uCUcxT4CK8ImJHyb3ENCxd38zlD9uQTcwn25hv3wTOs1MouGw/x3MQwe0NXE+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
	b=NIM/x/j8pflGaRm89Y4YtJQJP0lPGLawUNGfdMI3zCFmX5101+IdbOxWcab7fmH2QVfJ
	 dXFcb8FFzI8lL8GpucMzmvzUY292wwMV3UJRZJksguiKUj88JpcQRAkvc6+I65yLwoQWa
	 u5va0MlIAUTYqEZ4bW2cX4ITryNWlVhGOeMMnFGL073iDtFwPLXwhuZlq29Dez/krSpDb
	 snhxnd5DuHW22oTk/PooCOcdMc1nqWGAZoai30nEzh0wespbv1clNPhVBE++sA49BfmQJ
	 23o+HiBPY7ybTuxuUkV2tOQcMeufadXXiZyf9glXY9E+jqOj46ccxJsCIXs0EWlglSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUEgVJCa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63381606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 20:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63381606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUEgVJCa
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9a36a4e133eso1774212241.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:43:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798231438; cv=none;
        d=google.com; s=arc-20260327;
        b=hV/sbsDlfz2Sr2arEnoNh557EU7SkW3s97GZ53K7+DKvcRqR2sHLr1fjcQPPc4xwQS
         v3c872FEF7aDMG1vPjw+YqKx/UxiR93NEIxkRKtjTaknqyogSDIXeAOqADcENKVnkzZy
         Lg1DenPl/DscfEb5n6QSKX3dg8t/QwsGFCpBcDunv9LVkDdz2bZwjjqQ+dhlnMBZnnt/
         8EGKFtqFbh98ucmZorNcWMobsae0XUXUd0795NI+V/jqhfRgHopm63mraNuSrhWux1pC
         A+fP++cbFfRHkrh9CrhugEjBXSriPtRJyxb0SAkNXB0FHU8hAgSN6SgVKZx+xSMt2a5r
         GY4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
        fh=Y2lTfm/OorLjS86PuyVzRfEb0PPfDeKT/GbDzyelzPo=;
        b=GunbfxSZ3gWc12NCTNVFM+eV6zS63vNbq4nX+bUtnsG+/jn0orDzwTaKsTRVC+LbwO
         pPvkS6WMWmp7Ogo6LKHvSNkWme9yqGEtSSW5uzoA1UsB4G/MvYvzw4YXwvtd5cq04N9E
         oOQBaRpPEIu1EzI29Sz5tJCafjRYpIKIjK3qP41MfhpAI+C12ekCpMuE+1yn2Z1BQhA2
         dO2Xrc7MNAs7bv16xKJkXw9GAHqAvYGXT8xplRlH0Mmuyh4DHQZiltxnv0A5fgmJT50+
         zh26KZW3qyhX3HRuvF5UVRkCBTJ6Bclxi3ah0lSw7XnYdx84cFrv91ZSKbiGHd+9jv1/
         exBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798231438; x=1798836238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
        b=jUEgVJCaFFCMMz3jBVQe4izckjM+xF4kH63+XjB04fwvxKlBIyTZbRpoE7boRB6IsG
         u68q7rH8YIa1S1tA0ucG37RGyMVE6qFhbDrRKEbLzx+L6agTHE0iPxrjSt0wJPD32ec7
         uvYaIDNsCa7GzfR5XlsUHFiZf+1xOVhMH6zj+hfRwlHu7qjsWyfGWkqs6YAd4gzvZnDO
         DSUgT1IMD/oPrXUdHOrSs5NsfvQwMBs6fWbJ3w4cq8oL1gMox661xu/2ZtkvoGzbH4X1
         t3fx4kR+Wvr8pyEZ86uj5IRkHRa465T7NJ4aai6W/4zTNXFxSawLuVuyEarU5kIoQJi2
         1kNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798231438; x=1798836238;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
        b=DeSWpWGujk4+I4fyOOXSpvffH2g2JXzt6MFFC3P+iHLG2e+i8WV2R9xVS1kGz1mCuG
         armj8rmPJOHyRqOE4Qf8yPX5Q2dGuMeXsdvaIvKVS1AxRygUzKN9IOsOrtvbY0JkAEdQ
         XWqFwFBU6lLD3fxjQCEa9NxVCusJlSLlMiEHYbbsE3gwpDLMSl/xwSFIuMabna9sKbWP
         YhOkLZbDhUdSRq5l2dX6i4iyrY7BrKYTp3IBaWg+e4ohexCklZRnT4+Eu8sNSDXdsn6L
         1wqx6ZTwVLgSedT6yAq/W8xFkiz3If9c6twMfJAXR1eYwkyxLxL3XTcFNJRJPX99Ed2n
         zt2Q==
X-Forwarded-Encrypted: i=1; AL+hErEb6URvW2shD+VcOOIUCp8VO33ktx9EaW2cSXe66w8ZnPu3nbEs6nZPggTNN4etK5T+85SKiXbbLaTSBsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHx486hUoKVdNNBmTNoanw0mcO/Of5CsdQ/yHspPLJW3oIfRYBP
	XU93w1oIcE7mn2IueTVA37MwHCoCDue0/ZSw9WWhTrLhX1fo5Jz0EsK1lHO/iJmxZNLlPPI9mD2
	ECyl1jk0xY/5+gysJDPwIP+LVPjHVEyo=
X-Gm-Gg: AZFdTZeYh3bWr6tXW4zXR8laj6F3x+mEW+by1X2p1Xe3GYTUHeCMHG6koz6CIdhdSPF
	mlGQ3Fr6QI3iXb4ZgZzs1VvQM/jnHaE5/7gYmUVmJGtxAcOIDkBbtAGIiC1LV83DoqKX0XIv5rQ
	yJvpTjQlPSpXVI6byOhHriW8CR+exgGfIB3PSvRq3vf4ZBusdoinR3HJAg7m3nE0I7PFWI6i4IZ
	SB1v4zvI/zdZvpY1ZqNSPutzyNuNS4UPyKeZdIVVC/UGmC7TYOjZT1/Q+vHH/PO5820XCbmunhr
	n0yMZNNJ6GRh70iflO50miGNqhxHwnyRWRlHsBCzFo0Yp+donvUHLO57dm9W5fk0S+QM7V+AUct
	sDOkV2MFcTmHfLPjllerQCawZ9AJf1hBJdabYOdFAFXHYRZfsJppZeU9F4sPGzPkxM83p09JZZn
	B+I8bJuom7vuQNME+tPyPvbaUWX56hsaFJEImonBuYqv4727o16MSPxcZWNA==
X-Received: by 2002:a05:6102:5688:b0:7db:27ad:6ce4 with SMTP id
 ada2fe7eead31-7ddc00abe8bmr4587139137.34.1798231438341; Fri, 25 Dec 2026
 12:43:58 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 25 Dec 2026 15:43:57 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
In-Reply-To: <f4e32627-7390-4de1-8ed4-bd8995d3d60e@web.de>
References: <20261225024641.786815-8-mauriziocasciano7@gmail.com> <f4e32627-7390-4de1-8ed4-bd8995d3d60e@web.de>
Date: Fri, 25 Dec 2026 15:43:57 -0500
X-Gm-Features: Aa3M54q1d8HT-FtcHW2XzIAVxZR0dGMclB1gan9TFgphzSvEilZReG70I-KKGj0
Message-ID: <CAO7O_xg9Lv9DQ_4BiT_U02n5bSXChyP2=PcdiD0yRgts6GDHpA@mail.gmail.com>
Subject: Re: [PATCH v8 07/10] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org, 
	Mark Brown <broonie@kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	kernel-janitors@vger.kernel.org, Bard Liao <yung-chuan.liao@linux.intel.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, Cezary Rojewski <cezary.rojewski@intel.com>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
	Kai Vehmanen <kai.vehmanen@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Oder Chiou <oder_chiou@realtek.com>, 
	=?UTF-8?Q?P=C3=A9ter_Ujfalusi?= <peter.ujfalusi@linux.intel.com>, 
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, Takashi Iwai <tiwai@suse.com>, 
	Yauhen Kharuzhy <jekhor@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Markus,

Nothing prevents using a guard for dsp_mode_lock here.

The optional DAPM sync needs to complete before acquiring
dsp_mode_lock, as the PREPARE callback also takes that lock.

Moving the register checks into a separate helper using
guard(mutex) would preserve the locking order and simplify
the error paths.

This observation still applies to v10. Thanks for pointing
it out.

With Best Regards,
Maurizio Casciano

On Fri, 25 Dec 2026 20:36:40 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> =E2=80=A6
> > +++ b/sound/soc/codecs/rt5677.c
> =E2=80=A6
> > +static int rt5677_finish_vref(struct rt5677_priv *rt5677)
> > +{
> =E2=80=A6
> > +	guard(mutex)(&rt5677->dsp_mode_lock);
> > +	if (READ_ONCE(rt5677->cache_restore_pending))
> > +		return -EBUSY;
> =E2=80=A6
> +	return ret;
> > +}
> =E2=80=A6
> > +int rt5677_check_headset_bias(struct snd_soc_component *component, boo=
l repair)
> > +{
> =E2=80=A6
> > +	mutex_lock(&rt5677->dsp_mode_lock);
> > +	if (rt5677->is_dsp_mode) {
> > +		ret =3D 1;
> > +		goto out;
> >  	}
> =E2=80=A6
> > +out:
> > +	mutex_unlock(&rt5677->dsp_mode_lock);
> > +	snd_soc_dapm_mutex_unlock(dapm);
> > +	return ret;
> > +}
> =E2=80=A6
>
> What did hinder the application of lock guards at any more source code pl=
aces?
>
> Regards,
> Markus
