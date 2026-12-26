Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798284775;
	b=sktX5v8PAk/gdbNUJR7tO9qYF0+nBFB5xpuqfWfJPfwhV8+bDkdOyeO8Y9iqL+XxtbLM
	 riaBhPKw+MNloqLT0rTdPM7KaN0ziISgoSsrTOZaBu6YMb7BBZ/JA9U/fcCMxl2y4++q8
	 QFnarBsa1HKuoc/0c59Wqts966INYs3Re2L3yL3JDM9Z7ti/wZSI7vLlq9JcQ7nMtfWGI
	 LYhCN9ahspVNyrEd4kO7HEiyyv4G3maaw9dgyIVz18NMp3WTpx3ZIiza4w4qQig666xiv
	 VEVncP5kZMwS8i8sLMVxd3Nrt+7opngiLzGrWzQCIscUc9FvarNhsexqUuktgFWZv+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
	b=j+XbalULFOyLHp7qjV/p9B/8NbeRS5MS3EWhpwnUl9B6CeDtWokHQ4A+oUq7Sg8N3tYs
	 wvfn8LC9hNc+rkOFj/56T+qCpe/ktaP6nr0O2owADbTAsbmvmjGz368LzegzMRFUrg0Na
	 lo8nOqM7m2efKoGpKkgZuhqtUk760kBH5RPiQAMV+n1TC/jV17r0yVgsu4K8+fdZI+ovd
	 OET0g3HSLC/IN8SRd1JZXWB1FX6dPsdPd6rjfPVHrje5AzMlYsVSd49Ekw80jbfaNnlkP
	 THEB/Z2D/jtz5aUUuKSzqW8PS3GprbOxUswyu59xrj/L/NxMNiXgygi35X5HCRifFnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIYKdvbV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4741D606A322
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4741D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIYKdvbV
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f21cc3a4b0so97932e0c.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:32:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798284774; cv=none;
        d=google.com; s=arc-20260327;
        b=Vhx9C6WTfSsKs0oumS+gISoI10W7dgTpTMYybXBtIPeXQUq/mvFt8osjAxHk25V1N7
         EUWYg6c8DNwpvXpu1Sfz7syK8rfloQWoVzt8uXGjFi0tYmgq9+Qkgt7Xdwi1QYRhct7V
         6IeF/5OhKdtbq3I++VRE83aeZULqTealerZqvI+9OA0PEU3Znxkuou54HJXlFXQLziWP
         NbyAO8qTK5F+WpBNGoubkPKS1Ogw7SzWXqONJ/ZPS7nfSoLxi0cfPYc5v8DKmkdrYXP1
         7/+hsVE3dbCN98Q6AGbeqFUzXHMogWheSjEBCU3BtSNUjzrP8akTgwhF794luuz2co2K
         59TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
        fh=4ns+TFDvKUJ9XjJtAF/XK6HJE2ySkfDkWHDO6J4nfLo=;
        b=ZADBUP8NNwDzQX3p7eM9phYTEj8TcEOZUbFE/24K5JBqL7WgM8Yaeb5wom6frRuWbk
         YeXKKwqo87hPpy3LQ4no+vVAaW9KaIEXxmeNchlQy3/jBvt0nmj6K0ok2Zb4pS2bxWAc
         y2b6cbyV/1j1eCKIs5Qe3DroNIlDLpEFoZCaLXedcPVAYZzTTgPPHs+AywQIarhwmmWo
         az32rlzRn1sZyKr334ZQEfaNZMjiiCjEVZpR1PzCU+eoxEBMsTfg1DUqR5ychneLahVe
         MbP+GybwF0Z41Sz3qOagrq8W6FPKDUN5Qxky1WK55pqBNh3ApJX2a7SvA2dsDqAhN4zP
         ZiXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284774; x=1798889574; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
        b=DIYKdvbVZai7yoMDQjbAKtae388maKkCLDoB3zmeIMEUifMuFB954G/fMjDedqlR5e
         RyldrA1D1L8W+j1Eovlsu5748h+0PwbIQ18y59kj2258PbQjd7fNtLBcObzDLEfN8W2X
         pV2LxejBvdha7r/uYZyU0U5Y2nDj0g9VavSafsMTawn2T2DcUOUM2Oqu0Hh6lzJRYECz
         x4e02T7NJqCVl6AcgP2IRnXmcrnlHODPyZB0B9C4+/eK26+1heD6mU9d0bhRmLx+C5qc
         vcOknGgUuAZMf6pFZbAd0VXbyab/oouJzCM4eXzkztB0bOMW76mpshvWGAw8XUSON+t4
         gnew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284774; x=1798889574;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
        b=kzyH1mIHwHZxalDf5mABGHKKbbL4F/lCzwzjo/wkPhTvxAHsA5rJlyevQRh9SxyWY9
         K7F6MTHo59QnTRRI5n02xoNjMNFxkTq3qY9k91yEarKT4S2+CEBWBahdLCcN+eskOd7R
         v91Q5Ld5j4muUairC4VCsWk9XAqveoHLjSgYI0URMgB6PZTlASqDnUkmeIiKoJRmbTXU
         qxLHHWwY6TyzNVgnJTbX2tILIjQzSH0P7pNbEUDCI3wMeFelFQUrMfdHk31YXhmP9aUq
         i9VhiisnMZQn3MsSn09YjJnnIULWcdFioHla7/g78HklzX4M19UMN8HSxkSnHhaM0zoM
         MWWg==
X-Forwarded-Encrypted: i=1; AL+hErFHikK+yEVBmsdcQmbZgtdTvZEqgfTVYJxXlml1PBIJdFo+oFMg8WhkPx1M+oBCxmAU+xXEeUwsBYL5dYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6NvMKKSEiaZ7wv9AV7NUvD1WoCSibAyxcii4I4Ol5sdCDgepf
	xCA0lc7cAyi2jQaDb0YhuvTg66JNsz79cQOY+Cm6t6j9JGnCfKaEUHZyNPJeQ67Hp2eudvAW6KZ
	d/KSdnzba+jrM9BbtXPWFBQ28logJouY=
X-Gm-Gg: AZFdTZeX3iGFnpyhW7AMvB4+zjEYpZMvJ3iDzG+OpDwRqSelHtZGo+CN5wyxdXvZ3cA
	716PNOmGOAmkahE8nH2KBs/uX3ON6uu774MSJZAml5rzX+2PLPoRrTO4/mb1fLJ1YFji68C4Wbe
	vAovSWy/Z0qNLEjoyTgx1JCnbr9gDUdoYPjHej0J8F6piyxuxl+8su4dymEcb8+aosWF9WJhvx8
	Wj3YMPuQ4Nx1ohclnifO9Lm/TcDDRUk5gh7iIjGxhjOPJVecyFrK3u0I4DAwahc7FL74+giwePN
	00toX0IfNoOQnugAUgc8F7GuRAZZ/GEej5Fb2K8F5VM45KfOJkxJEHbP2c5h81dS+TEeSx7G9Qr
	Ma7/4CAtvMdbkAGsDXQMPUCDNJPBeT2JOq3YVc/qlf/uXO2XF+cDpZwVqtgnLwp1+PN5G1Al/tt
	s6xi90oi/n1pQuOxZZyXak8wCyDEDTfV3KcIiPocrxPNS4bIcy56986QlIAjw=
X-Received: by 2002:a05:6102:2c1c:b0:7d2:d45e:5c9d with SMTP id
 ada2fe7eead31-7ddbffd7947mr3652092137.13.1798284774127; Sat, 26 Dec 2026
 03:32:54 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 26 Dec 2026 11:32:53 +0000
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
In-Reply-To: <567a7129-df2b-4b63-b823-7f44b0a8c394@web.de>
References: <20261226001341.211005-8-mauriziocasciano7@gmail.com>
 <584d94cf-05f0-4b78-b830-09f326eb5e15@web.de> <CAO7O_xj2BN4j-Ltr0-=zM=F3C9DFR99uzFA-DJxy0Dg5F6THnQ@mail.gmail.com>
 <567a7129-df2b-4b63-b823-7f44b0a8c394@web.de>
Date: Sat, 26 Dec 2026 11:32:53 +0000
X-Gm-Features: Aa3M54r1hYVW7mdeScvv_yjQRJM8lKLV48cDUeoxEtCDWJFO19mZS0X-23u7HGM
Message-ID: <CAO7O_xiGigStTvCLHFOHJbXjMR65TNSDDJ3w-h5nSMu9iX=C_g@mail.gmail.com>
Subject: Re: [v13 07/10] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus.Elfring@web.de
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org, 
	broonie@kernel.org, linux-kernel@vger.kernel.org, 
	kernel-janitors@vger.kernel.org, yung-chuan.liao@linux.intel.com, 
	brgl@kernel.org, cezary.rojewski@intel.com, dmitry.torokhov@gmail.com, 
	perex@perex.cz, kai.vehmanen@linux.intel.com, lgirdwood@gmail.com, 
	linusw@kernel.org, oder_chiou@realtek.com, peter.ujfalusi@linux.intel.com, 
	pierre-louis.bossart@linux.dev, tiwai@suse.com, jekhor@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Markus,

I don't see a need for another variant in this series. Both callers
pass a struct snd_soc_dapm_context * and use the runtime subclass.
The same local guard covers both. Neither caller needs the card
pointer form or the root subclass.

The firmware transfer deliberately drops the DAPM lock and takes
it again afterwards. I'd keep that handoff explicit.

With Best Regards,
Maurizio Casciano

On Sat, 26 Dec 2026 12:10:09 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> > Yes, a dedicated DAPM guard would let rt5677_set_dsp_vad() return
> > directly if snd_soc_dapm_sync_unlocked() fails.
> >
> > snd_soc_card_dapm_mutex_lock() uses mutex_lock_nested() with
> > SND_SOC_DAPM_CLASS_RUNTIME. I'll wrap snd_soc_dapm_mutex_lock()
> > and snd_soc_dapm_mutex_unlock() in a local DEFINE_GUARD() to
> > preserve that lockdep subclass, following the pattern used for
> > snd_soc_card_mutex in sound/soc/soc-pcm.c.
> Would there be a need to add further DEFINE_GUARD() calls for any more
> lock guard variations (to involved header files)?
>
> Regards,
> Markus
