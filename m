Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372672;
	b=DYQeU3FR7UbGpVe+I61uIIp3qchUNfstVktffLINq0Az4BpazxiJPWOzNH6/GBFObKn1
	 PZiQMk/vjG7KXn0INVdLYOWY99mjZJpVsaRrMQ54fDu1DiNOwxgFqiVvnPwkkWqZoGd1B
	 Hlj62Gl3u3L/3ZzMG+zc++mHk3ItKzAQcYRaAzQNMxvRj9myuyWlTkZW7KY2KcoGr1SOV
	 mhaB33NcM+klJarJHLPEcYo3vzD97i47ArM8c/OHsOV9rNAHjodOPhIfEI8TKl8jUQKvQ
	 uZlqk+XzbU9VfV0NXoiQN9aYOFxoLJuuHoM/bIBGq9jTnWL7LUtcitTAu3clCZiSPtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AKx4R/8HzFCaPHV4KpDzpM7R1kSerX3sGP+OmYHXNbM=;
	b=ISKBCQ+628HdmduLzN9ZeVvYFDtHAlbQ9y/6arGWiyO4nAa8d+7QQ5OXbyKh5goh/JwQ
	 s3owv4tuAmzg1rKEs0b04Sh34QNM0VQmPJvktHqzgTBKIGu29cH4U+L2qwlbk4zPssmf2
	 puAJy7pX37Up3UixxoYZ5aSgZikW8MVv32E+QvFienqSuZJv1OIAROfpvNdpVxRPjGnAS
	 dvCQrD824hwBc4e/KAU1OA6f96T3K4iKMgJRwno4oSUsYp4ev8KUxU0hZsa/rAsvqEZMB
	 JXJLxtGGNYIUR9HWa+MynLv6nlUqUMi70sLLMDivXsGVg4fItnLx91aHd8ezZt8Oz+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KtoIQ+Yy;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0C3606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE0C3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KtoIQ+Yy
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492f0a1b685so575558f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796372670; x=1796977470; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AKx4R/8HzFCaPHV4KpDzpM7R1kSerX3sGP+OmYHXNbM=;
        b=KtoIQ+YytFBwTGNY5XUFPqyGNTwBJ1HG+9RtDkcwnhkDPcWBGtBjqBqpnCF7JXtTCO
         JJLDuoadHcPpHS6yNe9FZjVehQHxLKequC3dTfTzhv9e4/DQGVrzU1gB3bW4KpusJGM5
         4oBb8Bv3w1UEUf446aQNgP/BWADGebyc1zES+aFLR//u5xaU3JrJ7chvwcCvMUewJBOT
         A44opoCIKxG+xsE9gcY/nc9kNRblpsxzcoPIVqar5d0G4n/rqgg/U9zwSml/qqHiRhJw
         Wt29qAnpLo4l+xV1XGgvnvjNhcfxhxzp1eP4rkJEKD/euX0aOgV4Gp9JjSvenAyXHTZ8
         B19w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372670; x=1796977470;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKx4R/8HzFCaPHV4KpDzpM7R1kSerX3sGP+OmYHXNbM=;
        b=1/XTvz6onlH4DqBNeGdD1ZWjP+sG6C0vNJHaqmEsUCqkmrFcjDFvpZsUlfESPOPPqw
         esr2kriyh6wRt9b17KqOw5lKcwWSMwusRKPEQDL9RhB7wbkY3g8K6zDAW7AgxaB8uQYq
         Hw1z2u/GBAFSIxucviavmLuu5ZQC9YmfQlbYliwxyS6P5A8uT36XqNgI+0YNBW5+owLW
         r94PkSL8zQ/QCA7lzyeqAYfwfFuMbM2aVbwWEJONsN1T6BMz4AS2pJe2itvbDnvhWF5q
         HmwTuBgIJVUWxi95oMHtedgMiAA0+A3P0IOwXxkA/xceQgMIyoro/9SeAFd7+T73KZH/
         rX9A==
X-Forwarded-Encrypted: i=1; AL+hErHDw9ZJ+8MKdixy37Okm4oaoNMT9Z/UAPlBFFl4nx3lRndPEXrXXbFNvRCViNVqOXllc4qQv31ovFdxlY0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zfXDelq+R0JNkQPOQuPUEWujhy+16Hhj6FRIRh0xV/i2xMhCT
	wJ1XHx8lbSfVYm4Hnx3F00bidz3433EzLaSVurRsvy/gtgAOK8K1k0fgB7O8Db3+qpM+7AAdl7e
	xDiOS
X-Gm-Gg: AZFdTZfxwbW/esDtAth0+hZAEsYPzkBoXwId5GzhYjUUtRtRtpm2CsKj5Vl93xA8j7Z
	Mh8InpZ7pyT4uFboLhqhSk6aYwSROakIeFeaFb8kiBFeyYrSa/pUSkGLhQCbq3KTbFto/fzebfy
	9V8QZDP9B1EuEu23JezAOSeZ+aA2W5XNVNLs0t76cvwFfl8L1AFnFsKBx2KwNskvwtLTM7SyYBY
	ON5pK6Xr8tT/GXiPxBZxfN0GYsbf/0ORBkSWASezkADHjUr20KceMiPRRieH2pbEHbE8a+sXcTe
	DO0r4RVoI/Q8kvdBJuZnqeRMvvq9fGk58Ux43zJCMk4zkweyvPoLiG1yReRIiBF4L+P3B6LHcwE
	yxuh2VkMumT2lmY5MCSABXHsREFCDdvICvnNOLyw/mrNBswj4ve0DV9otj4Ai855Tmq5xxwhCA2
	+O3DnKMEZ9q7PZopr4Ikyn4dkQJlLn55YcN5GygX2L0v8sb6xqMWSUynW9o6X04Pr6bjGuufHSS
	Sy6cUgpZAu7lCONlqxpPrkCMM0tQabgX/S6SC7/HZFO84P2IInlXSOpURZwpHRH8+kMwGMtgw6+
	GPiDvKJjiPyq4yzUOu5DYFPeBHLozvQx2hi3Po+59HT48JMxLMhM8ghS0h5FAkYjWyRo8sjyIM0
	LspWqe+TivL93oCXT
X-Received: by 2002:a05:6000:2085:b0:4ce:a6cc:18d2 with SMTP id ffacd0b85a97d-4d1e89e596amr2367381f8f.10.1796372670309;
        Fri, 04 Dec 2026 00:24:30 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d174c08b17sm3774617f8f.54.2026.12.04.00.24.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:24:29 -0800 (PST)
Date: Fri, 4 Dec 2026 09:24:28 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jeroen Trappers <jeroen.trappers@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, sven@kernel.org, 
	j@jannau.net, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	rui.zhang@intel.com, lukasz.luba@arm.com, neal@gompa.dev, towinchenmi@gmail.com, 
	konradybcio@kernel.org, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
Message-ID: <axJ0k6zQhVmXox2r@monoceros>
References: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
 <20261203155600.3911447-3-jeroen.trappers@gmail.com>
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
	protocol="application/pgp-signature"; boundary="xyg5tsfxxgccy5le"
Content-Disposition: inline
In-Reply-To: <20261203155600.3911447-3-jeroen.trappers@gmail.com>


--xyg5tsfxxgccy5le
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 04:55:59PM +0100, Jeroen Trappers wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. That pulls in many
definitions your driver doesn't need and thus introduces many unneeded
dependencies.

Please drop <linux/mod_devicetable.h>, <linux/platform_device.h> already
gives you of_device_id, so there is no need for a replacement.

Best regards
Uwe

--xyg5tsfxxgccy5le
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSeLgACgkQj4D7WH0S
/k5hUQgAqA5lHv9o26mLcA1lUsH5u30KQmIox7Nj+/j6Nt+0XkI+WkoqyOGU8AUa
eI/VeUIh0mOkxu63YOn18mFK7bFNVur99CZIVSlxRtEIMkK2JOU6ZdTnhdNmOPJi
xu+G1ApPs8swAKfQiaewl1B/ESlpv4DNnkQoe5R4WimZbVTvEAVng5/c3peifNIG
pcfu24C6Nkozo2rKNyhjHwXv5xhrJYZIYt+b18jWjoItGgKUVSUx4QsskmUeU73x
A/TdjN+GmrOdY25++tERVf0ccVaMu9J+ar2TJTTuLPt26FQTFktW0uMANUDTrkWp
1dfeURSISTP3Lc0Wnw3c3LvnErAR5w==
=JyQh
-----END PGP SIGNATURE-----

--xyg5tsfxxgccy5le--
