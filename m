Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846241;
	b=dsYDTz45DRzYqug8yGMBkzvg9dE9FOfl3Uo8G1sPJB2SH9GyX4fkNkmn1sQt20V8Cp5y
	 7IlXD25fcc6dYNdTBBk2rXNIyRpR/FudRL3opQF+W0oIYaVRT45GSF9fzEplMbtFL/XLb
	 SPQKyI+EGL6Qlm9IVrnCBYiPtPWuRgEbogE5GBKnfS3TDk/7i2FZKbaoPZoGa0l98wYQE
	 FWdY5O+2x22JSiqpDny09SA2XoHUQl/tAIpFkFitx6uPppjqW5TeECNNZjAnZ0140KVTL
	 iC3Vshjd6n4fEPaIgA0kG7ix8ejewPlhLJdKsq2jt9qOFoHvdwUpNQixFslD0QcgfxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zRJm5SNUhk2ALLZvaD0m1JHIQHp5tQde3twY0hXj8Xs=;
	b=3r5RQBIJ6Q1NtYp/dOGyCvRKCLXnMj5VA1KzvuK2NoagRKwpM8InamXb0/vftd49MixR
	 o8JmM9ynTo/lQYsTEB8x1Xb8/vNfaIXj9Yk8HASqtmTIM4bEf9M1zye0SLHqRe9RytSeT
	 wbWMCPY1FVQH2TCPw+eQLFyM4cqm7RR9Z72sj7DxhM+IqTUrhVVR5U33M4T9+WPyRG7Ed
	 tEvobNKqh891iuKuaxm4L/DEXIIcWF5UDVYErpXYMcSQnimCr3/wjmZC5gYIdeF0tab4A
	 3gHlqvRsYRzrR4wS2LHHgdax8Uf79iuQ52bFbFkAkgIhDOA5dH7//t0NJqZSVvHaVnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AJa7DusE;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC745606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC745606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AJa7DusE
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so6842175e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796846239; x=1797451039; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zRJm5SNUhk2ALLZvaD0m1JHIQHp5tQde3twY0hXj8Xs=;
        b=AJa7DusEajj9i7H9G/wrdMYlkJcbBG99Hw0v+E5A7PNpijIO8gOOi03dMt2GDjMLDo
         SCbP7bTagAc8fAUa3nxURFeSgLw9bVsN85wmvRq+AcoZGgwnkqjtH+sQFyEnz9FuEM97
         Ve9Z+6YvkBRRTqvIcTuVE60YQZeaK1aOxXUszOCJHUwhkExsoydToBG/MlXJeuMrF93j
         8umgOvsVeuiVgB+GMzjUTuFOCkE2ASPZMw41SVD4tZh49EQMd8JLTkoF8VvHhzqiUnIZ
         EOv7V6tW6QmtcJtHjeXVvXAmnD3TF5opQ51lxsBsOCOcfcglD0AAJKgciHRUZXddzaIu
         DM5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846239; x=1797451039;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zRJm5SNUhk2ALLZvaD0m1JHIQHp5tQde3twY0hXj8Xs=;
        b=FROriaea1Td2JtXds/xem25cm2UjYrp/H5d9EVsqx1xbDDXhz982iEfadQ3j7J9kDM
         h2gJQeBghF3hpwKoAjTX4/0gJ/Ry3i978BSdFz0ECylojhgW61tA+hTPzra2/z0RJUS7
         2+k+xcbOXyVaGc4T3OE/VUB+I5qMNvQQLw70J+mWmaxSpLGEXBXSo0WtaLVNM49nrXxb
         uVix+wxHEF/pGkiZS1178yG5vAdkHwlhJYP1REyrITGxBRRD/MRE+3vG2BjMYcpnshXH
         7CCUQCw3NMzbO5frWcq0cBZsArWfMMSJB/9tfDd4nLBXbjE3AHXFrcsaUUrhtrAEXhYH
         TlXg==
X-Forwarded-Encrypted: i=1; AL+hErHZdVK2FfNF85IzpaXuwc/pqfRh54a3Ail8bT+S5KZetaVSkSaW1/oX9f46QoByDdAkN3gzeS4Uybgda7c=@vger.kernel.org
X-Gm-Message-State: APuU4Z85/fx6vWs98QZGVfzWqtDQGnVdddtNmOiGcJ9b0nze2iMfy93p
	ysPd0rRsrBPHWx4nZYYxoM4HsRmAh9Wh5lpSXxicjxIYb7w9SyEFSKQaTTvTRAUwYh8=
X-Gm-Gg: AZFdTZeO0IGbGQWdPOqYB3DR9RTNf51IUqYgexJ4bEPfoQoms/p4Ain5VF4fJppVcoo
	ckhWXoVKHVezmBiGBhxigfDe8ld9OOLXDkwbcFzn7UV42XQoYSTnrGehrv9LWemjBQEoxuObMN1
	3lNpzy3rffd+XBJTBydrF1IzLnjS03Qo6BY1gLQzPdzjODD4ooNBKd13lO74/cmEIiT4oNMe+KI
	eqIBnWEqDpUdZrnkYIaPvg7rrK7HsIxrKPtgBX+t2ixtZO6QG6djF1tb7LaMhj+haIBWHbDGTbW
	PSvBSxtz2xEIhHwihkRYAm8fl7caOVIJ76XuVaXVfCz1/ZVgl8U1kygyPepeun2JGqVMtg+Wjzv
	VI8JVg/dzXIJ9SFmas2GkHSTARd1mRjAoqmkQgHkPGgtQwSMgHLFCz3bZuBiZ3h01p0hrxn0hKw
	OyBHdEZN04r9enwbATYcO4eD4mWbiq8qI8GixJCgwnEcaR4XtIKWpfYjybUV6ZxZmjj1hJRu26w
	xXXoSH6ofV8HNPMnYZnu0XKJKWme3zZ4EX1WtWEHqFOPpvkD5DC/9Bp75Loe2YtHZz9lPTGyPai
	8xwZKx+hutD1Lku2zUx0SQtBKNQmt//q
X-Received: by 2002:a05:600c:4f4e:b0:4a2:a9:ed5a with SMTP id 5b1f17b1804b1-4bc0ed12526mr80981815e9.8.1796846239357;
        Wed, 09 Dec 2026 11:57:19 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e02a338d12sm8198839f8f.56.2026.12.09.11.57.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:57:18 -0800 (PST)
Date: Wed, 9 Dec 2026 20:57:16 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Petr =?utf-8?Q?=C5=A0tetiar?= <ynezz@true.cz>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Petr =?utf-8?Q?=C5=A0tetiar?= <petr.stetiar@prplfoundation.org>
Subject: Re: [PATCH 2/2] iio: pressure: add driver for InvenSense ICP-20100
Message-ID: <axmyIM96pUjpxp6i@monoceros>
References: <20261209165318.3819642-1-ynezz@true.cz>
 <20261209165318.3819642-3-ynezz@true.cz>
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
	protocol="application/pgp-signature"; boundary="3b54tjgun6qdocpx"
Content-Disposition: inline
In-Reply-To: <20261209165318.3819642-3-ynezz@true.cz>


--3b54tjgun6qdocpx
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 2/2] iio: pressure: add driver for InvenSense ICP-20100
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 05:53:18PM +0100, Petr =C5=A0tetiar wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> already provides i2c_device_id and of_device_id, so there
is no need to also include <linux/mod_devicetable.h>. The latter pulls
in a bunch of (here unneeded) other *_device_id so it actively hurts.
Further I want to remove <linux/mod_devicetable.h> so by not adding new
users you also help me.

Best regards
Uwe

--3b54tjgun6qdocpx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZspgACgkQj4D7WH0S
/k4vOwgAlxYfsaPkwPm8n7TxIgdV7dZ9gJO499qcQN+k4Rdiy484c5JaCvu7YPTG
44ItG1GLxwGn8N+d5a5Tk+B0E1iFQqv5uqDgQ/AK0r5CchPy4p6jg6tSn2RV++82
vo1+T9R0dYxkSHUG/NAawEdZWJR5MUwm3L4TwqnbRfGd1cICZJkNrji82Yr6DOaO
JlAVarZ42QoWF5GKIxPNx4ccQW84HyhDPBM+qez3Kfr+/UMeOxrOaVkdNsec52Zu
fQpB5tomFvIMTXgpvkRWU48DpvQK3Tqw/svpw4i2dJLecyVgdQuYP3SiT6UOz+Ix
Jm02OfvxyORNg2qjcvfrkMUrbXK66A==
=PmW1
-----END PGP SIGNATURE-----

--3b54tjgun6qdocpx--
