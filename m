Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840273;
	b=deFy3OiMvVvSQ1z9v4S2nTXuIBw2gaqVTF8JXByBm0FWEOncKiOvM9KbLPKgq9SVWu8D
	 FvV+tiM+kkcSuXG3IrTzhbv85oFMedviifSSJSii6RDmJxZjlE31l71idXU+CJuwEjEvL
	 u/9xoZGqeRlc6yMDhoYI3iO+T4c2O+7nFkfAW95kMTXQH7LLiQniWu7b54K2eOD9pTCgS
	 P2hc2PLcplP3IlKi9iht3bWOHUwCO4ueDXdGu+fCBdPNhmLwUHVT9JxeeYB3oC7ca3OwC
	 zSdRjTbuHxB6VPZ/KDTZF4J2kTmGmu5g0cgBj47WO5EF54A6wNhTHClG5KGef0kFEjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
	b=c92dDI5eAuu+ZJD+Zwwa7AxZA+H894YDgTD/JRiW02Jn0wzD+Ld2jkBdSgmPQzxSPrYG
	 qGC0kY3Bg13zlHHIZfds3bRVnEoWHN0N4/BiqZVrm7j48XleJTlEhQ/PPNQ21IgEGOdJq
	 vWgBT9sdqdKV8ZvQWjIToUncG3XmevUyE/Pd9wLvSxvwbDTrbjf1/mw6Sj3p83SAsyNnJ
	 LRzZiMROH09FdU0+aEGNtY4y7gnyqLrBziHFHxTmvx6rbQ46J+yof72ixX5jIxo+tD8uw
	 eqo4CYSZdqC7jN4c1Oa3CCx6oHfGuJchHm8/sAVqvJodn37iUVfrS0vDHlc7z9+xAjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZP+OqTyD;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10A2606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C10A2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZP+OqTyD
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso2267136f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840271; x=1798445071; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
        b=ZP+OqTyDccrVPM1tpTr4wyeiOStw6IsThkLhLnUkv0vKmXo/CCW29T0MABOh/xmyFu
         ekVhkuXlvdrXvPEcUUwUE/VH5XoM8ugp3fxvu1PdLqbS2gbkE2um+NxKSeKx+faLDM1Z
         qaSXxsQKpEXdhQDWUG3POQBmAUrp/wCdDF7XBm318Ua8SaFSoYjamcF1oxULc2OdtGDw
         lnmQlJzy7avwLzKc1DWZ1j2dTd1NoG/MBiF9pMnyONP40+EPYvXQQsmRmr1RJtMAREdb
         ee4zvVZvRZP8pclCmTqPJRaviFwSyOFA8uJW0c6RU14e6W9I7Cdc2S8ahl380BMzOZB3
         UjNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840271; x=1798445071;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
        b=a48mLKZQpW73AG9H0JRQMYqsrcrg53SxinoPUdgSr2rmo441jUJQ4kdzr/PGnr1eB2
         FMAKJZpj+c5P+y3Cd3KxUceLIoH65gDXq8qIpJZWx/xrmuSCHjDtSld6/eJ9usJjLR8M
         VJqbs0MTKqYamhCDIu7QH8Y1MPfQybbyss/gVu6OSLMZllzFL3emLZ+VsKU6Y0RItnzI
         gZ17ku2TysolTYb1XBBxBfq9BRurOUKVUAajXRYCKfsmXJvEZm/pc7D5dLi5V+35Wq0V
         uHi7oYTBTlZk9lBsF/VrtNvoCPiRk7oxeBBp4iekf+1MpETIqY24ZheW5/k0q8YDPVTc
         vx8w==
X-Forwarded-Encrypted: i=1; AL+hErHVJ9nSnROVpk9lPKaxDrnKdoxR6onMZuZwy+7RX0PFRtASUrPa9a4byMns9mxc563nvBuYfLqYpO7Q1eA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGd+LI4zU7Y1V+YyzkLTHkpVpNhtWjW/ysMMmxJeH4enseM0167
	r5Hxi9G2lYlZ9fNTih3zHw5t2uAHDM4JsyEfZhmGJNCvAAMXXOqlT6hhYmB9yJRkfy4=
X-Gm-Gg: AZFdTZe59j9G8r8IRbUN3nRn2IVedCSTkMoVWN+HoFNUdi2Bno7nfe1j/SQOe5kKRQo
	50/+BYB/ZCD6DZN8Q9DIKbKizHC8C4wSuolqsds4sRg1lQ18BdSQY8rh3n1wVCn3Nik32B/+ovD
	diCaHAb3kqpIVNrJIUELWgVx+n6dvG9ZZqFwMIWocSdesmXNzXsbJm81jKort3F/ovC3Ek7jb8E
	vtQDgwkC06PGliulIL1n38EBI+eeiV1yW32lCt+vfeH72H9lJm+18Ridvtv9dMs7AzwoOyOPTIh
	bU6eYLODh/ZVL0pnZJSAUVpYPQL1Brx0EOoKuzGzNlaL9wTho2ejhp9KdzMhJ+659x2ZbStB+Qc
	GMA268n1DGUwQ4mOhs3RfCw87P1HIEY9rxbOpzLQUyKpgFZd3w+bdL64EZZ9Y2OUh8DjF7tfYyO
	8bmVz1dkKWzmvhUV/1ffNt+NJHCLeE+go2Re7eR12VI8akxJXXtW39NcG/f/a1Z/qhqzgJkAO5+
	d0Q7X91MDlawbT/ukNEVGseyovqIdOZ1TMQ80uD6Js5qTwHWaPBHsCWB8rr4M5fEEYVWkwUoi5V
	OQnonJsf1J5pEO3EVQHBijWMc0RNzQjRtYHpOEQuJ/F4BeaMFp2gQvne6sb6YL+naI523+oZ3y6
	yfphbPDF/BBeiGPLeE6jdhBnyXIeQoNT+WPG4LA==
X-Received: by 2002:a05:600c:4ecc:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdb28b8133mr109556835e9.31.1797840270825;
        Mon, 21 Dec 2026 00:04:30 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm159001695e9.3.2026.12.21.00.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:04:28 -0800 (PST)
Date: Mon, 21 Dec 2026 09:04:26 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
	Konrad Dybcio <konradybcio@kernel.org>, Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jordan Crouse <jordan@cosmicpenguin.net>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Jon Hunter <jonathanh@nvidia.com>, Romain Gantois <romain.gantois@bootlin.com>, 
	Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
	Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
	Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
	Yassine Oudjana <y.oudjana@protonmail.com>, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, 
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
Message-ID: <ayjc6_HlCSsanj_v@monoceros>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-41-34de6f321794@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="u55gmjnuyawbpbtd"
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-41-34de6f321794@oss.qualcomm.com>


--u55gmjnuyawbpbtd
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 01:12:07AM +0200, Dmitry Baryshkov wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>.
<linux/platform_device.h> already gives you of_device_id, so
<linux/mod_devicetable.h> can just be dropped.

(Background is that <linux/mod_devicetable.h> is a dependency hog
pulling in stuff from several subsystems and thus making your driver
dependant on all of these. I'm working on removing that header for this
reason, so it's great if no new users pop up.)

Best regards
Uwe

--u55gmjnuyawbpbtd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3YcACgkQj4D7WH0S
/k70JwgApyHg3tqEyrmJtYi/TsVYE/BgAJLdXvSHkbXf1BWTul7nz7L7YHtnfccT
+mkMVRNQDauX/zR+Jjo4EessxwMOo1205VxodM8EUunQEFNufato7ArsNi9svm8k
CjCsla4tGswXrB2KpeVP+lQVn1TEelB9WCZ+mQVQ5Ga4BIyd6UZnpQoYmYpf8wdE
Fw8a1CQR75Om6tWoDVb4e3dpyRkJcQmVccRXZLVaPvvxQFbUVX09LW7FZ4x847++
Zuw6zlzfpkNQsZpUUKvY4uZk6mwY8RsP75ZrFJRsQclgmhiKBwnpKwDbJaM+7Ber
1tAHM3Ck0CvOhtrxWF2gDawHdeQOnQ==
=V+Ar
-----END PGP SIGNATURE-----

--u55gmjnuyawbpbtd--
