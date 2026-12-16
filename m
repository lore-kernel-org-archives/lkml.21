Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407294;
	b=fTlJKj3XaR8teM7NEkBBwu9KXXjyWhJqpajqaB6MRVi22LBaGn68WAYfz8JzL8gkzIkl
	 JjgF8c8g2vxXtW/HMTLX5yTtbhgvAC04IFn1TMlHlK5jwZWyFvL+QwKR0maUGD70Zu08c
	 QV/Oo6Y8YSUR5jMUcq0w76V5yWpCAEHhuKCRWFPGW/asBJWHfZWy6Lq6rPE0UF3MCCOqG
	 CgFmVmeFGrxfl9yv+x53ij/oNsKiVpx1cAwRSaw33A+trXU2SQWJx3nM/RdX4zpGmBQ28
	 gWfSVWr+SI1x2O99UHqDGOu00m+eurO1PABe0AmNo/Z6fUI9EUvCsxHrnja68NvJyqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6zZbp7QejoGS2swqA2Rw1lZjvcUOk/TOLn9xL+5Fj6o=;
	b=BJDcQXUVqgsNgbwQ1nzQ6hZkQxckfaUX++oWSCSTOCWBeKMnhmAJqPKP3gWIbS9evaMa
	 VrhlFha6NQtscP9FD7/EIWd3J+iXz87Fu+2WB7Ul3zma6/3DH8ozKO9YnUcE/Um1KaopQ
	 CGbaglzeuKh5/9AJSi8o5iBPSXiA9Z58J2x4848KHhTcfbCBHLFwCaDKDd/ATMiufTX0t
	 vAu/GdOwHxGxWarXx4fDMoQe4wzBMXaKnomqfht38/jDQhKDT2Yrt06hDB3GVzEY3ZYaJ
	 MjRPZ5HyOWnDFVKe1fMmk1dVKzobzOGknI9KMZ2IzOfu09JigLdgHaTnpWe3ZV01JEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g/GLqXSZ";
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0234606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0234606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/GLqXSZ
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so1188674e87.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797407292; x=1798012092; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6zZbp7QejoGS2swqA2Rw1lZjvcUOk/TOLn9xL+5Fj6o=;
        b=g/GLqXSZr1h70FG8NpmFpr1XrbDRrG8nBkX1H8ycg4BJ94viu4ciONxJz+tj7BTz5G
         DtnTe8hQyWGKSY7QJeqVQptXhjZhcE/qRCUzgI8KmYO4ASnn+qy1jMQ+xefuTmQ4Q5e8
         b1fkpeKWQY+6N9JgqYYlcHh0PlmxsVAu3ckoTZNQUqgcWvpk/Cq8QZO4tOO6/jD2oRed
         SIUNIGc8y8IiBy7ACYV3gegpPtHqHuQm3MjxhR4oMResbS0qu/ODzZ2TXm6ldAQ1tvqD
         Zz40on7q+/mc3f160pVZi6rr2q+odhNFUtf1LDq8aISunNd7ck3S5gCBxDmPqO4ayJ6R
         eOtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407292; x=1798012092;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6zZbp7QejoGS2swqA2Rw1lZjvcUOk/TOLn9xL+5Fj6o=;
        b=uut6UHtlJkYF+AFX1fYdkGn/s3ZTW7XQOpajnt+lkXgGObX8MI0gvIax0VxNRCGLW3
         XBHcVSKUqLcGoYdWjUnpYP47OqzaoKn5+Zuc396Ppyq5gOkLczOHpNhlkO5t4HT5RMoS
         Igz6pEqE2++IRyCvQC5f1P89uvREFAJ+E6MXOxVTJuPu9+6mLAc/a1KqnBs3zy9qmhXp
         Z2u3UQJ8RsQZ1zu1vUjGyev2Hupjf5TMTq/2BSlArYdQ0j3qnR5QYDhNNbAyHfziNbw7
         TtrS9A3ltBFA273iQUxoTvJOV2HK/4cXdcwSyY8CsbLOoZhLUrR1EnkREgHe5649Vp6t
         hmqw==
X-Forwarded-Encrypted: i=1; AL+hErHv+nfLqf8Y3AiOvBqBdsvZ/qIGHaUkQAcax3WB6eY5vDdiQhwDHNjDKFpDFksLcI3DzY+g1dl6FM5sVOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8mynBQcidi3PXkxFTVgxXwsXJYjLnZBNdBRWRZypbiggrNgF8
	gjaPVYTOTk2HaZRqV/ziO1MrDv6SLdr0HdB3yX7W7amBvBpxdQY9ue7t
X-Gm-Gg: AZFdTZejm9ld8elD5F1jSVacc4UnPLOYSq9bnhwAHJHn1XJmKLPKErCnjvv7DTpbpPw
	T/1EdOTxbyuw+2OP+y84n6aq8szIkR37mAjlZuVI/WC3uhR2GRyw79q+k/dsxwMKgRzwZR0c6nX
	frTjNpe1lu2bAjo1yaLaBWqkvilxAlSEkQeT2hFUd+Um9sX4VhAqOkIKbKYpI2UfDS6v1wtg8uh
	73XY5dTFGvjyaFK6rEvJJCxWrj468paSq4wVR7Iu5hlFDtxMmF49C2s14qSXwYfuDAWCFzqN+31
	G0uy8qZVtlLBZqgNV/FPiYwAXIMNg7k8kpXJMLhcdISWmHOBX5bRVdhNtrk3vXE5LWcCYsk4Ntj
	z7ho4YDMBCsEyuzvPzciYAjVBM5G+u1u6YhZWKrXkY8CPG97Ru8Lv8GglLWQDkOVaLVDgW9Szn4
	aSMsQOcJ3qVAtRH2onbh/XkMVTQ+G/86CXHR8W9ienMZzS6DstzdGIA6N1FmfkPEJR7LS2aZ8kV
	FlhRtEUXX9JJVlXtE2MY/tr6BUg3q6miswDkiGISTY2hMUQV9m0frf/qa2js0A77W1749nwSn8d
	w2Ra5ZA54IjUbz4eDH1Rqq5Ad8kjXCBYFWwjKyiNUlCqgMzCqSK+Y8qMKJqEhTC0ueB9DsoT4wK
	8aEQ4Yyd+2gMZz2vnnCI=
X-Received: by 2002:a05:6512:ba4:b0:5c3:b245:7ac9 with SMTP id 2adb3069b0e04-5c54dbc6bf8mr318429e87.3.1797407291370;
        Tue, 15 Dec 2026 23:48:11 -0800 (PST)
Received: from gmail.com (78-71-189-157-no2450.tbcn.telia.com. [78.71.189.157])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c9d9sm1048053e87.52.2026.12.15.23.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:10 -0800 (PST)
Date: Wed, 16 Dec 2026 08:48:07 +0100
From: Marcus Folkesson <marcus.folkesson@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 1/8] i2c: core: add callback to change bus frequency
Message-ID: <ayJCNz6ZHousoYrX@gmail.com>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-1-778a12cfe93b@gmail.com>
 <ayGwnoIZA94appxy@shikoro>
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
	protocol="application/pgp-signature"; boundary="FMkG7A0M7nwqaVx7"
Content-Disposition: inline
In-Reply-To: <ayGwnoIZA94appxy@shikoro>


--FMkG7A0M7nwqaVx7
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:26:54PM +0100, Wolfram Sang wrote:
>=20
> > +struct i2c_bus_ops {
> > +	int (*set_clk_freq)(struct i2c_adapter *adap, u32 clock_Hz);
> > +};
>=20
> I was wondering about the seperate struct but thanks to your excellent
> cover-letter, I understand now. We can keep it. Maybe it can be
> reafctored away in the future, but for now it is okay.


:-)

>=20
> >  /**
> >   * struct i2c_bus_recovery_info - I2C bus recovery information
> >   * @recover_bus: Recover routine. Either pass driver's recover_bus() r=
outine, or
> > @@ -744,6 +753,7 @@ struct i2c_adapter_quirks {
> >  /*
> >   * i2c_adapter is the structure used to identify a physical i2c bus al=
ong
> >   * with the access algorithms necessary to access it.
> > + *
>=20
> Unrelated and unneeded change?

Yep

>=20
> >   */
> >  struct i2c_adapter {
> >  	struct module *owner;
> > @@ -760,6 +770,7 @@ struct i2c_adapter {
> >  #ifdef CONFIG_I2C_DYNAMIC_TIMEOUT
> >  	int user_timeout;		/* I2C_TIMEOUT ioctl value in jiffies */
> >  #endif
> > +	u32 clock_Hz;			/* bus clock speed */
>=20
> If the comment needs to explain the variable, then the variable name can
> probably be improved. I think this is the case here. 'clock' can mean a
> lot of things, what about 'bus_speed_hz'? I know that DT uses
> 'clock-frequency' but I was never happy with that name. It sadly was
> already defined back then. I also understand that this rename will be
> quite intrusive to your patches because some local variables later are
> also named "clock". But I think it will make maintenance in the future
> easier.

I have no strong opinion here, but the fact that I did put a comment to make
it clear speakes for itself.

I will go through the patches and change to bus_speed_Hz where
appropriate.

Thanks!


--FMkG7A0M7nwqaVx7
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEBVGi6LZstU1kwSxliIBOb1ldUjIFAmsiQjIACgkQiIBOb1ld
UjINKQ/+OD6bDimyRGHEcq496EJl9hDsoHx5TnGbhxY5VPKo4qFGv9z5Ub9Y1i7a
WdZlbeKmB1N+IvL6zjb6IDY12isBjrhtVjCkdzX8Z1yi2QVtmUIXjl+vJcsBjPSa
P1rkG4NY0hNz9w9wPrKgnubdcFGWDI/O4BmuDu/t2KpUE4yc75ydnyKM8aqzH6Mg
O8DK0dzaS6ZnUUaIolhSnCarfulzeypUmSKUnAg5imDwBQCWIRRzunf7LAsnQK/m
Ix7X2CbAtsP8MIa+G8bhVzkhkujiGJpvLILpzgTvAkb8J3GtuCLRYnp9+BCHiG1G
gUOD6ETn8uLKspu8VVGeF1D5y1Ln3GWnkMLujN+D/0RSQhrO3t+BhB/VJQxK4C9+
NugjfemwOZxryiM9eoraJYmU0DVlLcO0M44CShskH5smX2IREJdebm9c3xC5oLkH
q496grYVEeshOepnUr7xtjcIRuYmoQD9q2vWYRpKm+X7nDyd1Q+9KVnx/OZqXRIo
WxLxkJjhEjrKoAexRshNnEAHMCH3WPg/JvwoepPOydIu6snymT9vVyH4ghFgfnlS
PjOutj0p5KlfOIWujazV1a6YmZsPPDhqt9BUG7WVZzGyx/e7neWCmaCf97hPko1y
ciBZmy7mPrs1maQkFByycbYUAng66fGNk5QoFRfZcPIdFtHffx4=
=xvpi
-----END PGP SIGNATURE-----

--FMkG7A0M7nwqaVx7--
