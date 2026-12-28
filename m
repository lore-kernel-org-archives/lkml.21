Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450375;
	b=MAV9EpvlQIXZ5xhKX1ZE2RC3ZJpVhboxwtS4MM+7MOxVRGoaN07FxKx2K2heDkgyG9ED
	 rLoHctWe3eC2glmbZQH0Ls0zpbEZPTzlTGMb37c0kycyv4QPgrnuMOYIHY8KkrgdPPIsK
	 nkyN2MioxeRXpmClFsrtOF+Gvj23BKkbaAyyHZeVQymixwlTQO+9mGP3xZT0MzWEpTifv
	 c7F8u3bheYgwmM8IzTSBwL5iUrDlxoTjlCK1v/bTyYb129IFVA/K2xZaxii7Uh8MAFdqT
	 EPr9/EwlVKjMoaJDfQd4juimZvW+VpZ/A5EWuYQ+vT1qx65uf+tMNiSUbpKYBkmScQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=h2tZogjT6LRz3vOZNE18H5MpjyIej8/BTrloUfjQ3Sg=;
	b=CuaHH3a68E6Da0A03bO0tRPH97biAv2KnFZNI/bA/v3GJYxseAoNAWPqAqbFnDC1lv3L
	 JrbQgCqxAu6xRsmfM16RU4VaD4GnBuihfVHwyjgm1O9UHgna98uC7xFm2PE3r1BLtAeXE
	 19MBCgvvDkLw03FG3d5s1D6/Ts9Yq3rph8KYLlyIxRsCQdurhtBgrIa9uT4ZQEGVPv7yj
	 RkeJXVqidstZd7ovtgkCsZ8QU44TJbpZOxQDsVPoR1HBctK4joOSrbAHa/rW0J4Ce/sXH
	 zQGNl7jwF2MHQnkhLN+KgXkPLc5vcN9RSPPSNel3xFsEy+dKWtuo4zVlOimpna32QXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BV1620PI;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945D0606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 945D0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BV1620PI
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f16819c856so671312f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798450373; x=1799055173; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h2tZogjT6LRz3vOZNE18H5MpjyIej8/BTrloUfjQ3Sg=;
        b=BV1620PIaUzVuMB1FkatFuhs5BmjvdkZr4/RRimaSVBITlWqGOgMh3ugq1YIC8XpPs
         weyNyZsQ4/DKi0mcFV3oNqU6NmCQnNbztxXnckE9cdZkHfdqgpxNzV+TIhetnrKF1k5i
         xv06BfLul8a/2R5J0m7EWJgY8yFK8YudMuBGyq60mRer/64W9hKYh+7SbbsP+/YJ59+O
         aUeGzBTev5YTSISkKWoqlXijIxn4dtdMmD5eBPgKDNV0VC3TGmAfIR7LZ09uC6nkgCRE
         /tNTaB6NEoKKKT4N2ARk3AnQ6AhHuE/d6+dA57PU81TbCwa+NeevEe1N8nvB2qEArbDw
         MwnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450373; x=1799055173;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h2tZogjT6LRz3vOZNE18H5MpjyIej8/BTrloUfjQ3Sg=;
        b=NW/jIdwUiW626sxfNcnhdzskkgj8nCKNt1SFIg/7J1njmD8d9bkV+uaNF2e04UaBMV
         K3YGJQ2eLF+Ad3KzuMionDBjw8RaPe+wKqhww3hPiTKkc4QEUwnqR3fxnDnt83ZsgaBU
         2cyYLEgBUMxHRmC8bN+IrRVWysMzTr9Bd5JeYbRIjwsgfmu0hkKHv8BWNG1EOXxLwrrV
         ozxv7YImtiZG4BaxQD01ReQmyXG/Us9jDr+eyekOIcQpoU6fG/HnKDOnL5v7zj1WLywe
         naBClZNh5DtJKoga5nCSXDy+z6B7O/G8G0PnR2rCS6oO6Z4rmOhIgsvJpNsw8gw/6Q9v
         fjAQ==
X-Forwarded-Encrypted: i=1; AL+hErHIgXfFSsrG5pdxhk9okxFD60Kn2tMmlU2SgKPy77/Psd9fQRQxEfq3TdWAxKCQmu9AyaijWnDhKEhYpKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFo6J0+vOD2f20TRU91AENzZiZXoVLMFaBuzslC5NeHf8DwhV7w
	z3YfNe3R4ceFrGWzpC1bdgKZ4LH/AOCbCrT9Gt0iiNbuiFxficrLHnkkHj5j0kiMjEA=
X-Gm-Gg: AZFdTZckppPg/HPFlaaqwYS7yAa+ywBSsBAFSIwgNmSK0xlHRwMiSaQlVQR87x4bMkK
	ptQED1suY/Adv9S6H0zECBG6m6MTDl1acHlYNwXznojkxOJHMUrVYJzEU8TkHIz6ardyJacQxb6
	YR4L156I4km5fdTXsWVlPmqBI3+HGxcgYxJPpFjXup4JqhS0o1ILjNDyuMzIUSRoWr/c3VTNH6p
	MXKYlg8w34EUfTRF7zE52pER8HP07e1zQvJvH8QajjZJwQMvXAe2gwNJBGK53WLCoKYUNW9KdfQ
	zZkyZK6vex14t+wx9DEcjLv2RSeb+TQpfLzTUP+TpcDs+qk7AarqFUh9BaKX2AYKTW6sHXsqTKv
	F0jQdXcTbMFVWIc+ipXfmdTyj+a74Rb2hul4oHOhX5LHVRTi0eNDxzbZMBynjwtOFZFgqU+c4bC
	jRcyF7cY2Zf84KFPiJE+43GavifY4uTo/Lw0Fik7bDQypTA0INj7utrVZDpZ2CoUhOrgBNJ2V1+
	DcP7rlwsIs9D6NA2OnBT8qQlrpTKI72y4dznSoSHnjF8/Uq+Jfz9muGFWaZEGfEoE7Ju5uWta0j
	otBcureq+3WjRt5c8aCAmBajc1BTL4qpI6/RMtum1iwrD2/rV9pcuX8=
X-Received: by 2002:a05:6000:2911:b0:4f0:d6d7:ef9a with SMTP id ffacd0b85a97d-4f0d6d7f2a6mr33509049f8f.12.1798450372565;
        Mon, 28 Dec 2026 01:32:52 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm34965216f8f.45.2026.12.28.01.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:32:51 -0800 (PST)
Date: Mon, 28 Dec 2026 10:32:47 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Fabian Lippold <fabianlippold1184@gmail.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jason Chen <jason.z.chen@intel.com>, Shawn Tu <shawnx.tu@intel.com>
Subject: Re: [PATCH] media: i2c: Add OmniVision OV08A10 camera sensor driver
Message-ID: <azIsJcWXmPEXmjfS@monoceros>
References: <20261224071222.29042-1-fabianlippold1184@gmail.com>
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
	protocol="application/pgp-signature"; boundary="zaugsy7n5xz6ummq"
Content-Disposition: inline
In-Reply-To: <20261224071222.29042-1-fabianlippold1184@gmail.com>


--zaugsy7n5xz6ummq
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH] media: i2c: Add OmniVision OV08A10 camera sensor driver
MIME-Version: 1.0

On Thu, Dec 24, 2026 at 08:12:17AM +0100, Fabian Lippold wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. You're only using
acpi_device_id from it and that is already provided by <linux/i2c.h>
with introducing less build dependencies. (Orthogonal to that, is it
right to not use i2c_device_id in an i2c driver?)

As I'm working on removing <linux/mod_devicetable.h> I appreciate if no
new users are introduced.

Best regards
Uwe

--zaugsy7n5xz6ummq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyLLsACgkQj4D7WH0S
/k5AHwf/RvStDMOMa1zIhpJ6y+SS6LM76ueJICE3i3jZYjsEwCH+DGTVSZpqydmR
fGLWsT4eViXUrTjoUlJ0kz4n/1WbVpyYyr4rqx5e+eIENAFJqLEyxUYkkbKpdA/S
u+89aniaMdiVa3SbC0A5tQdVBQwIrrWBiQ2ALSk/+vXl5+NCUmHcGs7T+d0mRgsk
qm0QL9lhdMcdymTrqauduc617tLdd0U7Q8+UdHfV1WhI2Kor+p2ls3PKGBOE9GkA
QwX6JuD6Db5GP5JqBRJP2lULHlK0bUPiA+j087QfuCqCfseNhs72QxIb3KvtalDv
l/jwOx+IUIGqQv9F10BMyntJGTSXEQ==
=bJf0
-----END PGP SIGNATURE-----

--zaugsy7n5xz6ummq--
