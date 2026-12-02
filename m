Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238296;
	b=ZoQNyZhpVTvYIMNOy0SRrWti1n1nUUTBFGgaBiqZYDgyWuCgDNZB4euiiOQ8FbtGicCz
	 3gt0wRPqhFpAN8rl/n4nG0kXOu+9sZWrgjxU3HEV90CBVtolv1mwzvyAJsiGAIV0rtOtz
	 98NGofHIH/QUvN1qs021N4If5TmcNL+KFVFezGrBNsDj43JwwlHH1eXHeHy2r9DhlA4Hw
	 k8kgvuH32wy9nZXtQijrV3KpTDpOESIpJ5+e/4cnvKKFILnzLnm0sTVQF6EaN+cgrQfyY
	 B3XsNsrxnMBptTPBpCXnB7Oz5EWDmImlkR7Z4iPtwu75KvvUYdw9v33PF57RKf1B0GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
	b=AFqEDEieJuQT13H6fsfffiaExFySFoxjGasKl/W1qRXg0/uOQs4Nx5OOcYS+vSdwC37b
	 i4KooA6uPpJF7Lswrg/uIWU1myj9AFEm9mTLpMYjSqzTGl4iIffmyiAz4vKDt48W1ZPlA
	 nyl+39RRljhiDyUa5Bns3ijNJCh6KkFp+ZLSQJNgauMIIIZgS8pepdpRKpcMLUbJDdb3b
	 l3yqux/PMvSai3dSHA0F1r8+8oQw+oTzh2N63BLPmgpOoj+xbPEA/WbUROGh5jZ+Q86u3
	 npFKuht/P3fWzkTbKEIRXs3XNHiUZHvuKYbdmiMxzs5yxBvKZTJ1XV9Op7UW0Gw3Ppw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uANalgI/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4EB606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C4EB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uANalgI/
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b595601695so61897377b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:04:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796238295; cv=none;
        d=google.com; s=arc-20260327;
        b=Z3JI+SPH0hj6ZtQI4nSZOQpROXmlckfTfq3tQmkO1GlEdyc/jKKkclil7jLDwvYZ8g
         NJfBJ+PIfoo5wWd8yK3SuWEaMBhXRgBw5AYo9VeZ1RPSCWkfp5ttadWtk5GYUH53XJFU
         uJ93n8YW9M6s/pedmMLJh8RkRCS1lIx1byoiFPbTL9Qdp4YAU6MGpnJ4JZqOlZShyR4Z
         T+WJe+W8diU2XkiNh9SQhWf0FnbUzfThsybN9oDo0dhjbwxamrzVrvmEeTOAuxVDco8f
         f6odwGauO1lclhaNbGVtROWryXuIX4Dq3JsfTvWNaf/XssaziYPuT0lsA7Q1BnN6+Oiw
         zATA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
        fh=vpke1aYg49InGqCuMs/VbSEco+LFNDg+vm7ZV7Rhq78=;
        b=DKTmn9wT61FUf8npbv2hOr0vlxK+IThopw7HjaFh+Z6n3QVDKW3RFSJObHVLE+joLB
         ZQ4L17v8ZAxFXI2g4IjX169ugQmyzcjKkVQ5zhQWPeET72C8eVhdE8Da78pmaSYcJVmK
         1m0mgbtq7HpdOLL27EK0qNaNln4VWsU6p80/hgHsdo+XiyDU3boPlBqH/0r4EoMV4rLO
         YATdWwX9ymkVZccJQKi3zuEzcTLhFrbquYbEqgzJG0QxQBVdfkprfAcd5xlHD02r/b3y
         u11C0pIZgGB0dc06b2kcmgeGSlXdsWQ9Hgnly/4ZP0GT949gJeEFWkzt+ufYh1XgH+sh
         4Ztg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238295; x=1796843095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
        b=uANalgI/TEIDnTel2E1aDYg+qbMIDH0UL2g2DrDMRZ1vda19O6PRSzIskT7EHU/0kJ
         9hSmD0Fuf4JUIDEidVtH1w4C/poMqKe+unlCPRPbu0fAPKjHWt1sNynMREGyY1raGSqK
         U+Fzkk4VzB8mZ5OIbHHK3AtCbXpQrLBw0/i8TL3mtff3k8MdyRATDWVnT2hF/HANCzzS
         k+C29oRnSM1GV7Kn816EQRtyoLCKAC6d0PcLhXRS4LLiGD87sxtS5gn4dbPJp7RO/16J
         ZQ3ixW79zFePW8T/rQQHiZH+OTBgDHgmd+6nFyj8xLJ306N3sb1cRTm/VF1Rp3NfcIWG
         AqnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238295; x=1796843095;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
        b=IMOx1Zl6hwznCbZ/Qb7hHUTS+IxOfPHPzTcwptBf/Bkeb4a1jIpzo30dYWDeGorGNS
         ByrkPx7R2lr7ZELKm0ZncXIgbtZ3ntfLf1tsNPem9mjN49pqfjplpYgl0HrTt8f5vbSC
         2pu8Yfrmp9eiTy0Ob0d4PfbaIiYpYSCg2oTtBTS6pRppAinGCxmAy2vi/bdoCpiGxe/8
         /wKPG1sCvJmjAsHYAE/CmMj1CVc5m55pqHUzWBwWTpyMA8bVtAraoNKQ/AbD24dlsPZD
         G//YCYwYWbiFF9FH/uxERRU3i+ufyNOcnt5zQPDmlW1kQZeuA6/DtvwMFBFSztWH/VVo
         fprA==
X-Forwarded-Encrypted: i=1; AL+hErEX09mOyAwEN8mGzy3VJmiQWAiARI/2hRstJ/tdJNFU3jU/gTC2zrdqb/S9ZFpZWJaEr4pByCAO5tulSus=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eNnhQw/GDdKQwlVxdRactyYqUhJx0ezPeTpA/uYRwHnfBm2Qa
	QqvmF7qGmx4bU+f18O1Vg0ISITdNkoxn+RiHTeUNdOV3jbHDBIM0e+MejtVoE7cGmbq0CYhs66X
	0uvttwXZg6yfuo5ktIuHtFxqANMO6xww=
X-Gm-Gg: AZFdTZddexERRxbHCtzvAlalIQ2UTPKWJ0XTVFLSBllc3NS/hmwt1uMQjldg7SIhxca
	7aJjjoM1c1nJupauyS798+ZRkXqpgw1Uekh9qDr5ebIPXjOJquIlliqfoGdekMmruMH+4OzYFkV
	rl2Pzkfa1/WG/ccbrnHl+qJmgYhGbRQMHFg2jLHTkLYnj/P4KPOhkLSaCmk73JShGYbJxLHvN3F
	wEuPb/o84jkhyEentzFSuWJdFPF6wDnXzkitv+dCK4FsQrbp6vy5Nj3suzXtA723riG1YhBi25O
	gXEaBT4CXvGKREM/zoTepvXNTwmY3bikE7GpHOj9BfcV3Xz4IReWsKp8z/uPYcXjPiZSP4YKxvq
	FR8z0wff7EN9vzgWNALjrU2FGfWcElgCMQ8CXN3myDphraSwt4BpmfEsBGt/ktfjNl7eX
X-Received: by 2002:a05:690c:4d02:b0:8b0:97f5:a858 with SMTP id
 00721157ae682-8b520500410mr154613327b3.59.1796238294862; Wed, 02 Dec 2026
 11:04:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-max17135-v1-0-beae6b70d575@gmail.com>
 <20261202-max17135-v1-3-beae6b70d575@gmail.com> <20261202183602.0dc10175@kemnade.info>
In-Reply-To: <20261202183602.0dc10175@kemnade.info>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Wed, 2 Dec 2026 20:04:42 +0100
X-Gm-Features: Aa3M54oFhRN4vJBWO5mSSbndhzE5eM4MU20w_8hgj-RbQPRxFXIH1pBjorecsCk
Message-ID: <CALcvxfE6KDQ1iRZyMjX1ww3O9DitiZD55jXfJuRv_h68pRECqA@mail.gmail.com>
Subject: Re: [PATCH 3/3] hwmon: Add Maxim MAX17135 temperature sensor driver
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 6:36=E2=80=AFPM Andreas Kemnade <andreas@kemnade.inf=
o> wrote:
> just in general: do have something cooking to use temperature you graphic=
s
> driver?

No, unfortunately not. On the Leaf the panel is driven from user space for
now, which reads the temperature through sysfs and picks the waveform.

The vendor kernel does it the repaper way: its display driver averages
two thermal zones, the battery and a thermistor near the eMMC.

Regards,
Michiel
