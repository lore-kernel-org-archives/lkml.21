Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797621184;
	b=Gw3pBflph9UVn48fyLU4ZtPc1iQwBTTjGka1Ptjo1KazvROO8248OuX6gYKB4u93hwgn
	 tQsGItqbwrtj6MUIQUlh+WHZVvf40a1U5vberTnVTeuJWV3B9zpGKwrW0UozGpiwtcRxy
	 Mngt89xrzf6Lk0RU5MKkO6mTZQEI++U3wBfirX5BT8S94n12YALdhbP/Ht/dJibOdFy6C
	 3IB1E2MmHlQF/VZUrCP/7OzJbXQLXl8nQu5bJlvM4LoRdcKBd3maAeSRt9U1ACI3EqPHo
	 bn5qbKESMTdTeG2J0rpL6nx+M64C6ke0AlS0BqevYy3BH94k3a9T8QAtqHkMbfndsgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
	b=WraG3+n4dkRqi8s8GjVyJ2BDALWxoVsQREPPGIzU0QITZ9WjD2/Orvz5dCgkbgH7r7CO
	 SQaQycXH/CX5QIewmuxb1+78BuiLrKn9AQ6OY+lL54a5sLlAad+e1MU4bxYo5cDQ/twYK
	 9Wvvixmw9TK9Bwz+6izy0HA7+YnGFD3mkGsJ+3pjY6rH/SEwwPL18dW73TB1pE4WtBlwD
	 qhAUOanKOWXViwxbwpCek0asuHb5bJVWK8BJ/petES+2Msqghd0AdKyv+44dU1s9dj/cl
	 rHOmKdHTnD36T0jAF+enZZM7N4Ca+1kFQvsFud9tYsJg04lZHOG/2SVYGMIRCUY8+Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYo2jCmS;
	arc=fail smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E38606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E38606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYo2jCmS
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b7f42a6c29so10722127b3.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:13:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621183; cv=none;
        d=google.com; s=arc-20260327;
        b=af4QGmaw4MgdgY2UkvEwGwAvLX9Hmg06DURq8gZY1L7weFkObyF8d07d6byseNdmuH
         ZQWzliGztsjZ9nPpS7pmdvFG0XqOfxZxJ7Sdc+Egyo5ilgGzws7L5d/tr9XGnJn99GfD
         O7o7FDFTmq5C39JTqRMLQDqj9P/eqUnqHnmw8Hssrdt6XWcXgM4qp98+s+aMzlFxZz3f
         p+YwLeW4igrWOfNS1gt1zkjUzTloWu0NAAxH3kxD48kFypBI0coINlEbAVjGePU/zKdr
         JbHDvHBYO9mWUxxp9nMUSWYGkhHXoS+8kSdo0mzA2BvcYe18oGeceAmPcFOLLtX2L+2g
         hPcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
        fh=Wn0+IfC00iiK8W6sBXD3Ehx+Y1H8M9nPTrC9bYS2aJU=;
        b=Tlcm+OWwv52bu2539okPjEOkth3ZmPXdY18IyX7gKmxA/+yJJ0ctPKgy2P144c+3RC
         cxHmFDrcZqKrr7vsHuU78f+NxGASg8ijfg9tywwnDOb/C1Yv4IZc2DZj2eHnhPI3t8o5
         X9wYRdUuC1nm1ewsLeXQsNHyCHg2IzY1mTpOsoCuIgbIPt4NZxiZF94CqckTGS0kpKqp
         7un+zREGetb1iJJ1hkZTnQzK1EnCJI0loHYE5dOiPMW+N6wzYaN3Nu6P/3nt3gteBXnV
         v6oBEoKphKkVaoYWCbu6mMyfyw8YcaEGe1eI1bbF/8qPFR2uNXOHgvAPBEXB5aAH+Zxf
         iMug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621182; x=1798225982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
        b=uYo2jCmSJzEWzG+aM+kv3imL13oueFMC5NFU/cZ223mDnw1GzLzGvU/tbkHXSsT/ZX
         in3kGwLKvipSVaRrSNrH4RIQVAwwbyfTgt0oW1MyVfBiQlDr6eboBTXHPd8a0JiXshER
         ret0OOmR0bul5ix8UZ443oDcEoiRRG6LlAdE8/tRUl7j6vZ9BlCY2R+9Xq4bFYUceiXf
         38V1YQceCnpUr4xxbkg8WNdEGulIVSLLaDVWWwgJycXdr9HFoEQPp9Xp+NI/+yZOUOjH
         lfERrvaug+gWRjeL20MOaVNHUwTvpsjbKgMEzsrHs/hJHGUXJV5BdqjAHtZAlGcZhFjc
         DRpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621183; x=1798225983;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
        b=rmv1ik8cLDmj0YGkzRorVBL7IVAK+qqgWoBG1U4DFjac2LS60bTF5iub1mFx47hmFG
         5trNASpIt5D6giRBSfKb53elHULOxYaZ88gjhHvzRNJfaLGDaNnTGpupGzxJX68MS8ST
         x1xDHzvigpzLO5ppIeFLxd1mGjIKiNC4mT5+IeORoeSWQtFwKlXQ4o5Dn/bX/arsDgnn
         iJJN0I3qL9lSJkAbj6ds1ufNsiOh4PZB5ozcFSQiuX6ARbG/9ueAAteBqgPLgsmRfh2K
         dZkOm4r4onRExhIfLuMtVP50FiB0kp0GT8r86fFYL9fy/4txvYETbj4+ZwsIGb9nubTv
         Lltg==
X-Forwarded-Encrypted: i=1; AL+hErEsKc7jpOdYRIcCh9r32vcmJDyc5nsG6/VXQinjeKlhukdLbCAclWMyFfLmR2oZxuFGMH5Qq8WY0I8ZJeA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgMivlsXHBywvOWe9wMXb7vn6CMrm+Wh0zAqk6QEg+9ORciIvT
	isq5IqvCcfE7WAW/4E9E593lT+k1G9omB8Bkgu4CGVMYGeHI1kIZKbp/8Xp+ovYO7WYLuUwb5TO
	CExCrG8BHnd+P/pHM+1Xm4rrvM8/ZrRg=
X-Gm-Gg: AZFdTZfAYJSdZdStnvG0RykI7dyImRsuSjMFLarfqaFOVpNZT33yGQRj9KrWYgIj63y
	faAJ7d1cfvsgOcT7yqkaQ1BSKcjIiNvtSzAxVdwe96nROcE1ygNRk3alDZd9wTQN5T+aMb93FYc
	SP7G8k4R3IPMsx0d6FBi2Gs00uY3pQVLcjqO6mF8xj9JkwTUmiW24pGVl2fss/4ecFk5j8Z8DCw
	qQe7E8pwStUP3kvmxIk8CFt3FZiyt3l9IMkL3QrzzWyCILjAoyv+TOR1fzzh333tal3zlcdnz0C
	3841RrFrdpcLTw6EmOC20Yg0XVD5V+lrm1uvLgA/BBd3YtlQhW6JfG1q3Zf2lZHXexffVJNf+fE
	P0iYlOdJVZbl2sLrv3PsRJUhd81PV7X31LEQo1liPeohlsqbYAfEwc39Gw2wAYzv0Lr01NwMczY
	RpZmRcnBYviQ24Te4=
X-Received: by 2002:a05:690c:fd3:b0:8b7:ede9:5386 with SMTP id
 00721157ae682-8b7ede9547cmr17506737b3.53.1797621182662; Fri, 18 Dec 2026
 11:13:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-1-812e15abee9d@gmail.com> <20261218162238.765007e8@kemnade.info>
In-Reply-To: <20261218162238.765007e8@kemnade.info>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Fri, 18 Dec 2026 20:12:50 +0100
X-Gm-Features: Aa3M54rhsUu9-4JIwCOzgccwm_C-lrj57wBuKsOX1h59NssK8-iL-Vq1eZbT0tk
Message-ID: <CALcvxfH0sdgeO5ODYqEDD_V7W60CR5==WAmE0U6yYV28ksLU5w@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] regulator: dt-bindings: Add Maxim MAX17135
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

On Fri, Dec 18, 2026 at 4:22=E2=80=AFPM Andreas Kemnade <andreas@kemnade.in=
fo> wrote:
> it is hardwired internally, what about just adding .desc.supply_name
> to the driver?

max17135_vcom_desc in patch 2 has .supply_name =3D "vposneg". My board
names the rails "epd_vposneg" and "epd_vcom", so the lookup by name
fails and vcom gets the dummy regulator as its supply, without an
error.

I would rather not have the binding force the names, so I suggest
keeping the property, unless you see a better solution of course.

Regards,
Michiel
