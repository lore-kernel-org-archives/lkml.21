Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660429;
	b=cLdUPLEFx6FM4GSMv8nSm6fO3Z7PqtmNXTzoO5KvIkQBwyY4MZwM56yY8FUZQwTdrAos
	 jNjDXS7yifiIy2+REpu0kmpnIVm8l21MB+jw91y4myQOBr8AzwlJaluCfTs34Z7nNfGwR
	 3pUjkQn6kno7d+M/jikUTtSwW/3UOP5gyLc652aeBxcU/irT0qa/Cmf5q816mmgQX6iIr
	 4GfaaTF+2XvsdHEZVkX0Z62iDJbglF+4jCujAMLpY9m0iSs5BW23nBzVi0vwq4+zG0JA+
	 +EOqf9/4MDJpofcfBlcGYYIaNBMe7LAC5ntE0YDi22mEuui1fnG5VMoZVf1Le5AovKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
	b=Y9FARg1Mofuj3ALNXNJ77pcntCgm3QQW+mZLMQp3ZxwB2sdJR/DlqkczVmqNx6oUjE7y
	 Bc8YM8fRP3kMiMsDqMo/PfK8St8oBbDDZtbpGPmNR0FcpTz3NiXl6tmS8nCHWIClYw7/M
	 0QKmBUouLrKOn45e/G9+cS5WQMcp0g0K3Map+5JHt0907COGvP713ODFU8f4ShqB5DsX3
	 jP/mjaw7mQ4tU99iOy4FMqc6Q2jOs4/Z60AuaXNGxb3/lnZupsPylCYoJ5uh89Hx1zNtX
	 LUch9xfqmds6R4wzFWe4pGHp4DVr6EZ8E6uxjuRKAyMHxA1P2DR/FgkzCtdvBCFhpkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yEdsDXmZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5726C606A33A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5726C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yEdsDXmZ
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so24930781fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:20:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660428; cv=none;
        d=google.com; s=arc-20260327;
        b=g1gujRZKjO1jxUFg/bSuYghmlmaSNgxnq+GjKCC7DlZzoE3vjQtVbgcMkWzDzFlmo8
         LyZ1I5jS7MttJfco8nMSSJbBiczXEY5ez0QErOtOSZVR8S7gKUVUuC6fwEtD4qA1bkDn
         6NiavVwj1z9Gr8lqDpXn/glQKD8BLBb3IdBcUfUoG9Myo/5IifuFQOVQ4d/mYogVSqAH
         xScO68OnwgKFP1q21joijhELtuUJHzFseYDzJgHJT/oseYt6LJRZmLmh8hqV3naYB9qC
         UR3ptuNBnPD9VU036QGW0s+2eyBiZzGqB3TfJXiFzLxTbniLpmtpzoNJHRhvXILMl/bg
         isEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
        fh=12GZfFT8QP3S9G6cWHs/aJjMSPZQn2VnC/Dr9LzcHvk=;
        b=PZB6Yhgr/vU/9NOuqV2bkcpvbu4MIUiL5je9sWmc3U51wp3i9c5m9iFfi2TZcdKzn8
         a9oqdLzMhP/+f28EoqzM5k/YtZNoFtwaD5HGgBvpZ4CfzcaC5jWOy+DwXsuhSw51yUu+
         DZfXddNWvGcTzTbzIZW/VedCADAVR5en741Bsm0VfJK1efUQekKjoDf4e/VvNJkt9HSi
         03GXuBVNq98Z7JBD95DI6/RzNgqTPWWgbcaMC+OeW5pkpzrlY1t+YIjNFIEF9Cvz6zYI
         0gM6DcRCWRmKaaspkiBvY2CCQDSYxMWNf9ms27KAHTvG/rHpdHuhEADVDrLOoT2QW2C4
         AXAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660428; x=1797265228; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
        b=yEdsDXmZ3guBrSMPqu+y5bnKoYtHWtApHzvKB5yfEcQhc+CrjF6UvErJMX+mn+63qd
         ocCLJn3wB+vYBvmAXDoOu8dVXS2PqM1ws6MYqRMWpBwpEqSaf9N8Hp/wDzLaw92WHMRE
         DZhKdN6rLAoynVLTOzIdFdNk6AWtX5IuX8Yr9SW2PqwLTWlOwBiXps9Xbdv2hlvXrtze
         UyKRRzKY9zhY8DXx/t0+dVvwxYG/UFYy7Hpbn/WtHAOhWqvjPcIKu7lT97vt05+fCjht
         13bl+VLqcdvjIFSmx5bWV0QncnKUk5UudcRoOGexd3gsIsqaNJAGzzLphucS5zLbSBB8
         NeOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660428; x=1797265228;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
        b=sv0Axbf9+lOPUiD71Ag2PIeHLHRh22u02sPq2QMsa1Rj6m9XfsgbKeV0YOXRIklRMx
         +iijXeblATpYS/g9d+ypfjoqFsPpjlmXoVUxEzclGY68orHHDMTci1BhNK3e/kV57u4P
         YvdqTBg2axWhe39YEu3LoE1czcddlIL99JpkK7SDdX1zIEXuALryOqpFBMybkzXHCTEQ
         cyiB1o2yAgDZu/SXOJVCibwXg2ZDSv1RGSFhgcSozoUamDr7Nt5W6i91l/2xhDu751jg
         ZDQlkFBETrfp85UQ1NlIy+oavSc90zXbEGImF5Jpel9xXzsMeiRDKmX/P8zMSzlEP5cq
         yQ7Q==
X-Forwarded-Encrypted: i=1; AL+hErExZK6FQ67cWsGS+TPI3cjFBKjnVV7WTTAXG9qQi7an1uC06C/9vy59JiYdhlo7uV81ZYFvPhR0y4i8Ooo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0hohwlg0Dra5twh3Hv0YUacZOISSK+2Px18k84IGFyeZfb+Ue
	CGsNn/qY75G8PCDChGIpGq4NCmFFpptwCxlKCm4K1so0z4AdFPha/rnJo8KcYBeg+IBCfmI2Ful
	LPeG7rNEZ2hxTzv8akOOtb1IBKED0geI=
X-Gm-Gg: AZFdTZfZI105wDYh8IOgttlpbnLEBPgNU09YGYef3TqXvbB+bYL9o8b5oeLzjo5hZEd
	zpWLimjaWUjPcP4RUwp/DaecAkKPjI6/RdEnifIVD12Z9oVD9d8Stf32R69KdIajTxm+O+OUi5u
	8tXYSy71GJI74RxX347E5JrUReCUAy/d1PQbJ7Iqw+E526OCVv0spwuCEEik9IJiieUa2oCrY0v
	uSkyf0idBC87m5bz5PWVGmtc7q4Q8jq3SEUH3WPHQ6BEV6v3ZyiqluGYZgXZNCFGYaT08OX6jan
	CAkmqfgzIqd1KVVoePnVi95l4sDHma/FDeO/0JskCD3Vld0qmRhFJmwfSQxXJzKGJ5ugfF6ldBf
	qwSLu+IkwN7IrK55qZi/O1ccrY74xIqtPieM=
X-Received: by 2002:a05:651c:1994:b0:3ae:6302:e232 with SMTP id
 38308e7fff4ca-3b004046949mr23904111fa.1.1796660426626; Mon, 07 Dec 2026
 08:20:26 -0800 (PST)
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
 <20261201165508.39336-4-muchamadcoirulanwar@gmail.com> <axFKLYzOloxb9FOO@ashevche-desk.local>
In-Reply-To: <axFKLYzOloxb9FOO@ashevche-desk.local>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 7 Dec 2026 23:20:14 +0700
X-Gm-Features: Aa3M54p8GlABBGYsQCcylFNNlt_iEkZ7YFapNg3lBzYboS218gUzpiVh_c4hlCI
Message-ID: <CAO26r3T4n2gEB0o3du4rpD8f=PXQOhU=SQmXEGgMeTRPA_C6uw@mail.gmail.com>
Subject: Re: [RFC PATCH v8 3/4] rust: add minimal IIO subsystem abstractions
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

On Thu, 3 Dec 2026 at 17:53, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> > --- a/rust/bindings/bindings_helper.h
> > +++ b/rust/bindings/bindings_helper.h
> > @@ -64,6 +64,8 @@
> >  #include <linux/fwctl.h>
> >  #include <linux/fs.h>
> >  #include <linux/i2c.h>
>
> > +#include <linux/iio/iio.h>
>
> > +#include <linux/iio/types.h>
>
> No need, this is separated header, but it's rarely needed standalone. iio.h
> guarantees that it will provide necessary types.


Ack, I'll drop <linux/iio/types.h> from bindings_helper.h in v9.

> >  #include <linux/interrupt.h>
> >  #include <linux/io-pgtable.h>
> >  #include <linux/ioport.h>
>
> I would like somebody to revisit this rather cumbersome list of headers here
> and try to balance them for not including implied ones (yes, this is more
> a guesswork, but feel free to Cc Joshua Crofts and me on the discussion mail
> you can start with this matter).

Noted. Revisiting this carefully would take separate time, as telling
guaranteed contracts apart from accidental includes looks tricky.


> With Best Regards,
> Andy Shevchenko
>

Thanks,
Coirul
