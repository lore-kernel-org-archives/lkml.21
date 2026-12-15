Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363888;
	b=lW7LqVdCkFTLf0+kiTI/qhoZIdhhHZsUoMYlo9Zx/aRVDc16v96uMz/pAt3zQjv+eZS5
	 6uTe+h0ZeXYT9t7iZzwrZ/4v6uyc4H6DjjuNEYmzI8m4NDBGF+QvlDQyw9va6qOyPR9MU
	 SzkB2jO688HRTHuzYn8RywN1ori55OiGUlBn4BAKrGXpcOrD7Z/YLrCrgDLvsojYGP8Tl
	 t5MlWVzLcDAwj9pt3oRABoUFXbVS0vLO27ggK/bIYq7KU5EkDb52kaLjSSZuKocSzBy9m
	 xLHP8YCto9hxb4bSohwW/iWBhtXHPMpZH75lUWE7JLX3o0h/1LoDP3cYRcakefEPwVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=r9MU4dqWHosaHO111A3BWN4a1WIm36vUDzw98wLHzA4=;
	b=njSyJR16KRpWeIdD0nC7b5mHFAKLqEtOETxZo9BZkDjwzXvXBhpkDc8HD3UZl4SeqqOH
	 1zprrc7gFMyqRwztUTHMoU0FehTP3wDj0mvZNd3xOtOavAHmXg1AKseGyR0hJJCiDQyfJ
	 eVl+SDeMs1pn1OfTl7AW2D/d9pkBZPGbsQcduxBL8cqatYbnsuAShtvrntfFo/yiOkVso
	 2muClKUX1nmRDxcxENW0FiDSiiO4P+6wAApfN8FvMXJ4lXnkC2x88cBWEkXeNCRee3fcq
	 ipTeRA5uDEoonOYNXQnHtLQTPLv8zrUFHqzKO9/5/uP1W9eWDP43aRZb6UmH4cNddLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=T1WkLRDg;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C037606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C037606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=T1WkLRDg
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so860479f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797363887; x=1797968687; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r9MU4dqWHosaHO111A3BWN4a1WIm36vUDzw98wLHzA4=;
        b=T1WkLRDgV7tsj//z6M/qrJlZNBM0+5Y2nwqPK/OiWzPBG/NLOyiyGPuTKJWgRPGj6Y
         Jk9dAXIYzcIKOikMk7HVUS5/jgQrL6BXeX1JznvxkwWN+3wVshDdSvxIJCRRrWWxJ3NC
         deixXNvPvkJrFRo/ZkykM2HwpZ0cmT0lDj0KnxkUZadvjYFsLXrfyM0DrVQs3Z6DJnIr
         4KfXw5Vc/KIxSJXse3SSWiTsuUW77ONhiWW5F0OzyybsYUP8a1Ouif8sg4w8XtGA7zM6
         E4NFKtnQ3SgZuENOZ9oyr9AfNcuTZsqJuDBqW5c7wjMnFx7aNhofGoXwAZaG0cmNrMcK
         Luow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363887; x=1797968687;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9MU4dqWHosaHO111A3BWN4a1WIm36vUDzw98wLHzA4=;
        b=zgNuHTBdI1TZXeJF7kr+qabPwI1XaHz4Evx1FGiLCpv8ak5+eSpOYspgf7cZ/HGqe9
         KEP8TdZNBc3YHOp3QZwx4ONk6hEEBqQNkbmdnLib+pXzaZs7QGaK72bZcrefMYnoAq4i
         qCNgYOqE74BWbpPJznO9PzqQfkUIgyk8ShJ0uffg7PGtOe/U++dR/DaH9CizB7rxZmIZ
         CE7AgiFP7IoswpzynwlzLweAcrJfFC939AMEh757t1A93ef0P67i7okC1U7TP6aBDOqe
         E8YONp1sGLF0Cfis1UpBuZz56IQN00CgSl+3U6x4MyhZ6vGRVkFigUfrbH45Q8JKUpLz
         Xwww==
X-Forwarded-Encrypted: i=1; AL+hErGdQ0CpfMawy0l9h513Ajx9V5dHUuLjL4nGHdRqO2ZHO02FI29F19lBX35vxFLxAiOqUJ9BnrDVOfMjJyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdV+oRAlhNvCyKg2y/ulZD2x02jJBnQB7wX3+8ov/rbFxvTcJC
	q7lMNeA0ZZ0VfJUk8ZZIg+nljX8FgU7AX7P3sf9SSncPk9lcxHzMNmZZab7KxgL6zg==
X-Gm-Gg: AZFdTZfOYdcOHEeu/a/LfF85e9cR4tXxNT/GOE/9vLn31iK4h4/TtsRCbAtwky1cdqd
	8qF6JeIahTE7p5u0aGJ+qzDKtNPiPJ6WJZrsPET/7g/3qtmLIruV5y7JRuyRk/ILmZYbqMX3E1S
	QBMS3LOr8I6H9ZGCjCHNT0Y1ZqPOo3ulDfg4iMDOKp5Th7Rv1Ats5TWzr6kKL9+ktE5sQaAPz3a
	coj2ihWdTPWKOpW8rOq19cl2yimXDJeNb/hWRp6RVO6bi/sbHXWgqZz4Oh9DFLgpgXPtiBqWY7Y
	VrCeaPyGFB6hhgBvEndMjj4gaNXEPYuGouJva5s/SSVRN06ukfNPULqcKJvpsCIddO1jrGVSkBn
	8EJ0E7u/vZCqfsnnJZE+niCO0ZcIEsMNQfs6BuKNB7sI/bHQX6O3gfSEWk0EJnVu2hKW8+AW+ha
	oVEmVSRT2nfWgLFotbP9d0XKBDgdmZH7UnNZXHCyS1xzt9DpfxZ+KLlnFRmx6RZZeBFeoxMnwbH
	U1mJr9AkDBthRMTr6y3D+gMNMmAPwvAHBO6IKfUQ/ducrXS836N0uaYP5qJhvoW23+7121FBTD2
	T/375KC49uCuucz3WR8cbEi9wiZxBxh8NRc4
X-Received: by 2002:a05:6000:18a5:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4ea5c41e2a1mr558399f8f.39.1797363886605;
        Tue, 15 Dec 2026 11:44:46 -0800 (PST)
Received: from localhost ([2a02:908:1578:7a40:3fc3:ae4:1500:f645])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm510757f8f.58.2026.12.15.11.44.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:44:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 20:44:44 +0100
Message-Id: <DNLKBLU9H3UE.SJRXC37W8KJ6@9elements.com>
Cc: "Conor Dooley" <conor@kernel.org>, "Jean-Marie Verdun" <verdun@hpe.com>,
 "Nick Hawkins" <nick.hawkins@hpe.com>, "Philipp Zabel"
 <p.zabel@pengutronix.de>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Andrew Lunn" <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Heiner
 Kallweit" <hkallweit1@gmail.com>, "Marcello Sylvester Bauer"
 <marcello.bauer@9elements.com>, "Russell King" <linux@armlinux.org.uk>,
 "Tan Siewert" <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <20261215-hardened-wilt-936ef44e4a49@spud>
 <f8685bf0-0e88-443e-968d-7097119e8139@lunn.ch>
 <DNLK8K325Z2Y.2H94BB2EA7IWM@9elements.com>
 <8e0a21fd-bbf5-4c33-8d7c-a8463dbd29e8@lunn.ch>
In-Reply-To: <8e0a21fd-bbf5-4c33-8d7c-a8463dbd29e8@lunn.ch>

On Tue Dec 15, 2026 at 8:42 PM CET, Andrew Lunn wrote:
> On Tue, Dec 15, 2026 at 08:40:45PM +0100, Michal Gorlas wrote:
>> On Tue Dec 15, 2026 at 8:28 PM CET, Andrew Lunn wrote:
>> >> > +  use-ncsi:
>> >>=20
>> >> Missing a vendor prefix.
>> >
>> > The concept is generic. faraday,ftgmac100 also has it, due to aspeed's
>> > BMC chipsets using the faraday MAC.
>> >
>> > It should probably be made generic within the DT bindings, added to
>> > ethernet-controller.yaml.
>>=20
>> About that, should I move it up to the ethernet-controller.yaml as a par=
t
>> of this series? My initial thought after the bot mentioned it was to do
>> that as a separate one (which then also adjust ftgmac100 bindings).
>
> It can be part of this patch series, just make it a patch of its own.
>
Alright, will do.
