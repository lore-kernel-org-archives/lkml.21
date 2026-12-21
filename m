Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841226;
	b=BFLxdOHXUDTmsHkQRYgEuOfwoaEqJNkV7o377wVRE7TyVc4VyR/UQVTqD/WX8Mg/BT5Q
	 7RYM/u61ED04SCMzn2RXpKlS0LWyVRsjdQ85RdJ6qsqTk3e8AyX1dKZlFq6TG2jUikymR
	 O4/EYfj1VUAcpmtdrl18mDRTf+kcXwbiAG7pCmHLmJjU46SjymyNIEskgCmBVExljFEng
	 kvZbbyHvU+PPNKsknXbqopmpTVX2X9RJqJ3LCSA1U5e81J60Gt3YlNtfamR3rMFSh19sf
	 Cc/UZdH9+5DKQWLQY0GXhwzNz4Htz5NXqQ2WmWLdphODWmcZJCv8tlAAwQuCFAJOT2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
	b=CZpJjwkzhLLHPCZXND4Mni37oEXsGlin9pA74b43N8/yU6Sxqy5OtmokvIuL5T56jfvC
	 wy9HSKWX49qtJ4QvM3cMPHIKig2F55RgStjZIeF0tuS0PbCeVZ6KtGh6QPL8Lp7/O6z+W
	 afuvU0Iy+Un+TAxP8VoQW7OqPeuSF0K/vAbCuTd9wKCvRkPO1sokraHRoOa1Z4ePhmH4X
	 INiDH0J8/iJHwjMm6w+DKQlCo2utbE8SB0EPOEYH8VNC8SmznpL/Ag/bEV5kLxfsstQ3X
	 OucP920U5v1TtUNQyIQ8Qj5VAnKtUCPCkFX3zjmvQ1Z4MJlymsXco2HA/n0HOY51nzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AwtiQXWW;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AE3606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6AE3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AwtiQXWW
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso39127085e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797841224; x=1798446024; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
        b=AwtiQXWWb84Yt2PElBc2CYR0aCbhi2PajFbByIQwAko0q6E70cpIMi230P8SvqpmsD
         Iw00SCInoRlhFnfaD7M/40T3E0Z0uRka1mNYPxjpu60F9dh7XEdWQ6Dor+g5nns/CUkF
         aG+HSNP7F8WH++Hxjt197cXmXe+GZK2gB8Wldmg2mtpi5auQUCZoJHTLNBagmve7r2nk
         SnNIHUhtLPg35D2TtWrOpXxUzNeWYAY/8R7MF6Ax+Qa9RY7lwsyIjY5x0aHRb4vxNBfw
         xFUHiuhKaSdMf731hS9oyzV4PYaArwCCKy0pykmBeDoO+wlULz+f9cDEFB/NhcXb2YDM
         My5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841224; x=1798446024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
        b=QvLnrcNimLGj5et0sFbXFwtN8qbsANsDm66JT9wIivHbJ005dEOerC3q25BBqrPJp4
         rlLH/jI/ipdrR5azIHZNytAFC9Qhie2e6tIAmxYd0ryxKtM07kNoOrRaHTwGbBY5oXdA
         WliNouKIzSGMCdfGfkPkgmFXG6Era86WznqTDXRiXqJvj/kEYK+esCDwp8Q7+fjf02uc
         tyBi0PLZ+vjTIX30DvTqV0NSuDViqLJ+wz5sMrxdmZmzxS3WBqHbNWZsxd/bCTZrS0Fl
         iY9Ffbz4kl7N8vWEgX+relH1f5YEI9wV+1Vmpce/XOlaUlONZdzBmCZf6gND+8cm554V
         GjGw==
X-Forwarded-Encrypted: i=1; AL+hErHxW+3ghLKyq534OSi3M9/jAIGs0DyH5ZK0CMhQ+xQSyVVolNgiRHdGHbz81Okl7OrWssygU62tthDRSlU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnUfKBsttyBpMCutHrNeZn4h0Myco5uhDqj1KNyiX8MArow5BV
	00zcZUgaeGdz6ycqbqhgpiw+7n8ovotA41hl10JfwccH4NrNv6kkFYlYy3sHwlItkBc=
X-Gm-Gg: AZFdTZc97HXgzvlVa/pr6+jK3OOaPq/SxuZm9DNyOMI4+CgSy6QU97GCwdjcor7gznx
	skGBhDIaWmsOm/UfmdtiCnFwO5Lma18NbQ5FRi4uih26tw/WdZkwxtb/+WckSVd958vLBVCNaH/
	QDDYEZOSYWq3mPawYGc31J91gdT2qz0/lwiBUKwfxHP8jym2VDb7J5MxyVAGFCZ4khaxTsLD8/2
	qay7otXzl0fy7cJX5ktv3WPP4f5TqSx2HiUSKt4L7CFxYFqNwVob3ZvKxhxs00i6NBedkA2aEhx
	YQ9syFKhOKaAqSPAWV3/vxLw3fy/CBUiSyNYOuVp+TD6RJZYbPRFM5lWMybJONSfi1HENrSG2KS
	obije5bercx/zG65dZpCP1HWrDJx5B4vjoTWxuswwy8z6kr9mfIs03cj83wGevU1PAFlmvusw1b
	3YDeRswiDMXUSlgn9TD3HRghwEQAJ2PTEJjy4hngHS1Uh/xq1Yo+WstbLxHxSzF/7BE1mwxeMyj
	JXV7qoMjv1aUvdEg9AdpcG/eUDEcWvtUJNHtWcKPZXp/wTTyuI2sx/XAtx4mXi3Hfnlwpc+rVlz
	cfPSnrs9qwCPwhATCqlC+MO8cCk01cHPGBYK+MINjMAT9qQh4i8slMW5tdlK0TR/4kkIXNdNe5L
	U2CrQnfkuAHaopze6t9X9LVYaiXVXdAqNZMdghg==
X-Received: by 2002:a05:600c:e551:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdb2590182mr79316745e9.27.1797841223733;
        Mon, 21 Dec 2026 00:20:23 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm161615845e9.4.2026.12.21.00.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:20:23 -0800 (PST)
Date: Mon, 21 Dec 2026 09:20:21 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Stephen Boyd <sboyd@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
Message-ID: <ayjgGTXc-0aznhDa@monoceros>
References: <20261220222937.3460442-1-alastair@d-silva.org>
 <20261220222937.3460442-4-alastair@d-silva.org>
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
	protocol="application/pgp-signature"; boundary="vwg3urcuurkxt35l"
Content-Disposition: inline
In-Reply-To: <20261220222937.3460442-4-alastair@d-silva.org>


--vwg3urcuurkxt35l
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
MIME-Version: 1.0

Hello,

On Mon, Dec 21, 2026 at 09:29:36AM +1100, Alastair D'Silva wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> as that introduces many
definitions (and thus build dependencies) that you don't need in this
driver. <linux/platform_device.h> already provides of_device_id, so you
can just drop <linux/mod_devicetable.h>.

> [...]
> +static const struct of_device_id sun60i_msi_lite_of_match[] = {
> +	{ .compatible = "allwinner,sun60i-a733-msi-lite" },
> +	{}

Most of these structs use { } instead of {}.

> +};
> +
> +static struct platform_driver sun60i_msi_lite_driver = {
> +	.probe = sun60i_msi_lite_probe,
> +	.driver = {
> +		.name = "sun60i-msi-lite",
> +		.of_match_table = sun60i_msi_lite_of_match,
> +		/* Power domains cannot be removed if in use. */

Is that something that the subsystem should enforce without every driver
having to set this flag? Is this a good enough excuse not to have a
.remove() callback?

> +		.suppress_bind_attrs = true,
> +	},
> +};
> +builtin_platform_driver(sun60i_msi_lite_driver);

--vwg3urcuurkxt35l
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso4UEACgkQj4D7WH0S
/k4ouwf+NCNTlsNUekQJK0XNHRYgAQMR+37mQ578y3n6hcNA8pvK0iX2//dzATzY
86bD+jKlCwJ6a/oNamm1qbUiXPoFDBOSe7344T8F9Ciak0X9xSVJsbIHrxiTM99U
6mDOwYINhf2EbpLbq0fXrDT9mwmoqIsn8MmJoIP48tqHSMi6YyOT+n+Nr/VPJtaU
3s7lzoTqsBoiHMfzQdi5s8k609gRJif5EjYQd1wSltWuBnZ+h62z25OtAL0178JU
Wx2xVTKaLwfVwo7Wsbg/1nSBzzJDuvgjVzs/BbhoJVqwtZbv1iS+3K5vvUjDa7EI
KOzJnYYEE7aAGeL+bVxzfOaML7dOKw==
=3obn
-----END PGP SIGNATURE-----

--vwg3urcuurkxt35l--
