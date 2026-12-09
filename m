Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820125;
	b=Y9fRunxMctcZVkdsYC1YZ71d6JW5QeYJp6hud8HAZ7L4/9uPiln+50ATbnxJl1whxw/a
	 zGS4brKrmftqwK/jgUVHUBy+mWI/cNJUECd7o++8rGkvFQz1b7wuZlqFwXb7CHA69euEP
	 sweoJvPzE23wQuvHVXrl6vBhYhR57VkRqUkFwc725Hu2zV60TsGtMDqJ7iA1Ds9SEFdSE
	 vdGdhksVs5Lp4/y96dG0Uqaab/4bWcrcqzLuzxE7Fp39m8zXfCfCJHvoAIirlNkqaRL5T
	 zXi9lveLhwOSlC0LmxF8HMBG4RK854OCffyhqC6mjUUwQxPbgAiBueCYfMyJG/hUPbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uaAy2vxy+nWa3PuVcyeSjfB23vwt4Amd2PalPp1WyzY=;
	b=MRkn1qhaUUXWEmgaXs7uWLeFeQsNZzocRNeugXQQhJz+nJ209kYXSoGOiUZhtu6bosYH
	 10JKKfY7Dm+yjcGH1Wkykf/0q7A2ydxgF/2I4nLZV9nJ64a6Q/UAuFeJ/f53rMCTTvnMD
	 wPPfiqbpe7VrtVP92gcd6DSUwpVpezaOM+8dkcOZXyGxxFsWweb4YKRIQiHyBBFexlCDH
	 zvkFZmcBUQLDdi5hysWGAeOIDmHisW05Ug8g0rIEftXPN2DoNiyWeWaASxRHiHtwoxTLf
	 0vSz8Bf0Y1bkxvucEo+gaV5UqT/Qt9jMHF8tT7YDC5D08V46Y5Ki5lwGQ2rjvusuMQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WaZf5cTy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA70F606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA70F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WaZf5cTy
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd69954c755so529833a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:42:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820124; cv=none;
        d=google.com; s=arc-20260327;
        b=gWGDu1P5RpRJEcuK5bFzWuiNLbw3U4Tprj9v2R6yePshOulSba4PXNEEQje6kWl/iY
         s5d12MdeMxQNO3Nb/4ew9oXXgsd3VWP0ztZkVBKvNWQkqIaC08uQmoaeOh6rA/SRlE9p
         KSeN+E+XrYciK8Kf/TgedbzXBoDIKdF0N5kRIjSg60sFRuqvBiCypZcQqBqaovGW5OFH
         Ec4Bhb4r2VU8Shfe+CuhhqdwWSiioapelPDkpP9V4TzWu67Bb3yv2Ew+scU2Eb3TR3hB
         YlWAQxuB5BNHb+uzcbZWE5+4ik78s1xADq94iCOSO+exCK2eUsb8s2z4Qn0tUTwJRhX1
         ezaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uaAy2vxy+nWa3PuVcyeSjfB23vwt4Amd2PalPp1WyzY=;
        fh=pobY+ghpLPAW4HVmEQObHbUGIAz+ThVdp/VDFVk6j4k=;
        b=dDoO6j51AR+7DGTiOtPzGug1jFFffUJgDjbVwD14MixZTFwGvVkJqQH93ty8CixVad
         jY2dA2+lbOuM5rCW2v4BGJmgA1GyBTphZUvbCviP40p9j/4iobKE+2n6H4C8qFzFvRun
         OV3VDk2bvglvnpnBXGDezAcWh5Va60S/Uc0RC3tEoABPZxCThYtibDuIvNO3bdTHmgJZ
         ZXFBxKGenynNXg8r2YbmldCJMboYHpl2UdWGgjJYMhKpply0kCWwIP2MRxkuBNdSbzji
         ruz3ZWGgz4SGcuP+FS2cXoo6JZv4TBnChv8gEXK2OmPm5d1/aWWtksM/gSGk0e1dkGD6
         ZolA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820124; x=1797424924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uaAy2vxy+nWa3PuVcyeSjfB23vwt4Amd2PalPp1WyzY=;
        b=WaZf5cTyL72MsvEOEJKQW6r9pKIMC6V0BuzscnFGMRrKxYHjdZ0mcHXk5Hq0fCZA6t
         +YvOD+bT0IkJ9V9eyPHlN6I4p+dlhv+V9YlegjaLS2D1nL9Gb7SPkEDtMgX2t9ArEu1c
         E4TDSzNsAV3tPLJhyjObwnryZbnn4IKAckayMVZPWOhG4A+/0uPNretamwDGlWAy9NoH
         0/DvOXj1l0AwaxwVit9YFk+W0PmvnCmw85607/TqcN1/QNqMBtXUUM1ZCSxMoLbFPr+X
         tSsCqPYdiylbJuClQjA4YMI4cCgBFitg+TyZc5dfZttCDip0shWVcsmHm/1gGj/sbHsx
         wYTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820124; x=1797424924;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uaAy2vxy+nWa3PuVcyeSjfB23vwt4Amd2PalPp1WyzY=;
        b=TTC4XKTCChq/wmKVqKARrqBoKfYLcGiT/PyWT6UsHTwQyFaDHXBckeGU6ikaaHETxd
         nF2b5/yVk1atJL9Uq36HqGDT47DXi5CBjjoZAdB2pe6i8BTl+QotEXuK2quNjRcnwTXV
         M06wiKoq2iu0dsz60Zgv8vgECLfWstMZtdX7jmecDAtL8SeEmpjHpB70YMuihzy2KNKG
         8skVaHhSQPxaURVuTKCD8aM/Md2IEI12i+8JfyGu6DZ8WkivFe0ID7JRmDgSE9Y6lfqV
         WY+LJ72ECZyTtDX20H3gHLEfHAdrikiGZeTN1ClbzechYOsLxrAJmVtNkhiX3qrzZ1Ug
         hEfA==
X-Forwarded-Encrypted: i=1; AL+hErHIqLVTEjW70u4IKADNWGiS6TxFYCSI24fk+dMP3T1FBWDjOOfVQJv/v5WUI3cq6Wli68eHX3Vl0rsb6m8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ztbSRE7NVuRLWK+/k/DCG5Pn3PxZxJcWkR9NfVcmiFEREm1zU
	ijSDd1kHPWHYhAsWnS9jQZ3PXBDcWz6yLIew/KHbYjyxNxzR5OnP9ha+DjFiDbdVBr83cN2fkhB
	nHRUNoN6KHP7gfTg2xD6D7tzXjtA+P3s=
X-Gm-Gg: AZFdTZcPmEVIJMdT3hPItClzQ543EFxNFoYFXk6FPG13Un+GyXp961I+Qkk+zYsahoH
	gtpcBEGqQS+8Q7ozokab8SL5yDI6Lm6HKSTbvx0ttCTxe+gYLTPY2R86qpOa35blNal3LQ8EUyQ
	TB7mR3P1BSZJiJknoKNUH0VKA/SKmr0glTkHknfrHIog3M4kvsYdV2SPaTpD4ZGRQS0ZTODb5n6
	zBlpQUVKuJtNiaDmstOadL8bIccJNtJ1lt5bCJHLfiNs3gyv41sD1KwmZQooLK2ov7TILrx5+yv
	T9gk3QiaF/8g3c1H/RraqANAnFY8DNrRv7o7UPtreoG/lzAogqyYQ3czClr0BKhQRjbwAestkPh
	WjVJdaz0mEOHWZiKMZABLK4eScO+tyKk8SuWcvyZzKbUMrfF+jLEA0L0mGSWXd8Obm0xSj2U0h+
	QT63qkbhlA4Y6eRMN/13+vBBY1oCL9DGh+S0gTd3Ko8lxaIUzeBRc=
X-Received: by 2002:a05:6a21:400f:b0:40a:55ca:ab39 with SMTP id
 adf61e73a8af0-41c56ea0709mr3160575637.4.1796820123937; Wed, 09 Dec 2026
 04:42:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208111315.58981-1-phucduc.bui@gmail.com> <20261208111315.58981-4-phucduc.bui@gmail.com>
 <179673440060.6344.15255639697635349480.b4-review@b4> <CAABR9nFgx8_pAj=wfsuDh7ZuSUn8_6Kzw2wuZ+g3LfHJfCS0=A@mail.gmail.com>
 <f29f1c76-4e35-4915-a4cf-bd5a86fe7f86@sirena.org.uk>
In-Reply-To: <f29f1c76-4e35-4915-a4cf-bd5a86fe7f86@sirena.org.uk>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 9 Dec 2026 19:41:52 +0700
X-Gm-Features: Aa3M54pM1E7jIrN-w0GIdayuojcumA2ryDIJQPZOLSg2XJ5KFvZHBp8hvF6S4po
Message-ID: <CAABR9nEGco+d2do84-T_a-WHKFSUZPUH-cNdFysonDnapH7zng@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] ASoC: codecs: da7213: Use devm_pm_runtime_enable()
To: Mark Brown <broonie@kernel.org>
Cc: Oder Chiou <oder_chiou@realtek.com>, Shengjiu Wang <shengjiu.wang@nxp.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Support Opensource <support.opensource@diasemi.com>, Linus Walleij <linusw@kernel.org>, 
	Cezary Rojewski <cezary.rojewski@intel.com>, Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	u.kleine-koenig@baylibre.com, Arnd Bergmann <arnd@arndb.de>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, amade@asmblr.net, 
	Hemanth Selam <hemanth.selam@gmail.com>, Chancel Liu <chancel.liu@nxp.com>, 
	Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, Myeonghun Pak <mhun512@gmail.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Wentao Liang <vulab@iscas.ac.cn>, Tristan Madani <tristan@talencesecurity.com>, 
	patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:49=E2=80=AFPM Mark Brown <broonie@kernel.org> wrot=
e:
>
> On Wed, Dec 09, 2026 at 12:06:15PM +0700, Bui Duc Phuc wrote:
>
> > Unlike wm8962, there's no IRQ path here, so checking the return value
> > of pm_runtime_set_active() and disabling the supplies on failure looks
> > sufficient to avoid leaking the regulators.
>
> > Does that sound reasonable to you for v3?
>
> Probably, yes.

Thanks for confirming.
I'll send v3 shortly with this change included.

Best regards,
Phuc
