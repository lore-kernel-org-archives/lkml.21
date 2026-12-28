Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451047;
	b=qCBWUmSUp3iEY9pa0u8w9JyRg91k2BWwAeOqy965GuaZjjvvNsO5++/TsT9Pq5ha5N2A
	 vpiGmDyAQ4kfKnkFK1JSocUULHFqe5+SLU6iyF1B6cPstTc4v1fvWLZ8nFy1HJMc+d36C
	 OuZqFPvP/5/CRF0xLj2s58viTkdAUJIHMQuPeE0MI7HfAqF7WezbPF54hqPLVVjyODqhf
	 xdBM3rdRvR6MVEnYkX+GYdIXw2QenmYtLgrL9HeitFBzOjPFgKUIO7wOSR2O0K0bSAI6H
	 0zexl2Vtpgz2Npc8U1D1dNvnBkvr9RIFTKsPboo7RF5uhHxUyDugkx7VXE1RUPkoo5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Uv/5kxb8CV+T+rIEixGtMogwOcdMvC8G3D5TUT8v89A=;
	b=ZRqlAjarBaIgjxwHOzlVbwRD6a651c1kEyytQCqBYuxcU/02akXG3UrgWNHx3VB+2509
	 MZfe7o0RGd0nqypvoDYtFqOdRYSBR3WtSynOoE+KPEs97754WaFes+8LfyNUvkFUsWCGK
	 Z/0WkSXh4NsO2a/47oRzpdJpKu7V0gZI1bXYQ+SkM2dyG5Woq+jNXeBxV6+SWtbergY0r
	 hsoovbHVpxabDRdmOiduzAdZQAraSFnWlLgo6uia9R+xiQJ1rvw0Wx7VAFXmRCCryxYwl
	 FtdWIW+5W9zw5Oq4Jk/PFo9UHLeCJstDMIw8qTyX8P67kl6vDLSb9PsFhEWHps05jzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Rqk3shHk;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480F8606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Rqk3shHk
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso46174455e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798451045; x=1799055845; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uv/5kxb8CV+T+rIEixGtMogwOcdMvC8G3D5TUT8v89A=;
        b=Rqk3shHkkfducgqO3OuthjGcnzYUSaFLffqdPGgdXYQ/3pI2LztcfR4cU2Ax5jXVCQ
         xJlIH/wr5E2La52DxTZ2K28btALzkr+6aIj6914yk+C+TLLntVfUvgtbHmmDzZxHQADt
         gWg1OxEztA99XzRRjeubN6iBohz3HyxTK/PM2uVLEX5sETKjDI1LRhLnMRXP2jkF1ATQ
         YjcuQJAzBI1KOWdXZgxABCi/+ChRZ0nAEJWbI4adZIuWtZS9EbccycvkKyfCKKvOj52b
         JT/QUSXCafskDhowbG478h34EAbo7djrYQ8fWvj1oh956MPlCIhXjXX5yznfhpKJyGGB
         0h1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451045; x=1799055845;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uv/5kxb8CV+T+rIEixGtMogwOcdMvC8G3D5TUT8v89A=;
        b=yZOAznfH8Ven2yFhnXiAnTDGIl4Ha5FJH0D+dx2JXiVkvWhl60dQE6SPxOSCvfreHC
         taGP2ym5EdLuX3wlbb4KxgaSf1zc+r5dDqPbOohUfKxfLVsMjLY0TpZAKq+JE9XoTAcY
         wvRsWO3aoodRRNvbudwovreOU5Xw0QT/X2XIKrS3yi9wOVYtRlctpeH4bWCYn1wSexjx
         9TUkgnIXUkkr/uJiIYFVp+KIUA2R0PfmpkU8oi8pI3AYHv7Kjz/OspTxknV6tFmGlxQU
         JeieRZ5kQaWE4qmLZvxZ3DpybUFrcRGJcE3fZVLTqw8LA9PxYT6ajswRjXjGqRyIDABF
         cWfA==
X-Forwarded-Encrypted: i=1; AL+hErFhkGMVK/1Xt9uUJQIbZHhC7PYg7PEdTOOTwA1egBgS6sP7TxoIYDVzxx+NnohNUOHUtHu2gHwgS/Xbw74=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP0y5bbxTFTLdBMZ8Hzcv4iD9FLxsGss4O51VC3UEYWoOWEJ+z
	Matm0uli/X4Rc5wPOJkfbLLPbdcMoXNfxi1ax8y82ToDWVUftweEVmVzbL56Q/43yok=
X-Gm-Gg: AZFdTZdcVGk9qquooAkyA3it/v5KkUpKi6jeADhIZGiM3WQzwmTPoGVwSEEsA55Ow+V
	E9nWv737qhNWKbdMZNDAoROTlsSySX/1kni4y4QkPKUhShFrVWO8z6Hxvk7NhN+6GFFLri8nIvm
	LFRnXH8jOMtRtj7V4aex4eYcy1IhmBwId3SQv0Zd/AAUYu3kygBl6UItaB6dkU0m6b6CadQf9rE
	uh0cVAIW2suDvZNd16ScltqyvINif0UI8WYvbSV2/AMd/bqR6AYopCRAB4ZGOTYnAYM086wP9fL
	QJjL/hFiQNTQHYq+POVVCEGedhtC6SRIPPACcyT+LTWQ84+WGVQEUxRXHcW022A7xB5/mYOJO62
	Ukx10nbzXarxE5G3rsu3PY8VDDNb72NedAU5uc0mefFwbqPMMrbDXBa963NsAyOvJJKvG/Kq5og
	le8EDWuQ2catPR7GcIABoWuapnPmUimilxgsp8vDGePxld8p6F6AU7H4TgaILE0HHe5Poc8IVjH
	xB78MnHKc74tItlI8GE4MhhxlfOtHJkXEecnCOwtjnLjP5Qtk8WKJqaIqoxjZS4z/djUkWdoFm4
	kjsKlPmNPSLkbjkGGgxvF/Rjr0oZebiJ+Vbrljf/LsyEM2LOGEXioBL8sZdaILFB0GxlpBOEVLz
	cLg==
X-Received: by 2002:a05:600c:4e41:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bdcf8d0910mr311274375e9.18.1798451044606;
        Mon, 28 Dec 2026 01:44:04 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm540522925e9.1.2026.12.28.01.44.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:44:03 -0800 (PST)
Date: Mon, 28 Dec 2026 10:44:02 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Adrian Nguyen <thenguyen1024@gmail.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Casey Connolly <casey.connolly@linaro.org>
Subject: Re: [PATCH v4 2/2] power: supply: Add Qualcomm SMB1351 charger driver
Message-ID: <azIud9Ccb2UKJh0f@monoceros>
References: <20261226123826.63923-1-thenguyen1024@gmail.com>
 <20261226123826.63923-3-thenguyen1024@gmail.com>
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
	protocol="application/pgp-signature"; boundary="p5mlxbs4z4f2fktr"
Content-Disposition: inline
In-Reply-To: <20261226123826.63923-3-thenguyen1024@gmail.com>


--p5mlxbs4z4f2fktr
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v4 2/2] power: supply: Add Qualcomm SMB1351 charger driver
MIME-Version: 1.0

Hello,

On Sat, Dec 26, 2026 at 07:38:26PM +0700, Adrian Nguyen wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. All the *_device_id
you're using here are already provided by <linux/i2c.h> with less build
dependencies.

Thanks
Uwe

--p5mlxbs4z4f2fktr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyL18ACgkQj4D7WH0S
/k6t1AgApeGGLBffEC6zLJrKbx1lp1kRZpFpS0PW2JIksMu8/Zi6MU6VDGMm0dnE
wV9nJPFoYmy7kGcJ+oWwV8vTlLS9f0VtvvhBcPqeqWMBIe8X7p0pkdYjYVsREsEY
GVjk/aN5YdAlfgftJgDAkUPCOwdMHj3BZsIrYaSZfDY8/5p3HArjj7y/faGsdX5K
xpl/t+Vv+hMFw8rDJviqHH5mbRrbcD+IWHDE9Ql4h+By3D8TacrAazyMdXJVoe//
2g1ihx5tyUsxqN7ruAkfu921N6cmamsmmPGGMCGphcwi2Z6sA1LO2KGwH6kereoV
9B36JhhiUzMI630mDes8ZuoObO73pA==
=72Vl
-----END PGP SIGNATURE-----

--p5mlxbs4z4f2fktr--
