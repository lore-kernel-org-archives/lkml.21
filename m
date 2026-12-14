Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280719;
	b=1PDY0tvy+ibCGEDrvdBF/Mlnvbbq8qsItcj7OTmlBJTjEPF0XDe8X1JE7WFMk0qH7Yzw
	 dNXteBekXRSzKOjhd7SZfjcNw63PzBJe0XgqWJbS/+kVVpxXXpS4tNz/g55us7fXH/sHH
	 FCDClu0c2z70CPQunEjD5CIGRSB1ewr7pvOIlqyeIJRs+h1bTVByn8s2JuH8HlQs/j/qh
	 wRSXHPDxYxRH01uzxJxiGQYgEr8butL1r5fKDu1O9BxpzIGR3xJW4l+IaDaql6qfcY/7b
	 DQNjjeurltM8tPHl2b2ezqKL+jF0SFfnTKpP5Uv/QGnZs2vg6OyTkTPw+vj1D1tzgSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UW/njZVu46DIxKTwbHlvj2nfQ6I/QD2NkZMkikLuUVs=;
	b=gfPQlGYGbk3jhqNLLYPHNSsPRn7SZsM4DNAG1N6boGBnuN1LHBzNbtJMqaf1TyfNZ2h3
	 B4c5VGi+yX8SnHCDNM+BwgkqXj/iTS3ychJRHnvptTtr01Ug5b/oJWc8Z6jd8hEYGV9T1
	 Id373bgs9CHurFg45dvmC07IVYjEwlzPBinr/evs6TUY/tuPrJTClBajCJvT6E3MpDKmu
	 49HIRqvHcXh3XMTXeVa+96TEuk3DfYD1ECrBvM5RMr35G0OHwWFz9RjJD1edllIGpNiOn
	 jA5V4K243xIR+a6ghumDcszct8lFkxhJ9I/SYv3uj7LW9UG5C9eau+0QHkkNL86Fhiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eP9hFpcD;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DD0606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eP9hFpcD
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so530095e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280717; x=1797885517; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UW/njZVu46DIxKTwbHlvj2nfQ6I/QD2NkZMkikLuUVs=;
        b=eP9hFpcD31NcAlJSTorEVIvOOZslNLt3Koc08Vtuycld8yjp7ih1taKzjWa8oMNLH6
         Aydpgd0YSEDAT9PUnmXYkbXHbhmJkA72bTpG6ULN5jwrm+YMEpknS0w5Wm9dIg0/a9b7
         xVaVHG/ZvzcZj8iQyZaD7ANzePbkesW+jV8wEDAzmyVbvXPKekhN8d9cikkJiWmVC8Kz
         gPRzGN0f1iFy0oogGVLs38Z+Xdip69p1h4BkEStMYlrtke3/wAnad2YbVf43VK6MdY1q
         lOMOPBywoW4LtG1mIceY2bS10Z6UEwidf9/5Xay1FrqFAiipnyBRxBRJex8NRAhi/bCX
         Ma5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280717; x=1797885517;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UW/njZVu46DIxKTwbHlvj2nfQ6I/QD2NkZMkikLuUVs=;
        b=wpM/0BEtbGqKd+rpAqNUohe2sV8fT8ZP8pqWLG3UtwCXbB5OOCPKrJPutCQIW4OXQ2
         BlPBnMEuPtcQqriRis3+sqB/aw1Gd/NeKpitSn+V4pBoYhzKYFHaGjE45ESt/p1HKiAF
         2BDqi5cnsxk0pfs8OIAtHvp6vCV4L6b2GtqEK+Qt/OnMVO0nKWCPDHXEXe/JbpH75yyH
         6JEIhUo3OdJ7Q4iyECJdIdKgfroNvI9sBUFbGbiqWDdH0kaulLo+hgZ1DnPu57sT/4s8
         KRmVw+R41sVmi7jyyOWOePqFI8GvKYDm+GGp82AaWUI5oW/Zl/dJk5o9t0Pj0lVJ8RpC
         nBsg==
X-Forwarded-Encrypted: i=1; AL+hErFX4K8e5Uus2omAC9w1RDPr9ByIyEE/rMj/mI9utKsU5/ROH4tDMUAbm+CEhldVddcxYZJ7gQeGxVQ2lbI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oDAHDo5AvfEYVlf6hl0LSnE26RIVZrPfdgETHRRmD6WKCi9mK
	t8a13Yn8xnvDesuPMwUVxHppVrTAnT1LKCJyRE/l4O9OztN2r7XJRSNZ/dBD92h/HpI=
X-Gm-Gg: AZFdTZeyTdltxF5B2geXt1prlo/8Gq7zTrOz9IWbH8a3JW6PGgxyr+IM4bX8qHdhs9B
	0TR3rkQvdUteUYbbrgmtBKR+y/g0SDCz9sqnyHKsQ87U8uK6XREWrfItjVCDAHiJj4mXMfINmhS
	W0vTzPcWUV0t3iNtSIMXGfZwRikgRokKZmZRIvWwBpI2gkujbM+zPQET4ezHGy8QS1+tDttvFAd
	m6QryEea4rPxvDLjAlzJc5+UHOXFpFmVVSx3bPndRcU5KPEY0LuVN5g50OTRlGgLslkdxTbHlB8
	pPqPtbr/P22Hn7+WwWXFBDqDzlbWRhTtxQsW/lIDAJTTiHNWO6u7xllVo3+6DeFothrWWKXxDwo
	MfIwPORLqTM3QxAtZQHRohKZynsh+ysfjbJx5uONPWyKEvnWS1qX17linhAn3Sb7ZgdY+O0rN/Y
	w40VId4FxMqREFMe4CFnYYC8HEzmMo2Z1AML90nb7aV0jbm1Mv4P8D2ELQIzUBfwEZpshpFiALv
	LR9xrkFCmYOnshpIxppEY/Q+8bsOTt+V4IFfQN0aGNtJ3oPpBxmAJ5mUHORlPOhJ3NY+Vrji+yE
	3gjuJvwUUqaKlBgd0zTwFwSLJo33EpRr7RhOxT736LyRx3fmIQc0LtE=
X-Received: by 2002:a05:600c:620a:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bc36878633mr129091945e9.11.1797280717468;
        Mon, 14 Dec 2026 12:38:37 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc393c6576sm100244185e9.0.2026.12.14.12.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:38:35 -0800 (PST)
Date: Mon, 14 Dec 2026 21:38:32 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Luis Felipe =?utf-8?Q?Dom=C3=ADnguez?= Vega <ldominguezvega@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, Guenter Roeck <linux@roeck-us.net>, 
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/2] hwmon: Add Bitland EC fan driver for Lenovo
 ThinkBook 16p Gen 2
Message-ID: <ayBTBmvj9kaD476z@monoceros>
References: <20261213145730.1770845-1-ldominguezvega@gmail.com>
 <cover.1797215076.git.ldominguezvega@gmail.com>
 <148ea82940cfbdbedb064eb32b60956c75c26bcb.1797215076.git.ldominguezvega@gmail.com>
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
	protocol="application/pgp-signature"; boundary="2mgnnbza62ay37vn"
Content-Disposition: inline
In-Reply-To: <148ea82940cfbdbedb064eb32b60956c75c26bcb.1797215076.git.ldominguezvega@gmail.com>


--2mgnnbza62ay37vn
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/2] hwmon: Add Bitland EC fan driver for Lenovo
 ThinkBook 16p Gen 2
MIME-Version: 1.0

Hello,

On Sun, Dec 13, 2026 at 11:25:21PM -0300, Luis Felipe Dom=EDnguez Vega wrot=
e:
> +#include <linux/array_size.h>
> +#include <linux/auxiliary_bus.h>
> +#include <linux/cleanup.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/errno.h>
> +#include <linux/hwmon.h>
> +#include <linux/minmax.h>
> +#include <linux/mod_devicetable.h>

auxiliary_device_id is already provided by <linux/auxiliary_bus.h> and
<linux/mod_devicetable.h> adds several *_device_id more that result in
unneeded build dependencies. So please drop <linux/mod_devicetable.h>.

Best regards
Uwe

--2mgnnbza62ay37vn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgU8UACgkQj4D7WH0S
/k73VQgAlhoOpoOxIqythogyGI+KhmXRypkBHXvZQZcOb/sm0nKhiCZeNP3nkDou
KhZrDp3mEs+95hlMgYLC2w8KQLlr+RvYzInZDBvCkzJD2FUUujLTQlJcJFlhlOVV
QBBjr6asvojz3qhXTdbaN6PgLm6K2yU4Z2UchMUtCSskBWPsYztMo6Piabrn1Ffb
0zN8dZTPbJTZCcjlbgriOM2LTsK/8/x8cHXF63QLALTcradTo3UBfRAJY0Y9eg63
rbkUwOLPf/AL9td5H7YwLu0dXNqTAIa/RKfapzJ8qkCz0NR3xdDcGNP0MmCuvG81
cMuPzrYDeLOEo48yvL2HotzAIckjWA==
=ZCBN
-----END PGP SIGNATURE-----

--2mgnnbza62ay37vn--
