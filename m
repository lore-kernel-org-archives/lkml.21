Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796900992;
	b=gxVyDCvILT5GLwt3bUqw0ViKlXS+x5EAVVSmchUU6zmxISVhQCG670yk5r6I1i10bmWs
	 ELhOtsHVYUDf9rl2ntH/3jMZUn3zuK9q0a/aXBotT5pUAEJQDt5zVp3Ge3AtdkssSzXi9
	 /06NsSUFSystjZjzdlVQjc5IPs4wMVeczOJ4vJZZtflJz9I1ZZHYA2eQ9bfE4NI4x2jad
	 U5zPl/LwlaKMue1qdCPRIaIzusbcH7u2t49gyvta127CpPE+sOv0QVXCNSpkCd6Z/Z6si
	 OfpF/UiprY1mExV1qM9W/9WZv23i9KBAUg9cFjEHwUKc3bsFaNcmJviRmnirqzlrKIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
	b=FXtHkkfpsnZl/Xqpjh7ryJqYnDHXQVdrMYA93RbVSLpPuyKk2K52DlDd4mG/ed/s5GeW
	 5bFNuadmXemjekkPtvbGP1jOfl9C/YK+fbgUTOI7nL77J9DYhRxOYi95ioiHBlCdzQ+cM
	 JLIQJCh1WS7hVWzEXeH5H+/sg2I387rcuCRJGt3nN4UQQ4/THhpFHxQZdg3qGz9ornxNw
	 lWWrU0McF2xh7frnc14GTtEBahGh1kjEqKigxB4oXUq3oDvTtKL/PA444OcK2MQTzt7z1
	 k6U2HvdhVqUduBOgM4ZfRccJxBe5rsciFqZPo0XZw+MAzRLvUKXDFkhI6oN7MqA7IUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUH1qW9A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BE2606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8BE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUH1qW9A
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5235be7be9so279821666b.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:09:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796900990; cv=none;
        d=google.com; s=arc-20260327;
        b=O+bNdCGH8b8tr88hS3kY8iMXEyG4mKrDWzqUwOE1RN8UnXalOq/sIFS93Ww41kcdIw
         2P3i6NfJT270Yx3EjOBPfDmW7vdhqMEH7wYU4ylzkwUZO0KoX5UaHSjrXsd58o0/84zG
         uMhUtgrI6ndYpJP6fhAwvu89PEOiidJCMbfZvvM/B8/8UqbVbGTF8Lap4rAFFY+rCawE
         Tjnj3v44+rLUR/hcpyA31h4168WwZbnfytKr6HEZgMwy7bVpt6AZKzBm4lK7gRulHk3D
         J+Wk/uXl3ulWCFSvkORyRB6NDbCKHDAggpHwPyrNQrkNCNCGEXy60Fn4xeJP11Sueolx
         kepA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
        fh=Gm6Cc2e5lVIjuHxf5GpekoovnGsYBZyA7PAR2uyGehg=;
        b=L8z71JKt6x63cwzTsm9RZ0BEDPID1csenR1FZoUv6MqGVPnlrw9yHBdOkBGtcUqjis
         gb6vkzFVRc8JVjF6fVecUDWiiTLp8biNEROQe1m9Oy3IVRB08E20nEAsQmMxTY7kopkJ
         2Cww6+1ORtT47HGeqWW49qG0hL5GNjg+/DNu1+kYg/PNsN4zy4DU0wzbwhHCHewwkiKR
         cpgtuRrZ+m4HDBlPCHEHnCkE6v+HYMZQ1T9xjeZToisfJuYL9HJGpQyQ33g8Odlo8ezN
         1Cibm4TTiyvp9xZEFnNT7TmwavLIrfSHi7xh0HcgL0PfWFjPVE55mxdAx5QfxdYnss0l
         sHoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900990; x=1797505790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
        b=UUH1qW9AFmqQjFMxYJzcIJO86Khwn8Dy54Jt3QrV860qmAPsvhJrYchlVEQLKfRFpG
         9QdGCnH1+nIMP+g+Wvh9M6wNZUYKhPv4JoCSpqUCaOoXqs/8Nv4h1Id3THn/iI8Nwih2
         /SXamyhgYrIERlt7flkt79/nPn/s8zCR4ewo6SrJ+CRsA/k7vUMWNWYoHdvdFbFS9cMK
         C54Mdl0DQlKwRWV9x01waaFVmKLtRtqZdULoapeOxaFE2+Yp8ukSe/IzDR4wmn52K6wC
         /SWJjrK4uoLUOfivaRFsnP7yE+AvX4gOzmvvBkaaWOK6QUkVxYyPXfyEjpGGHXySbhdc
         snFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900990; x=1797505790;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
        b=yNziur16FiwXVrb9VAATl861gDjUfBnek9RxoPSU/Ynl95AAOv4gEyjR2Fn8PNUlNl
         eQft3yInibyxy4TEI8FSNjJcNHr9meB5hfTjERVPsfD4o+3D+aMDerOmtgEwiLWkWJNU
         EqF2iNg9z144CsGGL36YtKTcfDjT4OWeoT28NxLRJkBWtX8GPwUXqgEG+BlLso3Q0X9f
         OSuSbO1fsrSS6SgoJzCfgwh3YcsfZDyPT18ouTIUHmu3tednmN5YSK7zKZ1ptvVhO7CQ
         4uUkN77HnmsOiOYY5sKVRS6r7poREOauwTuJe/rZHAfvHCDBMS+dFPx79tsA/q1vSQf9
         /Qbg==
X-Forwarded-Encrypted: i=1; AL+hErH8SJ9IUkz4bW5Mt68MDodan+GQwqRgml9maNlDJwbYdrkwMxIt2FzZ+3EqzqRaU0kNBEqWG6eOoizNgtI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4c0z56/wdRSUfb9zZKIwShD+JIjcr69tG+RCZeb9BM5+g7PdP
	oNTQ10QBq2cbH0JyD1cR9fZ1r6tlwC5kO7MTPJQObwjKr6UgdQbvHjP8l6amXPzEi0sGJMmxW1s
	z2whDJdRZ41YdsbW10Dlj3LVs6VmpgUKuBhhZ
X-Gm-Gg: AZFdTZdlkj/CRdSmaP5TR0ra0iEwiRsL85gMv7zbo/7V0amyQ9je4dgL2nR8Zv1ar7a
	wcqHE/sqTkJqdqH4TveGw6n8xyxu5yrGVN+3H1dWMn3sinNi8ANj7WOLBfU9FATghH1RTr0Hb/7
	FUm99+EU/6NdePJmLC+OSAsjTUQ1u1itWicEApVVjc/yGS4iuoKKFD3jzPnfmXRV38pGghGpFKm
	dRjEdibglgJ92572as0P989jvOBSQTRU+dPyS+STnc7YSYzrkt1rsVOm3DmBk3X7Bm4lCaJQna5
	xsKkBEkVBN5hj8J85J4ksPoqbS9rkbwtQjQV4R/Q3VwrOHs4siL3xPQLu+REnRNCL+A/ZXBxHvB
	FWBQnQps9Y7kbpR9igxAXXhATQqbrTKJkPzCW
X-Received: by 2002:a17:907:b043:20b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55963df8bemr346389866b.26.1796900990001; Thu, 10 Dec 2026
 03:09:50 -0800 (PST)
Received: from 801862187583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 06:09:48 -0500
From: German Pacenza <germanp1982@gmail.com>
In-Reply-To: <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
References: <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
 <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info> <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 06:09:48 -0500
X-Gm-Features: Aa3M54q2rmIw3JYdNBL2lL1COlzivEQlRm5--a2_z6WtZuv760TsyY-3upWUdd8
Message-ID: <CAMkDn1m_GAsunRW__EvDL-3nyedviArhc+M-3WP1awi_kuwXWg@mail.gmail.com>
Subject: Re: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: Joshua Crofts <crofts@kernel.org>, Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
	regressions@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Joshua Crofts <crofts@kernel.org> writes:

> Hello German, thanks for bisecting,
>
> Any chance you could send the PipeWire messages from dmesg during boot?

Hi, there are no pipewire/wireplumber messages in dmesg.
According to the clanker:

 The ~9.7-second delay reproduced cleanly on restart (07:29:39.398 =E2=86=
=92
07:29:49.155). Rather than a single 10-second hang, every ALSA PCM
open (spa.alsa: pa_alsa_open_by_device_string and spa_alsa_open) is
taking ~205=E2=80=93220 ms each:

 - WirePlumber probes ~40+ ALSA device strings (surround21:0,
surround40:0, surround41:0, surround50:0, surround51:0, surround71:0,
front:0, iec958:0, a52:0, hw:0,0, hw:0,1, hw:0,2, etc.), each taking
~210 ms (~9.5s total).
 - PipeWire also hits the same ~210 ms delay on each spa_alsa_open
call (front:0 playback/capture).

This is extracted from the wireplumber logs:
Dec 10 07:29:42.930873 KRONOS wireplumber[3615]: D spa.alsa
[alsa-mixer.c:5180:pa_alsa_profile_set_probe]: Looking at profile
output:analog-stereo
Dec 10 07:29:42.930894 KRONOS wireplumber[3615]: D spa.alsa
[alsa-mixer.c:5189:pa_alsa_profile_set_probe]: Checking for playback
on Analog Stereo (analog-stereo)
Dec 10 07:29:42.930910 KRONOS wireplumber[3615]: D spa.alsa
[alsa-util.c:714:pa_alsa_open_by_device_string]: Trying front:0 with
SND_PCM_NO_AUTO_FORMAT ...
Dec 10 07:29:43.146097 KRONOS wireplumber[3615]: I spa.alsa
[alsa-util.c:724:pa_alsa_open_by_device_string]: ALSA device open
'front:0' playback: 0x55b99fa6a510
Dec 10 07:29:43.146295 KRONOS wireplumber[3615]: D spa.alsa
[alsa-util.c:327:pa_alsa_set_hw_params]: Maximum hw buffer size is
21845 ms
Dec 10 07:29:43.158642 KRONOS wireplumber[3615]: D spa.alsa
[alsa-util.c:341:pa_alsa_set_hw_params]: Set buffer size first (to
4800 samples), period size second (to 1200 samples).
Dec 10 07:29:43.158684 KRONOS wireplumber[3615]: D spa.alsa
[alsa-mixer.c:5237:pa_alsa_profile_set_probe]: Profile
output:analog-stereo supported.


--=20
German Pacenza
