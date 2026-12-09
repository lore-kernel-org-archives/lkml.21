Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851523;
	b=avsq96waKKUkhZGu/LoyzHxJwLWhswWZ40m5wp7WQKUCY+76QR4/64lXXflQ4gmTmGHl
	 1hkZjeNCEE5zgrAT3weyLmUq3YwkQBclMuS/737EgyvFKFolBJxI4Rsa/3fsz9iykzcHE
	 1VKnSenQIM3GYNOhJVTFMX9i+dZT2Yko+XXaKEzURq5UXbbHtUrucSKxpD0e0BPDZlWWn
	 mmAGywqnZ64GlGQ+8ou8/5ZI6piU79ArKicX9noYTK0j92rZzNyRCTFmMIH6sBQiL75wp
	 p46D2JwvaAl0oxKQCtY5e+ot5n+6SwvXVGXf0c2FTtRFMf20Hd8du2npkfHucZpjPOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mUZFk/3ZRHGc3Vr2hstiTpG+yv3RbJTditWo8DxJbJ0=;
	b=HgbEOat9ONVCEAyicZrYLmZdhs7iVByb6/A8xyRCp/vFpezoiJuXp5Ed4GJRSkWXm00W
	 jOhWsREbG99RY9vvgRQhz2adlmzuoYZEC+Mtk35PhN+xZO+CzLk46jrJR0uK6mkdEH2AF
	 6JHYjlcPWO+B8WEbHb+Pjx0mSmFsXDUMMW+6pHjCLQC+EjY53OKvWfVo4rnwrI1zJs+35
	 iAibWu8BSreti3V/xrSeELTkNH0x7kGr22wUv2JKgv2NfaTKDBuk7bgIMGZC/AElkcWxj
	 lqXDRFkHrtCjQvGYA7pVSDukx06kZlqyE3MLEQlZJjLUtHqYAm3ToGoSkBGUdDbUWrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PpHDHz19;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCDE606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCCDE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PpHDHz19
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so11084975e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796851521; x=1797456321; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mUZFk/3ZRHGc3Vr2hstiTpG+yv3RbJTditWo8DxJbJ0=;
        b=PpHDHz198gyk2ySPFfyZGJFKIwRF8daDGQw1wTTuVJ6ywV92Kz6SheeH3jb3EW4gak
         Ip+ahGeBhgiueHWu3AFBra1Bxbg5G+vjxCjosWzuskWFsQY6lMkg/otd0foWxnh5w8pW
         d3+6BMCb39Iq9/Wjwrh4FEUelkmYwJuG1rMq1bJdrNqt1eY8LTbELhytxi72UDC8/fok
         b7nGSun0CNotxvOJsryY2mVxGkJjOrCSfifwEUh7cCW3zLhlmQ5RkzeR3/EO+3KqKAql
         uuF0NnPfsBsT00ULnmAs4q9/KRnNHDRgr8xT4KIABavxi1ouaXL2ibCVzE8pX2QATFwY
         axMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851521; x=1797456321;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mUZFk/3ZRHGc3Vr2hstiTpG+yv3RbJTditWo8DxJbJ0=;
        b=YjK06MHyFT9kSQC2K8t+vAPuoaAJ19e76wZPlG1SIXZsh56/qSaFZyW7RrlyPWU6M0
         GxZhBer3AoMrgl92PDwfabR9Qhz1zbGNvPmTsleVXQo1mh7Iff6t0KBH+t91Q3Y7XdjI
         7iTvYZa5QOW+fbotSnqNV2rdhBcYjYjmve0gA/vyogfzI+SzDORDMuyOQQtLJaGfMrqU
         mwQ2B7hUQD2XmEh+5ebo93LszsAeijacmEeTHePS9Lk/okP+aJL3K6/fWtQb8+UBe2y7
         RiArBi09KXkcaqREIRB9MjGl4/xnXgbMSS8FgvhcUhYNR09PiahYN2ZFZInuImRT+LaX
         dRWw==
X-Forwarded-Encrypted: i=1; AL+hErFGa19HTtnRpW+IfjtwQEfVOtbBRcaLxmzY17+mXl6r53iUEt/uxfoijvmY/548SG2kcWvH0xyM7dgc2hI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LRNz2cGWxTGQRk+uEMFZ7F5kvbRalNrUpVAruoL5xXj9pflV4
	mRabLm2o8BHiVKK6OO04wi3lSUKTLI7sg8flCwoXqwM0dUdNoQancL4ob2vnCwUCrVA=
X-Gm-Gg: AZFdTZdzMgjLPbCn77x/ZBEQ30PDMkAzqCjatLnzjn0kcP2yJomcXLE41V4b8bqfmdr
	dxuTvAR33eVmw7CZmH/9At6kYMnIwwS/jjUobjkRvoGEJfYyvk3i5iu3dUkcNS6m+keCppLexag
	OFfdf3Yg5rkGfYzDh46RMA5CuZZdTK80qkWncvkWrEWLGOTtA7HrPcPQ8b5+/dzGdlsQk86tauF
	/tl8mHBl5/WCtTw3R+DzWsJ3P5LB32YArCwqaBLWXa1/d6RkYKBk5FvtmuDzeKX8iPc35Q+lLW+
	PybdcdS2Ie4a2CITL38dGDk7FP2Yt+seF+paq8tSYaDQiL8pEPm6ZsXcJUpPDSrtsJNKY+jKN4K
	tkRp/TSzlZ1smvC7I5ZqADjgivwgGl++hgLkVM0c4kC5YqukUqC+gaciXVFa9NlBcke/adlQz2E
	ikCwEX6QQ8GhPcB4NFPd9IPAI5sNVELQo3pR7UqJye2qGBSBTZ9JuRhLgnfxKKOYVjXyjRZxkFe
	fKERWcEj55Q8hxIV3cxatodtj9mv/ZN3PcJOqQiR82UnfGY6Ffe9JIHBuK3thQMQ/MiChG2J3gu
	at3auQVoESvpZAPw/ZyAvF//S0mwd5Ahvg==
X-Received: by 2002:a05:600c:3acb:b0:4bb:fb6e:bb1a with SMTP id 5b1f17b1804b1-4bc0ed3419emr72078345e9.24.1796851521369;
        Wed, 09 Dec 2026 13:25:21 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc1ad4125dsm3977995e9.4.2026.12.09.13.25.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:25:20 -0800 (PST)
Date: Wed, 9 Dec 2026 22:25:18 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Lee Jones <lee@kernel.org>, linux-kernel@vger.kernel.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Linus Walleij <linusw@kernel.org>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Benjamin Larsson <benjamin.larsson@genexis.eu>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, mfd@lists.linux.dev, linux-rt-devel@lists.linux.dev, 
	baijiaju1990@gmail.com
Subject: Re: [PATCH] mfd: airoha: add EN7581 GPIO system controller driver
Message-ID: <axnG1S3C390grrCm@monoceros>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com>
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
	protocol="application/pgp-signature"; boundary="el4bikuzukvxbtgr"
Content-Disposition: inline
In-Reply-To: <20261209124817.322096-1-shanshanzhang711@gmail.com>


--el4bikuzukvxbtgr
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH] mfd: airoha: add EN7581 GPIO system controller driver
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 08:48:17PM +0800, ShanShanZhang wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please rely on <linux/platform_device.h> to provide of_device_id and
drop <linux/mod_devicetable.h>. The latter adds a bunch of unneeded
*_device_id (and thus unneeded build dependencies).

I'm working on removing <linux/mod_devicetable.h>, so I appreciate not
adding new users.

Best regards
Uwe

--el4bikuzukvxbtgr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZxzoACgkQj4D7WH0S
/k5xAgf6A+myxtNTvyGsrR26lxdCexWGapF3/NnBaIk8x/JZ2FF/HoVdFnTXycCn
LGiqqVSuVHEK49FViVfJSI1+zGLJwDUWHAZpzZY+WRDrHUjhABviJxbnRFvXzrH1
wEwBM3Dd67R/M7TF6kTZ39IZ+3ZP877A6o++p6wyTdXlZWbB7YsKlc/NPVX6Bvip
ldQTMCuT1aeRnnie7EIqaVUwPuQWfiR9Y1gfupoNzc19ZLkF8d/6Dm/G/bp5zuXw
IbA4b4VLR8b66eggM7IPVAcZldgmTmOxU1owutzE/setMFvSQkpMETlV6eyhVZpC
Ff9uwoFnmVIy0n4nRQcOYC11Ez3LEA==
=Rrz5
-----END PGP SIGNATURE-----

--el4bikuzukvxbtgr--
