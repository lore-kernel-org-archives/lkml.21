Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840714;
	b=N+CUSAg41HXSVKtvlQ6Hkt/e94Hki5mc+Fe9IBgX3GfzIaFL6434ZW6ZyRoc70AonIyV
	 lLCeBamK/qGFaJsgPhFu1688rCTi2/3OpFV7P8FRiVtFB9OiYVwV3Nyo3rTjFFjjqDkd5
	 T5Vky+kjSEdnik/6vHqv7ZPm14cvNTw4KyEdkXsmkL++R7nd+S/cwYUxGTHxfznaC11BH
	 FcGkHqiA8XWHUeSfIkyCoSgR9LujYaMHCBShRtd7jQJtHo70TvL5b7Jq9AtNtkBBh+rTK
	 mzSNjnGDK2kQWN2fMZlQoeDbb4NUsxo8gsK+Z3IB1o7DfHPt6VK7bG4fufVtWJPzR6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jeghcJACTix0GzOVbwuTyJvMf9ydbf4Ttj739V+lGKc=;
	b=FPHq2E6O8eP57eaH5w3r1L0ig3MwHha3J2bWHsFJYUkfFbTOqAX9xSfh5p7RROVfkt2U
	 5mC0pWpoic+O8ZLYdq9GuGfH2aI0dmTAv6NuyyKCfb2+K45V7uZeMgvuSpPqSjCN8dquf
	 O0hQtepYCp/Vz6TWo0Alb54YxTKEimeVvMFo7kNvcTRV+0mhSpNEFaAUMq1sraMvJwlox
	 NZVs+TmXJB79qqky3iWJB2tCMJ6vT5B5A5H8EFDCvu1Q/aUML39BWU1FWuIW6rNvxbsDP
	 NSeYKXxV2D4R+dVfVE88f5VSna5dRdw3o62IG4ygjNZVqNGJuO/r01b1c8gvGF/NpJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jtbnuPWg;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC089606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC089606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jtbnuPWg
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1828822f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840712; x=1798445512; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jeghcJACTix0GzOVbwuTyJvMf9ydbf4Ttj739V+lGKc=;
        b=jtbnuPWgoGMM5TrlmDqZbKKq3tbr3XqVAzbYNrx8N9HdfVncN65vkoHXUJG5nuE6c+
         Ik6vk2FhBnEHw3PLCkY6QJLh2ZRCypnGvfvToSDleNofm89EUlWZ9WQXgYHLbUFWQk+b
         FyUIzjHXnKhYmrCs2yj06iZ/MzodeWGgM7IXFTOdy/q5eOzLJns3GoFxuVGjIpDQswk7
         9batiWjhlCvdGF1F3ullolIki8cpoUnx/LjndNh9Y5EW6V4Oe3VZne4L6CHXldWiMPwM
         JQ1CYonoX1s8lTBmr+lEWX/rF5d3eikbBSknfVbQAuxXd2T2D3G2alDl+122mfsRwBLZ
         jjIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840712; x=1798445512;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jeghcJACTix0GzOVbwuTyJvMf9ydbf4Ttj739V+lGKc=;
        b=kcxlcS5BkHl8wTSGoyPZfs+jesCYh6LQDSj6ZGFFV3LOvfOtk1uuCp8a8XeINx/YyA
         lCyLdbO542up8AO0sDHi9ir/yStwaEVwgM4/q7+S+6Qc3+qLVWr7GxEPbIbH/WNFJJtQ
         I6yYADfm/W77jS7Z5IItXME1zhLgqnN7lWE2gqW3uRPJk2YbPUOODjMf+FbZO0shD5En
         VsSJyiRBQw65nKr8OOhf5aWIAA2kIqddECSo8kX/uOKI4W03rIj6yRJDdh3JL2jfE0gS
         Oyl5ihV4ZE5TnloaAD+l+Zi4UlT8L4KrcNRKkLTNAhhU/h06Res0LksiiJ4dtbb4662i
         izUw==
X-Forwarded-Encrypted: i=1; AL+hErFNJfMNdJYrIqSPeo6ApXFevLrfbS/C6LkaYF3cENOS/FGI4waoA9XJNYLusyrcFJErDeqL0P91j+H8uDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2+SIf5kvX0Pxmxuqp1iPLPYXbCQipcLXX/b0VLthXNiGG8J3q
	ZJxHiZIS3fX3sbH3POBly4IEO5bO5UWzgP2qDgb1gW9TwohdflbXCjrxexlq0qpRxIU=
X-Gm-Gg: AZFdTZe2XriUk0Jl8Mu/wAWWjymD14MvlptZ8beyrOYkJn0qsxJSaMFUfWhbrzc2nL0
	hkaO4PeewDluhhK3/oCAlrU5aUaYYOKlXOgvv1/aBCoPGvN4ln3973JhbwyFI7RzV5tHdfh6Uu+
	FxdvNuFLqFhS1I1dbPyNltAhaBiM2MghCSbrIX4qx24FVyNIAvbKE4RWXViNg5e9x69JEUXfSKE
	D/XJdYsHY8/mExyH/I3a7p68QIyzKDBOE1xLNedW1V7EXDlZyxuy8Ikznpm/6j4SS3eG9pXxXIL
	okFH23Wl2BFE90cl2dVdI1WPkH57YpYpTWDcrDBsEqAomS5kdiNkEdMTCPXXgDzpJAijC5hwmlm
	JEykTf/a7sbuf5gPaZp0Rf4VAhdV7pVS9qUrB5gHhqICeKlBDfNBYrDc+nOloVPqI/Dcxjg7JtT
	iiYB4GZh+HPR2dJcdpxYdKsOAFLC9x72t4JyiB3Ljwdfdb9z96DjfZQG7SaPw0aXv+bs3W8kj9I
	BN17hGP6Zhl2RkCQaiIUD6h3Tf57lCy3oHdlzoz638J7N6LmXA06GQlfAdVGmV5C38pL1T1wuLF
	K62u0eahMObG8y/0u5vBIfHPb8s0IJ9MB65CFTB116yzVqupOOrOoqFwTBmHDr5e4v3C2FBlj4j
	UzYpG5FBXtLoc9HxQoQ+TckK9fV8KoL4TCsYnMw==
X-Received: by 2002:a05:6000:454c:b0:4a7:45a2:ec26 with SMTP id ffacd0b85a97d-4eee300ead6mr7098429f8f.16.1797840712430;
        Mon, 21 Dec 2026 00:11:52 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm15892303f8f.17.2026.12.21.00.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:11:51 -0800 (PST)
Date: Mon, 21 Dec 2026 09:11:50 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: broonie@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	lgirdwood@gmail.com, robh@kernel.org, perex@perex.cz, tiwai@suse.com, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] ASoC: codecs: Add Maxim MAX98505 speaker
 amplifier support
Message-ID: <ayjfFXHJhty0ZD61@monoceros>
References: <20261220-asoc-max98505-v2-0-a411258c5f93@gmail.com>
 <20261220-asoc-max98505-v2-2-a411258c5f93@gmail.com>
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
	protocol="application/pgp-signature"; boundary="ohs53ejerz6lfydk"
Content-Disposition: inline
In-Reply-To: <20261220-asoc-max98505-v2-2-a411258c5f93@gmail.com>


--ohs53ejerz6lfydk
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/2] ASoC: codecs: Add Maxim MAX98505 speaker
 amplifier support
MIME-Version: 1.0

Hello,

On Sun, Dec 20, 2026 at 02:54:15PM +0000, Jiang Tianyou wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> is good enough to give you of_device_id and i2c_device_id
without all the build dependencies that <linux/mod_devicetable.h> gives
you. So please drop the latter.

Best regards
Uwe

--ohs53ejerz6lfydk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso30QACgkQj4D7WH0S
/k6HKwf/SW6wmZpkJLNGNy8m4VTDkH8i7KvvDG4qwWNgJMCeztSLzSpAR0Jxsgfs
p5LRw4ZUZA+R4WIWSiFwuAMNevgBQU+n6gebjO6b7of+fsDuQ1B8CVK+OE2c3dsr
8BDVAcnzjZqj7Tbx9gNBrILtz8Q3s7xOhw5Qn2XvCNux3wVrtGCekhJXzEmKvX7J
N1j2qJzVcRVzCV7xxVD2nPLpNOYp1EpSIvWWkj97EqXgi2mzUuqlEMrcRB27Jw/E
5dJIH6B5tYrgvz3dhwseBQdic812FO4BsVBeTXIGNvWDJpgi3qH1eyzttVmKalX0
IrtSLQS6X+If9nsRDoF9O5scXK39uA==
=rQ3C
-----END PGP SIGNATURE-----

--ohs53ejerz6lfydk--
