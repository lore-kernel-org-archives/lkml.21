Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234720;
	b=0Ndy3V3D/cyhLBlUkknMg/ZqFtg6ZCVK2/O2XN/0OmjWUlVYwee3CsFf7bXJcMD42wU1
	 RLGkyuOM48G+wnVA7Xx6omLweJJN/QnIhqUUXfrdqelsRk73ihb7DEbQri56nu2sbk/3W
	 LjHz1iA2NU2EgVb9IgSA3gA2/Clms9/BbHd7rk7Ya1M/UkPsjtmsQcFLgHQQFhHdZbws9
	 8FPBfqvjbUdEj/4K3XOobHAhfzIjPgpGIzqpak/CogCEAmY7lpJXbICH94uMJ+wUgxj+S
	 EBI4FzuSmOyO/6rkBEkbHy6xs8dMm1t87cdL/E0EWEGJa0zCtdnYGK24kD8jsa163lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QWoxPzH1e/aBplX/eIJPuS9FbsaAnMFjO4tussChxqQ=;
	b=lAnERwmLK3MpHCX9JksWe3Q0/UHQekuj4GF+nla1pYXQ8MCqA2Cvp45cgJhtDJCZQYt6
	 7SC01lKXnoI7bzSWBBrPW0rO7lJx7v/23/I2oGKEKkMwFPswf03bWwLqwDYgxGRjwrVY+
	 hUxmlaJK+VV1ML8TEdOr9ojh2KRtwkBmeTAohxmnT3hNau8KiRM4Fj0YJkUs+vXp7/WIk
	 j1/2ck7Y+n6lgKHwsWWpe4G2l5r696QHhmCTibL41/CZnTk4Kmy43wIgYkLhswhJjPEhf
	 PUVGg1ckw5PN0rWg/MoMWhmov0XQ5cAX3bI2Fg86OCjOvPPBX14grTWaGtxiOLtbwJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dzd2vuwW;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0C9606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0C9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dzd2vuwW
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so15653805e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797234718; x=1797839518; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QWoxPzH1e/aBplX/eIJPuS9FbsaAnMFjO4tussChxqQ=;
        b=dzd2vuwW+WCMQH4HXDqc+u8iEsfK6uTibDtzDiDoOhQLKZvt7zkoxBdknvluvkMnj7
         mdyb4Pe5Qr0XCQNd/QbHduZ4qtJbAzxG6VAwHXS93py/PsKjLXmkH04VGl6BZj0r+lHH
         7k8cj3SbPveHuqBH+6vbs+1tIMeIzXQKeLTEDO4Q3teH+XLSUTQFGWDWJu0OfV4yve1X
         X18cMUScTgMmptYaamG/bdUC3sfS2iyp/jQ2H7Ps/2pGnDaamC/+uWTNDhJqee8ffl/b
         +qgV4fMQMyN7SOzn5wTDLoMH5SsNqyDD1GnElknP1BXlLiQskPijhWdK5eheEY8PYSTN
         ceVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234718; x=1797839518;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QWoxPzH1e/aBplX/eIJPuS9FbsaAnMFjO4tussChxqQ=;
        b=jvQCL0L22nPmrFh5Sd725gOjGY0UOvvhc6rxb5e3GdsPbEVXNtFYa6tqQpSNf7XaY/
         89H0PI9G8750mWuMCYWewnGn+fHrlu/+5oWBg3kx0uR4kL3tXhR0/h/lgjQYX8bKBhrX
         jtdyBiggy4AZ/0w/k1rNz0hzOlBQNgEU3HOMc6ugoiyOdfjhbjzTAMK7+pWlT3NUAqYk
         cczUA20LweQHyNnv4eG/FKYDVoNRGlbnc2+K79xHg1d3aJWHey110xzi/0e023wiyfvw
         AKronAS/GLS53rBOJsu8Npdvf9gRxL9+2kH8cpOjHG24nmSKfsy027GOg9fAKLTTO4Rh
         ehCw==
X-Forwarded-Encrypted: i=1; AL+hErFzTurO5nQWbLFn5kgUb4sLfWBaiQYyU1XTW4XK7FGuZ9MKNVT9ogdQXb85Q4p12S8Q2pbJwIr0T0PtGVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cYi0yoEKPqMqvX+li9WQeyNyYkcGHG3WucZ1K7HtVDCKO7LGy
	zlMzvvLqRTWOdGT+Z7t6NpgsHjRafKPVBIiViWjeLPdAR0rcmyB/UwGl1wxwVCbZcJU=
X-Gm-Gg: AZFdTZficsM3JhHU/Cuq40mZsCL2O12Z63PNRdEkkjKTl6n211qswITuRzSgSFvL7hL
	sRCDUwdRpxu/8X4289geyFeHPfLY2HX4CzZafG4oCH5PTjVF3KwbG8zo9ju7hEIgKRHIxCo9Xq6
	T+iL7GtvxRp9il8Kn8voWrh2mCUnnXvy2BIOpBC4N51VSTsO7hQXOUDyMym/Dz3qvVvyWId7fOH
	ndlvB6p7rc41m8Z1v02Nq6KqqwPeg9DKK9SolUw1pUbE2PgIg8YQJ+rBf83G3yn8LHlPNFvBWpT
	9+tajXLG8um5Pmm+XNxyHg4k5sXQ7dZfO4zAEhAXGPzDC/jvkyVx9IAqFFzHgYmh2kGW69VI0pH
	NFCVeizl+PzrzDihzLELwQmOPYsWMsqWn7a4hzlXZl788kVkkv4RFhmccUrVZ2p8h3LtPsWS8NI
	+wnPBAjuNgRdDcHb7BhTfGjNoR//6K8UUAAz/9kGS2OmTwANUOk2bzrEQXjCWXWjKbm71brBNUE
	vA0Oo5t4/kri48Kz4XFfFQEH7QuNmb2i7nsjlmAJg99X6suQ7O08TBi7VN+AU7jMq8OQaqYGKfp
	afXB8damlL9MQM0ww3G4KI3OfsxkRoFZuHk6p29u+2Augb/4ZPzWKcT9EEnqrkfVckuT7sh2fst
	JPRMF7Y3A2RH//lWQAgUlB+lDYeQEGUA+dX9LAQ==
X-Received: by 2002:a05:600c:4f84:b0:4bc:8888:bef6 with SMTP id 5b1f17b1804b1-4bc88d50b81mr59695925e9.18.1797234717691;
        Sun, 13 Dec 2026 23:51:57 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd80859f15sm35175265e9.0.2026.12.13.23.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:51:57 -0800 (PST)
Date: Mon, 14 Dec 2026 08:51:55 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Maxwell Doose <maxwell@maxwelld.cc>, 
	Miao Tianzhong <3514767322@qq.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Aurelien Jarno <aurelien@aurel32.net>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
Message-ID: <ax-f1RXGv0M1tXHh@monoceros>
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
 <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
 <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
 <DNHJR9WACMLN.3M4CPHTUNQF8L@maxwelld.cc>
 <0e1281f9-4c58-40d3-99af-37bd49d0cf27@roeck-us.net>
 <axwUDVkSVeEq5LAk@monoceros>
 <ecccff05-fb1b-48a1-b403-d45ff8e0d9a7@roeck-us.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="itasgj2nn3tmtcsj"
Content-Disposition: inline
In-Reply-To: <ecccff05-fb1b-48a1-b403-d45ff8e0d9a7@roeck-us.net>


--itasgj2nn3tmtcsj
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
MIME-Version: 1.0

Hello Guenter,

On Fri, Dec 11, 2026 at 07:40:47AM -0800, Guenter Roeck wrote:
> On 12/11/26 07:19, Uwe Kleine-K=F6nig wrote:
> > On Thu, Dec 10, 2026 at 07:45:23PM -0800, Guenter Roeck wrote:
> > > Actually, just for fun, I asked Gemini (using neon-high) to convert
> > > the driver to an iio driver. A few minutes later I had the code below.
> > > Feel free to use it (or not) as starting point.
> > > [...]
> > > +#include <linux/i2c.h>
> > > [...]
> > > +#include <linux/mod_devicetable.h>
> >=20
> > <linux/mod_devicetable.h> is not supposed to be included here. So if you
> > pick up this driver, drop <linux/mod_devicetable.h>. <linux/i2c.h>
> > already provides you with both of_device_id and i2c_device_id.
>
> The submitted iio driver does not include mod_devicetable.h.

Yeah, "if you pick up this driver" was ment to the original patch
submitter if they pick up your prototype. Sorry if that was unclear.

Best regards
Uwe

--itasgj2nn3tmtcsj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfoBgACgkQj4D7WH0S
/k4QFAf6ApzVbu7BCAfBdiDc/X3bkBIyM2uWb/WHUG8U5JIykk2Z+EpltufshaX6
uIcD7Civ8TYEk3X/0Z5dqnWT65wkcuSX7mfVKbeJu4gWzM5bd/jgGVAeKdw0Dsgv
osg5tT+ph5gkEM82BvtQGsm172DQAHdNxEqL/llq3wFYqP16tZJ4uQI5CXmxAkWl
FC+qdPQlZTuEkwtqMEuNnmoycUQ2VfJDpuirBWblnjWxBHpLU+6GTZc0OCtK6JNz
hP5LRThwPKtKqiJMUJPm7BuyRpkVaFon1spDLQny7WW/WljPfR23ce1ZuK5iPhrn
NlfZ099eYyAYd+fqrieh1BkIjpf7dQ==
=WXSK
-----END PGP SIGNATURE-----

--itasgj2nn3tmtcsj--
