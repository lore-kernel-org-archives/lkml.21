Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798503727;
	b=cC3fzexJ2yX55GTSIGy06Tb6InoWcX09vRIASyhrSfUJM9m09CoeglamUevrlff+nQ7w
	 VVbF+EX7b3fT2rcPh2L2xjj9hYER3tx9RpAlx5mQ6gQsM/IUe/2cJCBp7Zzf2i+187oD3
	 ge/bTWn8OE3m/yknSzA6bU+AmSOsSOa2SI6VAKIsmYEYrXQVmadYxqugbXt9ig+s1eA+b
	 oF/Rw13JyPZM2XdrsF2GGdA9S53egnohdVsQhFD1qIT9VtdMuIq2xL6GDL+L9pziQNlMq
	 +9G4bYf2K9EwYUYRUm1VWQTs2ph8/DIL67iLhjFQFE9hybNDS8vLq5mL3Fvns08hNUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=7jLBtiw176RlJhMIGXihLC3Yb6pgMFlpJkmfMOj3FcY=;
	b=z8HsIQoIru4XSoKLIxN/AKdQIpeKkAJnubcgSwZTC9apKNzotatoYHg5XCYNVvoCU4XN
	 ntkX4KLMskzVbJQMNSlhFU7OybXfqYz0BJO1xdC4QsRtqIw0MbzNHzD2KmI6HXXJ8LTEY
	 V6d/K7KQAy+iYG8Qm6LQae/tlx3O+G6sDXIJqPddppxjLebPL620OQeF43606Gg9zsBQl
	 U1y+iEtJsAgzyoRMY/7zWd33SPG0yOkw8ONvl6+/uxs9xHhISf1VTZgRWq1WYOFG2FVB8
	 drI4RVbMnSrD7+6XSdAIsALGiNd1uNhBjVIV3+GsD6VQVPJyAFG0olbroeP3kH1WNhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qu2jCxyr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E8A606A6A2
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E8A606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qu2jCxyr
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso3295424241.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:22:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798503726; cv=none;
        d=google.com; s=arc-20260327;
        b=LpIxFGq0AT9Jjc3bI0VZkJoYxtrnSNKz0+pYlTXEkY3C/rae2XqM+MqZcPiUsHJfsX
         hYN/iW3KdJd13YSsUXldqYBp/eNuzeGwlRqEcbXdTbgZeUyBMMvAcStUwlveAU2nAZxb
         HXICW1LeNxcdBHFUyfqBgTxEUpXX1SGTdSWh6Y0SEHiFpTuQQKzUQY4Kc0OKzgVW2pwa
         D+BWhiu0Wt0doFMTcJ2gcpAfvnMOXqhzhFXneHhZh/ZgZD4BTk+rP9xRfPiivTcmlkU0
         zgLvBzto4CupVw3C9iQCqAChav3mU9aqVHdPncQsnhMh/2avsRsTBsOyMqVqTv34Q3RT
         SP8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=7jLBtiw176RlJhMIGXihLC3Yb6pgMFlpJkmfMOj3FcY=;
        fh=ZpqfVyxTIqCysfYBNrsPg+MDIC7Kp8iFJnJcBHmbdeY=;
        b=n7vl/n1jVTTMNqOfD4xsU02Yc9Oe6TRVoHI+ytb4x2KDSiRAzLC76s+6wwdeAuaTfo
         2RVO6oC6hqhiDKw8DJDvaiB12fNLz8i+G+EM9yinRK+Ry9B8o4uEUQQUWIlwyH1iq+lZ
         AYMjhc5F51HomFhXGh6kByfcJWIF5V0ACutKgxt+Q64VegVQki+rytwp3DU8QnmMEu+c
         YCIagdG4hAZ29Lew2PrMzeHcgnhLeR7pEAhmnZrpTVENEUgF/S/eaFdqFfzLvBO3+3wQ
         Tzp8IS0+7fbIPl+4LsB3cb1spzivQ3tgyZppCjaAlq+SiQuFtC5kUpIFMSwmNisyjuD2
         KZew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503726; x=1799108526; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7jLBtiw176RlJhMIGXihLC3Yb6pgMFlpJkmfMOj3FcY=;
        b=Qu2jCxyrkxws1DktWISGMCeYONdtuVidbU2nK/xbmhq+bY/Ke2CkeSYhY4Axv6TGKM
         sd4eDypNekzu9b2bG5LUQ5R4CLOFZSDsEOwb13YcAaEAz6W+ctVRTreczJEm8Q3KkCus
         jsvHPcY7gIGjCOofz9Pxsj2vdIn4pXRQHI77VimdlSNSy0S6KZVdYf55AWtrzVL91sga
         4hLFxQZccb0L79As/6a2klWi+h3RtZD+ftjMed5sHk2bA6nYd+2YUr7hKbwAcp+5+u57
         Gd9MBmnvIMDpD9VZJ4vaps+L6NqfePF2ZfyzSZXOP0nwJAvUqt+e66MZql8L74FqtgUs
         5XAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503726; x=1799108526;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7jLBtiw176RlJhMIGXihLC3Yb6pgMFlpJkmfMOj3FcY=;
        b=VIpJmyW80QMYmcMiUuo9Ti6yDI9XS+zimTgjRvDXMjbw8Bs8wXQIEZKK2wrxywBrYY
         Zi9YVWeJMwH9C6n3QQg5yuPcuaWc212q9Gmbg9buTvapgxX0ZVBFCtuDC2K64+gzxwiE
         /m8JxbuMTLJr16OWq7B/b9SP4hMPebyakpueFhm5mOHULu0fsSwzrtXbl782TOXvDGtf
         u6P5e2hOMi5VRwNEY9heRgtqzb8Rf2ypFvUrThLBXo/BoxDXnXilCi2tfdFw3qbBwd1C
         wChe28NgpN6smAyGPwbUjW7zb+3WSBBMd9I9Ztopo8DT4IVAmaFR4GLxw/Of4fC/b+FQ
         MuZw==
X-Forwarded-Encrypted: i=1; AL+hErGObSodwsdZDUiSXUxkfUXOE9b7rGAYAfxpanCFxk+C7T9M8LVjT+Rs0H+w8XG3LmRTvRnKP6DYvC6p92E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEryMEaN88ZHPJu4G9LJf4h2DbwOrjdw6rhFC70zAVEHXOd7xDa
	YAOQFhZ+i0R2tcyIxUjrcdawSjE822YIJPTQpsFh4lcCxbtXCn1wwKk42UBKgQuNff1av9dFehV
	eDkfmC+ShA5I6aTd796Lkxi3/Rh1/wdo=
X-Gm-Gg: AZFdTZd0ibGEOyB1XXLNKJFw4gHHS6DqpOfrI+M4vI9vSJDDOjttApAqbWKk/KuGt41
	1zA555ESmqpjJa6SFQE7DaI2fFW5j1/Gpx6zbWgBuBwjkGwxmZOYXfMSHcqMeoAemhmrdB+Se/c
	Q7t1fIwVjVFLHmOevFhbfD9FlhuTpW+lG+l1Bw8ZEIpby17GTBNiDCpp52fyy63uX6tadRd9mE1
	c3Bh0cBnMzOkdNhLFaScbcpjT1TgeNCmzXZxlCL4JwBgePtIrVDIJI4tWNJOvrjllhkS04BK0l5
	F8Z1qohJLxMjyT5Vm7RCmGZRat9z7ZaOn167xD8MnpgtSzCITIxzYqRtuTtL0dcmOaXBd6beEdB
	o0GQ5CVl/K0hbmZQy9WcBUjPIA4mzdvnt85ctzsZu3s+aIs385mZz8XntMm+n58TLdIZ6Y+q2Hx
	uoiGdNSPm5vZXRlTW1KKRM7y/JWYiv1MQlcAuycw==
X-Received: by 2002:a05:6102:e06:b0:7db:bc7d:9bbc with SMTP id
 ada2fe7eead31-7ddbffdc032mr7305673137.13.1798503726498; Mon, 28 Dec 2026
 16:22:06 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 19:22:05 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 15:15:52 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 15:15:49 -0500
In-Reply-To: <00da05fb-ee7f-4a7f-9034-2b7e25ab8ea8@kernel.org>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-3-mauriziocasciano7@gmail.com> <00da05fb-ee7f-4a7f-9034-2b7e25ab8ea8@kernel.org>
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Mon, 28 Dec 2026 19:22:05 -0500
X-Gm-Features: Aa3M54rxag-2F-e52AYFBzRxdOaLhlQaKo2aKxaWmN5xUrHaxaVjtTVcysoWvIA
Message-ID: <CAO7O_xhx3JU4dTZs0mLJm4=UzjXBQr=79myc+575W_Y3KTu3PQ@mail.gmail.com>
Subject: Re: [PATCH v7 2/3] platform/x86: x86-android-tablets: Add Yoga Book TS3A227E
To: Hans de Goede <hansg@kernel.org>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe, 
	linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com, 
	dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

> Thanks overall this looks good to me, but please drop
> the "optional_gpio_irq" and "lenovo_yb1_x91_modules"

Will do. Thanks for the review!

> Do you have a matching alsa ucm config somewhere?  I would love
> to give this a try on my own yogabook.

Yes, here's the UCM config for the X91L:

https://github.com/Yoga-Book/Yoga-Book-ALSA-UCM-Config

It supports both SST and SOF. The SOF long-name alias is specific to
the X91L, so you may need to adjust it on the X91F.

Best regards,
Maurizio
