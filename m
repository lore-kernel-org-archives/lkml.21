Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796463723;
	b=5o+Vug8uN/GFFl6j4ZXP83bXOicQeVMejd6XnyiVPEB89+KsJ+4jjTARZTmDRl+nXZj5
	 rbF982nrTgU2IMId6qtYTsnDKG20sl/cxJ3Bc3WNNv5KylVvtfU9fSS/Wx8V463uq39LM
	 flnhU4EgjF+eb7uXvWTCQKmjTEbhPBtX4gt2Ow9HlT/XVCnB3bxQJLCw4Os2p4kla4SpN
	 6wb8S8Nw/f6/oVZqYJNQ3fYaN7S3b7nsQJ1Oqpj4hRMtTTlgujvkRnYZ8WKcG6gcmXJvZ
	 xMujd3zJQOLC7L7fwlRoDPkNhB9wK/uK9rlzAb+NobR4/yXeOlFxef5H/OwKIXsiaSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796463723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KSeGWcK0k0dZLna+R6T/Z23TcS9TZHRtOwJOXSVIMaA=;
	b=DLvk1Ct68KBROqIgDna+illQVqBwVZspmDdieymGHiC1YigmftQxY+I6gLfDJJmmBkrE
	 rrLQ4/DqMIsXdyUPPVFvQWyb3GV6PMNMHXJPUOuwolzbgJpTw0iA2Hs6oSkxy5uGQKHFX
	 edpP/v4ARZv7s0NNQFu61CqKBgSD9pEvzIPHjCiV4rfMVYEz1s7+Z1/rNf6U1BakdLYEr
	 exRz0iFZTkNG8Z2UVseS8M+DcsDAVtRZL0e1B6gz/KGj+ONfgtvhde3T/+3w2mqKD7MgD
	 t3+S1kSsgQc/7BtrrVbPiVeHMaW0lzSU8izhGdRBeUDFI+yX8nfj4p6H9Es+668EPUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A0yoMfdy;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EC6606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 09:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6EC6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A0yoMfdy
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so10448525e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 01:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796463721; x=1797068521; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KSeGWcK0k0dZLna+R6T/Z23TcS9TZHRtOwJOXSVIMaA=;
        b=A0yoMfdyxLXcdnlWGPl39pJ0PrFAdkp25oHiPaKp7zWyd853W0p8Y0ammFXBTo3uPN
         RLxAkkjfwdUJhT5Q50XXDpjEmMKyz8tao9iIw3/kcSkTABhQwUbVzEAB8Frck3Tq3X80
         utO5TJ/5eM5MoYVAyOCDL/ZWMax7hb1C9QfMaGa2HZaOeJDNWUigdnoBL1dJurvOAiSR
         0+/1gbJjddhwkDi0OQ3pRuLrh27rGayp6bcs3NMWFD+RsHgBaXLwEe0bwIcKK6r5qPYm
         6xo/30o+8tqs/uyKTRvp4dTPk1IRWEHeBuCDVHgHYuI6iITE/jOZJYs2ciOIxtC1obzv
         YoTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796463721; x=1797068521;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSeGWcK0k0dZLna+R6T/Z23TcS9TZHRtOwJOXSVIMaA=;
        b=MVIQXP9NWLeswW7DpMMtEsnFw2UkKXsK5YAMs+m9755V1uLlH4rxqwBBCW59InvCRr
         a91syeoktEkvkzX/ufBDX3RmRJ6vr2Nz1kjw2MZ14VkhYJOl4GN4HNgPloIUbBq8U32f
         nNykAcG0r4tFPorWKV2BcPHrwWdlLVrmuYGDx2ARFFR8aooxArcYCT1AetERkvrYEqVu
         +b4H9gg7lD5xTKeVcJN2fHA2aIowxdZRE2k5QxvLfSTMzafYNO3w8wwXylCEKsu7JIOE
         0/knsIBSvuvPYlDlkp5k0O4F4UT510vG625CNWpSt0LVp1BZO/Q7BNput3Zoe3YYS/49
         YQ5Q==
X-Forwarded-Encrypted: i=1; AL+hErELeIdCyBKs4QBt6Fccb5QawKzakhzxwNhQr/kj9RD+nC6L1YblgY1UHLHXARn+WJ7HL6rpQ5VvdVtXAk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TLrvn74Q2XOFb4GnQmVNKXy1cI6FBwv4wYrUK46kVxyePjGLD
	bh7iYz4U4+9wpSWhjY7jUu7HHWOEFFYtUXpVKLPv2aNMOvjXszvSLyHDvm1IcX/reYk=
X-Gm-Gg: AZFdTZdqoGMBxragDOVfn2b3mufUhcRFkrYWzZwDCxtYexRyPpl1D0Kk332OMDls/60
	OxIqIWqTaWtj0cewPTK7Bi6vs24FLwW2sF4qC7X3cKXVBP6zToKz85wbkDr4xLnebELFXFLLG7/
	m6ElNLDq6c9yIcTAnrrIrCoBKtNaG0EJwCBYZZa1qIGN7b59aA0YvBv1E3q9zEXrhsHpVGuj8zJ
	fG1g0m2duQz/b7CXUsl0jIDMnjbYHzDjHFNN5beY8zCX+sBr3quj/0YimO3GVblLlA6sarAFWVN
	Tq6Kr8BjNcDQUBpeYM+aQ5YhZTKZKlCPLEb+vDjBfkOilsuq4XuBLdOUmqzaZ+YFzjgxASfzn52
	PMQmasTAlbpUuz9E8n7M23zS1LsAAcqAtAdVkxyZVjjS+h7Y5k3eF5fzoKeE4Ab4hJaoj5hB2Xt
	DiLAb8wIgSpdc7UBylxQrJBM7TW2WYDkq1ctJ0D3IyzacKZXRG+dGvCncpmoH2uCm1QW5y+0AQ6
	9KrlMeo87rnTMZUVWKo1V/FZxGxGxNmYGvoT/UGYWs8EXLrfLTdjMggmmL699Vd3crubvRRXjkp
	5s/vyu6y/l5JWfD5VD67srmbzDfgP7Gz
X-Received: by 2002:a05:600c:8b64:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bbeb89563bmr85942775e9.16.1796463721328;
        Sat, 05 Dec 2026 01:42:01 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbf17ee1fbsm26755905e9.4.2026.12.05.01.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:42:00 -0800 (PST)
Date: Sat, 5 Dec 2026 10:41:58 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: NanamiKite <nanami@yosoro.hk>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v1 2/2] iio: imu: Add driver for QST QMI8658C
Message-ID: <axPbj0CCDLDbnZ5Z@monoceros>
References: <20261204085504.184447-1-nanami@yosoro.hk>
 <tencent_9200994207A2F601959504D19340EC540707@qq.com>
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
	protocol="application/pgp-signature"; boundary="fjs6tejx4dihn2g6"
Content-Disposition: inline
In-Reply-To: <tencent_9200994207A2F601959504D19340EC540707@qq.com>


--fjs6tejx4dihn2g6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [RFC PATCH v1 2/2] iio: imu: Add driver for QST QMI8658C
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 04:55:04PM +0800, NanamiKite wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> already provides i2c_device_id and of_device_id, so there
is no need to include <linux/mod_devicetable.h> (which pulls in a lot
more *_device_id and thus introduces many unneeded build dependencies).

I'm working on removing <linux/mod_devicetable.h>, so it also helps me
if you don't add another user.

> +static const struct i2c_device_id qmi8658_id[] = {
> +	{ "qmi8658c" },

Please use a named initializer, i.e.

	{ .name = "qmi8658c" },

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(i2c, qmi8658_id);

Best regards
Uwe

--fjs6tejx4dihn2g6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsT3EEACgkQj4D7WH0S
/k4/ngf/dilSQTYbKjksuA7XkgqDpDoITPdch0CSJbt4rLVqAUXW+kq+00oq13hk
4JUXB+fZqbgI0jcClhC0aXTMYoK26+nLEsJa5PwwWlERbuel4vHajcUhzfUEfjKh
LBZP1m7EIMEro9E3R3+w0YjkqjtKdSNOdeEtXLg7DMfxIFdoVdJsWDpbfPplEaeL
YnDQsu5KzCFbZCeMvyx9IvKppNy62mS+Ub2rfRdh+OcRINfrRz/jlOszhbxghKlM
925yskXmJ7RTZVPiP8rZe0UALnTIYua8oF0p7ff+MKoXDUAH+o9R6sHKnoUGQeJQ
YfzBmpNtwiJagQmSOpzgt9J878wOxA==
=pRju
-----END PGP SIGNATURE-----

--fjs6tejx4dihn2g6--
