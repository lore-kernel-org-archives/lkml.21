Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593108;
	b=A27SoJkzW4N0RhMP0KVF+xQqvsoskUyi24ezbvygFrzgxkrS11v8WBJMFx/tS/LEPqy3
	 aUKO/A++5tlzUb89oirR3iSOhFRCfFRH03GKBiyM7BafaKFC0uyBZGMiJG/nX/CxYeatn
	 hrxAoB57+4y6HCZFUtmdjXC1wEfdkJKpRuUWp1AnjD0+cD+4DlHMdhKlSE8PBgFFeh2L/
	 qpcZ7SzS7dIyXHtGGrYBJHZbl7ju0ZEKh/c+IkgarECDyKU+kVO0K5/W5rIs51u1PfvuO
	 q9bE6fnwq/01mgn1pq9M5iSOHQjqmQsKyLxP602ss/abiAsZFc26MZubGmGQkJ30yfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5U5g7qb2ZBCeTqMmSoMQSRLfqxGkhI5ZES/Gkrr8Xjc=;
	b=Ugya4ZXw88YAZ0TfL8dEEFTBsIMw23Wa+sl7mOZJPuHmJu3Hjw9OlHGRktXWP3h0YG+M
	 SIjgpJhsGogX3WYiRwJfJpwE6i/MwmSu6xmRhvaiW5MIlIrwsA0b97kaCuh7l5v0+yv/B
	 WUA+CY4Qz7JvxoxXD28HlRpSm4MZrzdRBiAyTwmQ9CAPyPVr80/5XKNPuLgmoZZmHRIW6
	 Lr1t6OrtOSqzpgqXHyOPIgDgtxcu/dH+3LlAnY9ntOewY1uXm64ywe/xwl+h3KrOHcP5v
	 TYKyPneGQcbR5Jndz1457Ah/gwBT4htmA78MP/EYs7iZmwfc9SfzhWEx6qn3feSFyaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="mya3/Por";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEF9606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEEF9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mya3/Por
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso62784455e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798593105; x=1799197905; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5U5g7qb2ZBCeTqMmSoMQSRLfqxGkhI5ZES/Gkrr8Xjc=;
        b=mya3/Porzk8w1JPjlvVXS2Bytqk/xTZu5arzCPBExMgcYpMy3dNUCkjZJFTJFX+FcX
         Ji4K15PbfYaTEfITrf7hA2P1sZVzA+0QSOrYkPDmtaccZTfIYMN9imzI+R/fYCmx+Dsm
         /w9Xp5jc7o83gBKlhv1NqNpu3WpWiFKpuyVlQaML6TwK0rF8q3ceGbxmfpf8/VQzRrFP
         sb6k4OlN8RFY0hsoh3T6rvRTwkTDGgAvzHUsGdOe545CixU9QhT4I3YiUSmlv1w4EFrc
         Gv7dafGoPXprAUwi3B7tTMOvcGI9XGX76ihmzcfnR/LqZa8u/U1GhmibvVQuvdeeAfA6
         KAlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798593105; x=1799197905;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5U5g7qb2ZBCeTqMmSoMQSRLfqxGkhI5ZES/Gkrr8Xjc=;
        b=l2AdOsOo0H24WOb6MtdNEzfC8r//6FGjmCAe9HXbujt4cTlhp+r5LHYdZoSCrPR4vg
         HAsbu13wno1QPFHEVQPhgSKeyfJmXJYmQJ8WI1iXGyovP2gimUelmY6PyJMeUxEXgMe6
         H5PJAD7o1uFB+JARgaPdhctITfzSMLK2AH5q2p14HhV9HEuHw0EnkM4eTmuXs3PK6hpl
         yjGYkV2VQlNv/67gPsYxVHE04ec7WQMt4Dct5ZVuUFm7STCQdA2n/FTzSwIY6MOQggNL
         QHTig1YifVIosWKkpq+1gLEF3afuQtstcEg6LptEaAQucdkxmp+gkov/92prH9jPc0iX
         h8+w==
X-Forwarded-Encrypted: i=1; AL+hErHP4q4HFWDKZzHsjAWlCYkihdXGLfiZKxu/csZXRDia6x91VfcJbm/wFnm47C34RqIU5qGH6JY7f9WONOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uExGC6bP3q+rY6LiiGg31A0KaOFlf329pJGcPUjvBQT44Fre8Bt
	ZlHXZMBYWa748pWyv+hDsgmVT1ngnHaXw+Kpn3E/cOnowgvBk5QlLb4C03lgJesFoP8=
X-Gm-Gg: AZFdTZcuGr0dZ/IFru5JBUMN/nuqSeyVLk/kfLJEyXPLz77A+R1j9d5VLodnyFVvNxi
	AiTF0RdKevd/P/xLQtZYCqGkGwOPAdyE/x5QAQV1DjqLbw/aZT4qTq/uNK4xvg8WUh49lbxDm9j
	wYKI01dJ4/Aga54/zePNiwEM3J3zjbb3VDQw/hIJIUhSK634IoLM/DNjzZ3ZVYU9lp4cCOBekf4
	ZOX5vki6EEvfDnJEAP7RAJJmt9Kf+yY/CCRpdMTPDZq0Bqk0KKE1MnqcpyZjR9dZU+IciyAfjIj
	sBmm0JR4EwJpN/vvqf5ji4qn2XVs5loyAW3QwR13XEmB5/9KYofX1htgWrwNlJAtjU4TjDbJTT5
	BiZZaoj63YiRREIVlif7BYPyeKUrytbw7Nd5y+KAZxwpnO+Ys8Ib+jhyxjN9VwJGTzidKKTXB8t
	Fri4MHLf2augQEejy0zb7ivvPlYfDs9p8kdYYxeWaHxH2KpZen5kJLojVzBHKgyp/yEpKQl9UZq
	vavVt8enkloULB72uuRK5Gia/3wiuTiEKBK4mLNRBq6zWpPjrUpge8aOXMN/GPgBgO+vGBGThfZ
	EX3be5zp+4QmfzHnIEw+tovn1nwiYtvUhv9/DMbK0GxZ6aYu2xv80HOx
X-Received: by 2002:a05:6000:2285:b0:4ef:debc:4031 with SMTP id ffacd0b85a97d-4f005f070c8mr38964165f8f.22.1798593105390;
        Tue, 29 Dec 2026 17:11:45 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm71479013f8f.40.2026.12.29.17.11.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 17:11:44 -0800 (PST)
Date: Wed, 30 Dec 2026 02:11:41 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: lyf98405@gmail.com
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] i2c: hi3516cv610: Add HiSilicon Hi3516CV610 I2C
 controller driver
Message-ID: <azRZTL52E8QFuq7y@monoceros>
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>
 <20261228-b4-hi3516cv610-i2c-v1-2-73099003ab35@gmail.com>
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
	protocol="application/pgp-signature"; boundary="3yv47jgbezb6g65m"
Content-Disposition: inline
In-Reply-To: <20261228-b4-hi3516cv610-i2c-v1-2-73099003ab35@gmail.com>


--3yv47jgbezb6g65m
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] i2c: hi3516cv610: Add HiSilicon Hi3516CV610 I2C
 controller driver
MIME-Version: 1.0

Hello

On Mon, Dec 28, 2026 at 05:01:04PM +0800, Liu Yufei via B4 Relay wrote:
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/clk.h>
> +#include <linux/completion.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/io.h>
> +#include <linux/math.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/property.h>
> +#include <linux/reset.h>

<linux/platform_device.h> already provides of_device_id with less build
dependencies added than <linux/mod_devicetable.h> does. So please drop
the latter.

> [...]
> +static const struct of_device_id hi3516cv610_i2c_id_table[] = {
> +	{ .compatible = "hisilicon,hi3516cv610-i2c", },

Please drop the trailing , before }

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, hi3516cv610_i2c_id_table);
> +
> +static struct platform_driver hi3516cv610_i2c_driver = {
> +	.probe		= hi3516cv610_i2c_probe,
> +	.driver		= {
> +		.name	= "hi3516cv610-i2c",
> +		.of_match_table = hi3516cv610_i2c_id_table,
> +	},
> +};

aligning the indention in only 3 of four cases looks strange. IMHO the
sanest option is to use a single space before each =.

Best regards
Uwe

--3yv47jgbezb6g65m
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAms0WkQACgkQj4D7WH0S
/k6FZgf/VZPi2/it+jhkh4x/s6oqjmtN+y0bpgkPW2WteF5FrH60U6gCzZt7+jJk
xjuaDFMDR/kt5kBTcYEcU4KFJV4yP8dsg1WzJ9QKQNPi+x0sx7NoTJcN4CYjgUY3
eTlCqXjXJaqqtn0wYvNAG7uHGQR8MtEVuSlOFNBjBeud2F16nbHamfCd+eMSKEYd
LzJbZOizUk4cMuqnyhrh1RBZvUQB4j9Uv+abErdKfn0J+gqiDVRRd1N3VqdpDAa1
oxiM7foLphN8Z9et993fvxBrcBA+DD6UJ6ozAzLXTSkyoq0TdBVExK06eqmibmdi
SULpR21FXmpQgwcbpQr7zDZksJTjUg==
=fw4t
-----END PGP SIGNATURE-----

--3yv47jgbezb6g65m--
