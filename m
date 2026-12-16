Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438507;
	b=rtDFRZoLLrN3h5tCfJCKONTFo3oX4bqz+Wn+JdB3DoqkGQwZq2om4i8zcDf1voU92qJJ
	 Oeh7QXZvsOj3ZYYJeFw4f6hosqvFcOUnLzl6nqxCVs8R8wNvwXP0iJlbLA884FXgK6g3V
	 J2PvSUTpzSd3CJV7uhxbjTRs3wMwo9ahvrRu7G3atORW7WSzQGjBHBD3Mzaa5ZGuJwK5e
	 Lh2SdBqmZFU+CN6o9coEwhToJWK+7qeDctT3SRJ9hpHwjB97I8ZiZ0bDiuRWeCijiQM6a
	 ftaUr57GORB8jb03EcwDFcjfaVH2dJHKA0asp3vCe+BVwb7PZGp3nuySeEAmbg92yzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=USKT25mMCnAqB1tSO26ypKS8KpvKEPewsKw7dslSN5k=;
	b=AhhxgrKPoM/cU/mGHJIKW3DDF4ehvCjVs3vo2XyxlmiBX2nXPrtnVNCDjCBOXinv0cYe
	 nUU1ILkP8XGQBT40b6B0xUHkORdCEU/jgbiks0Ynu21e6cgpC15BcinI5VVX1cvWvH9jh
	 SG2Yy0lAxo8JxyAON8XcJnroPaRICUkKk0cxa4vXBGIdRGPIboZGAzJhdJ0Oq+muarPr9
	 iztheuj9rlKTv+0/sCMIrQ4tWOafJ+2NJwxUwytT+WoUnRFHNNBdow0ZxodyWCTtOyCE3
	 JMrNDxR/YgWZW9gNbJwkHQvtZ2FpLpxmveK59XyOuCqoOY8RNmh0oTgG88hT+dLJHWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kU231K38;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDEBF606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDEBF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kU231K38
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492690dd5daso1755811f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797438505; x=1798043305; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=USKT25mMCnAqB1tSO26ypKS8KpvKEPewsKw7dslSN5k=;
        b=kU231K38RikW4KLnaaVuWzB/dwKqXktwpJtPf9QWKCfrDxlt1nM0qjnTJc+yYUbO8x
         GPmuxf3ZGHQgy+vQx96MUzwmP88MxoHMtplaVf7PXFOEWypYK843ZPwdL7sxwR0A7jMb
         fT43xYuoWVngR6q+6jm8eUU8LhL8eK4TK63vqlzTEeDYUGKLoSVQoIh5y33GIgxFLN18
         N+H0rXS7Qgqv/ccHHmAnTWFV/iJts/n3cAdPdCvnpdBktR5AqupiL4dnRXxUs230WwWj
         eP4sl0F2/je0F97+Bvyhg+rEi26PbHoBLUSomO2kbHJnMEogaThtS5LWSWHFg26zs+Yy
         F2tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438505; x=1798043305;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=USKT25mMCnAqB1tSO26ypKS8KpvKEPewsKw7dslSN5k=;
        b=0wf115/lamU4fbbf2iNvVLKR8tivREbklqoHER59GH2gPPAc8NhhfSddbgPTwzkjU9
         eUOpoWkOqZtCxDFbDVFXSKCjwP4n1TCxShuMLTx+yvXfyazBf7ttRNsMw0FP/FefcDGD
         yyA1gPGrm9zzIte8kxDEwx+jcqAHLwvnY/mK6Dw8Ekgr+qDAKkLSRhnOceAdjklxbhE4
         gD5ivXMK9SCfepnUOnPtBMEHao+li8KrXBOAkyPuTrxX1HNhtpeQWt2lLRS6KrqubwOM
         Ci8j2VEp3X46KLciUOQglllX0eiEI49JsGEFy6IsT1O+IBgHHj5d81iWfswcrP+Yd7rz
         2ytQ==
X-Forwarded-Encrypted: i=1; AL+hErHh+UyEda/ROAWuGg/Qi5BB1QROcPP4w2Am/mg7YOY3UQdyqDMHQt2LUaSNfG8eBQzZQEZHEKnm6UHVgIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuGtNYg+Kvt8marPg3UWkVEgm9gEYyKQTD1zh5YKOE3D2k8yjs
	2Hu4HJt0uZ+buNBTtY08pwYlDmIFID5vkGhGMODuqm1jB4AaWWbV+A7A1GJDNjILtPblrXBq+dG
	rh+7dLRk=
X-Gm-Gg: AZFdTZfh15nqqqxLPJ2+X9jPOqBJ/whx4GWx31Cq7/dXEO8nZukDl+lH6mMbKokC0si
	Np+3DAJzoebxaSmWtXxca476Pgd5UMANiXQCA0vPHg7yv7iKCvDel1Yr+vsI3XIy95gX1CNrneY
	Gg+VPm66zbAJgGDJ6fK9EImHHmKLql0oxuMSYxrLlImvrNmrMhcNEsLhRxRkkvCVgEGxlPYdtyo
	/lZ5SPe7HvuPHTMPkrcjdeL4sHpmhe0fbDbUitLNmFrtEtVXXD6n+zvtdOjusRMnxtbqnmwKGDv
	nttmhSku5g6h7/bXHtEzCydr0VJdYa9CIu8a97oXEJqN1SG6FksUvWe+X2c8idfDT3h3PPE7a7g
	xK0570jEu+1FiPAsKetYji45z5qo6xfK1SW78Jodg+6QZiz1xX6urpWRAFHVat1yio0f+PfUMWk
	VqNsZspCY3QhVl7/oUG2a0IRcd63+PRGdH4uHTEfGuLmLvFGR01c/4o0Dx9PUHNPj/0IRUnwWK+
	amalraaG7+pb/qAWudz/9Wwy40k5oRb75Qnu2VI+SqcAsF3xhr3z+TM/ck7cJ6xU4sjy3zmLVW/
	bHcB5Zppwx4MdWyMpIlFOp2w7tJaT246Lvz9KHYDmX6jV9Wog4vNvdtRyXaKDoSribcixaSmR5O
	UsBMAXX4J1HTJVuTEsjrihN1he87eo0CrOrwn
X-Received: by 2002:a05:600c:1390:b0:4bd:8de7:2121 with SMTP id 5b1f17b1804b1-4bd936cbeb4mr54580615e9.30.1797438505014;
        Wed, 16 Dec 2026 08:28:25 -0800 (PST)
Received: from localhost (p200300f65f125a08b6cce7510b401125.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:b6cc:e751:b40:1125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2898sm140043955e9.12.2026.12.16.08.28.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:28:24 -0800 (PST)
Date: Wed, 16 Dec 2026 17:28:22 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Thorsten Scherer <t.scherer@eckelmann.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Gavin Schenk <g.schenk@eckelmann.de>, kernel@pengutronix.de, 
	linux-kernel@vger.kernel.org, Haotian Zhang <vulab@iscas.ac.cn>
Subject: Re: [PATCH next 2/3] siox: siox_master_release(): fix memory leak of
 master buffer on device release
Message-ID: <ayK8A5EZkjo6pV7Y@monoceros>
References: <20261215-b4-siox-fixes-v1-0-dd1090dfb875@pengutronix.de>
 <20261215-b4-siox-fixes-v1-2-dd1090dfb875@pengutronix.de>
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
	protocol="application/pgp-signature"; boundary="agpqvzmdtschtpeg"
Content-Disposition: inline
In-Reply-To: <20261215-b4-siox-fixes-v1-2-dd1090dfb875@pengutronix.de>


--agpqvzmdtschtpeg
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH next 2/3] siox: siox_master_release(): fix memory leak of
 master buffer on device release
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 05:54:54PM +0100, Marc Kleine-Budde wrote:
> From: Haotian Zhang <vulab@iscas.ac.cn>
>=20
> siox_device_add() grows smaster->buf with krealloc() when the first
> device is added, but the buffer is never freed. siox_master_release()
> only frees the siox_master structure itself, so every unregister of a
> master that had at least one device leaks its transfer buffer.
>=20
> Release smaster->buf in siox_master_release().
>=20
> This patch has been created with LLM assistance.
>=20
> Fixes: bbecb07fa0af ("siox: new driver framework for eckelmann SIOX")
> Signed-off-by: Haotian Zhang <vulab@iscas.ac.cn>
> Reviewed-by: Marc Kleine-Budde <mkl@pengutronix.de>
> [mkl: convert Assisted-by Tag into prose]
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>

Reviewed-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Best regards
Uwe

--agpqvzmdtschtpeg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsivCMACgkQj4D7WH0S
/k7PQAgAt/fodjyhOgqVGfBQSXoy1/vi2HPnSvxibrZZAoIJMihdE6Ir8wo+Jx+A
qDOD8M9/eAuI524/IhD1ECt1pZ58JGgkPpFT+haKOC5uR9/MOPBxE3wBCX1J8zpv
zLD6JFcYRk+qoqvV9i/qq12M5/j6kdvsIdbpr2AlNOg+1EibFlHQcqca/fxomeol
en67WjCLr7a/XTr+WK8R/skgmKM2wtDKvzQUUXHOOktZOKjwKLYCJFL5/fdS8g3z
UYrUItzkRBjg2uTS2a8HSOsndJDgsprX3Y8YneP0yydDAjEOg6rFS0So5HXSr/GU
caNg2MeJyrhUkf2TjBI7+PtwxNvgrg==
=xwSH
-----END PGP SIGNATURE-----

--agpqvzmdtschtpeg--
