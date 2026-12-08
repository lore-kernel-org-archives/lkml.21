Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738035;
	b=aZdVX/6Wcn6ZpiR3n8QPwWbK95RjyUYJ+lpvu/W2hhufv3fpgi3CR3DpUGyDegHlEQmj
	 MrEZ67vYqZqe1mHxcsVmzTGYuM5qvqqS9g0MBI6/pO4WPTfiO0OJ5AwyYewFOd3fM2Le1
	 shf8QFnBF8VlXpVt8akUM8D9A5/e/S8JxVJpt0Pkz3FZqS6BhODOet/an5mmW5gkTJ94n
	 iL+vzUwtGanXIwm1st0ukxb2nnp8Bao1v4EWn7Hm1/QpqQZTPLf7iJP5D7ylyJ5qXQSuD
	 cI+8/yi/TFs6ztHAgXHQU9PhGeQ1VhoxuyLsjs0fsLHiMnxQjGVBeCAWodmbWxJXsXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sxf9rnI3VN2HwuCRdvuUyeqcI3UCCHgMq4IX3rNC1JI=;
	b=zHchZIzdWf5ZuET8Ha4D01qBiI4TecPfQSe3EgBBeJ6xieVEnM+9atEIg45MNTKU6X9V
	 MdN1xhqlKeb6jlEqOaXNMBcLR84xwYdRqHxj/JlL6YdErnLw0T3UUHrtpc3SzUjqIYPCF
	 nWUgIChVSLxvoloFamHC2Mce23/nMR1YsuHKruU5zDfheJHFQNXA/gq9n7KuQtWRaDgyH
	 ZJQ1C+KiUszzHQIBWUBJeKYouKfnfYoxBRC6NgH11YuHr2UIO7GzO8y9OktSBRep/uWnr
	 RtSZfuMFYDhe6JkQf0Q4Qhu+2QXfVUCJzy3dHqNLBQV/Ix/FskD3eRKlgSm7XArgbkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DWVJNnp4;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF14606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAF14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DWVJNnp4
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so31559285e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796738033; x=1797342833; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sxf9rnI3VN2HwuCRdvuUyeqcI3UCCHgMq4IX3rNC1JI=;
        b=DWVJNnp42WccuiRiDF0aFR7PzM1+Uqq+bTzw9ULBuc52QuZ+Z/VKLP5xpEk2+MzKu8
         EubHs9Ofkl2eqgjUMZwp4sZ6lFqKHxQkg4ZH0w8zpyRCgwjK/dC06oaPIXkq8eAFp68P
         r9bGXjqwMMPZakJKpW+lsMtcZnDyQmV5rNuTvY4XFMQ/2RFmGmb3YSFRs1qBNsKc+bjW
         tsXR6UlXE6dXMZf8JbuQ5YFTDTPySBSHPEUOYcDJLOdrXXV98TlIvhMvL3zesgJUPKWA
         6VSEJFlKYFyCIC4ygs8kWfga+6pOxVrxlksOKIQjRLJk7o6nVLfTz28eg7cUi6EzIjxZ
         g3SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738033; x=1797342833;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxf9rnI3VN2HwuCRdvuUyeqcI3UCCHgMq4IX3rNC1JI=;
        b=L2R7TpAVDFM/tbnrXmSmc35qOXzFevQJt4mrEnAo6i7g0isO7IxLDjV06BY4fium/Y
         ZQxvg5/r3bafrrUD0sHZP2jPdn5C4FA1FBV6BpqKteCoz2kG1NcHoyCb1x/qZ2MnBm9D
         bp76mqT4/EaVYGs0u2XxiSIF3dwRYAI1gPcuj9YqZveTrdoq5JXz+3I4xWxtD4kBlv7h
         QujgoWbqYod5GXQ+Oidsu5lNqqwK+VUk+SbBLTi1GXzsVp7BhKtKkgQEGqF5jNTH87Tt
         4Ba6Lp81aO/NhUX1DIOyV3kEng5+Hkv1qLrI8ei0b7Hpnf82GAt3/M0MELX57cbNfSKr
         H2Qw==
X-Forwarded-Encrypted: i=1; AL+hErG6a0dU6ZYhnWBw0kj4vFm42cLgC6VrLIPd6uchTPG8XN0UJ6ikDzyyGAgRGnMzmhM5cnnQ5F5/UGMxL0k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/otOJHHUl6vFKavB9mIDzQygXQJYEDQDwKDXUAkztZVg6aCyru
	7vxBoQg0UAai6ZOoNuofMfWBF1lVh7QbPKTUVoJkvpIHmRSuZK0PBPdDPAiYRpmXeqU=
X-Gm-Gg: AZFdTZckuT0iKbfukC5UxJoA5Fg5bSMLD2y03/2W8/6r8D3fVfXcoFYk+75C0mPIu6J
	EeOS4ZvxK6kyhpoNQJimHCrppUU78a269XDm35qbtS+hBlH2n/A2kDaWSFb/6sG4LqCJR56xUpU
	+S1msOcSbSWmAqLPR4PjceA/kSVSBGRRAFGRa0FUdXakVZNsChMH7v0hCGvm5lBRG2A0z7REEeh
	Cxvp0RIIlTycNJK8/gV9r7CrJE+U14dUPY2kTWMgpQuooO8SVusK0pZeg+Wjegjk8+WKnwrRyvU
	KPrFVLgWeWvsU512Lq5WneszC/eq6eO/ZfTuK6UwbTRe6xRuz69JLf2Njab8YvTyW+njAWwpnuz
	Dz8TuL/WeV1mZrUo8J8G1/aqnOHChO/oDZee9mJVchl1VTgGKgeHFU+a/pOzcVIDF+SqL08LIxU
	yLmb+Eg83FkP6qWhpaD4QF3a4AIAbf14QgcUokgws/rkLpFT9AQUhRIb42FXPoYfw2wrGDelh4V
	wyhOSzg33GOvRO0QwOdQ+tWbQ8pLaC/x7V4uGINRB4X2fvY7AtOSGmEqytq9vJk/fbS1sbTUfug
	PTIsD6LIjpj9TM+QAutgpshZalpUc4sW1xXmfWeoSf/JG33GaJhCG8uBk1U5q2YGikCrW0/0Eqw
	=
X-Received: by 2002:a05:600c:b99:b0:4bb:a602:6c8b with SMTP id 5b1f17b1804b1-4bbeb8c93e4mr295295075e9.14.1796738033092;
        Tue, 08 Dec 2026 05:53:53 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc06ba19desm61754905e9.3.2026.12.08.05.53.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:53:52 -0800 (PST)
Date: Tue, 8 Dec 2026 14:53:51 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Maaz Mombasawala <maaz.mombasawala@broadcom.com>, 
	Zack Rusin <zack.rusin@broadcom.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Markus Schneider-Pargmann <msp@baylibre.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/vmwgfx: Don't use UTS_RELEASE directly
Message-ID: <axgLg4dDJ5zLSfl0@monoceros>
References: <20260504073422.1130008-2-u.kleine-koenig@baylibre.com>
 <de7acf2e-e07c-4a94-92c7-ae0c9311c8a5@broadcom.com>
 <al0N1wqMD-_z8Uf1@monoceros>
 <avQufBv3rTXt6Qvj@monoceros>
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
	protocol="application/pgp-signature"; boundary="yjm3rqmhoupwnkx7"
Content-Disposition: inline
In-Reply-To: <avQufBv3rTXt6Qvj@monoceros>


--yjm3rqmhoupwnkx7
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] drm/vmwgfx: Don't use UTS_RELEASE directly
MIME-Version: 1.0

On Wed, Nov 11, 2026 at 10:00:46AM +0100, Uwe Kleine-K=C3=B6nig (The Capabl=
e Hub) wrote:
> Hello Maaz,
>=20
> On Sun, Jul 19, 2026 at 07:49:26PM +0200, Uwe Kleine-K=C3=B6nig (The Capa=
ble Hub) wrote:
> > On Wed, Jun 10, 2026 at 03:04:07PM -0700, Maaz Mombasawala wrote:
> > > Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>
> > >=20
> > > Sorry for missing this patch earlier. Unfortunately our maintainer Za=
ck
> > > is out for two weeks so we'll merge this patch at that time.
> >=20
> > You're saying I can expect this patch to land in next around end of
> > June?
>=20
> It seems I could not. This patch is still unapplied =F0=9F=A5=B2

Another four weeks went by for this trivial(?) patch without feedback
:-\

Does Zack still feel responsible here and has this patch on their radar?

Best regards
Uwe

--yjm3rqmhoupwnkx7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsYC+0ACgkQj4D7WH0S
/k4tdwgAqVSOkyZSVlQ/KAH+z1fkVUUMlWKF/d7lsI+t6IDwPt52u8Z0Dg6hx2DH
Qm4vsuX9zhaG43so4pFk3Ii8POz7CZmv8u0vK1jD63yRZAVsenO+hh9S1xIP8HBU
jxWMceSySLOxsAium7c9TrMqnkOwwwm5HsNjF78vSw6q8JLWoegZ08CXN49dd1Yq
xnnBWwraRNsndEQrOCyeHxT2S2l1VwlcxYev8Rx5qItoWB1Iok0w7ArHICHBjFg2
8cjB0giu6MCTM4vWKK/gd4n05o76pOdvXzAgcEemfq130TdpKEMMYgpsByt454eE
E5wbarjLsdGyqbFPRxIxwAZAW0tKig==
=j+qK
-----END PGP SIGNATURE-----

--yjm3rqmhoupwnkx7--
