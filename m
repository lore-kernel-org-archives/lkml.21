Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481398;
	b=hJwvKIyB5/esZuYh71Fa1QPPPHUzX3hGpbyaZF8uJg4QNsZffb0LDJX5BxvM8Ki99dsP
	 uvXhkVi0cZIktQICfpmGMHuWlQnjFMcE3N5JUc4wTpIYPq90vtHQBW/cluvWF4kkXIcZe
	 l71xXcocL+XgdaEwrOzK3y4GUrVE9w+OR8km9AieUsreJbOzQHi3ZOd8t2DmfVi6ooQex
	 BLfxcKamBXplBK4TmPX9lyUHN14aIZZVBVOfz3Q7d4u/BxML8Fdj/3cwDzyLjkE8qu2Q8
	 ukqAyddzB0Vs+p9tv/6DOwApqUVDZ4m2boFBWIBohn+B8Ew++Ag5PVrZ2dQMnUPU36g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Pp705/ipg9wVJsGN34t3baGUCVVe9OSr0b8HFkvM1EU=;
	b=CxB307nAlHuVX+0ybBKIIdnHh9D1GQiQMnBeEUngRSxoEEOwAX+BrMBcRMUtnlmgt9o1
	 l7LbLkeflUz0qP+paIR43d4fnABsSlrczBgIKoGXSHEkBUGN2Eg+AgAfT1COdE36DPBsG
	 3vAuGX+/YUz3OvD9l7Jm4ioa+V7fq0OD1HYBlvv8qy1hGIlDFr28sd/Wrk6xxKvkYDREZ
	 6XpLF4yeft3ZpQsnS8Z31VtKUeFesEi0PLT6yX+ZvkwtWX1VoBgckcguv+QYDZxT2XCkv
	 mj8+or6oC/COMrr4MMArqCijcoZvKql01P8eVa8t9jYuIq2G9+iKbP7OSrco9HUsF6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LmhsYef3;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8447C606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8447C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LmhsYef3
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dee593f18so1977571f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 06:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796481396; x=1797086196; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pp705/ipg9wVJsGN34t3baGUCVVe9OSr0b8HFkvM1EU=;
        b=LmhsYef3fXmGQpYjvnt3T3e3REiWcfsZR1gmLCfCmC2jPLHOHA5n0pgVc+Ub7k1IaP
         K8Ka8K7KSz+9mreYRh9HNjdLMUvRxbh1/LNrB5nYRj1IuktTZkN2zgwpIMpFXlY3qrcP
         PpnDX4ZqS+FJfEY8r177hvD6daOqqfv2uNPWKjQd1rjkS0bnF9VI4219Nv2Xx3/KDxNK
         o8T5iyCrBanvkdwcamDJUFzLNo5maKYKJRtU+FMUSJFvuDVtFteJpsbY02zrDxthX0ie
         WT2L7+rAYgUTvcb8KQQynkwlq6zwnj8Mc3QyLaMvjCw60bMf9Ijk1W9Fv3nYRQyuu56y
         91KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481396; x=1797086196;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pp705/ipg9wVJsGN34t3baGUCVVe9OSr0b8HFkvM1EU=;
        b=GqfiLb6CkyAZjfYocPLV76QWvQ8PxyoGMXHpgeybDsIsYsh1flqK/ikqg5uxmZTN2N
         R0q3JXODT2I1fkcZ6PBcxLjL3yT5Rdb3ldq72GagoUsBol7tGwoyT0Z7hRuWLnL6SObo
         HLnVdvko1FlM1FZ1WIW35aTkgNeNE/8pcuiwgDsddxmT4CDfjQZIM/4ZC+C+Kzy/ZztT
         RzjNprO797l7PQP0jpmGTP9EGdzrcK2hqKmOkIX1yhKvtpGkviDBc0MklXTOF+eQECFM
         FnAE9CsGzzaiwSVY4HIamvBN7+ZQEzBxDx2D/IuAcVQcQE+CGl8N0g+TPnxrXgYO0D1H
         N0Yg==
X-Forwarded-Encrypted: i=1; AL+hErF6IX9C0PzHTLfuM/aGcgZgVDEGLaTQPLnOOA3mWkWUaNVyUfpgXMUF9YvONnW/huhLSv7S7zH3P9TsRYY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC/NRn6W9dowOonI/gQ43R6U8u1fdPcKfeWgFYppCk0ouYiY25
	Db9S/ifud+yTeoKxt46qO16HCVdRaPpY5kL28dwFx/TDtL85jKIEbZcvCF35BFezGQ8=
X-Gm-Gg: AZFdTZefcXVeLdf/uZ8bdeMI/Iy91z0Egc+ci8xbM5oAArQSIjZGmD3i3xuFnn7SXRd
	l6yNQBDBbjiAZrsy3Mqy7g5G9RE+FAEkwy08uYPQUGpJt+zCgolk16J1dkTltgNOEVhuQwQsDjy
	QgCidA6+6qvKeVrspyVfQRpKVmBSX0D6fvt+rOJQzAPvgf8HxofSMnDW3IiK+wlIsbMvHsq9ncc
	RcW3aWAlsOIzDkL12OucoTE+tdiIcUEkRAyd1niviZiNVyyh2y7bowdXElo9l3fWlheXP2wXuPi
	pACQqAQ887Yucv4mojpOJp8T36etA0XujM++DaaQRCyYVnjpuS0c2tTqM2M7yaFXUwxYRaM4BrV
	v5fWd7m54Hp6XgnUkrj6dc7FN+iCgUoVPnEPrpO4UgPSz6/FfgGsPAiGR/fqu3196uGOvx8rZCQ
	5Xs3/iaSUcQ22/lh3z1qVarIRrOBmWVYwPfYr+tiG/PaCyj61b7fl3qkMjT4Fh8SeINUf7utewt
	9Fv6eD9EuSCxUmKHfr3o7iwckvgzAnolPuBiGem6eX+lcrZRyUb8Zm06WpiJmCw0m1o5c9gxYt3
	bCpuOSNckh+14sYzVUQAQ8I3OsAgHBzV5G/UhF+KmfNQeUotpLCqYKvJ
X-Received: by 2002:adf:e001:0:20b0:48d:fd4d:7fbf with SMTP id ffacd0b85a97d-4d1e291e15emr7444778f8f.4.1796481395864;
        Sat, 05 Dec 2026 06:36:35 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d17426821asm11167191f8f.45.2026.12.05.06.36.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:36:35 -0800 (PST)
Date: Sat, 5 Dec 2026 15:36:31 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Nicolas Schier <n.schier@fritz.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, 
	Greg Ungerer <gerg@uclinux.org>, Sam Ravnborg <sam@ravnborg.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-m68k@lists.linux-m68k.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
Message-ID: <axQhC5QzPXYJPSnf@monoceros>
References: <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>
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
	protocol="application/pgp-signature"; boundary="2vxsqkjdkndiazja"
Content-Disposition: inline
In-Reply-To: <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>


--2vxsqkjdkndiazja
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
MIME-Version: 1.0

Hello Nicolas,

On Fri, Dec 04, 2026 at 04:59:50PM +0100, Nicolas Schier wrote:
> Use target specific temporary files in possibly concurrently run
> targets vmlinux.gz and vmlinux.bz2 to prevent mangling and build
> breakage.
>=20
> A later beautification may provide a central cmd_strip macro in
> scripts/Makefile.lib and use that combined with cmd_gzip or cmd_bzip2
> here.
>=20
> Fixes: 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles")
> Reported-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>
> Closes: https://lore.kernel.org/r/axLT1tUkIwtwx4W7@monoceros
> Signed-off-by: Nicolas Schier <n.schier@fritz.com>

Yes, that looks very likely to be the fix for the issue I saw. Thanks
for acting on it!

Reviewed-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Best regards
Uwe

--2vxsqkjdkndiazja
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsUIW0ACgkQj4D7WH0S
/k57tQgAhNBhx6cbU2UHNR2NnUsiQBFWdjlzfhJK6ssMyg02M/L26qOehWhOsTxB
QDHtAH1u5KBT+gziNyCTOaOlkw7OPVVGjkk0MjIVKYYXpGGPcz8HeWCBAAM1F30m
oDmeLcs41GhZWVQrw5XVZpUc486dh09I8yCCad++1rPr2a0fUgRKCPzL3Dmx+19j
H1MKPFXPoN3Iv4YjNslk6Y0glALJs+Q7XJEowrtDw3qXAI13cY5RPRW0O3/GTJig
4yR0TFACliQGDEnZ4iD/sYdlTsusANWciWTyTWtIdvRAnNRCXx/xwLWoSZoYECTd
2BC4NIr+QbzZmuHJ976ZUx5AQ52ULw==
=SsPp
-----END PGP SIGNATURE-----

--2vxsqkjdkndiazja--
