Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885564;
	b=xgdsmKJflwSX+JMNWjChRzWPepVTltpVPlTJhp70gfnYvllQ6XrQolTXjTrW5JSv2BTt
	 ToleGLwPOJgHlyseZ7WOsYHfiES75NK3rgHpWNpF7v40lfFmuH9Z+4vndA4FYlaumfai5
	 Agjqd1+mCKFV4x5QJkKrYtCttpu+gzuuU0WBDJJIK2jyspfAIyYjC0whDyrqOKURHWqUZ
	 zVtDjDfieZhSikvZQ+ULgGvNo7DGJSiwiu8wX7U3Ytwr8XFOyU3G6GUSWoXYU7X12SJAM
	 fdsZUmpTD+nun9smkl0hxiFdu3YDuAEPT9bONe/iyaeyWd809ll7ceq36eRqhUlWd4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CAdK/PUQyATD8rzDjrg9EakcDD8rJpqmzST3/zKiF9w=;
	b=TOTb+HfdRayXM2vzOoZQ0y7O2lzEU1unvsktM/dVRiZNCB6IFbZBXzzI8EBIanvE2Kpz
	 UVQpj0fMTmziKXTqYqdL0znp/tWMGGkh97yki3rYRaG9yQbmBfBhF426uwXrtSD8Q24/V
	 hyQikIZKqBV9e9Q42+pa2osNIX6tUif9e3ARVnMN0amb0/r8EorKtCPfJPP1k5RVVoJHB
	 HW9ypIQ2uDQ/Nzs60MKBU4RflIBTQgjb0xwSQrQWP+DaIihNuIhcTA7322QrhXpohKjzN
	 kEs8C0i63H2Nx366AC5gGIZJYgPMwvJiM+VXOTj4DsjGlnCksvg1bDy1ICNBXLc3v2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=chromium.org;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LYY7ZJUt;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDDF606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CDDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LYY7ZJUt
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc758830601so275982a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796885564; x=1797490364; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CAdK/PUQyATD8rzDjrg9EakcDD8rJpqmzST3/zKiF9w=;
        b=LYY7ZJUt7GZ/2idWMl/rNOTDakl87L2Vz0E2bMl5vpO1jxuBxVjTECrlFlYWYKhJrk
         pIyKi6lnRZa2/6ogrA39uZ6aRyREI+L2HE6c93JiED7BN69Ip0No+DnxQuzJ1GzT7Sk8
         iMyhA/Gy3GSyUI++4fmegJSjyrlNB7aWFcnSHOMldwcuCg070oNlCtHBX81ISS0rffj5
         xGGblHKoVBFgwAkFAwBW5HFqGpUzSEKAVTKp26pVWM1AlGmwyu+XaNAPvEb6V84o/Yvt
         b+YNl0NeN1QmEkoyyt6G8rW1RZMdOFHXQZGrBqjIZmMdzOJClJPfRm7tQ9fu9fSnDcx0
         wXOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885564; x=1797490364;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CAdK/PUQyATD8rzDjrg9EakcDD8rJpqmzST3/zKiF9w=;
        b=pLD7g/sZM6ghpZnBSTielboBW/eUyMoObOAKPUvkSyOfZzzJVKTMQOHKHDppZmU3jb
         pWFQOJFpaaXg0lHflYO5BL+T8UDiLHObxhTY7npF7+9Za3VjngCNwu+Jq6ZbyRM1Q4Pa
         YONolnHf8Upvyo6g32bDVLsbEDEj/TZw8NIPDZVDACx1e/4rHacBnrMvDy7Pg7pyeWnE
         gxSwzbc9yoqK/K2AViqqyRiLkoP5PlUO/ElKryUnwmqNiIWD6zuxEb6Q2kqf7VeTjH6K
         azOy0zl0GCITQ7wA4J4GJjz3mwM1Sii/IW2C0dsvvWyg6AixS8QXWIao71ZfHahpDLgx
         EdRg==
X-Forwarded-Encrypted: i=1; AL+hErFjP0yTvg8FpBA5LVIfP9x/wcgpJ+W8rZqm5JJhekcIkh7PegIs+L6tFyLMzsSCPHouYZbRMUP+GBnpmuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ49fHZCqNndHy4KpuPQMkr0tASJbXxPm1+uiw9Pgv+dA0Sie+
	NT9jTChUSXogeQt4vXLUqj7P/9oc7Q0ipauY1JepoX31zhrWJoCxh4gguJMnl7hf4w==
X-Gm-Gg: AZFdTZdEAsOsYFONnR7bn+23thWVNs4OmCLDEHO62jnV4QES6cPrbu+MKxNtjFePm9k
	PzlFL8btE76fgxDj8XEow5t469xl9CeSa5H92a3wNXEHjOJ8CpP+FC50mSjwseG00mIHU7S3VaY
	oFsDAKKpjV72UvoXFwSMDWjMzCOOYuGyGrjMAueQhOc6whIpKW5JWA50LV0WqvpbIxqbm1DLs5o
	4N6U1PFXAdKofF+h2ETLoSlhB4UN0e6nQ5Fh1ZrRCqdJ1lgBKmdm7+9dJcZOkS5yhamGF5Xj72N
	KArJcjo8SpzHPD74k7jKcZu3tV9e5MMB6IrlWyhtxLp05MqyT8RYRLc594Vkk0U7gGmjm4cPxP9
	x7aA3jDcCYNCDKXPQBQIt4+ysN0nji0m7XGx+1cwsrk6VrIZ6qnHSUT5l3BkwxF9KnaiW3GmULK
	IF8LqMz9B3e4tx2W654976A4Mih0k+hbVHWqnydUgqemCLdpEVLfuvGs6BzhQKz3zeYe3vJCnrs
	eu4cOc9xerildIx1Qzej6RA11q5HZhmCHS1AWhlZwyUDOnpXOkwJIWU9OyOHYjAg9pHO5XRqY+L
	fAzUfDcqsQ751/FXaS2+oWjaSv2QGfHakidsnq1znLWa6AzkRvktzuGilPkHFEGox5PMy0RVdUy
	zeULcoJTaCfnTBik+0wL79jwCy+Rr3fIJN2rCPt6LAOAvGBdC7dpKARKmjVS9hc1sgxkbH2xw4w
	Xs6KelWZeli9hNSS2h90Ey0iHOlU8GHxFY
X-Received: by 2002:a17:90b:578f:b0:3b8:6e3f:5911 with SMTP id 98e67ed59e1d1-3b86f3613demr5000813a91.10.1796885563211;
        Wed, 09 Dec 2026 22:52:43 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f92d856sm1231153a91.3.2026.12.09.22.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:52:42 -0800 (PST)
Sender: Benson Leung <bleung@google.com>
Date: Wed, 9 Dec 2026 22:52:39 -0800
From: Benson Leung <bleung@chromium.org>
To: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, shivakumarmar@google.com,
	bleung@chromium.org, bleung@kernel.org
Subject: Re: [PATCH v3] platform/chrome: cros_ec_typec: Re-register cable on
 late SOP' discovery
Message-ID: <axpMDSb2Ss80H1EF@google.com>
References: <20261210064517.2061918-1-shivakumarmar@chromium.org>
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
	protocol="application/pgp-signature"; boundary="MZTgNvYIloSxBjVp"
Content-Disposition: inline
In-Reply-To: <20261210064517.2061918-1-shivakumarmar@chromium.org>

--MZTgNvYIloSxBjVp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Shiva kumar Martalu Gachanti,

Thanks for your hard work on this!

On Thu, Dec 10, 2026 at 06:45:17AM +0000, Shiva kumar Martalu Gachanti wrot=
e:
> When the EC negotiates with docks that trigger repeated VCONN swaps
> (such as in DRP Try.SRC mode), SOP' cable discovery can be delayed.
> Currently, cros_ec_typec registers the cable sysfs object early with
> blank (0x0) identity VDOs and marks sop_prime_disc_done =3D true.
> Subsequent SOP' discovery notifications are then ignored, leaving the
> cable identity VDOs blank and core cable descriptor properties (active,
> pd_revision, and plug type) stale.
>=20
> On systems such as Brya/Redrix connected to a Thunderbolt 4 dock with an
> e-marked cable, this blank cable identity causes userspace (typecd) to
> reject USB4 mode entry and fall back to DP Alt Mode. Simply calling
> typec_cable_set_identity() is insufficient because the cable's active
> state, pd_revision, plug_type, and plug alternate modes are all set
> during registration and must be updated cleanly as well.
>=20
> Update cros_typec_handle_status() and cros_typec_handle_sop_prime_disc()
> to re-evaluate SOP' discovery when a placeholder cable with zero
> id_header is present:
> 1. Allow cros_typec_handle_status() to re-invoke SOP' discovery if the
>    registered cable still has a zero id_header.
> 2. Keep the existing placeholder cable if valid identity VDOs are still
>    unavailable on a subsequent check.
> 3. Once valid SOP' identity VDOs arrive, tear down the placeholder cable
>    (along with its plug and altmodes) via cros_typec_remove_cable()
>    before parsing the new identity and re-registering the cable cleanly.
>=20
> Fixes: 8b46a212ad11 ("platform/chrome: cros_ec_typec: Register cable")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>

Tested-by: Benson Leung <bleung@chromium.org>
Reviewed-by: Benson Leung <bleung@chromium.org>

Thanks!
Benson=20

--MZTgNvYIloSxBjVp
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxpMNwAKCRBzbaomhzOw
woSJAP9ND2GiM57pNFSbbDK1qER/Y/ElmX0AazzmGBIOznWvEQEAwGQ20ytDjHvW
OP7G0Lw64uQ6MQS9Az39sb8v4zMYjAM=
=tmdv
-----END PGP SIGNATURE-----

--MZTgNvYIloSxBjVp--
