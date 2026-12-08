Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753353;
	b=vnjj6+79KkhOcGbbfYictCVqOdmZvsJ/wDU4QObRpmrCtrA1WeSXk9I83jaSJVyf009D
	 83asj17kj69Ncblny/1j5k1UYIqQHwQeqsT4z8/JralvhqzEoUhb4bn/JMyZZQEvR9wac
	 C+KlkEvji/sTFE4DYFGBk29IbjpEP1FDOZn7KwdCWTFmcXmbZJ5jcXph8ZCv+eBGIKvp6
	 ob9A9BQxsu6GyciE9EiLgCCinmI8pGpIPDCsj+rUTIMGx6BowOXV9CC4sf1ASrw0rpud3
	 3FtGYj9DlEM+FsF16bXMRFgSu6d03JI+YGCnpKem9hogeQXA9S2+SQWb6EStgZZnRQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uLwkAfN4RREdrknCiZ93D48D1lMNUJbFSocx99DZ65s=;
	b=G81x8wUmKEjYL4xE8iClOgy/JB2OlpZaH9wTRX+pzR8z1Gb+Aa2lhxA9GB5mTYzcsbii
	 vruKJGi2bfqyWrMOJYO8phgU4wu91st6WbQ7N0Kslc2unf9XTJRPGh3+lMMVuXEES+91J
	 senknzSnstjn1lsAWDUvhr2oAO5hw01mFP0thW3a1ZnCT5MLBE3yG3ekNxjDE83lFcqCK
	 qMNFqLj5nQMsuYZ8QBHj/JprqcrqfzerN1sVORq88ghd9YWBqcMElcZ9kHQiL/7cOwWLA
	 obYaEw34h+WYt49BaYs1ULrXlhiht5jWcj2tdSDdw65CxaW/4LwciT+7804vZ+XqPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="LBnU/1R3";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDDF606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCDDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LBnU/1R3
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dee593f18so108378f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796753351; x=1797358151; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uLwkAfN4RREdrknCiZ93D48D1lMNUJbFSocx99DZ65s=;
        b=LBnU/1R3ZPZWnRZNbfMKWkaYR0uRXWZ97QjFKIKcA3hcJYxAYIT6Uedbx/56M+cFOK
         0SYFID1/SHTGnWhMBtxXJnE/A8IBvph663GclKqfGv++r1z5dpFJTSCi0Pn1fne9M5hX
         QN4LaakVJF7xnkt+NqKstGo0G08dZSxDQZAJMkFrz9HaFgCsMakr60N/V+x3egOjmjt3
         oJRlIzWoPdy/2YHP/tIRJZIXgyRJy86ItuAf+j66GdFHr1FN8ezm9q6h6OWlueFBABs8
         nULcqdwAPjLq11r0uhTSeIICFYZLgtAXrtQn4++Hyyo7J6iqfy1aaPj+RmsF/gPxccSS
         6ASw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753351; x=1797358151;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uLwkAfN4RREdrknCiZ93D48D1lMNUJbFSocx99DZ65s=;
        b=CXUFGfRrricBF7Gs5axA1lS5C7r3OVtPZpjT/ST4DqUvR04xlYnjVTiB8+tTqI1BYR
         aDLOO77Gkt+2svPAl4LgCQKPYMobnMKH+oH+99A/DvGx5mZ53/KMqd0Jk2JEcEeim7dl
         E7ewV534sING3kJK9z1zdAg1nMPK2BHrU0KVnWpgAJisnuVYDsopiM/s0vmf3d0GCKke
         8EdFlj60scSXfOQ5vO664U1kSoXH8dM0wZG/UeBqbU1ywWuU9sasj1UwHOJQpxt/AuUd
         AXIGjBtpUpkOO6U5XM096xb7K7/7Gl17jrPaS8nzI9nQ2tKstv3QNMm+1uPXjtwP86gC
         v2TA==
X-Forwarded-Encrypted: i=1; AL+hErGFodMiUHqT3E8VSx1gkypbKcPnoN2oRP1yua8RmeMI5Gj9fdoRZmtW30MnrFV8UC5fMHdAcyfNyzVipek=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5nrOOukBquwW/FuB73uvpPC5BThLccKGxR4IQi9d32cAN2cg1
	cRadEBHAf176q1DBCUBR7LLizuzuO0vUEjI8sDxBhkupJk6xkAiknTouvhA0wbhdDBU=
X-Gm-Gg: AZFdTZeoLEw+9ZJ/jjAwycI667UJdzyxEKO9bJXuvv2cgSIS7BaQPHptQmSy6QWp+4B
	imFdjR11pKOfu13r8GU12FcpcngLIyS/Vk7S/x5N7sM/3cNuzfXHE8tDrlVf8Hq9MBUaEvOq4Eb
	Omx+xL0mxCRzewhQlopUGdIc7hZJfZ7MpiefBezpqQ3OFkDEy8tlXzabp3m3+k8coxy4h/jbtzV
	fEd3hS3O+yaMM8aZOT1xlB8oSKi1OorDiJ7dxnbH+jXcjWASzwBFfLwSbFwYt0/frV2xZIQibz9
	evOuzd5NIC3o6TKzPM5JYXo1nvw88fc04HGPBAwFRfCNCqCVoS0vSdhtqkWmr7KNNnowHR6xL5u
	oyhnJgBj6tWZMFwSiMp8NRvCzsQHrJdXD1kATnjkIuSFgPJtY92FJIFbGzx/b48KdpjY7GfEfKr
	aHBh/SKn1OLeULeBn0A0/yN1OS1TSTwKmd0tXL1VImaxgMZgblTiVNEiwo1ACYdPNO9hcbsiuet
	ai7F1ogPR19jIfDar0B4M0aSCKHMI631FFy1TK3Z4qCZUz6n2WHsxYf+vdeSk9HbrNIvLLtwXV5
	LZUlvwhJ/PerwWCzb+Ab2tkqU4zffxLyfq1BxT2gD4UHV6sgrzyix4g=
X-Received: by 2002:a05:600c:3f0d:b0:4bb:76f6:d23a with SMTP id 5b1f17b1804b1-4bc0ed3d1b5mr2615025e9.21.1796753351096;
        Tue, 08 Dec 2026 10:09:11 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc0eca7d13sm3110875e9.8.2026.12.08.10.09.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:09:10 -0800 (PST)
Date: Tue, 8 Dec 2026 19:09:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Douglas Anderson <dianders@chromium.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Lucas Wei <lucaswei@google.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Joonwon Kang <joonwonkang@google.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Subhash Jadavani <sjadavani@google.com>, 
	Peter Griffin <peter.griffin@linaro.org>, =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Kees Cook <kees@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v3 0/4] mailbox: Improve the mbox core then introduce the
 goog-mba driver
Message-ID: <axhGlm0Ju-qFYsfm@monoceros>
References: <20261207221902.1761867-1-dianders@chromium.org>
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
	protocol="application/pgp-signature"; boundary="u373kyqiogp3jmtj"
Content-Disposition: inline
In-Reply-To: <20261207221902.1761867-1-dianders@chromium.org>


--u373kyqiogp3jmtj
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 0/4] mailbox: Improve the mbox core then introduce the
 goog-mba driver
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 02:17:55PM -0800, Douglas Anderson wrote:
> - Remove unused headers/macros, add direct includes, drop double blank
>   line, use unsigned loop counters, and rename platform_driver to
>   goog_mba_driver (Jassi).

I guess due to "add direct includes" the driver grew an include of
<linux/mod_devicetable.h> in patch #4. That is wrong, please drop that
again. If you want full IWYU only include <linux/device-id/of.h>
instead. But IMHO better rely on <linux/platform_device.h> to provide
of_device_id and just drop <linux/mod_devicetable.h>.

<linux/mod_devicetable.h> is a dependency hog and I work on deleting
it.

Best regards
Uwe

--u373kyqiogp3jmtj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsYR8AACgkQj4D7WH0S
/k7s3AgAt81JPq8V7E5VAX6lKmUxK9/UWJZHhq2d5+JgVgxfjP8gHtkopF7epleh
qzJ4ODeyuRqv5NLBbAXSRQ6Lu7EPHFRGvBw53RTexqvpSNkecoQG9OSa5tnklIHW
YoXs+KhtBUt5Z/bFGSfwiURj8ASPA53MW6fAZYX3qjTHH2AWbyQ3AQZwLV4vch9Q
KYuPqKRyfpvDCvnw8mQiM2sgvgH7ML270RyPMXj8uyuAEM3f/gKz0fDh+33kiGRk
udc9YAfHcJc/chvQ/cVqnBjp/FlSKifzJeQGHtHRpnCxC9KMsANgfBpQF4xpT1UW
BotxuTTh6P/ih2egJgQF43iXZ5UWqw==
=ZVAE
-----END PGP SIGNATURE-----

--u373kyqiogp3jmtj--
