Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591952;
	b=rCNatV19004zbu06VrBVa3l0YgyIWOe6a2qFJv7mB+x+gWkZD/zI9BeFab04XvrABEJd
	 JttJQaJgNz4mkKlEu1Umyo3n3dvEdZmLSIUfPkXepTRvdvKwb9CVfhEhp+SzjwKjf9nl8
	 7k06z6sJ5kJ0s/tvZWfxt0JQCw5TdgcApdqcS8AOF9Op7AMg8WfvOXgi7HrBeh9m7VrDF
	 OHbp+eTDhgFVXAdqDHwkB3OXYtUJzPKN3SL7tOjUJsjEOz7SZjcOkXzOxR2kpm1iHboLh
	 4RDq0tFOcN43ZdbbKm5TaXowDVxSoixWmBkBRYoh/hMmfd5QcXZrgL/qF0sEumQA5uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
	b=b/5x9PUVS+MvStDcvFfmOO7br2pfO6RdwLefQ0q8en7n8awrR8kH1VcE721/B7N8itAX
	 a1eSh4seu4S2m71zj2hbKu7zvaxaeJb2ZNwXKuEhR+BtdKIsiLH5YVC4vat76LM0w+g6+
	 PukbJj0IwjQ9DvHuALr9Khp5GpaUr3rLTn3kqIoFIY7Y1iUpKhZOEPzGGq6Rk+lMRt7sK
	 WPpf3mh6ZxAe3mb3mgU/1kc57EOBW1Ms9Jsz7zYx046xjWybLckqu2zriwz8BlVsVdnJ+
	 iMogoJvaNcdGnoD/ut3h84s4WiUuSQHQpiqoK1mXmvjAW4lO1Bi79RXPxMwH+3v2WsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8VO7jKi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF03606A690
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF03606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8VO7jKi
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f47a86637fso10273605ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:05:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797591951; cv=none;
        d=google.com; s=arc-20260327;
        b=shXHeFNhnLLjS6tt5Y3utEdbZW3orsqKi9kTgwfg+P/ZNO1dHH49vBOcqmZEq1xkLP
         FjocwNSGecCSpuF6m2+JkIh55PdHV0H/kgy/4dYo1byxTDAOgmpwHqLC1vkBLgqgdKSm
         lKfvP9c1KGlWPoJ5pSJ873/93Q7irfzQi6JoVumRPn+TXhnGsTL3Cf5jKuE5kgQubEEK
         TTfiOB9qOuodWXp0g2tsYorD1kzyOgSe/03rC1RtobiThJBh1Wm5lUT69Gso3YcEz4WD
         H1+8icLKanZbdRnuWnwT4CqnuidcfizTBz5JJcCPisffhzo3zPukY9FUzGrQw02snd1l
         E3xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        fh=oCbXDgwDFD8g/AyTqsaJqJStep4lJELTfLWxn7/qwcw=;
        b=LGQsnP10u5FdW7ToSp6XQPmKjdNC6CM74NKpbN/lEEKPz+P0Upfl3j6ybc3W8Sb2D+
         3DAtRLnf5SiVlcH0jtd8GMVLcnufSiijCSxGlrG7K7uVPpccC2P2DfG+uXwQpMBbuCOy
         8kDbexwaZTjdzbrZk2fbw/3/9aSszgBnqQPRlDVzOLgAUBvmiThQgWpIrDf7zAQqBt4o
         EGlVw3hjQ65cZul9XOSER2HZgVf+VH6esNIbVNNk8yOjQkIYS3xkJfN0Li4Eth+XVbTb
         YxP3Zfhd0XcRPbM4CStzyW/PhNq6uciUF4Zs8iplwUMCQeSdhfurwqKs6M1iuUC8WDdH
         hpVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591951; x=1798196751; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        b=U8VO7jKiSvGMdndP5wmPbo4YXev9AdJFKkjFmsLThMa4fvDOGkARvCh0gtzKnpC9CB
         CV9wibZEVJlZIdn7WvoGvEvss48L6cMgyW69Qq997dsUosYInGSzl7Kjk/ZDnSP6LM4Z
         lhdnrVTgPW087shx7tBnxPlGzfK8yKL7GPD0Yb6g00TM2Mt9SQdIN1os1niPuBMwkD0e
         Ks6r1nhFSVshC0jg1j14gYFcUsU+odtNGfl+NxJERqNP1ia/eGVyztA0XIcx/dlEj/Uo
         2GEG+R063ivQl+7/N9+v+S+HHXM0T6i/TV447k7wcKHk1rMceyBXBEDK2VJu+6GvWlvD
         jOmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591951; x=1798196751;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        b=1erUWspQ2Z9rYb7BOXqt74DTXvmy/nvC4580dWXt2LFyge5kMHeUEhJ0SRy5qyeIVD
         zv6gWYOXtLxENmgcAYq+qP8jzVvpBedj9HFoeUkGY32ddD+JalpRLdXBxZmphXO6yvOz
         K9aJ48TF1JzRhDz1sTDtC7XRcR7n81FSX9+AAAzOZo/UDhJdc8foYykUmMGw9+hnEc2J
         QqzjKyg6MxnCMdxJNSBuRomB4WomZni9egG1Nd7fUAmduB4snO7zxoNErD2fsjr7C91G
         zoNDSQng9LM+UBQaGbBRgSmZrqqPdXK6lbGDAcqRYVeAPGEQTUn7nWkEYQsOYpVArTFN
         hBnA==
X-Forwarded-Encrypted: i=1; AL+hErGI95UUiNyzTyQYzKAakdd2XWFx465YVujLpHFOjykfb5kU2z7ynA5QIa2wCSjNtKGwQug5IRoe2StBZe4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC7S026z/eZgPUE2z/MQ8adpkeuD/DUx4qhHpI38d9kOBcRKUz
	kKdQGhksXMRl3QUOke/dWz9jCjEAoaaRCpV79j0nXAKKfCyqJ1MZjkKrgX0i+9sf5a6Wbq9FngW
	ZektyCS39LJNTAWdOFDDXoZkSB5qmziE=
X-Gm-Gg: AZFdTZd0NaO3ggW1F+TrISZq/aa+Adh4NYMips17Kd6V9oj32Iqg8lmX5psCSr5e+T1
	6dJLxL6NePk+zWGBWZnscK6MiqZmuBZd4t5mWu1uqBJ5oSKuaoWuRdvp1f+vtSiStjbY1y753yj
	Vfz4p0U4qZ7A49p7bf+ViAVfJPcrKfeIY1ORq4NWJ/92YYRkTYM93ss3waQnsBGdjYmVLnOIcpM
	GYXVa5RQyyCp8y7bzgVWqrfwQGYiTJvuotfS+EAKQy/1mLhLrAlQraIxl2rp2E/WYcT9ByDQxXu
	Y/am1Xks67jXMwjzexkIP9kR5kVqn6M23bT1HQU9p7SsBrkAUb+vglaeOue0GUlLkT67XMXCLio
	siBRBFTb3S7djgAFudNVvVaggG2atQv/jhCFAYmril0p3anSYlTdJovrLXuq1mbcdboyOEfUkSj
	h2hQWmOFJCnkMHDwJnCL7SjnYQcvMjrHb7tNaiu5er588xTWjP1tiAgVxE0plTgLqvZ27tYg==
X-Received: by 2002:a17:903:32c8:b0:2df:35f1:8771 with SMTP id
 d9443c01a7336-2f548ca3877mr48277615ad.54.1797591951296; Fri, 18 Dec 2026
 03:05:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com> <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com>
In-Reply-To: <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 18 Dec 2026 18:05:39 +0700
X-Gm-Features: Aa3M54o7XNjPBuHEhdoKJgNFPA3g5lLHpMvht0EfvdoMRlBdxLqDq0PM_Xwlwdw
Message-ID: <CAABR9nEAuzR=4fW8y_Z9PGHgq_JuEyFecj6B4YVT0dDLg9vCQg@mail.gmail.com>
Subject: Re: [PATCH v3 01/16] ASoC: mediatek: mt8192: Skip audio pin states a
 board doesn't define
To: venkat.yadlapati@yahoo.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"

> @@ -111,10 +111,14 @@ static int mt8192_afe_gpio_select(struct device *dev,
>                 return -EINVAL;
>         }
>
> +       /*
> +        * Boards that set the audio pins up once, with a default pinctrl
> +        * state, have no per-function states: nothing to switch then.
> +        */
>         if (!aud_gpios[type].gpio_prepare) {
> -               dev_warn(dev, "%s(), error, gpio type %d not prepared\n",
> -                        __func__, type);
> -               return -EIO;
> +               dev_dbg(dev, "%s(), gpio type %d not defined, skipped\n",
> +                       __func__, type);
> +               return 0;
>         }
>

Thanks for the fix, skipping undefined states makes sense to me.

One small question: gpio_prepare is also false when a pin state is
misspelled in the DT, since the lookup failure is only logged with
dev_dbg(). I wonder if returning 0 here could hide such a mistake?

Best regards,
Phuc
