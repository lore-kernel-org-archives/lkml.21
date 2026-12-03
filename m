Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299290;
	b=ge6BJE46zK6RppSKI4BeAaBFoB98m3ChJFc8zRQyzF4MWjqlFosgN69xZE5WZrKOxkRV
	 ptPFi7t5pHmzUQcD74PSYbr8PwC1qVR/zO8CLObuZQIJVC1t3aVFR3KW9qmcf+53Y3a4D
	 Ny6m7Iqo4wnvkXVWd1yEEt7y6FYi+0uQL84DHwzhuV/A4yqtA3Q0HzMKcMoDDgFeQUYga
	 iYfN1PqZOBjT6FPsMns8wXJbu1HZv6ZheYK/z19wpPTgPC3OxCZ1oISIKMYMKUWmue0pw
	 wmPzVdAXVNfwFQ86Khyyr3X7W4hYn+EgcFPxjG9R9Yz/0xYTuz/qAK88MBBByprWOSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
	b=Mo4zSe7fHMasgInsYFaXSlF4ZwJpxVTe/p64NdA43B/gNw34k/UUXmIHhGbT/qcdUrh0
	 d16Kpw8PMGC8ZyTQuketDBD7qyiD51EzZ8Eeki7G4dtMdrwVegL+UJFAgEp5xiALLn+ix
	 zZRmtKPPv1PbqVQXuP+0iB7rHq7VOWgklItd0hkRz8xONUCmrexnxYi5xjDsb14T8ad/G
	 qc0HIp7yhw3T0psscwMhXgRBkp43DyjIRNaMe499uDrTlhHXpiJ6XUEMHKinrQ9Fc80cs
	 R5qAmr8zvb3xvkaYxp3uUd8T1stTI8gRAh0YHiLXb5soK5yeAh8avaTykG2eoeXYcqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXKEAeXy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A903A606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A903A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXKEAeXy
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3aff85737d8so275841fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:01:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796299288; cv=none;
        d=google.com; s=arc-20260327;
        b=pbXBL72WLDciqg1Tsj6mVeV5LlLbeJ+QEhLcchu2iIe1NiuoOc2xt4l4JArF9DavdR
         5itBUx7jF/9UAvMpNAhrzc3sOcbzEU++0gvJjbWiJ6lHU+73GaOfycBa5WmhJIZvS/IC
         A/SOiQVuUxG78CNSIbDTsChG1MwT53YgZ+MIL8xvXX6JYiMKgbhkUjqPAK2v4Hjq5/6V
         CzMUAQSbMiuc57a2yJaG2NdRznS/cYw4/fuzmGqJ0Qt9PKM2PICD6mdVJWjX4jBKoLk2
         fPRdGpPRbEI9O/skoVOZlUCrPmAWHUmNkv5AOzu6C8JeEFyTh1qXXtTQerhVMs0kVTmF
         0NQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
        fh=5wvCHyTAkPhyJXXy8AW/LTL05ooLo4Nakenh3kpPgus=;
        b=Wcf3WSh6tR6CcD9bELF6bjfTBDmPPvHiLpZYa8TFDLE/F6XZjdeEiLepbv9VD1ul+x
         niEQHTZ8YopiWsSOs2vahz4YZmy95mgJ8aeukU0Uuj7/Y0Uveoj479rIMpgDC1/dXtcW
         dRYvN/6KwqA/NIxhpjxF0lpt0oEgfs1pel0Nuhhm/xcTqi8t2KzWBfgZQbggeTNcqZek
         xuOvu8SEizLLGwK080xVBQhdAjR9dEkvxFouvfwVn3O8XamoN76m+yBqCGB3KFzxYGRv
         PV6mYpgu22aRBLrb999dgVkGOZsDQjGkN1OQKcqWNDzeNah59SyMOvOre6LEwXe2lhIP
         qRgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299288; x=1796904088; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
        b=dXKEAeXy9hb3BAN+zCHC1L5s02KaVRiNhfJq5phN9IDQoGrg8BvQMlJ4ShoFcOrJzz
         J6M0X2cSx9QPdHwEusSGbMZATmrdFs4hos9qb3gmelIRAtJKrP1DkRmInELYI49EaTu2
         7T1DD3miYwOakVNzAGNU9i2DhoHr3ja5Efs0F2pEvhw53y60Y6N+tzHnmBzh+sDmeX3C
         EDH5qs1ivNLlbAdSA9lKZoHWKzQIffvJQFdBhYwR34yWEOZ+RiZERFsHbAPWNNPD2iWi
         UKCGewhIzTu/tVZ+1dDjGvPfoZEEl0l1dLMXrGq4tbaBh5nbZEqHPogfOGaA5kGUD/l9
         HMmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299288; x=1796904088;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
        b=Bws4AkcUfBkI+1Z5pVLUetM4toTSdfirhfepwl2qVV4BO4A36f09yLDO/g9SUiRv3z
         XfkuHBMvApZo/UmKvNngrAsJjUA+W+O7kza+Lia7T7+buZzN4oVp7yrjqoaeTLVXmWgv
         t8VJPBugYSTfA5IEd9xtwGyuVxulUS1zst+8C0IToXmAgmPQNRdcB/cYyPc8ua6+mIh1
         czBrAiZU2KNrQrqH7KjA72YdtF/i/cFjbAm//8ofrG68+TmF7LB3e3UBHXQ5NjEoLWss
         UM9kgwQ7QO5Y/04Fqd8jzV1E7auxTojvE2TL82sV6tk/YaEKDN0bynwxX1LmBSlhU685
         N1iQ==
X-Forwarded-Encrypted: i=1; AL+hErE1efFIXFywqQNNb1d3eDj1Xam7KGmTIHhqhAkNEcMp9NlZIJk6PiTgJuube3knmkpz/clWoUjNd+35VdU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tSUVEALa1Y4gnEH+38Oa8awYwA/8Ga7H94Yw+KwGccuocTFaZ
	iuSnUVcLrADAELNOdGpEzMjrYC0Rbj8zDijbCNJ0sCVgkmr9TpM08HBnIXW0NL7YEkQIwuJLLWJ
	5F3vV4fQ6jvBsuXPVqCXfyL1Yo+qNhzY=
X-Gm-Gg: AZFdTZfNDIwqZZ7R6JpMgPnwwk2NobycfFocs5/+hY1WSn6kKt43XH6t7NHmYsvPalq
	8Cr4y5LjJwZgl73AwUZC8k5GYvGkHpxhm1kBm1iZecMTH1MAhkpap2g4jBV/rpC6l0BPXKh0bPX
	1c0dXtm0TJIfwFkPlMGmuUTlahG2M3srjceEOr1V/APrwcCe/TtPh2wgfulgTRYfB0S21qClq2f
	Em2ojj6EulrPCJ0NnqX8Obkch+wCh3M9UVtsSGT799L/uuvKElAJTpgeTDdcd7zi7ka7A9/Br68
	i2yN28eu7/f28617VZScUrpzXnDzHyCJR/rGk5Fv10ojt/jW51IGvueMHXIfS6U33+b7ufz7nJj
	BPPZdZtr3vIsQviZzKTwP/dA4JcC8Jt7yCos4l6cQ50ACWPAXFBaAhiiwtvjUVSnKNTOCDiqg7C
	rW69ufnykuv/wgF+NN+luQm6NYYw+1ucs5O1eToShT39EaqQgXf5zGkiYKcAOLNU/ldai92Wk3Z
	e282H/cV1ypqKT6Z6/HgD4ySRjwCYIMr8E5dOmH5mUqEgohlacNqR93NGhrSpJ3eoCuvwcBDqdv
	aLE3uCXsrqiinr/aGmA=
X-Received: by 2002:ac2:51cf:0:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c37afa9cd9mr631991e87.2.1796299287666; Thu, 03 Dec 2026
 04:01:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com> <axFJKXaMzzkLcdXv@ashevche-desk.local>
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com> <axFUz_LkQH-VHc8N@ashevche-desk.local>
In-Reply-To: <axFUz_LkQH-VHc8N@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 13:01:13 +0100
X-Gm-Features: Aa3M54p1o2XI7CtpM4yrIGw5XrbZ9R1HK51Oaht-zslwxQ2Q7ZsZAwMRpqD8E3M
Message-ID: <CANiq72kCGQvmjEBu9E9rF4FeT3n9n=5JwOAMD6XVDEYGyXNMfw@mail.gmail.com>
Subject: Re: [RFC PATCH v8 1/4] rust: io: add FallibleIoCapable
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 12:39=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> IIRC Linus T. is grumpy about unreferred links (links that are need to be
> clicked and time potentially wasted to understand why the commit message
> contains them).

I didn't understand Linus' emails back then to say we shouldn't have
unreferred links at all anymore and thus to have to put extra
sentences in the commit. From what I recall, it was about having Links
that do not add information (in particular about the msgid ones
because they could be located in other ways), and the one here in the
patch does add context.

In any case, it is not really unreferred here -- if I see Link after
Suggested-by, then I usually understand it is the Link to the
suggestion, just like a Link after Reported-by is about the report.
But, yeah, the order should be swapped.

And, of course, links should be referred when possible, i.e. I am not
saying we shouldn't add references like [1] -- I try to do that all
the time, but I don't see why we would want to add sentences to many
commits just to re-state what the tags already say...

> Yes, it can, but there is an assumption that any Suggested-by has to be
> accompanied with Acked-by (or Reviewed-by) the person who suggested somet=
hing.

Not that I am aware of, i.e. someone can suggest something, and then
someone else implement it, and then a maintainer applies it.

Cheers,
Miguel
