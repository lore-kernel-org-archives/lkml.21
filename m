Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660205;
	b=GeInx5eV9/z/702leQiqqbpdMpNOH7anDaLxJSSXjtAn5XG9/bSXCSpCC9eTBN+bQN2W
	 FxX19TS8JOBDomqWoGo9boq+wrHDl5OPXGKx4wucQQrKXMB+CEl5XtRf5YNlZMGPOCFqX
	 8fZS6FM7s/Jj3Cc9jj1QKorHJdq7kN9/sCrwkNrDip3Z7pSVXoh2lwcsFxN3LnSqLaGFa
	 gNYA1x47f0IuReonXAeZ6E3MPi775O9RI2UGAi+PRNEr4KlN3w9193BSUkH/qcijCmT3E
	 XrIAXKchydjqA2VnRM2S0Ni8OWLU+A1LEK45LdiB9ya3dbcSLuTPMJ9ZI3luDJzA7PA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
	b=Fb6RHFvv08T6NprLqLIvmawQ4bPB6lAfpMeKE3CB8NzL6PT1faRtts5WBh9ItNgYTv7S
	 zjifor77oOYE27kfy8cZc2dConH4iuqLcFuJNGYMxwbe7jRxB+WtmHlboptz5DytbdxDd
	 egdlMykZvsAcj3JH+NaCWWEQTuYRrGLwgJ8eew5gvoYaWVNA5f9TeXVJ3euIF0QdSonOZ
	 JJWrRn36tgMQ+slO9Dgw2TI0XMqz7NZGzPAxVxgZ3crr5pIvN5KC5rJ5Ss3lR6vn4RKR7
	 d7BwkdczxaGFjEX5dTPi72YevMv7qj0WTP7DBmy7ezwlhS9ls+1MCUAOONQcBANhyzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rtha7gQD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7233606A680
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7233606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rtha7gQD
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so7344991fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:16:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660203; cv=none;
        d=google.com; s=arc-20260327;
        b=KaBeFUHmtih+Ny6oDA0QUIc0J0+yysc3YZ5JT6YfC2yF+LGX6rqSwwBf53A3tNoibx
         ZGwZo2TyYMepyKP5SYlm6/JC6lXvMwI62ZuNZgMItD9uMys+PMNWt9hdpyo7gftODble
         WmtjdnUiRTjGjMkECUESQboZ9khLVI4/GoN6MNe2WJI4HEjebvz5I83Z7iPS2K5jFPPx
         LRisGfjBSDNG8Y4IHB57kBwbtFzObDsS0ICAhiM78EdqGQ5owfhqGfNQsuAoacM7/eY8
         NqiQNGIcaq4hI9N8n3DQ01/bXWJewVBJY0S61hvVGlGvPn7WPl36CV3HczZaX2h+KaQc
         zHpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
        fh=HMvPHIUtM6PW0lHOwXV3Ug2QTRzsTy1/W1FI11KlF9s=;
        b=ezbjhnY1ceGom7WtDxWossFUsuZZSlqsVS0Z0ifDdrbQrDUKFrKZRQOkxtpEl11oIu
         WCXSZdxf4aHgdSWJIDLsmASNJe6lWGSAP/w8dnxXXFxBDAYCuKMGYUNcUGoX5BeNOm9G
         yqoEXE4NajlvFNijGhr199XdNSKaHvYF7/Il/VxBmDZRVqIUoYfmFVhwkX7xR0/6uim2
         nEhXNQhpqGqZmLogYjZ83I6zM8/wc4iuTl0U9ilQIiybBplLQEj6hXyF+hWrQeRcy745
         cprYNdypsViVD6VtiQZasn3bgU0695yBMQDnAOr3Xp+4aIHsoPyuVKIPhH2T7iG+o00t
         rY8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660203; x=1797265003; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
        b=rtha7gQDajOzjML7750GFHPiDTAKAn31rkVZW7LLEWE+lX1DRQ9lAqbaDaDWKyWj8O
         tc9ZpKxze7hTPQI/+OjqaGnxQJ6L2xZdK5RhHS7LDPDLf5P2Ul+6bbg3C3OSXoOzb4gY
         vVKHR9fHOe4c5lRtGfR6WiZ4NVQRhYo1VWoxZgUfod96Cz8MEDvEOEdYtmgpmRkWr4IU
         m69a5Fp9TfIZS4zx2EahLzul3qEi/jXeEDykaLV7dzm+Z6aT0dBZuc8Y3itLE3m4eRzo
         4ocG1Enp0D6wNF9Gcp4EGQ6aqzNYuxixVutr8ATkIZihgEYg9AWQUfz7eWekPNmaZIGS
         qJYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660203; x=1797265003;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
        b=oH2nxxbGqxH6/yUnP7AM1iXRoiCDOoMeKMcjfL/mj1BY1RfH2Ht9SPOQPHfbfVm6nh
         /XveOPJKAlarULudZ5TnVYXbRKK+/7bLKt9CCh71jxI2v0DqEZ5ObiXIouyk5pZjwaOZ
         Zm9Tz72N2FvRo2Zh22u7B5xOtyph96DteWgfC+1+5L0qwzeMhwrfmFNSjWC7T82/weL4
         A7BiTrVo4yIu02NNQfSLY3l7Ee1bnENLL41QL59ZWdWbwRotAumEtMO6PkS6E8Bu0pUp
         6nrKArXU+jbEFtjA/LHmEh/WMdYc22upwRc3rKhxCpz7RYfBedZyxaP9/tIeE4O4lhkj
         sImA==
X-Forwarded-Encrypted: i=1; AL+hErHc05PGCegyH+lHv+dFzi9cqU/0MeOmLKyq7PEGGuLe0eR0XbJaRqRhRklb49iTgbW4gCsYBok8RfbhI4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq8JFntHkaSvlALLf4D59+To+kb5rDVvg4VnVU52pdu9WEAvjb
	lKLiOaAWfwn9KbrkxZRg25QrEx7a4AvMIfdGm4tzZrd3lLR3npB+Jq+pr3ep33BEJVrB1hNV/fy
	qRG6sMsQOjxfeKXElGhzhWn6g0cBZu9Y=
X-Gm-Gg: AZFdTZcXGcdvyyRekB28kRbUaxrgRHiC8aWpR2BvmXRFGgJia/uY+XxUZ/wRzfkKKQf
	ZAm4Ny8u7JkQIW0I2yi46wU1cIofxwtViKaPgbM3P93mHJXIkMyrSuH+eS2+o045X4IZmqiX+CH
	L4Id7O4qMyW8rO3YYcL03KHouB4ouZJlG9rxlyZjzpo42UBuY6jeL/2Nb5YxvxyxjXVmVt9xbep
	UXL8pJzNvWbB+Y/X0+j2r9Cp3d52ClmNHOdgeIjMFEdqu+7cmVPwrcoJ6mYO8Qm6z18L6p2Y7ew
	4Gudw6D3bDzvrJdaJ/xw9z6lHkN0zHCScaY5orRnEhF7ORGOmt8w/qieUGn5zQcrcWpDKAj968w
	chO36V1u0tY7fCZR6GTcmy7ob4iY8eJFF9/U=
X-Received: by 2002:a05:6512:3a8d:b0:5c1:4bbc:45cf with SMTP id
 2adb3069b0e04-5c3861bb0bfmr3301803e87.48.1796660202657; Mon, 07 Dec 2026
 08:16:42 -0800 (PST)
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
 <20261201165508.39336-5-muchamadcoirulanwar@gmail.com> <axFMTvsIz1CbQJuF@ashevche-desk.local>
In-Reply-To: <axFMTvsIz1CbQJuF@ashevche-desk.local>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 7 Dec 2026 23:16:30 +0700
X-Gm-Features: Aa3M54r-G3qvALLhVH8hVYVpV8fCcimwwR3Jyfv97iKtlSFRB9RFhw6ok8Ezv34
Message-ID: <CAO26r3S2PP1kHS53no18A3vOfBbQ4oVgMUwTqzgDzvi1fUA9uA@mail.gmail.com>
Subject: Re: [RFC PATCH v8 4/4] iio: position: add Rust driver for ams AS5600
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andy, thanks for the review.

On Thu, 3 Dec 2026 at 18:02, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> > Suggested-by: Shuai Liu <847807867@qq.com>
> > Link: https://lore.kernel.org/all/tencent_173B7731E90B9624F9F82613DC3031B70907@qq.com/
> > Link: https://lore.kernel.org/all/179286358623.55649.5397316745104390556@linux.dev/
>
> Again, do not put unreferred Link tags.

Sure, I'll fix how I write Link tags in v9.


> > +     tristate "ams AS5600 magnetic rotary position sensor"
>
> Make this line to be the same or very similar to the top comment in the file.
> (or other way around)
>
> > +//! Driver for ams AS5600 12-bit magnetic rotary position sensor.
>
> > +    description: "I2C Driver for ams OSRAM AS5600 Magnetic Rotary Position Sensor",
>
> Same for these.

I'll clean up and align the Kconfig and driver descriptions in
v9.


> > +     depends on IIO=y && I2C=y && RUST
>
> Huh?!

I followed the `i2c.rs` pattern of gating on `=y`, even though `iio.rs`
currently has no non-generic methods that trigger `vmlinux` linkage and
could still work with `=m`.

In v9, I won't force `IIO=y` and will allow modular `IIO` again like in
v6 (while keeping `I2C=y`, since `i2c.rs` still requires it).


> > +     help
> > +       Support for the ams OSRAM AS5600 12-bit magnetic rotary
> > +       position sensor. Provides in_angl_raw (0-4095) and
> > +       in_angl_scale (radians per LSB) via sysfs.
>
> Unneeded details, what we need is something like top level parameters (12-bit,
> for example, that's already mentioned). Sysfs and related Linux kernel pieces
> are usually not being interested to the users here.

Ack, I'll drop the sysfs details and keep the help text focused on the
top-level sensor parameters in v9.


> > +       To compile this driver as a module, choose M here: the
> > +       module will be called as5600.
>
> ...
>
> > +            // Scale factor: radians per LSB = 2*pi / 4096 ~= 0.001533981
> > +            IioChanInfo::Scale => Ok(IioVal::IntPlusNano(0, 1533981)),
>
> Please try to provide calculations based on the proper constants,
> use PI constant (for now open coded) with desired precision and
> shift it right by log2(2048). I believe you want 9-sign (yes,
> 9 in the fraction part) PI == 3141592654 (or ...53 if mentioned
> in the datasheet).

Ack, I'll try using that 9-fractional-digit PI constant (`u32` should be
sufficient for nano precision) in v9.

Thanks,
Coirul
