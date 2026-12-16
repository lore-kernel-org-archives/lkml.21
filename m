Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406993;
	b=RTLwfQUhAUAwzZoJHBMyHQDeUhXfdCreWs5AptmKDv89eOtW1IpAP+ncDC4N4goW+YfD
	 AA6D6kjjh5pwLF4EBQub7o5VAS9eBHoemQOOEa4utBLE8nSXWNdgNBOg6Gl7kTgmT7kWx
	 I7x/BUgxdxa94bHp9n8w3Y+EfAY2r06vl82JU8jVMe6bth/eKioL7+gfWgQBDo8tYVy6R
	 LncsR3kmUb2dtDhumxAunfvVBIYUpxGrwoVnIhR/l9V6JuTKhQEOE03gO2+Kf3fhhvcBL
	 X4Ec8/N/27H6dkOFyKzRqrlqEcOcaNSNueo/CK9XUIsM51fLjjf9zQpNU10WfiUqWZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RQNjK+MulIpirsR2AI3tofHCANq/Q7cfitUOKwZC8vY=;
	b=nsRsDf3ArJ/Pg74l4gWX4EUZE6HxxCkConVxvylgWhizOOK2Oc5N4m5qIDFF/im+OFoo
	 fnC3+GRc7CWxIZJ2lGzLN/24AhyPCzGaFh9eFL+25y/veqmmJHMJ/sB3pQjvCPaaO8VIT
	 j1gFM8sv+HJh5knP+w/5yfTGSplXlBoc3ELIcR8Vq5cSoWQoteo9k7hhsUx2zFxv609tU
	 LapReoNlAizx841tcAE1ic3LDP1dZF9cNtPpvD7ClnsHBHPJWj4mE6gX+HA5zp8swvDLz
	 RQY5HlcRpOU5fM12rgUFm0DcjxTiiCJiagEm7nK0uzfXQQtmXRfhqEy88+42fiHu6MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DXRIcy9;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9ECB606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9ECB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DXRIcy9
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so974298e87.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797406991; x=1798011791; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RQNjK+MulIpirsR2AI3tofHCANq/Q7cfitUOKwZC8vY=;
        b=0DXRIcy9SSozVah2qqhbadHRrOglWSM552UyG0iZ0aXQrtA69omQFJu54rgwxpU/Ds
         QTb8ZuIlIE1HN1YZ7uAwePPgx6kIIKUYdpYGoCPn4cvMrhaNzcDCGMcFomNba3BxkIM1
         JgIZbdEwS4IwWAENMjhu21p9DOiIClyaj6tJUlWCinsRHpN5p0H3L5c7QrBslWEHwf8V
         XuJZiBk7QqYN8XjbYLAzXY7kt8L2MLQGyA/aN/iTOaekp/Dl4vAtPY3cvY6fZbofXluZ
         /sUcznKTmRE4aFfGI0IFD0ncRH68pzxg4l340eK6joVgPVFOFgbYjpbD5ADe0v6AiZM5
         r0Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406991; x=1798011791;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQNjK+MulIpirsR2AI3tofHCANq/Q7cfitUOKwZC8vY=;
        b=DXKZ6Gn6q7vp9LUjWXeTsdjoZe/EdRm+8en9Q7t9ix4KHl4qWcWLk1aIxauNkNTWwF
         xSWcc0HhNvh+QRv4gxjqFqraugyuLqPQNyjDcnuEC3Dz/HQqmqM0OhH1RLMoqKDbrzBB
         r7oqL42IcJ+F7VsCobodGLbQ12KlGhuSyRauemPOXiLRgTIZwA2cdkOFoCQyq1O9tmAW
         tzj/O8WO0t+tH+jhtdMjhn8iXE0SofTR0L9TAvtB1weDM9v/XjLUZLPSfCX/hqkL6JXo
         VVQiClqrkuYn4mPEr3vAYTbVNb7DPt51wPj+C1a5eP2MVsFtgEEnuVTV1TGqsxwnBma2
         Jk/Q==
X-Forwarded-Encrypted: i=1; AL+hErFgR0DGBHCuJcNOv8vb6Ff0PfQHkGGAygC6Bv3/GonlY/Qa8qTG5fvpxg7FigXeR8oRFBzOcvm1MTv3Q+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uERsq7UhOe+wKvixH1IodcS6Y0WdaehdPvA4Hu4gO7pDPMMPZun
	R76RjjPikR9GPMuTmSyKm8Fzi+LnqMWoMoGOd8blldR+bGFhXnifva3YIjioh+5Y
X-Gm-Gg: AZFdTZfCYK4qBfsJ6n1OuIMAl+OyuodKtWLP9/nfL29EwRxYvuqGzTdyM/kPOzs1fKF
	t9pbIo1gpUSqUjIWptRlkVLaeUlY+9Hm5UjeiBFfAkm2lQWJzr7QcV4HyNWDJiXjKzD0Y5skXrd
	FZrWo1UbEQgOros+tRhkKYmaiBWyqUCzX3jaEDlb0dwicuBKYinFQJMHi/Pt6M+U+Dpf1P2NXKl
	V/VBB47yqMfNuIEgc+ygzpWopiqVKk9/ykQ7aZzdk6lc/1WZqrQJZPeaXtQPPdYvdmgFdS38kub
	qLghmSOxzn8oJdLK3TGd/Y+PRV9uP5j0jm6IZ8Tq83JspyMob4B8SqT2ppqrBc0+lkULc2ub8/R
	dKHaIK8apgH8gQ+JcVEWZuxdk0LwsWGHIqnsFzSawm0IMAx0yMSMtk5L+acD1u1Uiy0pxACvIkH
	T1THedCwE40kwJ590yh0qApcN92F0oeI7LvEOelTpqH0mLBW58OfMldVakJ5Nz6ci/bQN4Y0MQK
	UQdYC2uQklPeU5iX/cIKXgQrh5YpzuzIyEobdXilvDXJP9rqOgbIbj8+sLn752lNdepIRc9AN/x
	0oBIzCIbtGj6ym6I/WOpowUAajJjvDxwu2WoD1JRHdWBQv56Z3WZEy7zueqM4RBYt1dS3L8ymOO
	Hzc3A3AJMVG0aeEJuvE8=
X-Received: by 2002:a05:6512:2511:b0:5c0:46a:af07 with SMTP id 2adb3069b0e04-5c54bede1d0mr524365e87.24.1797406990865;
        Tue, 15 Dec 2026 23:43:10 -0800 (PST)
Received: from gmail.com (78-71-189-157-no2450.tbcn.telia.com. [78.71.189.157])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272337sm1037950e87.12.2026.12.15.23.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:43:09 -0800 (PST)
Date: Wed, 16 Dec 2026 08:43:06 +0100
From: Marcus Folkesson <marcus.folkesson@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 2/8] i2c: mux: add idle_state property to i2c_mux_core
Message-ID: <ayJBCq0d8AGd9F_I@gmail.com>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-2-778a12cfe93b@gmail.com>
 <ayGx2ThOTEi75Ubq@shikoro>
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
	protocol="application/pgp-signature"; boundary="vTvL36KTTDXmj6Zi"
Content-Disposition: inline
In-Reply-To: <ayGx2ThOTEi75Ubq@shikoro>


--vTvL36KTTDXmj6Zi
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:32:09PM +0100, Wolfram Sang wrote:
>=20
> > +#define I2C_MUX_IDLE_AS_IS      (-1)
> > +#define I2C_MUX_IDLE_DISCONNECT (-2)
> > +#define I2C_MUX_IDLE_UNKNOWN	(-3)
>=20
> Very minor: my gut feeling tells me that I2C_MUX_IDLE_UNKNOWN should be
> -1 to ease debugging. If the default value is -1 / 0xffffffff, then we
> can see easier when states move away from the default value. Also, if we
> add more items in the future, the default value is not somewhere in the
> middle then.
>=20

I understand exactly what you mean; I believe I used (or at least considere=
d using) -1 for UNKNOWN in a previous version.

The reason for this choice is to remain reasonably consistent with MUX_IDLE=
_* in include/dt-bindings/mux/mux.h.

/Marcus

--vTvL36KTTDXmj6Zi
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEBVGi6LZstU1kwSxliIBOb1ldUjIFAmsiQQUACgkQiIBOb1ld
UjLsOw/+K/PhOKGX1Xa/dzJIXoSQAeHz1kbxhguu/QIvqlyZKUz5EYGtSkPHde4X
ZBMGZp8qRK3N2H0rMbOtVo6Su2WVkJrAxJmgNhC3NUret9NgMQFl/hiBvUe0AFh/
CT0ue1htXVX54Mni13eWsRyG6qXsOykcLd/KHfSMpRMutczm3PQG9qNdrME8P+XK
WbVCKEsgXjakwrqHmyh3kkfQEmo4RRxl0R7hS+OAMFkpeaJdpoSn8hBU7L1eixrB
MV27+ePV1TKeaB6lcdTQ3+PXYSaBUmQc+XLJTFnEz+IwVlZE11LBAp5N5S8f+fjS
QaqzH9yy/P1l/IU85OLxsrQbWPutKhlvjHNg/mfSYcKEerSClbwaJFr1QXP7ZIFi
//MFqs9lFs7JCc9sS8YJW3SaCGHFE0/ExDeQtrUz/3oC85EpPz6DFzkoEZ5V+sp2
9FhLbMJX1CdBixye/p6cjzLUQKvCtkNOKDqweg9MpLysUbnxVPAKo5OPkES93c4N
hrZzK7D46aAsemo27OAYJ+ZBHC+T05s3pOviwXRL+0YLJog6JCNudkuVm4E2q4zt
M5dFsZKznoK/c1ZwRApLm/NAULJGy9EnB+3NxFzVMGFLKG0UfcEsXsHIpkUVwQCa
kAFOLiDpleX4W6Lz1I2q3dSIkR2nSEYqNmGmiT0wfsvoUlddy30=
=gw4A
-----END PGP SIGNATURE-----

--vTvL36KTTDXmj6Zi--
