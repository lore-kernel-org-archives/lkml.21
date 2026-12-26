Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.217.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798281817;
	b=c/MmcafurXn8Qk6GUPPf52G64kjcmNRIIGi8N50n1pFgJb3yMtcd0xYayYXKAP0xXwZN
	 /fpH0K1DcSSJ0Xk0SfMEbtzOIi5Dhocb++qucMgDy82YckdvBz68WbLHn3aDr3WgkhjBJ
	 fE6gwOUDGRdZVIF4wf6V6gc5VhTlQCJQ/2DBiEF1hqADtrnfw/3JfX+jIJo7V3GWQnRWl
	 StmBoQ8EtaZ/ZOzHW3tspyVyQpon9jVdN5WRrgMjMnbbJPjBWO68uNJYoBpPvwyxYG9eg
	 87SsVWZRfZW39ysjUQyD3ACqBLxTV5NHBdKYweOorIlVwJNMW4yvmG1hIfL+soXgm3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
	b=2H3WKwkzfi7wna1Gd7A3rL3UVFxRAhxjv37JfZvWVwRaxfTWwG1pl9XRJztff1Bo6els
	 qplIXLTo01iIenqlngD6o7Pf208oLyLVEYxmXmBmqpGJsVyP3MszE1eKcJr1oXd9/yqWm
	 vW4O4D1bNI3Eit/3Ua8yMTOgeSxAB3lopcgYen9Hpr3Y2J8w4DC/icHS2U7QtWJcVBqZc
	 PzD9oVQquV/u/bQbSrPAFEX2NbnIaWUznHkPbF5Ea9yM+U9YUsyZHN6UDLmqv03MBSnW3
	 pExlkDaYBebQyvfNcpdKiWFRR8VK83t1cT/YlAtac8MfRl1yYAvW2PSJApORhm59M2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qU0CWQ0+;
	arc=fail smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A1B606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 10:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A1B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qU0CWQ0+
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7ddc89edaebso913160137.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:43:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798281816; cv=none;
        d=google.com; s=arc-20260327;
        b=Q3pen9N9pZD0rlo5wJvdsnXvBxcF/ZO0bgGwKR6X+6aF2DvdiwNVTxmzkvR4xlSWSn
         V7FYG6fH+8iYPLN++tyeo09WDnkzxNYoOZN30ig7kEW/GCSZAsZ9BdMzAKwEgUQCZGhf
         HqNXaqQZKbVYK1JXzuKaBbJs9VRKSQ8tRJ9Cs4T6rR08fsaJ87WYsxd/J1SdC2l2abfH
         8R6mQcXtsuuUcvoUjd0beEkEAZ/jUmtJjLNYTR9Zz/7qN88Hgf0var091iX6kJdDS66d
         BuhmER88vyFUBgcSja3L8UmxTkaktDw1kmRZmo0iYsJ5SKqXEdsi0Esb9j7XUuHbaxqV
         or1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
        fh=Kien3GXUZ+Zd+MIkDcPhktE5Eiags85UswvPeBe6Xc4=;
        b=YCulKeW+u3fwgX4BymnXzTYF/61dqG3nAglTu52RkbsX+EZhOVMq9HIXAw9AcQgtS/
         9siel8gATbYx827dSCwfylh4Rfkw/PsiHq1qn8ajm9DGlxK9BNRYqlHImCrDmJgZ81/r
         oXdgaK5NV9YO6ksjJA1GKZ4n2QpUo/sf2o2TawEO/jLOneaPq48l2pT20pmlem7TTtuL
         OB4XqAky+x3BPOxCj1uX4x/Pqro61ZEkczb3JRJ7QqWOi8IN0mfvVkpvteUet5EyYYsQ
         z/tyMuKBc6rj4aOTamPbFC1/4Z90Pcg8KceA7SEJg2jUaoQVEQ45iscXvdQp7a5RW8jB
         OmDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798281816; x=1798886616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
        b=qU0CWQ0+M2R1htb1cMnzU2TF+4Ma6YD5pJCS6E8yrTsnJoO4VkDpNk+e4a9EBOL4eh
         VSQ195fmDuB9u7KVhMZz7WZ4YQwktiivp8FDM9P+H0DJ8C4t7e24W44kyaNDziSgO5xw
         voKm6N+3hgp38Rfd56hsLCXTitYlLzBN/rHe9dvkYq0AxGxN8PoLaPtQ61cTjLx9+su+
         X5ijMntKqgoPPNPSFd+vb3ixbDxUSRr3k63oiikcbAoJawdCLs2hL7nYTMh1tebRLmo0
         gPIF33zz4k9w2EYh6AkOeyN8qTVWy+OFzuuuIqlRhqYV8ZIQx00DgC1QXjXAGMMrHpVT
         ZyrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798281816; x=1798886616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
        b=fj9cFaa6Mqz7xHhkSduEMnizs+ofPgbThVXTUGettxlr0uPun9RVtdlYCnwj1bCW1e
         HKQczdJkp0dOieuByPTpe+EU+vIbUN1TOKC1llhXn2+NxgKJ8MZfOznOl2OEm2esh9iJ
         aTIIuepLk7UCM58GFSThSF7dN+do66MsSYvSCKxmQrGo6E4skCLYs6PSEa9gEiCWpTFB
         m6hEiY07fDx71lG+roy/gvrBVDXEJqZOn2eQobyK7J6DUzFtWmP4aKeuP25zU66DgMjs
         dWkffyNdNz5MnGsWCvMNMuBYGhgmBR6cLWimJ0SlEzFYiAw61Wn4H2c5Zqo/iOPQ8eV7
         BlSw==
X-Forwarded-Encrypted: i=1; AL+hErFX703dJl2Mc6gXv+RXL7lpEbIawzWME0Qh0lmbiMz06apJ60EhmNNqBcwlWH2wY1CoZ8nzS/zOQEWDrgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM31Vcx+Dk5nblnT7RQzuvcdXKf1OH1iM+V+a9CczBWHxxBXFG
	MGzGCqufotUIZkqS4NY9AR5nswYLUQGnGoDNiCurTpDZbI/cx2w/73udjVCeVHqB9l+cS3CgLkS
	unl+St0vIFHjI0Ojk+hUM5nlp30BBSQ8=
X-Gm-Gg: AZFdTZcYCCIE50akNcJDUMtLTsM2C1n77CZd7W1FNCx9K0baXxBREzRvYauXGXET3RY
	iMP4anKbRYVfjGu8WALEiO7m0XRGTvBe8VHx7MQr8sVtsVtBu3iRMqUo09TAnSm5+WrHJMyyYzA
	C+TU0RAORWmOmQvdrB8jae6Yfp+AzMM4hKH4foeSiHtaQDSHM1M1IwI/0gQDq2Ajd8u6NsCBpj8
	DuWL/kVCc0isbrdIPFzPmOBDuBq9wZlQeS6bco0kmatHQJzpTD9MsPuPlCQhFwvlxIUxand3Xrm
	4X4xrYZglrPsD1QC5Qlw4hgVrLKK3PchmQzt5fveYSXKxXJM6zqV//2FGsaI1jiJwD1VutoG2Z5
	IhvvJUtDK3TNsuS9WrQx0oAZduNRJz64MnsGNkH3cd2n3Fi/vzea0VZa0ywwuY/RCqIYF2Ar14Q
	jFQ1H9KzMEnUdUfXe4WQH9EUdn2ztXw4uDNO6C
X-Received: by 2002:a05:6102:b10:b0:7a1:f980:e934 with SMTP id
 ada2fe7eead31-7ddc000cf69mr4031611137.16.1798281815903; Sat, 26 Dec 2026
 02:43:35 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 26 Dec 2026 10:43:35 +0000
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
In-Reply-To: <584d94cf-05f0-4b78-b830-09f326eb5e15@web.de>
References: <20261226001341.211005-8-mauriziocasciano7@gmail.com> <584d94cf-05f0-4b78-b830-09f326eb5e15@web.de>
Date: Sat, 26 Dec 2026 10:43:35 +0000
X-Gm-Features: Aa3M54raqdillVV3euSYp9SxNebOd_QPVaUKCc-NEb9u74M4FDqSISilwklszKM
Message-ID: <CAO7O_xj2BN4j-Ltr0-=zM=F3C9DFR99uzFA-DJxy0Dg5F6THnQ@mail.gmail.com>
Subject: Re: [PATCH v13 07/10] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus.Elfring@web.de
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org, 
	broonie@kernel.org, linux-kernel@vger.kernel.org, 
	kernel-janitors@vger.kernel.org, yung-chuan.liao@linux.intel.com, 
	brgl@kernel.org, cezary.rojewski@intel.com, dmitry.torokhov@gmail.com, 
	perex@perex.cz, kai.vehmanen@linux.intel.com, lgirdwood@gmail.com, 
	linusw@kernel.org, oder_chiou@realtek.com, peter.ujfalusi@linux.intel.com, 
	pierre-louis.bossart@linux.dev, tiwai@suse.com, jekhor@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Markus,

Yes, a dedicated DAPM guard would let rt5677_set_dsp_vad() return
directly if snd_soc_dapm_sync_unlocked() fails.

snd_soc_card_dapm_mutex_lock() uses mutex_lock_nested() with
SND_SOC_DAPM_CLASS_RUNTIME. I'll wrap snd_soc_dapm_mutex_lock()
and snd_soc_dapm_mutex_unlock() in a local DEFINE_GUARD() to
preserve that lockdep subclass, following the pattern used for
snd_soc_card_mutex in sound/soc/soc-pcm.c.

I'll keep dsp_mode_lock inside the DAPM guard and acquire it only
after the sync, since the PREPARE callback also takes that lock.

Thanks for the suggestion.

With Best Regards,
Maurizio Casciano

On Sat, 26 Dec 2026 11:30:16 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> =E2=80=A6
> > +++ b/sound/soc/codecs/rt5677.c
> =E2=80=A6
> > +static int rt5677_set_dsp_vad(struct snd_soc_component *component, boo=
l on)
> >  {
> =E2=80=A6
> > +	/* Complete outstanding DAPM changes before requesting VAD. */
> > +	snd_soc_dapm_mutex_lock(dapm);
> > +	if (on) {
> =E2=80=A6
> > +	}
> > +	scoped_guard(mutex, &rt5677->dsp_mode_lock) {
> > +		rt5677->dsp_vad_en_request =3D on;
> > +		rt5677->dsp_vad_en =3D on;
> > +		mod_delayed_work(system_percpu_wq, &rt5677->dsp_work, 0);
> > +	}
> > +	snd_soc_dapm_mutex_unlock(dapm);
> > +	return 0;
> > +}
> =E2=80=A6
>
> Can another lock guard become relevant for such a function (or macro) cal=
l pair?
> https://elixir.bootlin.com/linux/v7.4/source/include/sound/soc.h#L1476-L1=
481
>
> Regards,
> Markus
