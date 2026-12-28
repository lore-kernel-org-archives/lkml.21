Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450797;
	b=rxwm9rUzrZZcBPrLsdNsVjCQK8CzI5PNI9Wr7H51HtXA91Tgp04Id7Wq7TWhC0mXi7+Y
	 ny+QFZbzmcIy/xtQUXI6dMR9pv7kaK2mA/On/tueSQQiwObOd2Ecg3AGurU5d2nVfYAPn
	 PhF1taS2XZQNHGv4E5crzo57P40S3nEJLvvWJDPdG9k+9pPhV/D3vNbcHjMsAaRyBW3pt
	 xyxsWKw3GRIMRqoOqk+ZakYmKoWNV0eSTCVAUH0FLG8ei2cvmY4FlxvA2wt/RzJmrgsFV
	 QTkZNWsjkZjPZ905oOIdpW+ItCaCUQlDbOxX0FUZb+fUiflVw37Xi0A946p1YCGqpRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UJVZIwE7poAElMB7O/fJ5HCX8h2latdmKn4kTinfdkE=;
	b=MNHZ9KEeZx0TOSN0fgJTjxCT6FFl+UDYnaf/twBOY4op8bOMtdKPcAuNwz8imejY9kqo
	 k1m5hcnpmBpfTjkdhZtlYgIXabx+TVGzlmxhy2ZJ2Kghen8aSS1e2XF5Txvzk6y2Z8NsZ
	 8UdrcGlgcnYH3mchzTQYOVUlkPM3dCCO8VSKIr4RsiilWlJjXIzN5Ixt9DdGL0hfSTVob
	 GeG46Bkrz90nBh3jiMTgkmXBnenspjSCo0JIZQ3JtdvkwTxfEMCMS334rEqXC6UTpz3EA
	 muchk/MwskPwdfVG7EpAiLvXIpdN6qA7wkBDLisvGorC4XBFrQQ9SOu/KEDrhe96c4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NIHA+SJm;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA07606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA07606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NIHA+SJm
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso2278766f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798450795; x=1799055595; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UJVZIwE7poAElMB7O/fJ5HCX8h2latdmKn4kTinfdkE=;
        b=NIHA+SJm/AosBWwgW5bKGc01yaf6H82N65hsKPTi5QsVM805MUjD0kXZAi3Qdf3B5Y
         /MRRUNp3INttOZaBr3ny0G1RxX1CD+NxGk5+LbwRSZ09fBNqYdnEWKdLZPMVOv8cCLbw
         o9sAkjqXDY6MU2q33V16A7Bw1fNYWO8Xq7qIj/fEsojrbfoV2y0CKZP18gyz6RbFu0dX
         hmseg7EoffmM4s0xZX/iy6g/7IRiKSw0XtS1ncvaYi/Lu/tMYerXepGLY9vVOxqGSQ+k
         llDwCEjblHj1H04X73GT6zuDvAgkZ679fL8amI/pVlmH92IOFb/tOffrCtBojVAcgVRC
         Ctxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450795; x=1799055595;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJVZIwE7poAElMB7O/fJ5HCX8h2latdmKn4kTinfdkE=;
        b=ghloktU3vVm5h6FG1qCHU+pHnMLQLOg3+qeYCiNSwy1+MyryZZeMTZ7N7otYNih8lk
         sqq1gYJ+aucUZ6X1hO90S5VgtrMZs50Ut/Vrh/7oRB5U2h7Yy238KZr7BGba2X4kYiTh
         vgfTz2+oGWSpOjKxJ9QpvHB1sGWKNnxE46AslUMElwwmK0I9SjYYfgK5b5CwTQrDynzN
         elPuYnqgjOoB/hvJXsA4GYydJ9FI2wkOARxz5nNhkv5bkL6n4rGy55uEWPi6TFiF8p2w
         19V5TncbpvVsAY2xSXgQXZ5usENP5BKzbFa5BmY/hKRlOPfCIXDPteMPPYPAR5+/pYBO
         kWkA==
X-Forwarded-Encrypted: i=1; AL+hErFQo379sg6CjUkzM9X6uh2ZT7+TUctMzQkutmfpMQbZVm8a7o2ojlccGWqiYUuei3qo1Z2WGHS08VWpd9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY+x2+MftDuEHDlIyJGkQ4eoMClS9p7FhgoLt1cipIzsJd48Dh
	7j96hUrsUyVo411vrxIB5bAJpwyt0RlHCfniRyDFKwO9bXCemPoaDklO9NStE5J4PbQ=
X-Gm-Gg: AZFdTZepVvN3MN3rgxcyzzzkD2owUmvnBBLdXiQmfBHiCn9zVdIodlsw18ucVJOvquw
	zWs2NSw52ZhSNtpiMEOaJ01SLlm3+7c/GtQh4c96G8Rhkw+TpTZRhqfjANcvomMvK1+rrAFkSwu
	TneW4Z+KihNKTssFtskDioQd7WdQn6EiK5xdTaIJ25yB/eTD76tJ3ElOGYin6ZGbSS9nss0ClW1
	TO0US2wB/sGlWTzbv8GzD+1x2IaudAm3Dtvha2oHaOxwMEPlD6PhDWA600gK98038AOZ22PnyUz
	sfNZ/SBdEnos0u7DEFHRQF5juyK54PyLB7AFTbHV4sdrTrnJkmSEvo2OHByhwe4rAX9opX9B6zg
	WL/uDvlv7jKqjSZ29nA14NfdTQYnloEqFrCFKVgwbkIFZDu/qekkDzYWl5NIdAcz91/DrB02SCs
	XJEVxLs6VNsEZcKQo8JG4yXgf1BTcS1vBJOPpBznZ1/9v+Rn6yJyGch2RmMnB3sYZsOO99pu5Oy
	Ljzl9RFmSfsziA5PvuZ9BSZdtqj+ZPSBawVX7/KJZQykmbRz6gpDHNTO00v5Z+K8VqwmlYmWJCg
	whoP8RkMjbbNJzkVt3jSZ8MxJRUW8H/vs0x8ztXNnPjIVlCHqqw2dOLM
X-Received: by 2002:a05:6000:4283:b0:4ed:35eb:5722 with SMTP id ffacd0b85a97d-4effb796fdamr28859140f8f.2.1798450795465;
        Mon, 28 Dec 2026 01:39:55 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm33780540f8f.35.2026.12.28.01.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:39:54 -0800 (PST)
Date: Mon, 28 Dec 2026 10:39:52 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Cheng Li <cheng.li@amlogic.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, khilman@baylibre.com, 
	jbrunet@baylibre.com, martin.blumenstingl@googlemail.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, 
	simona@ffwll.ch, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 2/6] phy: amlogic: Add a new driver for the CVBS DAC
 (CVBS PHY)
Message-ID: <azItV8RIxpOd3SSo@monoceros>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com>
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
	protocol="application/pgp-signature"; boundary="y4ae2uzs4oekwtnw"
Content-Disposition: inline
In-Reply-To: <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com>


--y4ae2uzs4oekwtnw
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/6] phy: amlogic: Add a new driver for the CVBS DAC
 (CVBS PHY)
MIME-Version: 1.0

Hello,

On Mon, Dec 28, 2026 at 05:11:11AM +0000, Cheng Li wrote:
> +#include <linux/mod_devicetable.h>
> [...[
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. You're only using
platform_device_id form is and that is already provided by
<linux/platform_device.h> with less build dependencies.

As I'm working on removing <linux/mod_devicetable.h>, I appreciate if no
new includers are added.

> [...]
> +static struct platform_driver phy_meson_cvbs_dac_driver = {
> +	.driver = {
> +		.name		= "phy-meson-cvbs-dac",
> +		.of_match_table	= phy_meson_cvbs_dac_of_match,
> +	},
> +	.id_table = phy_meson_cvbs_dac_device_ids,
> +	.probe = phy_meson_cvbs_dac_probe,

Only aligning the ='s below .driver looks strange to my eyes. In my
experience such alignment diverges over time so better don't try it from
the start. I recommend a single space before a = as you did in the
structs above phy_meson_cvbs_dac_driver.

Best regards
Uwe

--y4ae2uzs4oekwtnw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyLmQACgkQj4D7WH0S
/k4tQgf/fn7kToPaw44iC92QuV3nhnbSRVWxIJJ84dv4zQJhpyNUIaNwiJO7l1lm
wbSKZRAkMfDJhFgN/gmIxV1BrXWG4BZndGDwsE6+KEzh4zLGTRr8+vd5CM5FJ+RU
S/BnHi0jyb09L6QmH36aK5Z/gFtDZyooD5wE2v959TBVLMaQ+JuyifTav0yz3ytW
gB3o6VfqC1GJWoxVe5A6npVLKHvnhAvccizfwgYshTKbdpbX6PIXMteOW0ySnhVM
HC3fydp76VJBOo0NVXLMOIcoro900mowp+jRFp1UQIEP94sRnjvbAsJSZtnnt860
7xWiZr9rlWp+PxXlKrwy5fx51SMhjg==
=S/ZR
-----END PGP SIGNATURE-----

--y4ae2uzs4oekwtnw--
