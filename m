Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820317;
	b=yortUKrfuGfp0LDEB6/XKO75M1cEYFkUNx9xQYQPRj0lVg77YWM61AUem0TzLOsbNali
	 /TxCv4DaN0NmDCudYQfgljqErU1+EAEpsGFDaFDqzFPFEhiaFPOYvGFw4D/7vLVvxzkLX
	 Pe3+26We6D+UOYj0AdwaAnoF8zKp01uJMEuSfbc1YPhjwsb1ZCBUWf0KFl5GmQD4rkanB
	 5sSrpFGQ+FHxCyF8uHlLj/+C1S41iLl6u8kjMkXNXLNTgIocLeeBq9fyh1rwP5j6lftEP
	 ZDCdn6ov3yVdLa4j8yNhgrsJEjtlPvavRTM+Kybp2S0tu+PDguOW0wF0W8ypCkXWURw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type;
	bh=go90XyMqfB5pWbzbOJWEP0yqkU3uPBvP1XY0HaIB+ts=;
	b=sAwxYywe4bkkndB9bc7wI73d6PWSWEtBm5r4b/imPstAdFBblWacZqwoIe0PD1/qhEWk
	 m7Vjvj+07hxvVlZGOGj1BUJ3JoexHBYkEnT0p0p8K29cxR9qb7njDH061518rhXROS1AS
	 iCTiKn0w2abCUNUrLZX9wBU4k7sbiQKJnHIgbqnrpT+uaqS0fKI7hioVIMPDTd6WjO4ZR
	 u0X6hxBr4AFGIO33sfPXO/a0korktHlPLpU8EFrFfQHuYl4CbYybD+0BMz3sZf0dlLQ6y
	 Y/4BLoCSldjX/IEQy3HijsyZKSpGegDeUJcAJvOU6uMoOhdfFNBaMo8THPMS1ltOZHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xiyMWqQl;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7E0606A339
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7E0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xiyMWqQl
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491846221ffso916009f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820315; x=1797425115; darn=vger.kernel.org;
        h=content-type:in-reply-to:content-language:references:cc:to:subject
         :from:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=go90XyMqfB5pWbzbOJWEP0yqkU3uPBvP1XY0HaIB+ts=;
        b=xiyMWqQlBFjlwH713g5sZk7WfyqlsOJwr1Ol+rzS2MGquF20nptTfYmWyKy5+SuZW2
         CZCd2KKubeLYn6P74MFNFt5sFy5i3i4xAyEm62jJhDu5pPSjhHE7zl3azxuvG2K0Ao/c
         jsAYgqKdn+i9UQ9mYkPEsO7UUzutz1r4L+6w0EYTWGgZd3ZtQEBteuypni6ai8eMWYcv
         28IsFB5v/bQRtT2mbA9frBMsM2TvXqg9TUsFaiYraJHxSCKzWmvCmCYU7EUMclSA7bn6
         UozMEq3Di9xPyV04reUheke3OvWcFrho0IoVhHRHDwyFXopw2Hnd7nUYQiuqTnBAtz6T
         2sfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820315; x=1797425115;
        h=content-type:in-reply-to:content-language:references:cc:to:subject
         :from:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=go90XyMqfB5pWbzbOJWEP0yqkU3uPBvP1XY0HaIB+ts=;
        b=L+OQd4Cg7g7zmebb8iuIyyuSLkxpWGpRn8ulQ+FQCZY3yzufmz39OR/0K5g3Aj5fYU
         MC//mCWXJki0QHpsaPMlCtjhcEJgs+9vxtOVwhn6DP5bNLUdwi8BHJ94jY0P7rHoz1PA
         jUyrYHYb0CNxw6e8aDHlvTTDQEiXzD/OvcZcq5NDJ0X2Q0+kKiASN6SMJhh0Ns4DUDu6
         qKifmtitLqDGojx40tx/AUDH3LE9iEgFMTnMfoMM/AKdiUDk/YBcdklujheeEzkbX2Xn
         iwH47Ndp3L7Y9CoKaR2TD6FvGWM/b7zokII+GegwK65PBCj5SFCEtM9Ac/gy86I2ujDw
         MjNg==
X-Forwarded-Encrypted: i=1; AL+hErHcPA83krIZWmHfS/fD9Ceyg7kiS0t2CWF5IpWLv3QqvSo+zrujW+B62GwlQ3/jTcyj50Svp3qKcMBS2rk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7073Y8q+rLYkT/gKCiqd9CbtwvOx7JdoS7UTqYCDN0Z0RGrPN
	pPeJfCafHZB4A1fT/sTQtljDAEKfh2XdDZ9voVjfHj7wEonrhDPDVGDN/9++OCrc
X-Gm-Gg: AZFdTZeUQQmYO+qCyb9vCHKW8QEvcxIuuiWiphkSlytxEy7VYgQvlxO6AM7MzcjyIBS
	qmeaNYVSG5+Aez54OTo7rAlTUklUEtmopgTn/f+nPDldDwgV0OU3TS5I1m7n1/Y+AJxVdqLHDPN
	NMsXLzVIH7Q12HkOrS2B1P0En8JglLAoPHk5vhSTxWpHQzyN2OIIHvT10WF/kGcePWXGjWz+OXt
	sRmdE8Tbk7R9hYVy+hWlw8fFE2JfuFxzA5ru6Xkg2MDLTQIN1SKELMburXaNGUZkIGKDfU0vgoB
	vhzQ/tw1EiO9Di2wR2CeY5hpHnn1skrpnpU0y/t7aXsJY7WgB5OszfDG1dqO7j6kchmExv8WL5q
	onGRLMmTsfEUuEUz/SgDYF8jLTHw5QBKlxIDa/PKQ2JK7VO2lvg3ZECYihCLjkeArvQ0e6qCRk6
	QQNAwTqh395d5eDiKmEEczcmHFZs1MVEXbwTW2hfpUk5aiH6XoJ+g61L+vp4N1fcb4eo0Kp1n5L
	PIYi2ecImb2JzVjHMtBmxjvPCR/Rg1jpkOWm+MyBI2DyQ7ysT4mXaO1TmVEFwowNYu81k8L2Wzr
	I+naBm+VLKTxWIOJt1x3w4V+IEKpKEXX7uI1dDMw7EiRrXdSaI3OpaUgElhxJMyar3lqOVYgolZ
	Hi1Huu6c8Fb+NPg3X
X-Received: by 2002:a05:6000:1aca:b0:48f:d7cd:a5af with SMTP id ffacd0b85a97d-4e03cb9e859mr5469333f8f.0.1796820315267;
        Wed, 09 Dec 2026 04:45:15 -0800 (PST)
Received: from [192.168.0.41] (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c20sm6688709f8f.6.2026.12.09.04.45.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:45:14 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <b5b55c7c-198c-4e8d-a3d7-c8c0151d26e7@gmail.com>
Date: Wed, 9 Dec 2026 12:45:12 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Julian Braha <julianbraha@gmail.com>
Subject: Re: kconfig transitional symbol woes
To: Nathan Chancellor <nathan@kernel.org>, Jani Nikula <jani.nikula@intel.com>
Cc: Kees Cook <kees@kernel.org>, Vegard Nossum <vegard.nossum@oracle.com>,
 linux-kbuild@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org
References: <782a2b14339bf1c3406375d8750d27af38175f5d@intel.com>
 <20261208215920.GA858219@ax162>
Content-Language: en-US
In-Reply-To: <20261208215920.GA858219@ax162>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------VzdfgdyrvrcVoJm0wARDB4fc"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------VzdfgdyrvrcVoJm0wARDB4fc
Content-Type: multipart/mixed; boundary="------------pktOFxhE50Udl4fV048yBPZ0";
 protected-headers="v1"; hp="clear"
Message-ID: <b5b55c7c-198c-4e8d-a3d7-c8c0151d26e7@gmail.com>
Date: Wed, 9 Dec 2026 12:45:12 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Julian Braha <julianbraha@gmail.com>
Subject: Re: kconfig transitional symbol woes
To: Nathan Chancellor <nathan@kernel.org>, Jani Nikula <jani.nikula@intel.com>
Cc: Kees Cook <kees@kernel.org>, Vegard Nossum <vegard.nossum@oracle.com>,
 linux-kbuild@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org
References: <782a2b14339bf1c3406375d8750d27af38175f5d@intel.com>
 <20261208215920.GA858219@ax162>
Content-Language: en-US
In-Reply-To: <20261208215920.GA858219@ax162>

--------------pktOFxhE50Udl4fV048yBPZ0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/8/26 21:59, Nathan Chancellor wrote:
> Hi Jani,
>=20
> + Julian, in case he has some thoughts

Thanks for the CC -- I have many thoughts, as usual:

>=20
> On Mon, Dec 07, 2026 at 04:48:12PM +0200, Jani Nikula wrote:
>> I'm trying to use the "transitional" kconfig symbols, seems like a
>> useful feature. However, my symbols are in drivers/gpu/drm/i915/Kconfi=
g
>> and drivers/gpu/drm/xe/Kconfig.
>>
>> Those are included from drivers/gpu/drm/Kconfig inside an "if DRM"
>> block, and that is in turn included from drivers/video/Kconfig inside =
an
>> "if HAS_IOMEM" block.
>>
>> It took me a while to realize those if clauses were the cause for the
>> "error: transitional symbols can only have help sections"
>> messages. Apparently they effectively turn into dependencies for the
>> transitional symbols which you can't have. The error messages weren't
>> really helpful at all, but I figured it out.
> Thanks for trying to use this and reporting the poor experience. It
> definitely seems like we should do better here. I am not sure how
> quickly I will be able to look into this though.

I've got this one, will send something soon

>=20
>> The bigger problem is that I'd have to move the relevant kconfig symbo=
ls
>> somewhere pretty detached from the driver Kconfig files to not have th=
e
>> dependency. It's ugly, and I fear they'll also be forgotten there.

Yeah... it doesn't make sense that 'transitional' simply can't be used
in drm

>>
>> Is there a way to ignore the dependencies for transitional symbols tha=
t
>> are not immediately in the kconfig description itself? I think we'd wa=
nt

Kconfig is already full of hidden complications so I'd be afraid to add
a caveat to 'if..endif' being syntactic sugar for repeated 'depends on'.

But, I think we could effectively reach the same UX result by making
'transitional' simply *ignore dependencies*.

And then add a (more helpful) warning message if the user adds an
explicit 'depends on' to a 'transitional' option.

>> to use the feature all over the place in the drm subsystem, but as it
>> is, this requires a separate "Kconfig.transitional" dumping ground
>> Kconfig files included somewhere high up or similar.
> It is possible that we may want a Kconfig.transitional file anyways if
> we want to clean these symbols up periodically. We had briefly talked
> about  letting them proliferate to a certain number of LTS releases so
> that configs could get updated then removing them at some point upstrea=
m
> but it has not been long enough to actually consider doing that yet.

Another workaround: the drm subsystem currently has 100+ duplicate
dependencies on DRM. I sent a cleanup patch earlier this year, but the
maintainer would prefer to get rid of the 'if..endif' rather than the
explicit 'depends on' lines. [1]

The maintainer's approach would also resolve Jani's issue.

[1]
https://lore.kernel.org/all/9937cd6d-7724-47bf-8bf6-a5d0580bdd60@suse.de/=


- Julian Braha




--------------pktOFxhE50Udl4fV048yBPZ0--

--------------VzdfgdyrvrcVoJm0wARDB4fc
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaxlNWAUDAAAAAAAKCRDElYPCBXNxIDdw
AP4+pL6CqgJEwaHiauSKUC5leEnnEq/BcqZl/VydwwqdTQD+NmMUMXY7HTio3W4K3Xka8GY0taAT
nM9HwsPTPf3cEwA=
=Qswa
-----END PGP SIGNATURE-----

--------------VzdfgdyrvrcVoJm0wARDB4fc--
