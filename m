Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846136;
	b=rSS0KyPzftfTqeoO5FDFi9GpiqF05qFJ25Ae2iMz0OCvIvM5DKzVFdbWtNwjMXhVx7np
	 VHvhEnO3UMY+tR/qxCTsGA2JoVSpRtuYJRWCsU1L8mBuUeNW+CGtYg2+f4za2tpr6sdth
	 Vdz+qy7sH04f/C/YSEEbHsTd2IanD6qICWjZcGlU3LH4EZTbLx0exHuSY7fv8PUmwI3Q6
	 YKjie8GUJwZ9c07GYYgJjoOccPuQWvWzRCrGbz9Pncg0GGUv8oKdTyu6d/LRnhJU+NhKl
	 LZnSIdk13C9SLh656VOn4c7YVNyMjY19ckqrMOcn/LDAvyFLkD4gcIChTMJwgJDTadg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OdIcwhzRNdhs1uQU66+W/7SDdJhNJpqhEdq7o0zSpgg=;
	b=PknOYQCSpaY0pdcicdGBxjpGL26+pmBELRIUWVp3xZhOWUKmF6JlSxbs7XxN4lXCIxpE
	 oRYRtefH33al/A0lrOjsV3WvaEUtrbbfZcAYD5zfK2JK3RLEdiEW6Qr2IWuKVugtntz8u
	 MdoXpIMxwGzrYZgBLn9gK1EYSAa8PeY6fqq9RDthVzHMwxXbIQM/Tc6vUR2BUTiq0WgfF
	 PeBEnvS4peDE5eB9ZaNOPdK2Gc1jnWWFh1Eyg/g/avpVw/X7DdWAJoIKlUK5Z8cbmB5dA
	 GytRCwFVEesntMA+0V5WBluVw1GkYt/RQlt1q3lsH+nYFuJx6sfExPol3vui9uiGFRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4zhzKuS;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD67606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD67606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4zhzKuS
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so8905605e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796846135; x=1797450935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OdIcwhzRNdhs1uQU66+W/7SDdJhNJpqhEdq7o0zSpgg=;
        b=p4zhzKuSi2WpyVL4l0/GH/+Lg6EVg1ZzoNKLpFlWaYAvlIk5Yyg5d0hl13y2vUaP6v
         4E9+6s9+Gsz0w5KM9iuh5Vjg8dUhC4fmH5EmPyM+MVN477FcTSeDX86kjvjwD6j1SkEb
         cDlZ2cnLdGY3NbSvqVM4zDsSMm0i6PZJTMn80pSUD7FaTPK/n54k8cm9XwiX4Pcv+59z
         VQibFbjwNwku3aWKKltUDuWiRAS1dCyJlMBP1cbs9dNzDByVHzcdCQjqK8ApXQKsph8e
         XPKCOtbxkgUQoMyicoljHXgTyF/i1MW+fZIxC4tEYSPWqy0MdnDfB2QTvTZgkXvLAvL7
         5/7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846135; x=1797450935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OdIcwhzRNdhs1uQU66+W/7SDdJhNJpqhEdq7o0zSpgg=;
        b=E0TUp1c45Azzm9dGMHLm7eSsIyytWZyX6BH11JkIS3BU09oLq9zY5s3ENqW74i310c
         /2r57rp/1nwr3dLhx/EDHWiuuP3eT+tKxiX/GU+rjnHFKaX31vtXUtj0UIRGBi5lt1yZ
         3o16WQ4cJpcgdprrfWP3bwYpsk632rLVraxfGhqAqZCtFveMUvg64pG5Ta7N8vrPcs6l
         /DbQcC1jiWi5g1yDavwMpcheDQtl8LcearWIMr4Z55rcLOgyQaqMYQE7oyu27hPtFJqP
         jJ2esHWEztyJSBzk5LTC9HBNxvKqaWLUpehw29v0IyrmjhZI4WdBgV+820HxQWUN1HLC
         DBkw==
X-Forwarded-Encrypted: i=1; AL+hErHt1yNaPranhZqQt4yPyMtOIylIDMDQyiwPlR2Ev+gUfDLOiYTWnO5W7TKE8735v/wRLp8JBPgxGVjwWvc=@vger.kernel.org
X-Gm-Message-State: APuU4Z83C4Pqia+jdNptIpmvSfufDzSAiSLBI/AVg5rHIx/N9T1JEwuo
	jXupIyjzf7DmlEwQnT0NaJSVuMcx3Cab56yeuq1KITIcvbJfw7ym1+5r
X-Gm-Gg: AZFdTZeYh1ANmnw4he7n8H74ugXU7xYp8AcKEfTnvydRn3bCovUqpobDk4Oe+Xujw+R
	peEfFwy9JmWhX6McH5SIakEoc4JtoXaHVoABnl8DaHSDWClt2h3v/fzzVAPY0TYqc4A4wVOdU39
	zTMLrbqMFz429I+L2Ee1zJXoJaY1HfX6tbC3cMopjozG/MC7tkKGgADV5f9ViZYRmPBxiu+Wsff
	IVT+v/fs2TlQAF7AMQDjwaaKw9FRhk1CsAK9dpz+3ZUlaaL/z0cuN5K5m04HiACjOOf/bvnj8Cd
	qAiXCTvNlwLKpMMRG3xfge4rvU+A/k/uB9J9fvYjYtwKtmRR/QExlwV3vdQHUuylZ3qeARIFTlu
	KYJ1MmaQjdew4T1lzKJccJGRXXBaX8hJsU5oe/iQ6z8ln+OrjTGMp5zrCNqxvF2sgUuNbYKwxAY
	fF49xSuGwffcGwwhlV7AMnLvTpv0jJ8wBmny/0DTFFIyu7tsqgJ/ZRuGBBEkMsi0XrjKvMb/74A
	7EtNieL+7yLooypuWd8zun9JoEfHQhZdxtxlWdRMTWdwoa7MH0hhcshPlUZs1DKuORpIwiugilo
	zrFMGCMTqYkZ09+whruLcrHICPyrqU3qQEOagWdRoGcI
X-Received: by 2002:a05:600c:4e4e:b0:4b5:d95c:2378 with SMTP id 5b1f17b1804b1-4bc0ed402bdmr71349855e9.34.1796846134530;
        Wed, 09 Dec 2026 11:55:34 -0800 (PST)
Received: from Kyiv.home.arpa ([2a0e:1d47:4093:b600:7683:1bc:68d0:66e8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02e38bsm8397025e9.12.2026.12.09.11.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:55:34 -0800 (PST)
From: Volodymyr Chapman <volodymyrchapman@gmail.com>
To: andriy.shevchenko@intel.com
Cc: lee@kernel.org,
	pavel@kernel.org,
	griffin@kroah.com,
	hansg@kernel.org,
	andy@kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] leds: flash: Add driver for the TI LM3554
Date: Wed,  9 Dec 2026 19:55:16 +0000
Message-ID: <20261209195516.11494-1-volodymyrchapman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <av1Ugv6BQYC3PS4Q@ashevche-desk.local>
References: <20261116180809.26946-1-volodymyrchapman@gmail.com> <20261117175745.11897-1-volodymyrchapman@gmail.com> <av1Ugv6BQYC3PS4Q@ashevche-desk.local>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andy,

On Wed, Nov 18, 2026 at 09:32:18AM +0200, Andy Shevchenko wrote:
> Since lm355x has no fwnode support, I think we have no users for it
> in kernel (there are no users of platform data either).
>
> I would move the driver to the flash subfolder (and rename it back to lm3556
> as all those 'x' variants showed quite a confusion for the users and developers
> as we noticed in IIO and have now even requirement to not make any driver names
> with wildcard in it) and develop necessary support.
>
> Also the documentation Documentation/leds/leds-lm3556.rst needs to be amended.

Thanks, that makes sense to me. If Lee and Pavel agree, v2 would be a
series along these lines:

 1. move leds-lm355x.c to drivers/leds/flash/ and rename it to
    leds-lm3556.c (and the Kconfig symbol to LEDS_LM3556)
 2. drop the platform data, which has no users, and read the
    configuration from device properties instead
 3. add the HWEN enable GPIO
 4. register the flash and torch as a flash LED class device
 5. add the ACPI ID for the LM3554 on the ThinkPad 10
 6. update Documentation/leds/leds-lm3556.rst

I only have LM3554 hardware, so the LM3554 parts would be tested on the
ThinkPad 10, and the LM3556 parts only build-tested.

Thanks,
Volodymyr
