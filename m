Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413563;
	b=KYTR/Jt4lsF1IhiVNXrkIpXPHJRqsBz7QLkZkLnuoCnN32pCRAAkcoLV30zak5sUHFNk
	 7v4QnNOqEbXgGNlRq+MQCYSNQMJkjUTy3pnpzTKUPulxalp4Q5P94nAz7LH1lTs7t92vH
	 4hqfYxX5qRmQ1w3aFJBge4pmCbgpiQWMhhnTYh4sRk5usleF0U3UZBb+Qk3TJRjsR6Kpw
	 jxDX8wzU31TiwLeo8uB7WvI7tS5vxjBUVfCnOduATe3/1Cjv0NwT/DyR+hKX5jCt1sXUW
	 AwQYW4eHf47ktWF46KetrbslcG6nyEp6b4fSPx7n1PAMH48hgKNyvgzbulYEqE1uuwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
	b=3W+YCJjq2goiea1WC7WveggpfM1HDWltJ05wOk79ZuPGUodtDl9b6NN/yPL32/3OtUtB
	 B/MF1Tp6lTBOysiVSqVw+Pa5qhuWGigUg8a3mCO3lH8IcsSyKqUeTm8lOP8v9v2gr68sN
	 9LIQH9HJ2Vr9/BKibmk98JRno7Fk2RdpGIby6pYfG93XcJd1XlJp6q/hguhnzv4pOuc1u
	 FTiW+X7J/fLuNmFoFiTsMZdAXiiQSgE/B4p78HQ9jZTmxvGwBGp5CAMzTSpKLJrzUygoC
	 rxJfEuTdexXC4byUfesBh8Xz3JEXYACaC0QZTQdq1hnG9WFhj+H3Al/0lIAPDTuFM5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="lr/dqUBj";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E34606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06E34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lr/dqUBj
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so15436685e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797413560; x=1798018360; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
        b=lr/dqUBjYrsILFOSEJWTun4V/4AGjLLVh46Sxh8kweliujYGQYVXVmwviSYk9xYhGp
         ESUNCDeznZm5KTKilqD4H96Xru7UoaZ/+GsfKMvnU3vrLX0dZGck+TrsOCcs5PlajWDY
         E7eRH8vZw5B2DXZpDe7ZAZ/ffT11Y9ntE2a49PPdruvfujKYKv8xIbTuUcGUl2lg1VtN
         /UBmos3irHIJh6fGAScej6z8uK3QBS5X42uK5j9C9WuCx2DrMbgvM7z3kwOPkrt7PG6J
         xHeRfg+7gRej3ycoTv/TH+AmKR4i6Ha0rGys6Bs4a4Ub9HoM3UF+kNpbRPNNa6f6D6nV
         YpaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413560; x=1798018360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
        b=1jl4YorZgAes8PkXe1mNFQSER83Lbj8oqJR5coK1WU5uOpTGAQWtfZiTO8Iw6TS3hb
         3Mh5WhXFSJP2k13gwcDWM0SMgNcJagHiGnrf3mIZrTBYz30WiWGzuhdmmO7p+qIsnC6i
         LGJc4zfYwmMwaGcGuoZ3KGkbpwhxREbv7+UNPpeTv1c0qo9v5cFYaXT/lf09PIk9WU1f
         ezyMDQbnrT6ygYz2FeO+5dq1n2tOcKfn2wmtXvpFMcXQ2OB7rOAdclWEyo4/su2hTLP8
         s9UKEsSMVz8oY49T+smUzzXnqLU3ojZYoSk+BVLZzYNHy6wlWYmhg6jqjE9kwGtGzO7S
         Z1Kw==
X-Forwarded-Encrypted: i=1; AL+hErEnl2A/GCwnIWXtgxnayYmlCEK2mRxC8t8EivHOAp5PsAUwaOkn4tXx7IQdoMihPixnwFYvLxCpO+IAp4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZw/ell5+RPCpTh+8S+AjyqiN8Dh7Usc1QQU2f/Ta+rKCr9O42
	4wfgBqOno5aWBmIXp+3W0pyottRDkCyqT+J4c+sYwKj5oOz6tAU2CUMmSte3jSPrX0w=
X-Gm-Gg: AZFdTZe2eIF7ivvLwYrWwYmw2yGGsj4CbB3z5olOZzY0uSmF4mD4cVwup9AyLgmqDlU
	4B4VkHbbsAAs50ynF2G+rAkz5O375htdgzTHOrFUp69Kzfuk9bxHpWhKJix2cUrHHeQh/o/iSqc
	oYVBNAHY1np+ge89cSrz2RRllt4QllWHJ32jX+NAF4cmo3unvGyYYpA6PKWkvUTxqsf12E/l16F
	NonB/VFojYYaYAXgoeHzibU9dBWR+pDG9Uhefrmk0XrlP82WfUvtBzKzhgZoJssIQW+jaD/BxHa
	HOw1zu4QoSbXm1TZMvOvPZRQXjfT0itnfDKal3KJZkYHqdqUxDMHDjtfMQvA5PSlUwTAT8AdFoI
	EjRa/brP0ctLXNd3BGv6ym7XRBpD1NFzd2Uz+OV2ndR0ewxu47z2uBBFezzEiwrWKhQDtjjFtmN
	WWZdrQb7K1shhVvJ26mroOXqY0Twp4Xc0ST70daP4A4Me1VvoOkEj1jAjraPDAqnWuEzlF+uv47
	RMG0shsEXXd2OIHCGT0WVVx8U+6ePPauEogrL2QXIrwrTLc4OCRqX0+ZLa8APQpXlu0fA/AfktZ
	guXZicBkmgXrV9k5aoIQDNaTz4G6cM3E+543qw6elz8GSf/w1t9fBDArFBbqtSKlzLrQb/L8Ldw
	BA4SqZDbrBa/d7b3dov+qwsW/vcIcumRyVVriYQ==
X-Received: by 2002:a05:600c:468f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bd934885e2mr33149805e9.1.1797413560359;
        Wed, 16 Dec 2026 01:32:40 -0800 (PST)
Received: from localhost (p200300f65f125a0899534a4ad1e99e51.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:9953:4a4a:d1e9:9e51])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm146525035e9.8.2026.12.16.01.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:32:38 -0800 (PST)
Date: Wed, 16 Dec 2026 10:32:35 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-iio@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
Message-ID: <ayJaAeK_1vtuB2y3@monoceros>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>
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
	protocol="application/pgp-signature"; boundary="knwwmgmpq4vu4lgs"
Content-Disposition: inline
In-Reply-To: <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>


--knwwmgmpq4vu4lgs
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
MIME-Version: 1.0

Hello,

On Tue, Dec 15, 2026 at 06:38:07PM +0100, Olivier Moysan wrote:
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. That file is about to go
away and <linux/platform_device.h> already gives you of_device_id with
less dependencies added.

If you really want to do full IWYU (I'd say: In this case don't, just
rely on <linux/platform_device.h> for of_device_id), use
<linux/device-id/of.h> instead.

Best regards
Uwe

--knwwmgmpq4vu4lgs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsiWq8ACgkQj4D7WH0S
/k5DFwf/X8eV1qVojShL1m7ZzrJfQ6cch9NIzYN1CjnIAKt33g5v24PG9AuLHd07
aRPVIAlEYKFP0xIT5cTlLQoXlqm9/rrYe9MAohyi2VKqeUTuutvkyqY6hl+C/yIQ
b128Le8789EV4uJjXnd4T66ww1kf4IQDu7mWHlfxANogTSx2R1DEoTWt20whqARe
PuHJGpOPB0O9s8m6KURYdakX1aU2IeGhlCpEiyWL+rxcHMBEU+rVHlxjvCL4/m6K
F4tTNDZ44aEYXPWuEm8JRfFOg3q0+hSxtHAp+5Q8L6oLc2dXZa84h33SUx/NOAgR
3zeY7h4phE9/CA0D6JpXKYFW1POpbA==
=bc/u
-----END PGP SIGNATURE-----

--knwwmgmpq4vu4lgs--
