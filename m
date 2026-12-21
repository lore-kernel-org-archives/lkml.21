Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840886;
	b=ugKd751sVkOOZ0ZJ1cmnwWMQ1j5stsjacBa1rZVfEhVLDinwPmlAOuijPC3juZ8Cms7S
	 rHbIQh9SFapI/PREiWie+Me7ZFuHWavAb3L680vSB8eF3QRmxbbTemPKNRx8Sg3MNsM26
	 bmVLr04+bjnVwt3xo9INSSMfVXM4PZnIZ976TeE3dlIFuFrx1NoNawFwCWWoFM1bHlllS
	 iX8p6Tv+sD3SKGH7RPm/yb2iPJw0JXy/GpofvenoeNvDETo+3Cszy9M2vR37ETBm1BcMB
	 FS2wsKYC2x5WVhuPj3REQGgLw7C/suq6lXv0fPViu+30Gnkmxd8Oog0EpMAH0/2Mprg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wOIswhZbJOj9yULclWlQFB1NvkosdKy6djNT0KT/oU4=;
	b=MF7BNh198XjAUY8oTOuVNzHygzC5Ni9liFB5G+jnzF9tEipskgthezI5m4Xor/CtwLrA
	 GNqZVbTHisfD/iaM3FS9GmHU+TEx8daVyJUMu5ccsbkOIOIu0BuOLYb/gu/Uqy3hT4Td4
	 v5QUSeJYusBn/mV0VumVCK3Y2VCn3EqZYx6DFvyA/lrAMX6KLwWbe0boQiMf1GqPVe7xi
	 6VVnuIToBW1i171qiWbvOorFVDnlQHI5/XWAwjQaIn3ct0Szl73OdZYi7FvNvHoDxDqxb
	 JVJbjkTHyMudILMqNTnbo3I5XGp0g0fEyn3ZTLGJi7pdzS0oEjdfDwEFcn+2h0kt+9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=p3Fp2W2x;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93ECD606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93ECD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=p3Fp2W2x
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so38620965e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840884; x=1798445684; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wOIswhZbJOj9yULclWlQFB1NvkosdKy6djNT0KT/oU4=;
        b=p3Fp2W2xrqdgveKFtLbNCjW9/Riv4Hw0ZHtOXYnbemAr/XMuzBn/RFZq7XE/yvcq4Z
         XL/2/EgJFNWPu26MI23TIoFDi3WauLzRPA47+4zrU3hgwd/0yHDJvdnrBvZSHoc2JF9S
         joffN+o39WBvAujbx1JcTwKUd3fhLM5L+pf+KOaN/RfoqL7jpArX+QrXkSrKb/PRikAc
         9XohY8zIE4tOgrCZkbL2HFrXHhKigQ2D/e5FefenpVEBxYZt5u4KlaQj9DWJXV/EDj0D
         UbzfPLTYBEQuBBh8t7HvI53yumqcOVC0Oz0vX1znKtdwGh7yJRV5n6PhMihiPxYFxSED
         xtEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840884; x=1798445684;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wOIswhZbJOj9yULclWlQFB1NvkosdKy6djNT0KT/oU4=;
        b=bRTcj0GATR/maPVICiq5EeHawYp3/GgZeWKrrxwb6hh2hVR8BXeAZlZ4IfBdtlBvof
         q5vrvEP84iz7A+02JUQf5UIWjqVPJDgkGipVJyu8wMM4U7Y7M3Adb+ZmbUaKmcREz8G+
         wmI4r98Ev54ksvpShXuS7o7w7Nny+yz+p6qjDfeeiDa+HmXYN0l3d2r1YFp3X7eblRaQ
         tqgvwlJHftL+qubtYhk3DogKUs32B7Rl2zYAJcO6zksooWEeTN15zPJnVpbx9G8aTIg1
         aaaJTPj1IZE127elr2UnweGULVokYyhlp8gCjkbLJ0Ta5/ez+ykToNeVRClRVE4eQtU6
         KAcA==
X-Forwarded-Encrypted: i=1; AL+hErH7FOt2mNTJAk+164KsN+qGxu06kXJoYg2cZR7sCRDNpoBil91cm5vMgJsiG8a9h+x6iXxTgEJsQGAijDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWs2QlIajTORbl9TtA/wQ9wRD3xe9Td7TW1ayEmGbo+F0pYLPp
	NRvAcmVDJ0lDzCyzEhbrPiv27B2KQVc7N7ViKq7F/dP/BJE3GDNpkWFKGZKK7w/e1Bk=
X-Gm-Gg: AZFdTZfVza81rrNDJGG68Xoc5reSrd2npFd0cLmScsDSkZ2gzdgFZ2if/YwvIRfwv4F
	2/+n10Bn9SNYCkZaBcu6Z1+AfhcpOBbLOcF5qlRDOu/mkKfyyju859oosP2kBEJyE+6A0aDHoab
	ssByiYxrY5Qcdx1/zuU4Q/Ft/4NHk02d4H+DLAR3P5nLzRqeQHFYEkmP7rfTNasEvcDZkxYLuLf
	wxF55n70b54OiHiKPRa8P3Al8yKXcR2SZwvXzi9o95X/yWCfcb4I33w2KWXd5mFGU1G7+hf5Cgx
	O/oJbcTyG36I6DrwWVb17Tlr0nn1WLd+H80TABYM48FslwMUfbL98xwIyaGret9um0ZG/995WaA
	PovH/i7givnYl4ZtPeSnfvhrBHgyPl6BGrT6px7slYHlEzBDyg9VDMQJbiBe7AxFMzET2ljuuZR
	lgCxUHT+Bcbm6oXe5dHiJsJ4vsh400LSE+TIVxj5H86EEg83+gfUac5VzPhdVPe9laEbh1E96BF
	PLz2Cvi9f9Q2ImKVLl7E3gxDv3bGeCkDzbdpz5FiSNEOqFX4GsyP7z2Sw4NUmqJV0WSPGYuCGIL
	6tLtizcu5dLZRrRhZy+d4qdF/gAIvMx9ylJKtTKxwUqIjZFVZlUX53KRkGaeOMI/5WPI4LqUOIu
	+BcNeyrcsqKFtsqvLJXAy2m3CGlVqMxiFwHzm/SimkdHM4pLhxSmHot9820c=
X-Received: by 2002:a05:600c:4ec7:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdb28c1f52mr101632805e9.17.1797840883973;
        Mon, 21 Dec 2026 00:14:43 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm161257025e9.4.2026.12.21.00.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:14:43 -0800 (PST)
Date: Mon, 21 Dec 2026 09:14:41 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alexandre Hamamdjian <azkali.limited@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Svyatoslav Ryhel <clamor95@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Subject: Re: [PATCH 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
Message-ID: <ayjfacqcPrXffKNR@monoceros>
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
 <20261220-lg-lh500wx1-panel-v1-2-e4a5719727f0@gmail.com>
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
	protocol="application/pgp-signature"; boundary="pwdcg74ivw3lyzdu"
Content-Disposition: inline
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-2-e4a5719727f0@gmail.com>


--pwdcg74ivw3lyzdu
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
MIME-Version: 1.0

On Sun, Dec 20, 2026 at 11:55:14AM +0700, Alexandre Hamamdjian wrote:
> +#include <linux/delay.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/regulator/consumer.h>
> +
> +#include <video/mipi_display.h>
> +
> +#include <drm/drm_mipi_dsi.h>
> +#include <drm/drm_modes.h>
> +#include <drm/drm_panel.h>
> +#include <drm/drm_probe_helper.h>

Please drop <linux/mod_devicetable.h>. <drm/drm_mipi_dsi.h> already
gives you of_device_id with less build dependencies, so you can just
drop the former.

Best regards
Uwe

--pwdcg74ivw3lyzdu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3+0ACgkQj4D7WH0S
/k7EIggAh1PG9dun4u4zxI8XnsMcS2jwhj9Bki+Y3L+xy9HRTHSD3Rl9zTXC/2H6
KFt2O+pgRoN7vSPWL8nz5UdmsMIwYpFjulP1fbYAKKeG5YpxMvZ838vn8WapU0L/
p0qJPqDHxuB+na5GrsOM/z4DVCaX/0H3x4cPXejxa5iMyGxUgt5s22VT7vr2AVOC
tR8Oy+/igFw4gSEOAGuojsmkNAxaPte1ZYuDx+sl2pNka5YPoDFBVR26MVzB13Kk
WKAkxpysEcHs0kYnIlBxl7chPkn2yiFjuVYCMK1AgkCr+kkl3PhcB6xpjzzBMq17
2kgJtqM2zMt2UMoRbZMXQ2KP9qKwlA==
=eoMe
-----END PGP SIGNATURE-----

--pwdcg74ivw3lyzdu--
