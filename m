Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798307498;
	b=MbZcPbhAECBnjlr7nInhSKEAYbPKFRSJfqIw4gl7nPKzUDF7ZtunYrq5xUe9b2/1qVqP
	 aEoTJFVWIHKp90gd8/lCVDkGBN3sdj26ta/vqTa04jAuBxdgIY/DMSSAVGHHV3LJjlewS
	 +p1AIXp+5l1wNHEIBTA+twpLJnX4CWdoBjE5r/qoA7cEtRzw8uijj/VNTfP/pcirCIZUE
	 zNv1N/N0WUFAbnA0d6maP06WAa3wzzyrDOM2kRNd0bBHwV3DbOOtANML3fW+sXE+GwNAu
	 NYxq6gviiwFQU+xnt36auEeBYe2b9E+ybeFFcAc2vovMQipxNQNn8Yi3ex8fp+X+zwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
	b=MHfmJN1AGAHYDF0ZKfGDJQITCtpCClwteKVKPnCrs3qUUY8Uka++hJfkIRB45dpRj5pl
	 1g5JXmtINs2u5m06QaAvsp/c/n62WnjpIOCV/5wgHtNpfTZxHPkTpwX2bEadi4HI9iPo/
	 fyQkZy81S3PZfwVyiiuRfcBBMxIFFN7qkkJaI21gC6JYOqGBpN+GfqTtVeH6tRr+cKDRM
	 GhSkMl8HW+C50LAKuHdrgisnI9s2V121snvoERWKcopIn64FqjJg8xlaREse0pEmbqJ8W
	 ibofm3U471+tyvOKOIKU3Sqki+K02XdtaRQaNhA2aF7F0mzL167g8TxDI4Hc4oBUYZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEBNlSUm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA008606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA008606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEBNlSUm
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f1c5dd24fcso1384277e0c.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:51:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798307497; cv=none;
        d=google.com; s=arc-20260327;
        b=lmNZX+xj9wm2CycTjiFlrsR4PPILEzXXTYyHJ/MI9OHuAXM/cifq6mijdp4vkH0gIX
         1wpxDs/+VpjHpsczvr8UsQbpyR6qfdxAiFOz7Z3WZiM3e55s4FlLgtspxlVRwWQ+7mk/
         3jBPHKRMI4nhK5t1O/+Vx1iGf0s33Q4xS7/RVpITl+OLD8j1VgxJwmUhP6OBi8R/jvTj
         dl3tbhaZDSfe7eS7nOZA4EADZOjFLcE0rcWXKFF6dOkMhi5WueBRO1wPViTJ3m3rRmtb
         9l5v2jb/UFobNdb14rZhFMWEnNYG3tEyV2j7wzhEkLxZi9z63NpfV0cjCtF8SolwkjeL
         qwQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
        fh=L2UpAS+E8UVBZqB1Kc0tCRYmnldeDNEoFWiDHPpZqGc=;
        b=VKYyvuAWcr2sdas69HGC4RnVLJRPq7VMr3P8hOOoY0Ni/4Pg4ZQZ2ljpvjJXQKkCqk
         rf9QoVygESalgg9Xo+xCSaIxvsvDxtRBuC8QgBvlYLqSsHrCMw5+LZ2TlR/JzmKXr/6T
         mjoWqVBc6SOoKVlaXXCsnUM1kHIGAzw+AmLuSLZ8S6fldTdKbo6BTjh0qw6OKM5ePPap
         NbV7Y/vRtNZpG/GKrfmmuu1WLn7IRB3mk4gMKICiVRJoXnCcErru74TrNts/0R4OK5/C
         MaAzMWsBasD+FhlK2vOUXcEXDsv1jqxNJbRxsYfZAQloq8SBC4qsgJ05h2aCayrIRtL1
         FAsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307497; x=1798912297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
        b=lEBNlSUmEBTWHKe4mgPpTpb2H6Q0X+7tYpy4pqYPrigfE2gYvQ7iv7b8vF8afUGIgQ
         D/xnJkU287crkTE8SmkPa/1F/aNDpiRa9YmY2v5RrXkVFu3baVqeUBlNeixGzVngk+2M
         Tfqpg/SMtfRuDpiVswG2idKDEmRXg+q4zlNumCwF0cQSvEqCTm23AaSftW4CeFNhGZ4J
         drWFWwuMHDdPTX+FyOnxlH45nHuQsBrfuQD3ahNd4DkZVpfQtKR7IrCjGIJVLRVwHGwe
         NCekimW99P0yyOzeh5L8labWmBJVcIA7Soq3k8Zr7F1KFOT1EvOWopPnPu94hbuTzlxH
         +lGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307497; x=1798912297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
        b=1gqTbnavaul5cuwddR3IrYJlMcc1J+S7MKEHMM9QBSybTvrM61HsOdqV2E5trG8GEN
         mzHz3oTxIoGym3OaIZeeBNhAi2qNe9zCf1rHpFsuyYLQxOs6KCxVa8scvJtteqfFpfQu
         pojrrl+TQJcnXZR/Tlu/KNKl+Frqk8DOArSU8iJcKbjTqcdY8q9kHPsEwLd2H1li1e0i
         mFcUhzLS7eApAiXpleixt4hFEalSwqWiE2f9EgVsmvtDs5x98hS09fdQd0ynqC3uQQQI
         ir27Klhz/OPdKJ4QVyPOi+nA3kn/I5Irfo2rKPPBce/Hik9Qk3gjGY9gZA+ahal8KRIl
         u6kQ==
X-Forwarded-Encrypted: i=1; AL+hErG2tAo73QfabC9tz3MqdRSZQb7C1UNfqJq5jeZHKKDYcE7Tj1nPX77QDy+ASDsMqLnPFhv7YGrbz1m63R8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjh8kymqecacakQGR23CdLgq3vswDf72nEWVDqkD8yVIvkXsVl
	E8bTcuwRcBenbdUR31qqp7V1fXPObBnVtQMTqYDi2jIppjJFaKDHiSP3WRyu6rS+u2IAN20oPdq
	ZZ2o6VRE7prMCq3XetTTlaUZBjetCe5w=
X-Gm-Gg: AZFdTZe+jV1bU5OUuwdR1k3iG4WwADU0jlGh/Bm1PZvQnvXBiNY92SsP7C1OYyQpJB5
	QGXY1FMRrQ7h0mieRd6EZj2JO1zzCntjWW3lf0f5EajNlmvLrkmhosc0Cb7/7CiNz6Vhpb/8a++
	mjaa5nGxorB45ZhlaUOpg58QlSQVNx5Rc275YukeontMhaRjO6cefJI0Gayk1GZTp9CFeOgVxOX
	8Hky3VX+egi500jU7+QgjuZi06n3nPOSqeQ45T9RN6JPomA4r5Paq4gpVYJi55ykVfdALQpM5do
	fPuDU0uGibmywZ5VC9gLuiAP7FeowGkxGJ+RDi/4+hE5wQCjLgFRvIOjRo8f6uN8thQGIHXFahE
	M9RlS/5VSQCAztjxR8eJboW/8L/C0ypzVi88jWPbP0KFZkOHSEF3bVw/N3fAbkq3pTJ8HDVzc47
	WkvLvAbEGBDb+/HG069PF7zi7x9TK8OGyVz4cQ
X-Received: by 2002:a05:6122:e225:b0:5f0:42e1:d0b3 with SMTP id
 71dfb90a1353d-5f1f4b88ad3mr4057414e0c.11.1798307496571; Sat, 26 Dec 2026
 09:51:36 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 26 Dec 2026 17:51:36 +0000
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
In-Reply-To: <1664d06f-f20b-4c36-a05c-cb4162163be7@web.de>
References: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
 <20261226120410.773986-8-mauriziocasciano7@gmail.com> <1664d06f-f20b-4c36-a05c-cb4162163be7@web.de>
Date: Sat, 26 Dec 2026 17:51:36 +0000
X-Gm-Features: Aa3M54ol-cRQuH3sNnTNwJk0e_htsUYhao4sBr4mPKfF8v8jckpCuoFZ_h3TSaU
Message-ID: <CAO7O_xi+73T=1uVwhvQrt7TARAqL10sfFWXdBx11cmE0aU0dbw@mail.gmail.com>
Subject: Re: [PATCH v14 07/11] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus Elfring <Markus.Elfring@web.de>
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

Yes, I think a shared DAPM guard would be useful beyond RT5677.
For example, adau17x1_setup_firmware() takes the DAPM mutex and
uses a common unlock label for several error paths. A scoped guard
would let those paths return directly.

Both RT5677 users pass a struct snd_soc_dapm_context * and use the
runtime locking subclass. A shared guard for that case could wrap
snd_soc_dapm_mutex_lock() and snd_soc_dapm_mutex_unlock() to
preserve the existing lockdep annotation. It would not cover callers
that need the root subclass.

I'd keep the guard local in this series and propose the shared
helper separately with a second codec user, so the common API and
its callers can be reviewed together. Would that approach make
sense to you?

With Best Regards,
Maurizio Casciano

On Sat, 26 Dec 2026 18:20:12 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> =E2=80=A6
> > +++ b/sound/soc/codecs/rt5677.c
> =E2=80=A6
> > +DEFINE_GUARD(rt5677_dapm_mutex, struct snd_soc_dapm_context *,
> > +	     snd_soc_dapm_mutex_lock(_T), snd_soc_dapm_mutex_unlock(_T))
>
> =E2=80=A6
>
> Can a similar macro call become helpful for further software components?
> https://elixir.bootlin.com/linux/v7.4/A/ident/snd_soc_dapm_mutex_lock
>
> Regards,
> Markus
