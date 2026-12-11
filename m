Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002391;
	b=saI3rQlsrvGlKEgJC54pLv8JcduDRf+9QxqLB6G2Tn9NYkUsfYhPqRGzeh2gqh0o2y2U
	 BthXbZxDSYT9inQcSPRtkT7uvtg8QYJGuWgzAr4sL40fUhuMOawdENhCWxv86NtODAB/+
	 tuG66ue+ZATzo123D1Rmsd1Uz2iemgILaw667z6xbkFWGMLK+SeRXKrF9TyiNdAartFS7
	 8W3dk4vryQ07dSYbR7fcGtFnpdoBA5mGDROuAvG/L4ShAGI9PrA/snzTO0a0SKpluJGF/
	 cgIGez7PKvNMl+sUVcUJglaZBHugbnlsqnyo7DmLzpmY15WRom2dDFeC3TNXb2f550Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Qo+dGi2RUjmgAadymSbWV9dIee4zv1s7q/cahennMWQ=;
	b=hyWz7CNxki+8Qh6dXCJXDaMYkTheYjhbt//7dNshHvyngzqBxrc8iCSLuXOHWep6ZeMK
	 bwH4Y9AF4oxTKtXBv+XxieyVYYDePTBrOU/10Xuw54U4hFs+oQWZja9S3jtSoh4KJtArZ
	 RfJ2h4srV3vdeHI9prSUViKYSBPlpGAJB0v5V9fKQg7+w+sF9+2H634BcM6z1shWaKgH7
	 w017c18nQEhEvwx1tUFvu/7UDOUsONNdYFNTBVrlhxK5Parr1TCaN/NOLHvxYRzkwI9Ll
	 l4ZIV9iLQsB+OnTsnzC4qbVfJSLSQpaQneTBJWc2A2+V4s8zGIq/TrVzWC6t+Ppc+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fHyGe56z;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E639E606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E639E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fHyGe56z
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso7133095e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797002389; x=1797607189; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qo+dGi2RUjmgAadymSbWV9dIee4zv1s7q/cahennMWQ=;
        b=fHyGe56z3X6M/fT/hngjb8v6scI9LV1+dETbGYjQz2BOlSB5d59tWqIOBS1YV2vjYi
         ciC98GplfT1TAEruIuR2ES+noZ4guupV4DDpJgry509CVW+8vKfC9xR50XUFujQ04Cqc
         od0U8nPld7LaeXkhFbwMNFbzsJonIgMRg8JkDNbe3EutGVAxRj/y9sxv9E5POW4hnFbH
         IeA6RoYMow4xWgpPRIBecG3wqIRscGeYghDc69T3dfZq0rDendJRRrfog4g9iFI9H6Bm
         LFJjbtT97p0WGh7AbJG02FXkEjCvQxL7UvzvLXU20I0z9P/loVuZhLXslWAZEAra18aI
         lqkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002389; x=1797607189;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qo+dGi2RUjmgAadymSbWV9dIee4zv1s7q/cahennMWQ=;
        b=TR0IbjRbjHLm6GLnwZmvpSJR2evsoXKYnHk8dAnggIMANJxPTOnY9S/VJ3QpOH/Nj/
         Dk1996ZoPnCVFx86aO891ZnZTnM2KHd8xHen138/s9+vW1x0mo2nPVefVeZLO41f2V+U
         grHTb38eU01o2YxaVADBe22YM6JVR+sOl86El6SUDEzeX0PYxyvN4BbOyCqE5T5aEr40
         GqYNPjI07vEgzW79w5frGtGT94reR5ALGDVYWY4r6w3kohFkwA/cZepZbTNSwZAPoVSA
         SUXRmoBK8YwfINt+QqL1YC5TY9hUDShrk3bX6z8jQ9XBWqHFFJPFSswgAURffIjX/Nxx
         LWXw==
X-Forwarded-Encrypted: i=1; AL+hErFcol+eFt55Akb0iV/6fkrsp6QnGPnip1Kscz/YEG3QAZ6B1Zaun8vFvcHhX/ls6N5RbmOYzJcFKxNOzkY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WtxJVqTzGAAiyheFVzRMc1piTOeT/dRilmN7TBsV9wyXNsI+u
	Qmss7CAho9JfxwrPiiEmGaIwpsmNTeoLqETjBq8edizmMwRV4AJT03OVn/VhGiRM2/zHbHWrd35
	pJgDX0Vk=
X-Gm-Gg: AZFdTZd5avQaAQj82bCpCaWL25lbp33DxgGpvMJSkAXkxbCGsZ17PrfHdlnURMuTBLo
	J2GncWCKMe6J21194JgEP6ZbyY4nAZPXaqdO9/QkJAvIkuQyfgZVjPyXTE0PhVOrRL1Z2ino+L1
	970zyeETGP5TthH5wSBr1teVg8fnv+PFl8nqKYjfDaToZ9RfhAfRi/OCO0ySluEIibW6rAHHdpg
	tfnq8UqGNr1hHeIAoEtrIyiKJzBsLKZm+rFhEhIg01TUwngtEvazWVpuWKqmr28+z1rwiTPY2Xc
	HVxqMdWTQlQ2NJcme6vd1ZYFwAiXBqzRejuzEIFKt4SH70Hbe/65D4HKH9Oncqb8Va+czgqMCI6
	WFfzhuSDu0gYK2VeZpvMDxdq7TnDcqXh+jLxLGHSkEDgWPzex4P41lZWKOdIabj7+Qq7Xp1OqVh
	BgYqhW1ZIIQ55XfkrOIl3WIny4Iu1H9Ky10Ddq6+mJ6KoZHrg++9LZa+RPc6INAl9zoCJEnfR/N
	ONM3l8T0oRV72U3G2E6uKWy8ujw0gJWROR6mGumgj1/9U28iSa/lbcRshICi/Vrg6qy8MzSgZr5
	KJHMHo4WOPLI/xQ+zTcWKujD5WEwLvDZWdEMxAHgGyaPJKQDQLUr3zdCkGuWjScE9oQIng3kV2u
	QYMsgPTDQaA76tsS7JMYax0BvfRpmjQe4ELUl6NRj40LkRbbHYIDu3jrlNQ==
X-Received: by 2002:a05:600c:1d06:b0:4bb:5f95:c014 with SMTP id 5b1f17b1804b1-4bc27b66887mr60062775e9.19.1797002389269;
        Fri, 11 Dec 2026 07:19:49 -0800 (PST)
Received: from localhost (p200300f65f125a08f20b099b6d8c11bb.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:f20b:99b:6d8c:11bb])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm67297845e9.2.2026.12.11.07.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:19:48 -0800 (PST)
Date: Fri, 11 Dec 2026 16:19:45 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Maxwell Doose <maxwell@maxwelld.cc>
Cc: Guenter Roeck <linux@roeck-us.net>, Miao Tianzhong <3514767322@qq.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Aurelien Jarno <aurelien@aurel32.net>, 
	linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
Message-ID: <axwUDVkSVeEq5LAk@monoceros>
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
 <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
 <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
 <DNHJR9WACMLN.3M4CPHTUNQF8L@maxwelld.cc>
 <0e1281f9-4c58-40d3-99af-37bd49d0cf27@roeck-us.net>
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
	protocol="application/pgp-signature"; boundary="rxz7rizhol7gh62y"
Content-Disposition: inline
In-Reply-To: <0e1281f9-4c58-40d3-99af-37bd49d0cf27@roeck-us.net>


--rxz7rizhol7gh62y
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 07:45:23PM -0800, Guenter Roeck wrote:
> Actually, just for fun, I asked Gemini (using neon-high) to convert
> the driver to an iio driver. A few minutes later I had the code below.
> Feel free to use it (or not) as starting point.
> [...]
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

<linux/mod_devicetable.h> is not supposed to be included here. So if you
pick up this driver, drop <linux/mod_devicetable.h>. <linux/i2c.h>
already provides you with both of_device_id and i2c_device_id.

Best regards
Uwe

--rxz7rizhol7gh62y
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmscFI4ACgkQj4D7WH0S
/k51IAgAsxCtaGfgXNt3ZpdG44lhCX+gtqbk1dRUTDcYUtELwZctY/OLrB1U2sOu
0NcsbIIJeM08/q6kwtnvh3Y4Rx2xXC/tQFR9/AyquRwmTgZl6OFfll/ZEPBIBya1
Nnp5XWowDFXoPGlZ0qulOIGK+jF8M8VD4xHrOublZE2qXcnkndA0Xd5113yjtPj2
fcYY3Wo1cZXF7LeXj+PGIUyip/5geASlfwH8mJIQY86oQvG7S3y0Pwn69YkCfrxT
A2uM1Y7XQM69BMQbtthKDRyvXzFcPrcIFTClXoNo5DvjsmYhCy31HN+Jb/Xp5dFi
SFKMUeYg6TSi/8vNxfOeuFJHU2In0w==
=qC4F
-----END PGP SIGNATURE-----

--rxz7rizhol7gh62y--
