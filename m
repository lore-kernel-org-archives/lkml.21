Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236542;
	b=PwkFA2cMhcDA0zZON8Plxe9U2wucuX8m+5bvA8DIymh9qJJrOkFYvbPSZZEyl6x2dy0c
	 Jtp70U8j04+HkZ98wLp2QF5/5/okl/tq63Rz5e83HZo99h+pDkaQuLpCY/iTMjt/cN+sf
	 pzCQmHcqboOLhKlPyBn4m8Rpt7v4maXe8uGeo3xKwezDU1WCCy1QEHc32d95TIGzEQp8x
	 qTO9VHafiKYGVDGpuiEAvSqodpd+TkOvJHubhGM/dV3YX1KmYT05YjroLZR1Ol2UtwofP
	 VyN7+2fNUJ7AgaMwqPhU55RgoWmdJoAuwQDfaYm2WnT80l2d/3dSZ99XI0DiwNABM7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=T/plLcWwUEeFcZvbsqwc8CBMw351+qus0EJ/36UWfQ4=;
	b=dIZ3njvHAQ2F6E27aIKjsmtr/P5KMNeRmxz0lJ4rRxcrYcI/b01g8B3L3usHJYYZt59Z
	 cIK95zNKLit4IryawJZ0LNMpKutDA5DtlygVNE0IhqDaVagRLRcnCgiTPrpJu+1ZrypSz
	 kfCA/3I7JySg1GVQmyyL4xDT8xw7rhs5WYFpOTJlj8UbyvYUPBntXdQJblna286+k6wll
	 yv/pwGfFe9TNq/B3H8FcNXCilQ+XSM291Tsh7ne17GSFO4th/oERJ9gM86rH3Tnj/jqap
	 sdGR0xstdoNUyMHSu9e7Ddio96OMWak//5DuH0EEz9Hr7jj0wSl8zsU1Okoq8tpdgIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="EbB4ifV/";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79076606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79076606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EbB4ifV/
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1577247f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797236541; x=1797841341; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T/plLcWwUEeFcZvbsqwc8CBMw351+qus0EJ/36UWfQ4=;
        b=EbB4ifV/MPBLBvcq2es00oj4M6Eor1qfJXQZ90NqXSND/AqrmY0/rvd9ZijWnARENS
         iZmV9sjnWFdiWjEUPd3qfSktePdlQ33dC+NseFpinMgK8V2NF3ijrWRlYC+3WWGi4J5L
         6sqT5/sPZ5KPCXDXMwUZ8mD5b4ZhJw2fIthGbiXp6hUl7EJuh5ieHHSkeRYfR2HfiEbd
         ec2zpDJml3RPmQNGtooh8Io1tqAICWGoEoBuzSPfuoiwiQg96dFWRUB0zL/gchMfjJMD
         FezRmYtvmLmRkeYr3BSbiU3ExHk/DCNj+CSxZ4UfJ6BWZ4ldvkDHDXlXCub5ouFjgODs
         licg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236541; x=1797841341;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T/plLcWwUEeFcZvbsqwc8CBMw351+qus0EJ/36UWfQ4=;
        b=v8zxLWXsqx5Imw7ffQn/b2oMO8WetWtnXfKMB68VaU+If7JcZ//hW0hy0TElJPg9cA
         kt5bRnviXX36GjuXr7B+mF1lvAUxqRpys/dL8AGmzT/KIZbEp6Ccae9XKQ1Wworr4ygf
         1kNnPxNJzxCdCXPQQSL2dZON4gP3TxDrXJpkp+DTYQ3/AMGy4cQoKIZv95QS7oWEJhWw
         h/X3Fb+vH0D8G/erVVfqRw/SqhL+AHUYhhJNzdeqXoDPDaHmeu0azaelY5/jlOeYzVJA
         tuqVybEPgdqEvMKbo20hick5CQbU6kUtXS81332vp6aJ+HIaBJjiYC7H8qGja79wu00O
         ysQw==
X-Forwarded-Encrypted: i=1; AL+hErEf+ZVSvc6Utcxia891+B6463tt/E6eohMsonnq6vX2zyw/hY0fwaMBwZHmMMwx1qWSkxQzZ8gVda14Qn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOL+JBBfWHL9U2sbR3V59VG4trWI+NLZDxbtY0x391UEUbV5u5
	UUcXin7zJ91LWAokaZr4nOGG9GTaRd29xPMv83zWiLlwyB+RT5zTfYDsMiCX6pFXq5EeK8sVWk3
	Xs+iDvj0=
X-Gm-Gg: AZFdTZfoqgKqibnUstx96gpxHy9gIwDUYwo3evXfvgtxQM/d8sCmnr+P0Ll4x8ghMjf
	TLYY8IRrCyfbOpX7Uao0tn42Rhxn/EaJcu3NlbpnKl4DDGo299FuWPz3N2SVPgxt8Pyc3rIdcaq
	FJUXy8bGXtZ2u3f2SRmT08zZodrns2maS0/1ukY4805gbDqXMH/P5vmNxx0/g28FhBUazVaTdmx
	v3xdH4Y5PKfbLu/p1uGRYVdvn0uqE85+syxnBjhix1mzrvvIeKipAd2gjVstbn2z5jr6oOn45qK
	PRLtKNe0PRDx//fWodZs9E5dmm2ltUhOihLRPhlsXNuGDE0lYUtvZ3P8JKc2HZYhZkoxyvv2UfL
	aE401gZ8pWp/KY3COYv2l9X0yLjmRHRJZdRRVt54sdisLiPhMUkdaM58a5AN/tqLtnQ+tmiijiC
	tsybG9h3Hss3bTba6MnJcggk54t7FYM1x59cn08uU+/dT1f6HOHX7B0Yx8B2EclCq/64FWZm3FW
	f00KbeuLn8gETn0guRLXOnhewcr/9SAABZuhVrk/SgpfFqv1qcFP8Pv+F+E/ecTocNZ7BY2+m3q
	NXRMnc724ufnL9pI+UHdkGhcEJM97ITY6j9QDD9emGqFWAKZeZNTaAlADdUQFZknvblJCedCSpF
	Vr3MGvE9QlZ3J9MjdwwzOtwMUeBaMlp01jnXsmw==
X-Received: by 2002:adf:e19e:0:b0:491:3fdd:af42 with SMTP id ffacd0b85a97d-4e4e57720b7mr10239268f8f.37.1797236540904;
        Mon, 14 Dec 2026 00:22:20 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209221sm7866159f8f.13.2026.12.14.00.22.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:22:20 -0800 (PST)
Date: Mon, 14 Dec 2026 09:22:18 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Daniel Palmer <daniel@thingy.jp>, Romain Perier <romain.perier@gmail.com>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] pinctrl: Add MStar/SigmaStar pin controller driver
Message-ID: <ax-m6-23pnLpF2uR@monoceros>
References: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
 <20261211171601.2032235-3-angelo.compagnucci@gmail.com>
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
	protocol="application/pgp-signature"; boundary="xhb6qjr3svpxziri"
Content-Disposition: inline
In-Reply-To: <20261211171601.2032235-3-angelo.compagnucci@gmail.com>


--xhb6qjr3svpxziri
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] pinctrl: Add MStar/SigmaStar pin controller driver
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 06:16:01PM +0100, Angelo Compagnucci wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/platform_device.h>.
<linux/mod_devicetable.h> already gives you of_device_id without pulling
in several more *_device_id, so just drop <linux/mod_devicetable.h>.

Thanks
Uwe

--xhb6qjr3svpxziri
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfpzcACgkQj4D7WH0S
/k4rDwgAsGCOJJQS63ue84OnPqLqwmgjowKKsWCdMYx2iRQ50UGjVDFVyv0L97yU
rQdlhHLufYIX4tfuKvLcI71EPRqPQA05PtgSJaIrCoqAhOUzGYjvTCDWzWYw0rdN
3AoTgsWT6Ent5df4WeGEa0aMF46ouVFRbFYDi0kxnc8l4xxZ9iqfgZ1BVM9OpnDc
FXIpWU7spbvhmNknGBPyx0zeelABt21wrDza0t4iqyZ0DDMV132oijXYODlbe9b8
yzM0Aw5dJfoiwk8QrekezTxGYdeWovnvb+C0Px0QHhHRoFxRHdaxtBOOAUIk1s3w
wHzCYcikoywI1OQh51Gr1AVvrE0smA==
=0mrq
-----END PGP SIGNATURE-----

--xhb6qjr3svpxziri--
