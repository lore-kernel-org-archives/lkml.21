Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427347;
	b=JZ+C0Woa5Fb9EmKlB/QYo7DIk053cMQQhL7MMKbt5WEoGc/Z/EEEE01FDBAzhMx4LwAW
	 GYKjRgYJb60UUwxN3yf1Ww5CUVBeTbplyEDGBe8QLex/JtNItnBIZ3+1iLvXqtI2vcr+U
	 8R5WQYAwJ2D0LOBH1W74Z/wRxYfTMN20qpn29i3jpOBVRtwiTCF578QqsFBcInEugX6hE
	 wwWmKZznHNEK9eWrbBwAm4xiNYPJD44If8wwYVDAxD4NHolSTwX1K9TmZoqSzMlVdO1ax
	 1RUDm3+zdTHzV9TE2QEW+9x4zA4mYcZEHHOeKN8SCjBw+ihiHlD8PUFOI4qS1ULBPdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=NevzDyBRPn8pQSLtGE9Zegskh+j6HrFXuJRJev1DOt4=;
	b=fLuFXyb50bBTk+nCDx0Eb3OE+sG7A885ZzbTCoffwFKwbOgeqGY4Kju8lH1Rufqz0I9a
	 6WZ5LMbXCd/TzINckIv5L+Loq3hE5NDNZnURXkDFebC3unTeY1unt5haksz4GWTIH9mcC
	 kmuowep6Qgc5Z+bKZkHKqvItbN511KGd1vKXjCkqHI9EwYepBE3BIdYfUtomT7mNl1sJ7
	 7M+Yx4ga22+oQWPlx69dUpEUc8vIkehoDhvEF+FnYc8mOMLzchTCnheO6pXi2MHUzmdgq
	 YV8mELk8hJdGzdnSTIP1aE67oe9gM+XLjKmwybVWdlkonZX0JwL8B8PnunOYH0iHdOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="Ant/SXEM";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07450606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07450606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Ant/SXEM
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eb32d2d94bso191509f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797427345; x=1798032145; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NevzDyBRPn8pQSLtGE9Zegskh+j6HrFXuJRJev1DOt4=;
        b=Ant/SXEMAqO/O82pEF07Eqhw6O7megXFpdJe3s0KWKlPGjKXD+nWEn8FZj825+t3ua
         +TnjOu4h5Ig98NmC8VzVOvCpdFmY0M07w+pHMDMAK73adN6O60tmCOgH9vh26PFfnnzL
         xxCJMqmh3RE/6jEFQA+2TkCZJfIozxhjtYMopnU6Au22+oHXtmlwaioK1QDyR7D52qJc
         QETgPz7j0I3hEz4wMIpZp2pNQAG2j4GyDbpZqZ+5kugBEskwPQ60qgN6GO2JM3lhHqIv
         Y2P1xhEpnlBVSrTYps2NJMJ9qcS+HVzqe0Pw+TrZ3aPONjTQZcZFNxSci9Qn5PS9vJtr
         dHnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427345; x=1798032145;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NevzDyBRPn8pQSLtGE9Zegskh+j6HrFXuJRJev1DOt4=;
        b=rqdNxNtsD6TLi+YtgHZJkJFFAbw5Z3+WoeTBL/D8rUoB67dz59SbQVgtQ4l5xSYCn7
         lM4Aw04/PAkP5zMViO5dASK+SbnduTMky7zTY/aQIEXclFyfEZ39X1wV3D2WCMR5LszN
         zH2kfoK04uTHbIbLM6BV8W2a3uwVUYBY9AZYbFSkNlfPrwhggf+fJFhx7yE+T7Bl0uc6
         FOUPIEKiFG/Alnw/2/JO4L8mlJJfv1U/Q+TyZk/FReRZ9AphC2HLM9mmt5uSOIS0ypFc
         H/puMYVP1o4AzxSn8KP0iwnONyoCsHvZzb3z6OKrCzruWNAnGZDV2lBJ0o9XsG+o8grL
         U88A==
X-Forwarded-Encrypted: i=1; AL+hErGOqNrvpoj/vcFwlJlit5qK29YUqgVgGymKotAjcQwoMh8GBp17GM3VzfXXgwozSX1XZRQx2Or9J06ZnLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9c6nFT+ECnbkTKN0o9hww8DIcDwqHkIlXVPL4ZU+p5eqltSBb
	MR/TJcyr4e1mpngzVaYKtT0bRcvRr2FSTg/S10fi8abCVGNTtwIwI6hPbstifn0vRQ==
X-Gm-Gg: AZFdTZdlRv0SB2ZN1MeCtHenNiRknsE0lczb2N06+P/3LE+FBtTYpeDVXuF+WlBNFHD
	heTr+40TH6Zy2eU3neFP1g8y7hR/DE+WqwkKJEsEoHwekG5nSXIlfthWflWr/dexLEqd/yTT16Q
	Ap88rDShdUKRuIIrhStfy/dE8xrgpcEMhxPIKQVvWJTA5hHpav9QuCiePji1y+Z/OpPp0MJ43ln
	aNyuIb8Jg6sN+OC1T3xa5B+45C52rz0z6KeR/kw8+50qATGq5ZKZDp4f5jBg51kj2jCe5oKwidd
	7vqR4aCOrprPdH3rzCgUAzLkzSg8YOvnNqu0W3OzhuHR6oCI5bc/uWrjy+52wFP7vi53y54zqU5
	p8MxctO1gtT22V4gHGOacvMAkc3J5Z/OO5dnqT5lDSZ8mJ29qmjtI5mSn9wzzYSWuK/U8AJ8mMu
	eANgyqEbZgXWhyx1Ww2ZG6uFZNqd9GaH7nunnyd5V3IWugX5w3LSAjjkHSGb9X1w16LJS41DTq0
	rTiWkor8Y6KMAiy6M5kbvTUCPuYhBRIou2/gwL7GdZBZOsVVADubAMoSVnmeDiV4xvdZdiI5Swo
	2Te5j0dFiL8K5wU1ZpmNbYssDJTn3dnL5fs9XjL8S8dwvM8SDFg39GvhsLVCPu1D7k9gN2e5SPe
	M
X-Received: by 2002:a05:6000:2012:b0:4cf:4a06:5d26 with SMTP id ffacd0b85a97d-4ea5cbc9d14mr4535939f8f.51.1797427343149;
        Wed, 16 Dec 2026 05:22:23 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm5590360f8f.11.2026.12.16.05.22.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:22:22 -0800 (PST)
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
Date: Wed, 16 Dec 2026 14:22:20 +0100
Message-Id: <DNM6TD3O8Z9N.MAY03BYWQNPX@9elements.com>
To: "Maxime Chevallier" <maxime.chevallier@bootlin.com>, "Andrew Lunn"
 <andrew@lunn.ch>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Marcello Sylvester Bauer" <marcello.bauer@9elements.com>, "Russell King"
 <linux@armlinux.org.uk>, "Tan Siewert" <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, "Georg Hackel" <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v3 4/5] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-4-8197af91cffb@9elements.com>
 <69183c0a-f326-4f94-ac74-5a91af0f4985@bootlin.com>
 <e8f0db77-a7ea-4282-8b98-4b8864be90ce@lunn.ch>
 <f5d14265-6f39-4fee-b2dc-29af6575fa70@bootlin.com>
In-Reply-To: <f5d14265-6f39-4fee-b2dc-29af6575fa70@bootlin.com>

On Wed Dec 16, 2026 at 9:13 AM CET, Maxime Chevallier wrote:
>
>
> On 12/15/26 20:23, Andrew Lunn wrote:
>>>> +	if (!umac->use_ncsi) {
>>>> +		err =3D phylink_of_phy_connect(umac->phylink,
>>>> +					     umac->pdev->dev.of_node, 0);
>>>> +		if (err)
>>>> +			goto cleanup;
>>>> +		phylink_start(umac->phylink);
>>>> +		return 0;
>>>> +	}
>>>> +
>>>> +	netif_carrier_on(ndev);
>>>
>>> If you use phylink, let phylink handle the carrier state, you
>>> should only call that in the non-phylink state.
>>=20
>> I fell over this as well. But take a second look:
>>=20
>> !umac->use_ncsi
>>=20
>> If we are not using NCSI, we are using phylink. And that block ends
>> with a return.
>
> Ah I missed the return statement indeed :(
>
>>=20
>> So if you hit the netif_carrier_on(), it is NCSI, not phylink.
>>=20
>> Thinking about this again, it might be simpler if the NCSI case used a
>> fixed-link. You then would not need to special case it, phylink can
>> handle both and carrier management.
>
> That would simplify the code quite indeed

Alright, will make it fixed-link.

>
> Maxime
>
>>        Andrew

Best,
Michal
