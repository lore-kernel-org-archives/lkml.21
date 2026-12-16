Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439033;
	b=mrJoZKuNQuJMlOujf+d4w/5fhtYsYHZ07EGwgY0KE05TEyRLkW24O1q3YQY2eSzcLigf
	 vXStO3VT4OqBgdxwTlmWn7peiQkTjMnJE43O2T2oD29z3XaWTE/ZXNxYzV3B4XqRsO1Oo
	 0UsxjVLXPdP/2CjOpVOHhcwgMMk2mryFzi52+8FkIFNJg3dmFe2vOzG7hfZS3glEQhmcy
	 EsPmaXCN29ejrB3WsCYAQrxKxsyN7Cn++a4CbC7TqZqsaTZnn4vOsj07+knnc80JH6lHt
	 a5r1u+M55mFLWq50TRmHsjYbKcR9XAaJFbOnm2YZnfhJDEBRPlSYhoqNV8vrr+TXwnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7KNmMY//w/gOOQy51hDMSRglU/jyqz8aONJmRqqCl8A=;
	b=w0mLM6nbzBJqg6fx++pq2K1uR6FJti1ZzdraAdF3eB/ttQ2VjEGLuQHSlaAMdmri7DQ/
	 PYHG5u08qa/36ogBbJ5rb3XXz29ssWRYR5lG8RQaaVPbuKqqKH9nt+VtZTj27G+tydvZb
	 YQG7mbFBwPm0FnAR4dQNmuXp5XFwE2I/ZrCpsbRTHl/h6dhbo0EtB8C1biy6zewRL4PpO
	 mxYS8fLbD85KF0pbJHZbl5k1N7JTZDxbinu4vRSLt3lZVezqViAmv4zP8SjKBQTfX+thc
	 IP4qIfrVZPBHtWBBgRNc/T/pO0CU9NFXJXsHvvxW+SoRje5xgmz+Up5q/8T95nO79jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E+sKf8wm;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BDC606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BDC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E+sKf8wm
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso19478295e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797439031; x=1798043831; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7KNmMY//w/gOOQy51hDMSRglU/jyqz8aONJmRqqCl8A=;
        b=E+sKf8wmmypgQU5kFx0KfAV0kc+27zf7G4IPRkUYyIDTCctkdmRnLz1/UJ0m/tV+gS
         CMV8ldXsA4+tFPsHnJh1EyP+TtdgfxHibFnaZMyeaNRQ85WY/tk7YpC6Vtrw8JcBUIrj
         JX28sWWhT1azMT3hZF3oT1zHjE9KexzAtHaL5kwON8Boeii6dSzWvJMSsGqVhrJoq+oV
         BKRuv4eIePU+tmLSHXbA+PD5TlBBMLMuirVKhwXuhnblbkJuEi1tsL30kD4GOINCyPts
         D3N975qbxJ9fy8el2O9EKFubNyNnkIresaKghbzUHiTQNgMVNH3dpPri5eygKAR0/cYj
         80SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439031; x=1798043831;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7KNmMY//w/gOOQy51hDMSRglU/jyqz8aONJmRqqCl8A=;
        b=lZEt8O/f/4IkgqeBTZQGtZUjZwhUSROX6zPPkWCTGA7fwEE9IkzmqOilt70fdupL0R
         9e8dn0i+wmbYeLmKHehxE+bAe90QAbjTaQsZNH0EpwOBGhtKrOkOchDlt0UDNNz/0kr5
         dxEfsV2z1KogITjAECs2BMTaF1EZi70DVnEmPSzsAO+iHi98TpoeXr+wPPgm7AdSlTSs
         ZgAn9dFAbyqiZbA43bA0k+rHkIs4hlk7Mu9ZSsiDUv4HGi8N1lCqA60X6PuXdcVOPjWG
         6VyDTd3TK0l7X0DL6lPUEL+tYS1YFYLIqtlydNhRthoyE1cG64nYGv3KxK8xlMB5dFiZ
         Ok8Q==
X-Forwarded-Encrypted: i=1; AL+hErE1III8FrHCZtEEcEZoXDPnc9len69DsHWwTYcDPqiREWiMGAHggsIB+ZNGkJbK1QeNHnp29++yHYMuPfo=@vger.kernel.org
X-Gm-Message-State: AB4q+uENdqwBkkQpb1bPMw46a+bzajgnxnpfbr9kck22ADQj5oAiWgXO
	u/7dJhzZYS2cbj0c4CaBE6XRzIgAYEsuAdUgob0lWu03DY+mQFELNcMZZTMHbeI5F+Y=
X-Gm-Gg: AZFdTZdcKA8779ky6W8PrxnOVGT9XgZeW8z/X4N3ZdJFiAbINNwyka6Rm6vMe7zO48Z
	AytSS02kBErH65aRnMDGi1c8sMJPjGbsZaTWQuxIBFJgbxxBnxGQWavUyApw6eHkZ4EXcQ8gt5V
	1TuWTe4pKVVYrDOZi4wa0XgxUkmz0sUKD+6NEF9gV9tajicx3XD7z4mXoiHGW6Rdbgu1rHRwmeb
	Eu34Bru7mc+S4iB4w5mESckWHfKvdRkNChnXRDEQfsWisj47CjS0bbtoOSC4+aX7HG+qtPjY+K3
	vSNY9/mtVv/d10AYZWei3pe+3xkWHyYw0Nve5obwjk1yM2acx+yid1uLjJAgGyh5weRcdgJH2Oe
	DJNyqY2sRzTlyxcb3H7oehRaDDxXRF3SnK2rW0aHxGZkbMu2kGqEGta69Fm1QQv3DdusXdlBFzN
	2oM30I8bDspQXeM0qH60y5PhSXSPFtsAkb9LPKMaWV0beo1o2RyOUIbUUC0Ta5yThkkawcaIiCW
	HZeJpW9I4rUa/DueB0nzQWgtMin5Rq8YnOFoQxAQCGQfJ7L3FbBrJEsTtkkl10i5cACBnhbI2UX
	3u4LJiCiNNjYk/H59RqZU6DTUk5Jrv41Grxubl1tAX2t6kLMS7wLgF9DHkpjudnuXZ0AYV+BSD8
	S3JunyyUGRGOZ7QN08kCbTRpF/Y6yf/pmBM1D
X-Received: by 2002:a05:600c:8b6f:b0:4bc:36c7:7882 with SMTP id 5b1f17b1804b1-4bd936c3df2mr54149525e9.21.1797439030869;
        Wed, 16 Dec 2026 08:37:10 -0800 (PST)
Received: from localhost (p200300f65f125a08b6cce7510b401125.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:b6cc:e751:b40:1125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm150725045e9.14.2026.12.16.08.37.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:37:10 -0800 (PST)
Date: Wed, 16 Dec 2026 17:37:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Thorsten Scherer <t.scherer@eckelmann.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Gavin Schenk <g.schenk@eckelmann.de>, kernel@pengutronix.de, 
	linux-kernel@vger.kernel.org, Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, 
	stable@vger.kernel.org
Subject: Re: [PATCH next 3/3] siox: siox_master_unregister(): fix potential
 polling thread leak on master unregister
Message-ID: <ayK8LbOAl1av_eJd@monoceros>
References: <20261215-b4-siox-fixes-v1-0-dd1090dfb875@pengutronix.de>
 <20261215-b4-siox-fixes-v1-3-dd1090dfb875@pengutronix.de>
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
	protocol="application/pgp-signature"; boundary="dkmkw4houm7n2pa3"
Content-Disposition: inline
In-Reply-To: <20261215-b4-siox-fixes-v1-3-dd1090dfb875@pengutronix.de>


--dkmkw4houm7n2pa3
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH next 3/3] siox: siox_master_unregister(): fix potential
 polling thread leak on master unregister
MIME-Version: 1.0

Hello,

On Tue, Dec 15, 2026 at 05:54:55PM +0100, Marc Kleine-Budde wrote:
> From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
>=20
> siox_master_unregister() stops transfers but leaves the polling thread
> running. The thread retains its reference to the master and prevents
> the master from being released.
>=20
> Stop the thread after dropping the master lock, which the thread also
> takes, and before dropping the registration reference.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: bbecb07fa0af ("siox: new driver framework for eckelmann SIOX")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> Reviewed-by: Marc Kleine-Budde <mkl@pengutronix.de>
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
> ---
>  drivers/siox/siox-core.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/siox/siox-core.c b/drivers/siox/siox-core.c
> index bd50ee9bfce9..f9f677711761 100644
> --- a/drivers/siox/siox-core.c
> +++ b/drivers/siox/siox-core.c
> @@ -799,6 +799,7 @@ void siox_master_unregister(struct siox_master *smast=
er)
> =20
>  	siox_master_unlock(smaster);
> =20
> +	kthread_stop(smaster->poll_thread);
>  	put_device(&smaster->dev);
>  }
>  EXPORT_SYMBOL_GPL(siox_master_unregister);

Intuitively I would have done that while still holding the lock, not
sure it matters though.

Best regards
Uwe

--dkmkw4houm7n2pa3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsivjEACgkQj4D7WH0S
/k6oPwf/d9TDdLsNw3xchwfKRT8VueEmyhOWbBKUT2H7NEjAv03PQE/z6McWp959
Dvyq2wmrUWcsci6yIHUNPY5x6Pp7TcRSX6YGZxRKk6xKD1ogTkVCEJy0UF+uQ7ML
tQ+OQeYUfaGsh3TPy9jA9F48jVLSEh0e9s/Ln+SF3gRKcG87stYsBfoaMB2dwsOv
IPCzwp7sAIqNgJsn4YAZ/5LO4hln8shkqRdURNSEFGwJMfEk8fjWDcfgq+7WRbWB
/T7C58NJoGsQ+WITzZTXJ09pGePE0rKQoPkNaievlbifh0nZjWTXNonQcls2UNLh
etZUgMET+j2+B0KmpMiH0vTtPwSJlg==
=GLmW
-----END PGP SIGNATURE-----

--dkmkw4houm7n2pa3--
