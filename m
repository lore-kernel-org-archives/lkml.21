Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280408;
	b=WikLvdVzWIVjaV75HquZLNg5vj6cbmoDafzzTy2PP2tvhXd91d574Sq69xnj8z8DaVcW
	 1mvRWAeJNR+2TWPh8pPvnc/ZSW+vTyMqG6uNFtuOJGcv8HfP95GgG3N/1+4JOAa4w7Zz+
	 C6ZYt8GgJrGfKnRuEV3EPa/5VLDflwHBWzYVP5IxeVLp7TSAH32upZX8li33iviSzJr5j
	 +S0sp+Bd+DcXKu3EMLe05/d/lb2lziRnlz6Qx2I8ANuy6yOwzDJYJKAqOhnss13bqoFEJ
	 uHKEIeanUie+SoiX5ZY/M2DssLQugH40//9a7ocae21wgSGut4vD4sB+MckxLA/4OdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
	b=0cyAwdfOkbkwX2I+tzUlbSd06V7C5/EJIGeDmGtUwy7RxAIBsyxSDb1CmlVSNbdWQrQC
	 Y4UkefkaYP19NUbwIdM9Yz5+jfyVk0PhvmCw4g77jaBcriz1gC0cXARJCzJ+VPdid7QPQ
	 uWIB+ohYULJzLLnTFhhXD0Xytwf8Z4vawxY2WmLgNyxRDPoP5MFuVxMn/DbfxpQvFXHXH
	 HDWpCVR4nzws4KrPFZtW0Rhd85XBEhTy0srEYwbrnzotGQC1a/7SWulj+cWDxDeQGeYu7
	 20mLlwL+IIhJeTAe4+aS7cYTAQ5KE3UeWgGyspAg0XMIjrz9u3WJsw0LczXZE/dutmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Jf1if79g;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B452B606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B452B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Jf1if79g
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4882f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280406; x=1797885206; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=Jf1if79gYhwFK3P0BBubo2pP6Xfych3iF8PW9hq4mRfym1SLeUQQFU83fmBa46GHUZ
         yCNiCfhgldQwJzZ53pJf/Tbo8TxNFITBD/z7uUGFi6rVhF+3FunzlK3OMZsRxDCoM1Yc
         zdipr9JyQvJNXzQ1VTFP8OHbJ6Q0ID6pm3FFZB9Sit3mW88SMaT/8em/IGif3F2axflx
         6hSG24ay946Xf7LVIRIcfyM4y8tJXLo/rwizUqP7wKumQhy7SrpWKsbE3ha8gIrotmDe
         BCIDw0E6oqn1/ud7FlpktDxc1eN9uuR9gUp1+DTk3eG8InKAfQef/QHfUWy5vetgPp6P
         0rIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280406; x=1797885206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=fc/dCwLfeFekOFrxBIqug50n7qhE7nG0qZmm/rFBQGnL1lIFXcN7dXEY+Ps2LlnGFj
         +v06EGZaCe/1cjq76c1RN4kJq/ylS5BWofsTevRJYjPC1dRJelsyBFw4+UXB5CcnaSAK
         NaHmdj3VrKN2z5aJFXFXrgZfhQM134C5PfnmrwodkILDm8xGboCik9QSkYYCaor9jycT
         doV838klHt51QGLKVvR/VutPff5nvgRw2jwGVnfrz6O8gXYQeS4i/OceWW323gv9H3yG
         lIEYsyIiA51top9MnkdJ5q75D6DrF4abSnW/PrZ9JCdzYZext6lVoMkXqysqKeshm3Km
         uj3Q==
X-Forwarded-Encrypted: i=1; AL+hErHGNmgDnZOnPS4EOF/YhP7gupK3jna7iYPmwomnxCbuZZNGGOOiPT6sZsxiFCjAelY3vSn7DyJaOxY92/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD7KrOenK4v+c4Sx1AfiOrIPU4kA2TdXS5P244SSyY0jlDNOw4
	YZ4pka5HRYWkOA+ZmQA0tJeAOWYFJWgPF6FrwDMkxsoPhYByHkhJa1y0vb03FgITGjg=
X-Gm-Gg: AZFdTZdlASdMH67iQU8HlugeAAR9GjPSLZBiWmOqSyUuR2cEN7icRRSZIc5l4VO0goL
	LGwAs+ou9Fb3gimPyVhLCwbzPMG8WiRHfbzo+K3Pp14AiiwNNjp2swMBavbGdKoa+BNAnfiJsYQ
	sTs0quo3pFcslN0SJx9zTqj6rlBSKnKfEs8nhSosooqEH/D7GVQx80yc/srut471lLRsz4YK9qF
	SbCNxIIZLCaMVGVsC7W6zVYBjfZszPeKe16bik2ilXVXzPuhe+53ybz3s3Nj1HS+LEsAkX6rxXa
	gl9VZCQxsrtDSA8mvTFKFSgeW7XwRiWVJ8rAPF95Ri1w2bjmBuDKsaBHk4ux2kTdKMZbE21txn4
	mSzwI9C9H8yDpADj4YTN7QcStVC/d4ykkWm5Eg80EAGPCDwKRGMoqaBm3yy4+GZHBb6XgDgNPsA
	GQbB2CRxKTH6EEVVZUO2z1pueDOvVGEFDe0dMWrzYHHYeC3k0Dvvqetpm/BWGKxMlzFtYE93gGL
	sOiUZqcxxUPMQWTxLCAFChcrGJctt6iXGDa5zRPJgcW1QG1DjJA00cSrodeyx0bOYktxIEZQqyV
	nxSMhk7EVc2aWrzYQJgjZnzXfjYSNdPKw9uX5yIVbQKXIEAxwV9P5oU=
X-Received: by 2002:a5d:5d04:0:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4e4e62ee3d3mr14340965f8f.49.1797280405993;
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90478808esm235895f8f.45.2026.12.14.12.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Date: Mon, 14 Dec 2026 21:33:23 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: venkat.yadlapati@yahoo.com
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
Message-ID: <ayBSESG6r7Yk4n3y@monoceros>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="vvgclze7rhwsdya7"
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>


--vvgclze7rhwsdya7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
MIME-Version: 1.0

Hello,

On Sun, Dec 13, 2026 at 10:20:56PM +0530, Venkat Yadlapati via B4 Relay wrote:
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/mfd/core.h>
> +#include <linux/mod_devicetable.h>

Please don't' include <linux/mod_devicetable.h>. of_device_id is already
defined via <linux/i2c.h> and <linux/mod_devicetable.h> pulls in several
more *_device_id that you don't use and that thus create unneeded build
dependencies.

Same for patch 6 (with <linux/platform_device.h> instead of <linux/i2c.h>).

Best regards
Uwe

--vvgclze7rhwsdya7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgUpAACgkQj4D7WH0S
/k7/mAf/UmEYa9vNIk8qJ8D7gnmxxO8CA+7bIfXVMtqcbCtwZRp5LFYTRNtv52yr
UL54y7aDeU66D0r1TbHDLNUQiQGIVaNI/njCqH1/zQLAWbwfATFHGZp4khl/773C
Xtd/S0zsiua/EdeqA8b2fb1gxF+kfa3hM3W84l/zFIsbS7p6nG/4nHizZVT92PuP
ZnaJkMxnjaYBZhsgdnKbpeO/2VVa5AVjSHvEZWHsAhntejD8Z5yIgS8e5NnW/7rD
FdYBFpMMFXrIl1igena+/2Fw88dTMVrt1weYsIpAQhw/awpNeFdzYEuiUdZ/Xydh
CBxLI8lOh4bVo7rs13swO6iVZXme/g==
=UJ5+
-----END PGP SIGNATURE-----

--vvgclze7rhwsdya7--
