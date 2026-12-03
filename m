Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287186;
	b=jTW/rvcYd/KkPoXuyuTpKDdYy/H4BQ4nDN7TvjC2d4hHSf7fvOWlYc5bXOqwJEDKvz7a
	 vad4JN/ty4kaarrtS90/ajNbD16OegoUQmxpfJbUGSqc0+RU9LVtaRyz1zhIQalTwbA1o
	 dQd+45AAXCEoPAQ+LJAaFiJm2SUkHweYWL2u0NZ44N0OdwP6mgK1NSXdm+DDfQO1nrlwq
	 iSwOLz4aHqmuD7WGKiQVMYWRZJAwBYVOtAPtMOaPoV31VsB0uugbeYSnCHFR7ZsaqSpYC
	 ddwU/S4OxdKFtd2nA3e66kf4stEnFA9t0P9cFsAyS9/37b5fTb7CylSTwdRI/dinvyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2F19wiaAfSjFS7PvjmPKqnwUKID4LyPUGpN7XSir5zo=;
	b=loY12Lc7TkI6pDzq4SR85scQIuQQzCqYWGXP79k4tlrs8FcSBMpAfISPRxdBMiQqUqez
	 ho42bPW2QrNoirOho9KOtbwUszor4BpPPUCJY4Tbr5WqY5fRmO4WraUr/HTKbtU0r3vbb
	 qY4AbDXdWPAX7MrWBz/apCdR+RRDx2oC1/CKZINaK4vPMX69FGUii7n1MFNUX41nHN4Au
	 xJrgaeJ2G1h+pU1dcnc1JOhAGDyOzu4/Mk6WDMxPRirKd8ciKnDjqA9lImf1w35v4Bqk8
	 Fis/qT2NfHydGgBO0yy7rXWWIaD19l67SgB7GIX1A1E4jkEpJj8iVhx4TE38wWnnR7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MrrKaajk;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3A6606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA3A6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MrrKaajk
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3308087f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796287184; x=1796891984; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2F19wiaAfSjFS7PvjmPKqnwUKID4LyPUGpN7XSir5zo=;
        b=MrrKaajkTZFdOip2VZTpdoxjcKnMTorILa34Rmkly1pm/8uzeHl76AcKs5njNmcENJ
         oUUauc/IqHWiXmJLI9OD4OjCsgxB0LXA3R3prQKu1o+YoMVH3tioPTIbb06tYzUSe6S2
         ern88jwXKVK7/ZmjmtteqPa6pxXsBOHKsu4BoTG0yBiyeHLvPmtLDKJezy9m9Nyi5I5N
         fChhGqdDVs0ZTpAOBf1qoSkERPh+t3p9APgyRvTzpSnnJfi8N+LJNSe3gsGp4AgVVWJm
         QSRQJZvJkZ65zKXnUcm0L90VzBEbigijJMcFGbObc8dfLOQ8UF7eQA/uAEYpSSPHJlGm
         dNNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287184; x=1796891984;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2F19wiaAfSjFS7PvjmPKqnwUKID4LyPUGpN7XSir5zo=;
        b=z2KnqzdgmU5PX1V0wDxoxgyUZ5jNVrTqQKAvQrCwojjZ4t7KU0zphlRTL2fXpbJKtp
         6fah3BLZw0uLNsUw8/aa3NzXLHamE8qgztZO24/ic4wpNU3Hp1gO/bI/9f3A5QTMlkJY
         W7I4Ft9r5nN70+0GnFKY2ZL+NvGQ1plqW5ZBCjT+L2gr8kQg5hHhQkEwpbN+x4Bdqwhk
         B7hphHvZWiE6koFqA+YW5YqoRScD5EwUPicsFULR+RsbOFepOxU7Fu5jU56AdIdobnxm
         MAv3fqilmNL86icpYZFtUjQexyUqVHns8j/7gKHMTTUMdWb+R9g7uK1VnoUEDRvB/wLw
         GiMA==
X-Forwarded-Encrypted: i=1; AL+hErH0YrKyPV/KQVYDl7xsoicQSozu7Ixz9rGM1+pKFqWJBsAZPFkmpbu/RotJL5Nv5RkuXrVQvh+X/Pp1j6U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IX2YrbjBr2NGVag1LqsfVK6ze1/BLZi8ZivkWKNg9UtorPL7t
	pVAIy2hXC6ks8plghct0b4QcucCvtx6Lof8U+OZv8Q7cEoL0tDBC0R+858ahRlJk5Dw=
X-Gm-Gg: AZFdTZeIWq03mKhPFZizjKl1EvfBKWfHSZDxvQTemk/unaQCHGTVKDO88b0U4xC9mGO
	BMndnrWx43fjRiodHsL98TuDT8s2eSBYXbjz/rZ/16/1CheBONNY2uRhVRMgnkr1Qbl6v4F7dh6
	yRTcd3XYLbh7lqdK+b1hHr7mMHa1ZERL7BNnczcRswhcOtQJdyV9UM2q7lqa+tEsbAmQBbAncXL
	FLybgVmw3hP2rZrVzSIy57AwrEsOzF3cuDeaZWrDPNg7RRpGwTEz9BSCXZHWjQpuOZ4bU/MbLiU
	z+E1bi8JMf2nhf6mHZ7E2FX61c6fYzc+cJ2/wfpzA5tJt8I9u5GuNfu08TiqJU9LDXKNgVzoHxx
	wExmEClF4ZL3xw9uQtGRCGc2gCMm/FKzCOfznlmpmQCkGEGPRwO10K5BzjTPElPTISO6aC14LWD
	dM6A4gy9Z76r7AOYRy156qLMCrXhpTXXYB2f9mxYwxsgBuv0SUBdbHK7WNRdJ81LiIfXC3HCr9Q
	PMX06G8MbAzg4ydfounVTwS9dCQHjOnRJ4OvLCFbcgNRmDdOHRzpQKpiFvX1sjomIRncmbPmY1m
	rIWFVsx15EtryxQpfg3iJ7TSxEUb5Hb16qunWKchoexyJhBtIwNuA5MMtmFsGtqrbje+k7ehX6E
	CiomX6QYzimySXUXBVYyX9cGKAd1a2gzv+i8=
X-Received: by 2002:a05:6000:60a:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4cec7f28e9bmr3290029f8f.46.1796287184324;
        Thu, 03 Dec 2026 00:39:44 -0800 (PST)
Received: from localhost (p200300f65f125a0827810b02e4c0a7c9.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:2781:b02:e4c0:a7c9])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4b70c05b9desm58932608f8f.54.2026.12.03.00.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:39:43 -0800 (PST)
Date: Thu, 3 Dec 2026 09:39:42 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>, 
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Heiko Stuebner <heiko@sntech.de>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
Message-ID: <axEqRBm9EJc4PtVe@monoceros>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
 <20261203013324.30650-3-gianfranco.mariotti94@gmail.com>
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
	protocol="application/pgp-signature"; boundary="ij7wcdqvnuenaoqc"
Content-Disposition: inline
In-Reply-To: <20261203013324.30650-3-gianfranco.mariotti94@gmail.com>


--ij7wcdqvnuenaoqc
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 02:33:24AM +0100, Gianfranco Mariotti wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> already provides i2c_device_id and of_device_id and does
that more effectively than <linux/mod_devicetable.h> which ships all
*_device_id structs and thus introduces a bunch of unneeded build
dependencies.

Please drop the latter, also because I work on removing that header.

Best regards
Uwe

--ij7wcdqvnuenaoqc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRKsoACgkQj4D7WH0S
/k4h9gf+IlIsuGdyjRYqoEKc+uXCCpEn5llQw3qqecOFV5KmHh07FhkoIZkhwBK8
aMidWIiTEulis6aaOeXTMha2MhNvAFfZoKTJIODpX2Zo/Q9EgZt+7jgjJucTe/qN
iqU7EPXwg12misgANLejFbflGqruqnEr6dBMjNmd8/fGgzH36EZfNYvkxO4kW3yH
ch+23kKULc1lEkY1Js/bZlakvkduTvL15fFt6vf3sNNnzz+VuYHUwIZIL+o5WpsB
lSYqhti1uHtir9JzyYASk1B1DSgw2sgYHABhGwzzdt2ZPMYQrUkT33ys6PKuUGQN
zvgfXuahWmktk86KWL5KSfiXBfjghg==
=RUU7
-----END PGP SIGNATURE-----

--ij7wcdqvnuenaoqc--
