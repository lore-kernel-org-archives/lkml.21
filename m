Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038561;
	b=ztnnLS/rnmVgAG1XaonhGHhl8hReenIcePZu3JrlXovfuiCJ3vPwmUh5xvjPQv0nxlAh
	 Quglyry/oM+Czjrf2QAj/0UoMRPtRwFfJfPJfaKPpqMKwlR3AGrn3BmpbK8/VT/QIl3fI
	 q3Dcppwmcc0W/kBmH4ki1VVGeFiv1HV5vmnZGdCnjf8eJ89UlQTFmSs/PRUAgbTLuQTGC
	 R5511PCjIY3wRjsfCnGBkwFvq896AaiOckv17TXEwfWE2SePXZ4HrFNWRojSpihJd5Uy/
	 GtOnjbAOL5TSTT/RuG+OiuiQsy2ONf9X9w0fm8M5994pE/9jLE4s2eWtGxRWi7Uv3lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DUvwcg0mI320xM/AE6bKJHiRgCdypUMBdNr7D2TPW9w=;
	b=iwVnJ5zDXc/ygkLPu2c1kEhZHoiRM+VBBIrtYh8GWb9cFMGkIxGhZC52cc0zlvrfrPXS
	 s0p8uirXJSG6XibueAZlg0JCaUS4Pz0NY/mvZxuny6lIzGZw5mqe4ro8Y3QplPIw7ltEf
	 Eqdrl3nY9DVw5nhFZC9r9qSFj3ZoH36hpSe/tUYtIDQ0CLHgd0LFXZbuacjxZ09n6fTFP
	 P63jMTryPhxL/ErUNWD1ca8vrXPLRKtLnZRD5gSWOynOMU9Yksr4mOH2yT3pYfGdVrQaj
	 wq/ohd6aI2p9bNYh5oNEMWtYYBKBnHPkvL6fleBzffn8jjJ99gX/5zWByKmumiPDVgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOHWvIHa;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91D3606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOHWvIHa
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so13581945e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798038559; x=1798643359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DUvwcg0mI320xM/AE6bKJHiRgCdypUMBdNr7D2TPW9w=;
        b=TOHWvIHa54gKH69eLIPkjRd56axSBVtfE5mL3MDI8cra2Folqc54y/fkGDpP1Hhx9Q
         DDqEP9qT/QphQjvd+Npuprmo/kKFy2pX87pK6CEAv2rqcTSd4J2WRTSSBX3V9yMHhx0t
         1WW8pHhWWWrF+t8HdBMP4ox2fJcaMPq2yXLGr3Mo1tWRrknrF6KtIkp4Zswq08QG+826
         TNUNJPcvmZ8xqGfQykVxBz6+NLtM3tELRNnB8AxSbnH0QAH5oIAEKcAxWj5XJzOoZVg3
         IaCMWOAOZqssQgqHJubO9WmfQsu67935eCCvNd18xcFNYbnKidKGLbPBb1Px/swR/MjB
         aoew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038559; x=1798643359;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DUvwcg0mI320xM/AE6bKJHiRgCdypUMBdNr7D2TPW9w=;
        b=yK8S0JOdeG5E8fOxiiup0kgPkPQbKAgZBxWZvpsjfELSNuJCwJn8a4d/b8dPg9WMmb
         HFc5Lso6rfWemOopBAKkmnANxwHflCrJqW81IYnpyt+5lrimBuqNgHiqtcr1xYQJGYZ9
         /oiljpEVenwcALssfbGuv04CIh1z22qmnsPRLhD7k+cyIDjq9YMKtCPoLs7Jjqh8MRf9
         gbwIU8eURrQhZABmm8u2g9BGe+A5U8b+63d94xFbyUPpvbz7sVC1TVJH/WH9YWH6bBPN
         0UWTbZo1yWyLCeKcSS0r9k0+T5yiwsEhfDFaEmnGzbWIknjw3eLRLqFkrzQ7BFmSc/XI
         ti0g==
X-Forwarded-Encrypted: i=1; AL+hErGjkfSPDH2VVAC6SObA5+qehmBxxm13Tem9tIO2D/fFq/3NS3by0FMOGCZEYk5hiS4AlibMrmZGnWGoorM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFGrX/NQv9V7G1qRmPWNDihgZLKwxrVnhTx+Ti/hetToknRWWC
	Xxj/judbm/OtLMy5TUPTUMULG5EA+AA/A3h18UE4nKHI3mHv1W5DbuzNQY4RtKBl
X-Gm-Gg: AZFdTZfhoAfyeE9ORsz0S42Qrfejzdg7BpQr3JMRGnnlU1ZDmhQrmph4zx9WSjRlQvl
	CUfLOBBplGtm6vPLjQkQIXxO2Gk2rcG6GfzWRjH1dLIGNHBYpq3tDBAexqrqIZsaIeQNPVvGvvr
	L4uI83zpLyoU+zDa33fvH1Lq1KZlqFNZhVRjcVz7iOxIafOUjNGQWhWfGGUC3GhBAPEnPgOd/qe
	VkS86z//oTPrdxU3cU4rQtAfb6mxyXZalZmfkbEBHl5ls+jrftXG9SMCHcNkpQyBGl5FRQxq8W3
	mqiqeo4BSvRiXjjkjYbMXWtptsbAhoDRHUm0ZRBwFDRCT/+XpnxUWW6eQaqgRnragrdOVnAxYPX
	+POaKBi9ibfGDsDynWGO5XYwCh6f5QceJmBUInE8F78Xyw2xE6FsIlUnPbQQ7jLc5Qc1bLRH1mn
	L0yefl88Zi8b/cpQBMoR6Cc46KNO2D3vxUZF9HM/AoZFrAoYnBz+HedA8h0Df4OrEtvwcFtpawW
	FGq4ldktbBMG2HzKxUWHnhRlZ9M1l4ptYKItYnB8WRL4JSL83l4qNFsCWdcHXzVMtrO/SJ3qaxs
	ybyyQl5SKdLj1MyCBldNWx3CO4KCCGg3zDN97+O+Cqr0iibQCz7agEAUNvq5/FJw1tJheRehnp7
	VbNidh0deWXx3f2Z/hzVJx6hVpAiaTA==
X-Received: by 2002:a05:600c:1d02:b0:4bd:d20f:7991 with SMTP id 5b1f17b1804b1-4bdd20f7c8dmr93816475e9.2.1798038559313;
        Wed, 23 Dec 2026 07:09:19 -0800 (PST)
Received: from ?IPV6:2a00:6020:4693:df00:2947:613d:525e:d7cb? ([2a00:6020:4693:df00:2947:613d:525e:d7cb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm31770403f8f.57.2026.12.23.07.09.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 07:09:18 -0800 (PST)
From: Alexander Mergel <alexion4@gmail.com>
X-Google-Original-From: Alexander Mergel <alexion4@googlemail.com>
Message-ID: <53caab63-1904-49e4-8264-c4788c12c374@googlemail.com>
Date: Wed, 23 Dec 2026 16:09:17 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ALSA: hda/realtek: Fix headphone detection on HP Laptop
 15s-eq3xxx
To: Alexander Mergel <alexion4@gmail.com>, Takashi Iwai <tiwai@suse.com>,
 Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 Mark Brown <broonie@kernel.org>, Andrei Rusu de Castro <arc@empyreal.works>
References: <20261223141645.22619-1-alexion4@gmail.com>
Content-Language: en-US
In-Reply-To: <20261223141645.22619-1-alexion4@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Valid finding, thanks. v2 also covers alc_fill_eapd_coef():
https://lore.kernel.org/all/20261223150507.19443-1-alexion4@gmail.com/

Am 23.12.26 um 15:16 schrieb Alexander Mergel:
> On the HP Laptop 15s-eq3xxx (board 89FC, ALC236, PCI SSID 103c:89fc),
> writing 0x5757 to COEF 0x36 in alc256_init() makes later parameter,
> amp and pin sense reads return 0xfe05. As a result, plugging in
> headphones is not detected during playback.
>
> Any write to this COEF reproduces the problem after an AFG function
> reset, independent of the value. This was checked with 0x7151 (the
> value found after boot), 0x5757, 0x3717 and every single-bit flip of
> 0x7151. Another function reset recovers the codec. The root cause is
> unknown.
>
> With the write skipped, COEF 0x36 reads 0x7151, both before and after
> suspend. This keeps the 1Ah loopback to the speaker enabled, unlike
> 0x5757. I noticed no audible side effects.
>
> The machine already has a quirk using
> ALC236_FIXUP_HP_MUTE_LED_COEFBIT2, which does not avoid the problem.
> Add a fixup that skips the write and chain it to the existing one.
>
> Tested on BIOS F.24 with the same change in a patched 7.0.0-48 Ubuntu
> kernel module. On for-next it has only been compile tested.
>
> An AI assistant (Claude) was used to analyse an HDA verb trace and to
> suggest the bisection steps that identified the COEF write. It also
> wrote the code of this patch and drafted this changelog. I ran all
> tests on the affected machine.
>
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-sonnet-5-6
> Signed-off-by: Alexander Mergel <alexion4@gmail.com>
> ---
>   sound/hda/codecs/realtek/alc269.c  | 21 +++++++++++++++++++--
>   sound/hda/codecs/realtek/realtek.h |  1 +
>   2 files changed, 20 insertions(+), 2 deletions(-)
>
> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
> index 4914343ea..25a225c99 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -499,7 +499,17 @@ static void alc256_init(struct hda_codec *codec)
>   	 * Documentation/sound/hd-audio/realtek-pc-beep.rst for details of
>   	 * this register.
>   	 */
> -	alc_write_coef_idx(codec, 0x36, 0x5757);
> +	if (!spec->skip_coef36)
> +		alc_write_coef_idx(codec, 0x36, 0x5757);
> +}
> +
> +static void alc236_fixup_hp_skip_coef36(struct hda_codec *codec,
> +					const struct hda_fixup *fix, int action)
> +{
> +	struct alc_spec *spec = codec->spec;
> +
> +	if (action == HDA_FIXUP_ACT_PRE_PROBE)
> +		spec->skip_coef36 = true;
>   }
>   
>   static void alc256_shutup(struct hda_codec *codec)
> @@ -4791,6 +4801,7 @@ enum {
>   	ALC287_FIXUP_TAS2781_I2C_DAC,
>   	ALC245_FIXUP_ONEXPLAYER_AMP,
>   	ALC294_FIXUP_ASUS_GZ302_MIC,
> +	ALC236_FIXUP_HP_SKIP_COEF36,
>   };
>   
>   /* A special fixup for Lenovo C940 and Yoga Duet 7;
> @@ -4888,6 +4899,12 @@ static void alc287_fixup_legion_s7_amp(struct hda_codec *codec,
>   }
>   
>   static const struct hda_fixup alc269_fixups[] = {
> +	[ALC236_FIXUP_HP_SKIP_COEF36] = {
> +		.type = HDA_FIXUP_FUNC,
> +		.v.func = alc236_fixup_hp_skip_coef36,
> +		.chained = true,
> +		.chain_id = ALC236_FIXUP_HP_MUTE_LED_COEFBIT2,
> +	},
>   	[ALC298_FIXUP_RAZER_BLADE16_2025_PINS] = {
>   		.type = HDA_FIXUP_PINS,
>   		.v.pins = (const struct hda_pintbl[]) {
> @@ -8116,7 +8133,6 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
>   	SND_PCI_QUIRK(0x103c, 0x8870, "HP ZBook Fury 15.6 Inch G8 Mobile Workstation PC", ALC285_FIXUP_HP_GPIO_AMP_INIT),
>   	SND_PCI_QUIRK(0x103c, 0x8873, "HP ZBook Studio 15.6 Inch G8 Mobile Workstation PC", ALC285_FIXUP_HP_GPIO_AMP_INIT),
>   	SND_PCI_QUIRK(0x103c, 0x887a, "HP Laptop 15s-eq2xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
> -	SND_PCI_QUIRK(0x103c, 0x89fc, "HP Laptop 15s-eq3xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
>   	SND_PCI_QUIRK(0x103c, 0x887c, "HP Laptop 14s-fq1xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
>   	SND_PCI_QUIRK(0x103c, 0x888a, "HP ENVY x360 Convertible 15-eu0xxx", ALC245_FIXUP_HP_X360_MUTE_LEDS),
>   	SND_PCI_QUIRK(0x103c, 0x888d, "HP ZBook Power 15.6 inch G8 Mobile Workstation PC", ALC236_FIXUP_HP_GPIO_LED),
> @@ -8170,6 +8186,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
>   	SND_PCI_QUIRK(0x103c, 0x89e7, "HP Elite x2 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
>   	SND_PCI_QUIRK(0x103c, 0x89f6, "HP Pavilion 15-eg2xxx", ALC287_FIXUP_HP_GPIO_LED),
>   	SND_PCI_QUIRK(0x103c, 0x89fa, "HP Pavilion Aero Laptop 13-be1xxx", ALC287_FIXUP_HP_GPIO_LED),
> +	SND_PCI_QUIRK(0x103c, 0x89fc, "HP Laptop 15s-eq3xxx", ALC236_FIXUP_HP_SKIP_COEF36),
>   	SND_PCI_QUIRK(0x103c, 0x8a05, "HP Dragonfly Folio G3 2-in-1", ALC245_FIXUP_CS35L41_SPI_4_HP_GPIO_LED),
>   	SND_PCI_QUIRK(0x103c, 0x8a06, "HP Dragonfly Folio G3 2-in-1", ALC245_FIXUP_CS35L41_SPI_4_HP_GPIO_LED),
>   	SND_PCI_QUIRK(0x103c, 0x8a0e, "HP Pavilion Laptop 15-eh2xxx", ALC287_FIXUP_HP_GPIO_LED),
> diff --git a/sound/hda/codecs/realtek/realtek.h b/sound/hda/codecs/realtek/realtek.h
> index de95642bb..37edb1cfd 100644
> --- a/sound/hda/codecs/realtek/realtek.h
> +++ b/sound/hda/codecs/realtek/realtek.h
> @@ -86,6 +86,7 @@ struct alc_spec {
>   	unsigned int gpio_dir;
>   	unsigned int gpio_data;
>   	bool gpio_write_delay;	/* add a delay before writing gpio_data */
> +	bool skip_coef36;	/* writing COEF 0x36 breaks verb reads */
>   
>   	/* mute LED for HP laptops, see vref_mute_led_set() */
>   	int mute_led_polarity;
