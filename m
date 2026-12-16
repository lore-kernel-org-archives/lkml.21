Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438464;
	b=TE0N8T7spggGa+xOfVS99FT5uRF06587JkbREkrURpXQyUjvZYpd4IGqBgowXho91Tbx
	 s6U9XE1nN9zFEa84ChWeHU8hUeKNaKGDxvVrz8nVnwFnLDp7/78dNkC87XYMG18/8hWCE
	 hJUo6JVTXuUw+HKdfbNw5GR5HZVRGp2V2B6VJuaR2KKOkA/MMZDj755J+kyq3Necxstfi
	 v7CF+HCl/IPJktsV2ZsM4ynAy3oVbehy6JhAQOFmJgnrBNxN+b9VisZ+oJawHQtvqfy4u
	 IRpzpayFUADKbxp/8vtgrA0gJkqJwRxjmLFpNXp/q8ribQgkewtMQYAz+EPmGz+OVdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KLyoLzaEQUWHL7zirYeo28IxjvuLHgnd1+mtMlNwaDU=;
	b=Q3nroGi+px+QfMi1RfcHneD7TUm5qBplT1nkmPdY6WKwOqJuQVfuY1/tbGBoD2SHflfH
	 PC7zzv0SUnyiWUhJ71pQjuiE6blrF8FayEq0ST2MczLUPT9N9u+M9CUUmL+mCTKj7Ia7E
	 BGYdc1DP7+oxGc5lTkRDY+CibgDGSUVcIuSfGQ7r4hAA8QziB98X0f5gsmcuXJb4VHRYP
	 yOwycITDxO4rq3Jx+8U7Wp43RwTLEZP1agpIOgmXWRqG872vddv2bDBG/5785J23GM5z1
	 4Ei3DsS7ZYXwOzfOQwpjXcJn9WLRCBK7IrIIcdK8dg+ubOzWc4zu73ADsXjr+jb1SeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LMAblN6L;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC64606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC64606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LMAblN6L
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so2581253a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797438462; x=1798043262; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KLyoLzaEQUWHL7zirYeo28IxjvuLHgnd1+mtMlNwaDU=;
        b=LMAblN6L6onKLBwMtyiUeuaWOcGQ4vnsJKottOQWgPNVovIPYQriu4Cab35bDGLTrJ
         flOMYiZa2uJm2XB6Fgxk4xkw10GSdEKLkMM1yR3Z2gs7qmQi0pHfL7oXlGYDVGRmDWjf
         HXuwSZMZMB7Om2rGgH2dS/G7FFCXVoleidNPhI5o9MgIiXXgboiIRR+3agTN70FF1gfk
         9GuHaJ92WK3OOjt6YKfW5iEgbmALljdS7Nxd+Vjya4QcNiWzwhAifqW1P3dhNyjNfiUG
         FpSj83bXqeH7OxfYFkqJIND1eTeqp31qV6nFSW2Lt/AQz/Ag/cBrHasiwe2RKzGLPzGo
         dKNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438462; x=1798043262;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KLyoLzaEQUWHL7zirYeo28IxjvuLHgnd1+mtMlNwaDU=;
        b=j1VjQwTkjIKACLgAD7sLv3zWWtPoOwyHajsyey62uv97lSFvqHYZJKFkhaG9/VIR8K
         DeAjOB7qBhn3lRVwaLtIlAApQdRghiykXnUBaG2ZMpy9y86RmtXGr+N7RiEjOnWSFGif
         xyVgI0+av38koUHQtlG/X5x37ubkvd+o231EDCcdmUZcB4c0vQo+CIZ3USY59lrp0dNa
         CkFcYjguOzbAaA3DS6ARzQ7V6+67gmCv6fsl5gAd/aW7J9fq70/3CwIdRVEWKtNOEXlE
         O58QzDda7LDfO3s9GggJsTJ8EywUsTVMBdwV8i6wJMZQFSa7tF28rzBWLfHsZ2OKr2FJ
         a1VA==
X-Forwarded-Encrypted: i=1; AL+hErFy/BJd+JOyjIPGC1W8H+becqgqC/xu/49ta0taVoM5xM/c/HMxsAibZXIwBITrz7ri+7yPXCDa1spuOs0=@vger.kernel.org
X-Gm-Message-State: AB4q+uETsh7boFrUdPL8/QXqa0EmR2bkOn77Y5D9xcfeL2vfebo/V2YJ
	cN8oHbN+oXY8ljDUfyq81NLyQNoYB6ySAiFDMSnLMp5Iv+y8xQ93U1b68AaCSq3n2Jg=
X-Gm-Gg: AZFdTZdUcVq7KyM+HNAMQivk5TsfMlpdf6t0ZWV+1i+HZ68BB8pAP/WK7eK11/xHGxO
	XmRdqCGS14gkxCkRrb6PecapnZE1gBSdyZxAJjLGCSeJv8rA/YXQzWU/cJckbQ3osVGhJ/ZEJ60
	TA1ozzmFhuWNXmEW0HAwsdS9QLSy7TU5T3M8p7UeFLBNXp38/wDckrEAn34mdIpTj/JxJDaZiNQ
	VzT2gs0QPPR9SaQyJOrxiq7Fl3ouEFwaZAg7UnzgY1rc4nZZE6fwhb+XVfgkGgjIaEQY2cm1nJh
	k4BMNZj8r8Th9iV2ajZ+xnYYlprc+YfUtxzucfWCMz/usYGbbVqZixc+ppAw3hRcVI5ckjM//nl
	YZnzyp42tonQ0vdtT25j+JtBhS0Zl3abLnRkefvMxHJbKxkyqOYCqw27SepFjcRJm932qwHoc3p
	9o85tDitpA2HsW9XkW0SUdDH2eLZJvtYAnlzwFJs7BVOACjujy2MLf/pxHcBJayeWNRwXG0lAB1
	pbzRWIUz0dbExAH+6kniBM1VCJrVfOE/P+Z7BwqIF/sy7zJV2kc3b2yKXckdUQRAJiaGRuR64Zx
	euatpu0RRbAiwCx9RVD9Y2C8by8Hi0RI+7lJqHMFkkhYBz3RjhO9jD57mz+Bl3Oe731NAAl0sRy
	Kbb8VCPRzZnkG8zfCMSTHgWNHm+dxRMpYPqao
X-Received: by 2002:a05:6402:46dc:b0:6c6:2dec:7017 with SMTP id 4fb4d7f45d1cf-6c960b5b1a5mr1524818a12.14.1797438461501;
        Wed, 16 Dec 2026 08:27:41 -0800 (PST)
Received: from localhost (p200300f65f125a08b6cce7510b401125.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:b6cc:e751:b40:1125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327cc2sm6342174f8f.37.2026.12.16.08.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:27:40 -0800 (PST)
Date: Wed, 16 Dec 2026 17:27:39 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Thorsten Scherer <t.scherer@eckelmann.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Gavin Schenk <g.schenk@eckelmann.de>, kernel@pengutronix.de, 
	linux-kernel@vger.kernel.org, Guangshuo Li <lgs201920130244@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH next 1/3] siox: siox_master_register(): fix master memory
 leak on registration failure
Message-ID: <ayK734_kgokU1XRG@monoceros>
References: <20261215-b4-siox-fixes-v1-0-dd1090dfb875@pengutronix.de>
 <20261215-b4-siox-fixes-v1-1-dd1090dfb875@pengutronix.de>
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
	protocol="application/pgp-signature"; boundary="bdpliu2o7wai3cee"
Content-Disposition: inline
In-Reply-To: <20261215-b4-siox-fixes-v1-1-dd1090dfb875@pengutronix.de>


--bdpliu2o7wai3cee
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH next 1/3] siox: siox_master_register(): fix master memory
 leak on registration failure
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 05:54:53PM +0100, Marc Kleine-Budde wrote:
> From: Guangshuo Li <lgs201920130244@gmail.com>
>=20
> siox_master_register() takes an additional reference on the master
> device with get_device() so that the SIOX core owns a reference until
> siox_master_unregister() is called.
>=20
> If kthread_run() fails, siox_master_register() returns without dropping
> this reference. Similarly, if device_add() fails, the poll thread is
> stopped but the reference acquired by siox_master_register() is not
> released.
>=20
> For devm-allocated masters, the devres cleanup only drops the original
> allocation reference. The additional registration reference therefore
> remains held, preventing siox_master_release() from being called and
> leaking the siox_master allocation.
>=20
> Drop the reference acquired by siox_master_register() on both failure
> paths. On device_add() failure, kthread_stop() first lets the poll thread
> drop its own reference before the registration reference is released.
>=20
> The issue was identified by a static analysis tool I developed and
> confirmed by manual review.
>=20
> Fixes: 2c12932b8e65 ("siox: Don't pass the reference on a master in siox_=
master_register()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
> Reviewed-by: Marc Kleine-Budde <mkl@pengutronix.de>
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>

Reviewed-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Best regards
Uwe

--bdpliu2o7wai3cee
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsiu/gACgkQj4D7WH0S
/k4R+wf9FcfR8DzdzZe471fs08vnQMVWrlCJUuxpXsBgjkaST9oh6UzZZ+LwqSYY
PfS/zJ5oqHQLodGxWcfAJQBz7wZQp1ZgGfVgevT9D0xrER9O3wWv3FvBa9WD8gSF
AQZRVsx6BdvN2cvNwyVI4093WvTH27ejbHm3wnolZqVV2Osf7gHkFphYt9MfGgrs
ABp8WDQU2XZwYj7PHoC+Unm4ktzIyPkp5M/HwzBIlVFScgpc8919U9UJxc0K8pAB
Z8XOBVbXsyc/vd18zkKj50FlwDyhCbdApvD2vtaWuLIn25QTj9rW5rbFkw92ota2
1YNkdpPlOrIE3JgT5fvisnCC2JRpkg==
=3fzz
-----END PGP SIGNATURE-----

--bdpliu2o7wai3cee--
