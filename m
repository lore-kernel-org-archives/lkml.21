Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613877;
	b=BQU1/B/DAMW4jmDRQDk0rXgl63bl1tFWngfObCz7STflGofbj8/6wYy4H++Jm491NY+6
	 fsaT9SPsrEP/E+KQsjVcFd8szEtqu9ufwVAYAlb7zLfH86+Ng4/X3u2VfAb8GZvXh1sXt
	 Exym74j5hxrahEbfnGwn6g4jNUkiyBNNkVdBje3Bj+g4UmtFqkiFpKCgDlHf/8OgCjYJE
	 EZPCQ0GS+G2+J+bkk/ZMglBaFS1dUF+tvVR4s8I0b3N/EOUkrINI2GLhvcWhDCUFFTOIC
	 PtWi74KmTMpzyHG5SLywK8K5Jcviw1+os4kGKdUxhLkAjbRjBXbcalF5yj5s7XclpaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OfKZ0ReKHj8jEIyUmZ3+LYLbRgJ++U7nm/QOdo3YC78=;
	b=Rk+zKASpr+gVWuQYQnNAGOEf7yWCmYEV+0B2ecRK9Qphswd9A4ZW7xfLfxJCxOJSGjrH
	 y5+K1+kOqXgR9yIYjKDObd2c7FnHsslVlhK8zoy5o2QgGSPo7ayXZMjrU1W4htYk5MGGE
	 7kFUuhAUqD6O+z4Yk5B4nxBAPYa9pOd6XaqagFApWBA6G6FVUYtZA72goAQUSaZD6N/ay
	 Mw8rTCp7z3eVii2nX8TQriSy9du2M6FxIxDoTdnZ372mnPYTZl+dRKZlrZRPIqzMJCo4Z
	 /d45NPkG0Hruu9YYDX8szkuv29/CmFEzyF2qt72Te4UGNESWkXisfcybRjdXzdoDL+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=U1D6wxuG;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA28606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA28606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=U1D6wxuG
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ed488691d9so685608f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797613876; x=1798218676; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OfKZ0ReKHj8jEIyUmZ3+LYLbRgJ++U7nm/QOdo3YC78=;
        b=U1D6wxuGC3VyhvGWVb/iy7sRAg1zcqbFoorrUXwtK+EW5NDWtNL6R0hiqRZLR7Tec6
         fZV5U/JZQC2KulKvutpDS9uoFhwlUCCPKQxTvmcdWxN6346+wjBTjAfLLhhvPod1lNad
         IpkmDcD6VITgmOWtjPXR+G7pj4B2fg9SLouoTDSOSHpWUkgDZbShhtzQFPfgIBGMZdnM
         n80nbmPDWhUBNdXVl+DPQfNR8hERLGWJElqBsussUiR2ICn9DXMCUINzWsMGye34toae
         2WLl2bD0/qsonlRg2oBSmOVnickaj1W7NKDCtUy0UaYIgY+aI7HBnV/QZ1Bw12xkSNl0
         oQRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613876; x=1798218676;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OfKZ0ReKHj8jEIyUmZ3+LYLbRgJ++U7nm/QOdo3YC78=;
        b=AnaoLjqQLbohwVmXIvbwjNWrsrGJY4F9juxLMcUlouZFmspgiIOSlkzJBVUBin05xc
         N0qTvMeOB5VllOs+eU9WFmu4DmlNK5JlL7Du9vDi1eDMtjEsQfAM03peJ7+7ktUl9xKV
         U0+lsncqDQgnkALsTMx20A7/CWo0NhWYb70EvMwTblBQ+0bApHa8Ftb/wA4mBF7nZLcJ
         exXG9SFVp/0UapGeF51759OSxqkcOdh/qzls57F1c7Ehhsc1rUpI5xRn+N7eeg0JJXgg
         u0k+7ii/+uWufhtPaq2xFWk3t2ij3ZkfBv2lPLyO9WbvRTGHkVgDkkmsCpfccmGsNliG
         tTZw==
X-Forwarded-Encrypted: i=1; AL+hErFO9A1WECKznsa/fepfodjNuZ1E0vPx9PiyMbB1+KyqzLHh25Ipq+4CxYvLzVqKHwx3dj1pMvU+184MNfk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSAgGfNS0EK+FMpAMvs729cS4qravB4BLvlfRs+I4mFjGwYSRX
	R15CbPm39yIOgSoWNIrQqmQIko/W8b11V5ujspL5JbNxUDbO5fqtAtzJUwMAtyMFYLU=
X-Gm-Gg: AZFdTZe+PnabW9qXcjJSRPHiJrzrStj1qS7xWDI59OfgJzByahHM4r/7iS+EwYF1lcJ
	MvJt7DRnHhGPrT44fDYgp/sY4GCXnnN9yV1B8l+oQDi20WFse2I386zMraAntH2fb7DZabmnZ1/
	gItljrO5vJrKu+wEE2djRmHM0NhDQ4pnopm8RSFqDSz8y0HQM8j8nWprWEc8wn3l6zrfhGhCmLT
	NmSdAg+9YDaPjjExYmG3SSr2W1/t+PMWT2z09R6Lqoiw/aswS2BxCJMIWDpS43Tbtm/rcq8kka/
	2rTAkmkLE0KCCBy+W9Y9zh8qcAYnj25dbS9+Am+4NxM+zesL2d5LucRPt/imGE6sZBWkbUjoNtj
	Y1GMNKyCX3HRN8P7VTIbHwpbeI0OOzr7JDyfZZf2NcO9fVBcPygNnTFa6LYg9BcgX+x8ktTA/5L
	a1UdAM1wi45C63k+753QbA352NBGLBPcXoUXyzd+CErOUFzrGzvjBUZJYCLIk1W87LaeqMVT/zb
	ZMobqIh/vpITOc1PXiTnX+6TsBLj6JUBxsML2VW2v+gndNDEDqvZMG8mukwvoOZsUz8xJsUVuOF
	w7c0njN3ovIWlqqVbcsLh6BZG6ELaZ4VeHzQxceA9rfnBLgJQBL44yyfac1r02FiNdtx/DLX1ND
	5xMMPqvfM8q4YFhyo4DwDfEvhGoq3CrUICnFw1w==
X-Received: by 2002:a05:6000:2311:b0:4a7:518f:bea6 with SMTP id ffacd0b85a97d-4ec1edcba8bmr10889842f8f.28.1797613875715;
        Fri, 18 Dec 2026 09:11:15 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm19384611f8f.42.2026.12.18.09.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:11:15 -0800 (PST)
Date: Fri, 18 Dec 2026 18:11:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Siddhant Kumar <Siddhant.Kumar@synopsys.com>, 
	Nelson.Costa@synopsys.com, Jose.Abreu@synopsys.com
Subject: Re: [PATCH v4 2/5] spi: dw-g2: Add support for Synopsys DWC SSI
 v2.02a controller
Message-ID: <ayVovfkZVZeJffwB@monoceros>
References: <20261218071053.127477-1-prakriti@synopsys.com>
 <20261218071053.127477-3-prakriti@synopsys.com>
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
	protocol="application/pgp-signature"; boundary="zgvspzltxmwpxe4g"
Content-Disposition: inline
In-Reply-To: <20261218071053.127477-3-prakriti@synopsys.com>


--zgvspzltxmwpxe4g
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v4 2/5] spi: dw-g2: Add support for Synopsys DWC SSI
 v2.02a controller
MIME-Version: 1.0

Hello,

On Fri, Dec 18, 2026 at 12:40:44PM +0530, Prakriti Sharma wrote:
> diff --git a/drivers/spi/spi-dw-g2-mmio.c b/drivers/spi/spi-dw-g2-mmio.c
> new file mode 100644
> index 000000000000..a851088fc3c5
> --- /dev/null
> +++ b/drivers/spi/spi-dw-g2-mmio.c
> @@ -0,0 +1,159 @@
> +// SPDX-License-Identifier: GPL-2.0-only OR MIT
> +
> +#include <linux/clk.h>
> +#include <linux/interrupt.h>
> +#include <linux/kstrtox.h>
> +#include <linux/module.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/mutex.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> as it provides more stuff
than you actually need. There is no need for a replacement, as you
already get of_device_id via <linux/platform_device.h>.

Best regards
Uwe

--zgvspzltxmwpxe4g
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslaSwACgkQj4D7WH0S
/k6/Gwf8DRgYcDqP9IsYRFkCSuGC3lVEvyInV7J6ty4jOPI8tB1Ioi7agpS4yu7Y
pi7ba3SxJjwcyYxsV8jPrKSd4l7KGRSoIuZyef5/p/a7f72Ruqf5a2K5fwfE22RO
wM54jJYc+Ln3pED/Qv7AtFYpvnzUEWXBgkFB53HVDO+hp+fGcktMOTtirJ4sZ43a
uRVaX8HbMbSTB/bqvSMZ+1j/DCW+Nm85+JPcfETfEk2Y6bK0wRhDbBdoDVQFSjlz
E6B0/X5CQH3v7gKkWenagCHlzYfLPgpHZBRGuxyxyyPLyxUi6P3kprextsFEJ4cv
SMnr+mqH3/SQfB3y1cmjWo5s0+7cJA==
=pvj6
-----END PGP SIGNATURE-----

--zgvspzltxmwpxe4g--
