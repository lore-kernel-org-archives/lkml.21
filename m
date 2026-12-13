Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797188776;
	b=m3CjsStHQ0Y5q7Y6WohvikrJx6vNcghUNoRlr0/aDRChisTEebbzGDFOc7rfAQFuZwfU
	 MXTbT8lEeMZhXssnP8B/OU1DOjSU+mKiy2srjubYnZqmRNzn9OsgOXLkVYNsRo8+pzqFP
	 o++qSAPLtgVfV/mOz8ul2ikb4jpjh8hHjPkcTESchd/Cjr8zgFzd6mXDE/rV6btBjhYBr
	 wv7W4n2+3UBieL2dS2vw1oGscuLoUkFJO8KpWpWG/Fbf5wew6wYVJK663oTtLFdk8l5G7
	 g/e5sf0k5s8VYQ0jeYOCnvkwLlqLC6fhouu66L0MSH93a28d/wGsAjpWVsiJoTHfp3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D3uqv/MYMTzd/KKkPxuUGXo6dkx0vMjiSjjw5NIq6ZM=;
	b=OsSDhhzLbCkC1G9T9JBf52LljReu2NnkXT7CFi//sgUM+BYyCClu08EZFTXfkOu4Vep9
	 /JfQ74SbkWvlMVtIOmyFaM7rfQLU5s6V+0+JokdZE6D8oVMoi/X/2WFpattUG86RjcOBI
	 rXf4h+AuqHKqW1ISPGErU2f2HgVKiMbbT1Ajl0/pLdzhplnQNQmy2nHOhur9uM+V/Qeis
	 MiEQvT5mnnJhXh01xg8OG35FysFCC4X3DTPuD5dHN8mEvugMTfK1KQNOXhyGG1suOb9ST
	 SBLd+aMPD9Vr7x5fj88FxJA8a9Uv1zvb888A5ZUT1AHSrayZXbMirlZl2Si/YEZh/Gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQ94AzGY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E40606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E40606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQ94AzGY
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c559e9bf774so386516866b.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:06:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797188774; cv=none;
        d=google.com; s=arc-20260327;
        b=dV+tRZAVKCditEB12rEN9THR1o+4q+icqf/+woimw/rS1ETi1VNzbyImvdHUzAkpO0
         CunkTmocCTvtXBW/NFOoHgtM8+CKkplgEbWzDpRzwxTvZPIj7Lgxgn09T6H7pIRkMc+7
         v8xTcGK6gjI9y/dxjwpe6T8nFoHZhSrP07X83hJltsYLfc9Ijt+/ywzaUHirppm6muXo
         34HuKeRTnUhEa4k+Ol/93a3/f5m9LvPpKMnKUo1YwlZShVZG2tGazLTYswK2kZ32ujY3
         hWUqBvGgToUw8Rhug5PX70JbMuycR+Mt39llN5X9x1T1dw2SWtLvQGhtDKqBNi2mSa7s
         2djA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D3uqv/MYMTzd/KKkPxuUGXo6dkx0vMjiSjjw5NIq6ZM=;
        fh=yhJE+xXyWbS382GdpIVhF0AUYMT7fnhBmRPRA2Po1xs=;
        b=hPhKqn6HVF8oySD1ivx+TSKqtfPgn6+xLc9ivBi1Dv4H/NX9563X8nIxtWn6rl8Tpa
         335lvjRoApVdhGh6q5mZiGv+aEkLo5jw1XLlz8g5JKY/9rGtevTM4EiBGb/xeQWOcT2a
         8ha7TpDDcZhQcVu6K/fefWjqDpVndHMCLo85B0g5nC0b1HaPeFsZVeJq1k/3Lr9MO+j7
         jl8XR46+aYuPndm2oHxFGBg6RtRBymy33Vis9Sw1GU3BIn7pd58kiYvxwyLF5JRQHa0x
         j4wsN7YhacJkbovGDpulZ5wPL4DtZ4wGMB0iRq+BaRHqP1FyQ5uhKr/qYaJ249UymRbH
         VOTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188774; x=1797793574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D3uqv/MYMTzd/KKkPxuUGXo6dkx0vMjiSjjw5NIq6ZM=;
        b=yQ94AzGY/ZxrpXB0bbA9T7RaoicHw8Ztr4UvEU3Gmoi/8q+ASoM3oB4OG6MMxfu3RH
         /BYtomLYA0rbVVttTKbM/0uBJJqM0ht7nq2gll236eC0briLKSKZCYSY0RCtQQo0kHpk
         I6biaskrhEafnBhQTapF90rUq7016EmQEfJ41AvjKqDxPA+yqikZUdiXPYlEI4bnRkai
         6jDppf0xutyX14JivrgVGxKzRd36jVDiuOHI4IbIFfxoPER5KVtQS1ZPD+WczUTu8K1L
         f+Giu8PI3FHBqpkxt9bI8STMvg4snwk7WJGK3FlnPgQBv8NtiYiBd2oh8CsGZNlZjiTR
         ZFpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188774; x=1797793574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3uqv/MYMTzd/KKkPxuUGXo6dkx0vMjiSjjw5NIq6ZM=;
        b=JmjMLcZAwCeXkhRZXLmkeU00A2/DaOLhhxTZyiajPAMgelfd+SRU8vldTyaDysyoeZ
         v+GQPje23Ktn/py55B1cSwWRUEROxAfN2tZHkjkWY9XpVlWwANxBfnnKVYpEpdbM4Qoz
         uJrcl+Bg3NOD9CHVZ3FgxBkeSlpWrKaJdhubiU5J7G+MqbJCsTfJw9gBlI2RRlYjG9Bs
         uv6VUdHfVewWvWy5DpovQZ1t9zpm6beaGfQ+ViizzhOp6iQ/lQ1F0EEuC/09silMk8Kw
         qXkBnRWYOCcB/Yx3Gwbe9yDjS0cGt+745wHlmCD0++xJZCjgu5U8IGgnfgllMheOkM2p
         IpZw==
X-Forwarded-Encrypted: i=1; AL+hErFEp79kNkSgHuvid8w7aOsLU/W3n8XSXjh/d6q0I2uwXdQ93t7xElOqhVnZu0Gnl0MFaTZkDS48nPwbrSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh4p2dbl2ztiOYLgkBPoMj2uPQhBmz3fkduwkplmilEznKKefT
	WRzufL4DRy8L4evJ0XTZlmiXrgC81zhcqfnaDdPxFL3m5eOC32gdKG81MGko4I8V2j2lgiOuNlq
	62afXUzfclXNK0yzcbu7a15+QbKYgKhUNxWa6XYfN1A==
X-Gm-Gg: AZFdTZeL4GJCoQd1+2qfzw3iUt2oa34ysEGNHCFloQiR7GXAqU3o2k/fUtEmhpTAfo8
	N/5gvhXV8iP3CAjfOH4z2jGzC9hpuRz6PL6pHpSi48F42jwaPNLESFlGsr2Q+Hj5Suj7j7YfE6c
	y44+sIneG1OZIhG8gS0TmQrhC8ORfl/kIF/bI7vMMMy1R7GK8q6Q0OEmhYmRLZqpnk3PCjqH/pp
	ZaqAxknQ9u6EQz8d2QaNpy3DWEIG73tWCFKZqdRDnHK+imCmPVVSZmMgi7h9zgY7zGRUnNttchM
	S/XQWoeCj2SkEg7WAz3LhkU/NVqJ3n9cU6D6nN5w/1YGQJu39RZ7nD/7M1Rbz2ahMVnB2aopVWd
	fIup22o3Ss1hwQohgkxMNSxL6F5ZRrwyh+nVCv8vWYnGoNkIhl4v4fStEUBY3Gze7EZvt9G/fN1
	r72IyH1lRuIQbFJCtU7QmQGA==
X-Received: by 2002:a17:907:b41e:b0:c50:576f:b3a8 with SMTP id
 a640c23a62f3a-c55f39d6337mr241437166b.48.1797188774119; Sun, 13 Dec 2026
 11:06:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213161447.3225155-1-lee@kernel.org> <20261213161447.3225155-7-lee@kernel.org>
In-Reply-To: <20261213161447.3225155-7-lee@kernel.org>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Mon, 14 Dec 2026 00:06:01 +0500
X-Gm-Features: Aa3M54rPFihCcPMRkO-3AuAEk2-LBKdzX169KMtU_M_0-ONH68IrwMsM6evo9UA
Message-ID: <CADqcGBnGRg4dPT3nKKG0H4vKwKGGj4bUS2WxRLfuGKg0V6WYFg@mail.gmail.com>
Subject: Re: [PATCH v2 06/10] platform/x86: hp-bioscfg: Account for alignment
 padding in hp_get_integer_from_buffer()
To: Lee Jones <lee@kernel.org>
Cc: Jorge Lopez <jorge.lopez2@hp.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 9:15=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> hp_get_integer_from_buffer() aligns *buffer up to sizeof(int) with
> PTR_ALIGN(), but checks and subtracts only sizeof(int) from
> *buffer_size.  When *buffer is not 4-byte aligned, the skipped padding
> bytes are not accounted for, allowing out-of-bounds reads past the end
> of the ACPI buffer.
>
> Include the alignment padding in both the remaining-size check and the
> *buffer_size subtraction.
>
> Fixes: a34fc329b189 ("platform/x86: hp-bioscfg: bioscfg")
> Closes: https://sashiko.dev/#/bug/linux-b411fc99-dc9e-4a5e-a19f-b8833f861=
cca
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>
> v1 =3D> v2:
>  - Rebase onto latest linux-next (no functional change)
>
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platf=
orm/x86/hp/hp-bioscfg/bioscfg.c
> index e6b5489aa5ed..40f00e6159a2 100644
> --- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
> +++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
> @@ -38,15 +38,17 @@ struct kobj_attribute common_display_langcode =3D
>
>  int hp_get_integer_from_buffer(u8 **buffer, u32 *buffer_size, u32 *integ=
er)
>  {
> -       int *ptr =3D PTR_ALIGN((int *)*buffer, sizeof(int));
> +       u8 *aligned =3D PTR_ALIGN(*buffer, sizeof(int));
> +       size_t pad =3D aligned - *buffer;
> +       int *ptr =3D (int *)aligned;
>

The padding-aware bounds check addresses the out-of-bounds read.
Suggestion: express the alignment and read width in terms of the
parsed u32 field using sizeof(*integer) and a matching pointer type
rather than int/sizeof(int).
They have the same size on supported architectures, but tying the
calculation to the field type makes the buffer format explicit.
This also addresses the earlier review feedback on this helper.

Muhammad
