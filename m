Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031224;
	b=xAYN03urNxaX7oCQBsHh05ho8Voibrvo8VbxlgEa3ZAYBW5dgQguyYPtQ36LCDkyUbv3
	 xTPq4JtIAXSgxlislVEQmzw/FnV/TGh7iokP9zi+uX6IrTG1iFxcwzfSCAenKJXfzfkmC
	 eE45MavDWw+H3Wz5aPwgqQHmDRCqvvrE2D+MJfo51K0Kk6vo3EBdrV1CEVqucOa3aKR4A
	 EjMigwh4czDjB8tiS0ZcQ7aqZR3LFw2qn0aXpEOhl2VNv1Fo73+Iz15MNIXgGJinEXEaQ
	 94WyeWROrLbkHCGt1bP3h6pkRQM6zIH6o6naCOAsARYkFv189Vapj6TaAP2QjU6gFiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
	b=knN8tUEckrZEEG8KSQefc8GU+7p1gW841zPLYQpNBeiTrZ3uMQdqbbYB9t8hhQUnf2gB
	 TBORLqIehWpgv8OBlbAVJENSE6JO7ScRcoE2IVsxXnRaU/PzgVRNMono3zYgyHuSAzy8l
	 cLjg7fMctzC4JvDUVN6TmaEa6Q918psbtcOPviwupwh6h881Y1i/NR5xvCliVc8lRsGRs
	 wR0bWdG+nGhsBiYB6O8PmuPmgsnRgPV3xRYaWOVXPeAG7CmNFdJInbUdDcBSu2vZ1OvcI
	 L3UV+yB2X9fCp4o4hJD8th2lMbnlt9eDhv6iG5eQjxW1aHhLKFQ35ePlvfXz/R6SM2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cbNOetnc;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7765606A686
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7765606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cbNOetnc
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso101966915e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796031222; x=1796636022; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
        b=cbNOetncd2auqo09tA0f0FkxacsV4IF+/IV8AHq1TOD1sy8Q0r10BnUeYwbJPktzcB
         X6ChX8FhDsx/eE/nZilByN8CqWHKCNa5sfknRPj8ouD06Plt1FPWbWTqNnqmU4O6GlMt
         gsfs/TDrxFuOwAq/VQn0NaNr7svaH6P548DhlDuh8g6IA3AzoGLzn0mwdMx7EJzjachw
         qt3rr4oNyv+btJ56DtregX/aTm1pLiyaY+TEiFiEV3/c5W1tsnvwBzJA3XAxzFg/tGUq
         R4fzYc80eoZJnIGyoAuyY3FwCoO0DiwgIR0hOclrlSVl6L4bDLk1C2kcy85wo9GDhD4Z
         fmaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031222; x=1796636022;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
        b=ZrG94F0UZrnqCV0gc6EeEOFVhthid4jl8SbDEDmJo+G/P4gLCHjE9/2Q5JwCmDttTv
         mmcdTNAETXok3wGocr2XydpR1VuZguHtW8rBWZjBlggMEHzm9F+D3DYzOTMLc7QkUbYW
         EwLc01aQncSzr0bYll0ipkbirakn7cxUsLSqrKjf4L7eOFyaa+Jz6qqDHKrK0eHIcg3c
         AW6csZAWnqf1Jm5dXWdBSjY7CuWDZxJD2oI57zvF7faaaDIsa6WAgjJo/VYEvi9ksuZr
         yINMOKs89U5j5NALrGE5A8wPIKhBKLTsTOoAc5EBSty6tONDkjUcbx56XNzVQbPjOkwy
         IulA==
X-Forwarded-Encrypted: i=1; AL+hErGKS+U8M38RCG4PVwCrW/CdEToALeT4AlIye+wNFEo/8wvu80KTiLjBNfM8bhfYcon7oemYBrDof1T626Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lrCvhoeyja34e6/QTBoZygYS5j6mwG9nvQkbhAM8tmqgC5YG5
	jcqNu9fgIorZYQPdlNM4h1yOzQQjRruTrhy5wJGZOFclz4GQwyGSvp36cQ3faw/lCEo=
X-Gm-Gg: AZFdTZfrwyjRjrs4zwSoGTUtZuYJJeZPZiC0qbrzaEoh/WPaqosRaJOstI9jjWqXQS2
	EZIgG/0dKXRdhc8SKzIwvvzXbtWRSFcJNhUQ/QQDJz8Zi0y85UxIFHoGwF2g3jzxAZRCOvy2iFE
	8aGP+1xKj1rg/WaBvcH/3Pt+40xCQ+NEszPOPsAZjSu4s3yQ8of5ZyfYhJiCnbNFCSwEC1mbLo9
	mMvwW1gJeepfudfFdhtb5ssCP+PgfwGOGEOXAqkEg3A6pwswmMfxoTVidMAQHEoTzk0ZIuVptpM
	sCzGCBGdogaLFVeCcKC6nTUib7CEVePthXUnvY4ezqZ66R6D2jFkMgFNViP7XMyyqzc0ZXRbmtr
	tFZ/b9WzT1ippOMrjD4pcziL/+ezWXjoD2YoRWNFsDtq6GYx9nhK/fItxZYaqJVupqIoiqjhyRs
	W+YP1DzTbOnIhobtsAr2RteIjatWvm2UHbChXaSiH2k7PYafkji0gh7YJAsXkoSweDs5eVILgC1
	E784nw9sNo3MkO8/J7dhFJLVt+sKG4H2sZ7jsIfKhSiUIdjLB9fd//nAxQY4bLGzRqkaBn+5+r3
	VgAGe6gDVzr4DjKWzot3ivWCLKMUbV1QLfSafL8+cNioii2TMY6p1GXOk4B2hr/sWfX4htfNuXi
	LZnqE1vAq1WFegd8+rFnG/BAGLUWcgEsPRpus
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr669690545e9.17.1796031222076;
        Mon, 30 Nov 2026 01:33:42 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6bb989e3sm64820371f8f.52.2026.11.30.01.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:33:41 -0800 (PST)
Date: Mon, 30 Nov 2026 10:33:40 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, David Collins <david.collins@oss.qualcomm.com>, 
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>, Casey Connolly <casey@connolly.tech>, 
	linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
Message-ID: <aw1BmxXL1y-JYj7X@monoceros>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
 <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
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
	protocol="application/pgp-signature"; boundary="6gqmpodsjyzi4grg"
Content-Disposition: inline
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>


--6gqmpodsjyzi4grg
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 01:13:50AM +0100, David Heidelberg wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides of_device_id without the
unneeded transitive includes that <linux/mod_devicetable.h> has. So
please drop the latter to reduce build dependencies in your driver (and
to not interfer with my quest to remove <linux/mod_devicetable.h>).

> [...]
> +static void pmi8998_haptics_shutdown(struct platform_device *pdev)
> +{
> +	struct pmi8998_haptics *haptics = platform_get_drvdata(pdev);
> +
> +	pmi8998_haptics_stop_all(haptics);
> +}

Is this really needed? If yes a comment describing why would be awesome.

> [...]
> +static struct platform_driver pmi8998_haptics_driver = {
> +	.probe		= pmi8998_haptics_probe,
> +	.shutdown	= pmi8998_haptics_shutdown,
> +	.driver		= {
> +		.name	= "qcom-pmi8998-haptics",
> +		.pm	= pm_sleep_ptr(&pmi8998_haptics_pm_ops),
> +		.of_match_table = pmi8998_haptics_match_table,

I'm not a fan of aligning the = in such initializers, because it tends
so be broken by later patches (or they have to touch more lines than
necessary to reinstate the alignment). Sometimes the alignment is even
broken from the start ...

If you ask me, just use a single space before the =.

> +	},
> +};

Best regards
Uwe

--6gqmpodsjyzi4grg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNQvEACgkQj4D7WH0S
/k4q9QgAtXTt/n345SjxFP7FNSYEFuRlMGc+BkBt8SCg0GvpUoAKj6sPgUpSrqBO
aFhW7wKBaAbqxYonmb9i+0JjvpNTZ+DP0xjrWqxez9V0W85i2o489RCNf668wKQ5
fknVMXNZK3K6JK8UFaM0xKdRS44BClOc/ewz+fsrgWtFUCseoKmYLTZuVMjxqyWL
YQ2xKQDvLOzVHHtLTzoEb84fkj4bspslrSf84LPvlF7QuodvjWM1iAK3p9XCSTIt
SEQ2CAqCdF95T5V2cR+eMfzNUHR435JMcWu3Yq6iYfsJDP0V7X4lhXZ39AIFo+Es
BuSiaCCJ6TTKu804w8asiSrDWFUu+g==
=VWAU
-----END PGP SIGNATURE-----

--6gqmpodsjyzi4grg--
