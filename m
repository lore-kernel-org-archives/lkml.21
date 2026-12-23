Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060606;
	b=iEDpgp2TUmciMhKj73R1qFDid5vJWk2mYzM++I04q+ohpVfGYIcLcb2se98efT7u5+g/
	 tMbC1aRlThFqNOQl0A6UmT2Nj5X/ToUD2LEUm3SsDRp1PS5lR1bdpLI96tPeezZmeyKNn
	 9rYsU26FAmlWQ+rDz2h71sABVmQttEbLXF/S+e8JfNaHRSw5XvdMWRsL6nEexN/EE656m
	 NGxU2xCx6CHk7hSCxPMqmrLiC48OMabT4HrOYdo3ALiah8NeYUW4a73kQImnff/aldizB
	 8v1+M19gBnmuyAmlisLUgCeCIr8kjJ5T8+MB4Zr2Bfd3XWTcnPaP7o1CU+tLFe2e/ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=0xl1rhxnYsRdWaCCqLaMf5/1adQQeUlbvQFyGwzSM70=;
	b=DpF4EyP6lyqfpX55u/5OVxpN2J/j1bVTwxJb1+6QFYmHpjkeWY1lHoab5tigrlsxRUED
	 p50rz9dCpL5Qwq63TQA0rcIA7Juv+fYxGNrlvapLw53+79A5jl2mIHAQz1XiMSWQtlvLa
	 Jxno+OuhKTvrsFgNF9ArRqAtyhVdUWpql3UhfToXH1fAPdZhTQLw8Oz41uWSZwsW37ibN
	 7HpO810rTDQyA2d++CjhKDyxIvCFdc1ndopzU5Vc6XuOPrYzc4ekRVdQdlogsnZNOAv0c
	 2KXLjFtrqovE83yuiKFfruNwR+lsNBE0GF9j35Ck9j72HbfuVkewA4aYHZttya+5xfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="UH0/PlHX";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FC1606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13FC1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=UH0/PlHX
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c526cd606f0so321171666b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1798060604; x=1798665404; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0xl1rhxnYsRdWaCCqLaMf5/1adQQeUlbvQFyGwzSM70=;
        b=UH0/PlHXAHMiApJTH8TTa3TTloMGNqoEfGTl2mePUG6QFc4rzuOUeQbDBRVCykJRl/
         a5eiQguEunzZMFEaxKl+Yqutde7XyKkfmG6mPv8KLyDSE/eysC7HSEENqQei+V5sTam2
         mfDsGBQ/t+6V7VQkr1LycvgfWig/KmHsY/OhbrmdxyXJWuaVZTma71Zr8fDItCOV+kUd
         VXxBp3uumTGfypNtKzhJDsPnyJd9yLAypzlGZAcwU4pjWd9GnZriQED55o7H6exOm8f5
         l7O7raR/iEQRKVedqjHjpNnCxlEdr+VW9NFYNfmbzvy0nHgtCNIoW4MR40bswCMiWJz0
         sMlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060604; x=1798665404;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xl1rhxnYsRdWaCCqLaMf5/1adQQeUlbvQFyGwzSM70=;
        b=p5qCLZnA52ohrcoBqvK23/4uBm9wPWWTRmaLUYuG7ZL7DcyaKdYcYqBNeGkXLsERyR
         rVCS0avv7WUKDbrV4DEvMpmStcv88Jyx0JZu/ds0aBdBfhauoggjSkLsHblNJSpDbLKx
         esGMBjewnGjx+cdb/gqFfUScv82RvYkIGfE1EeKjDVFnOqCuroo4nT/v1pBnPtmsaZPL
         6QbX0ZnMeHFb2Sy+5SODkIauk0dub88blZhXeFeOV1ulLpJn8txtIqhkv9Ms7apqSQtc
         B5Z7yvZA+uMhuDsCLUXU1tkuG1l22vqBzf0ru5ArxN7QtQ0xA1fg4qPXLiNYT/R0wP/0
         PPAw==
X-Forwarded-Encrypted: i=1; AL+hErHzg4ArVjm4VMJ8gNYVwZ06bRUb/iSJQFiVGVbae6Jjf7Vf0sTxMZm8GJq2QyD9RGfUxnWpWcmiDCpn/dQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEZpR2KJPp2yoGojFX+rru6hNA2+VP0cM82UqcanpdyG2OJqVy
	VXV95XQomuDQKqLOn6xxorSzk/QjUVivfYPOCse82zFPaDwayWd/2a1rxUpbO4m/eA==
X-Gm-Gg: AZFdTZfaEpKXUlLPIUN6NuvgxWGMZ5ksF8j5lVsKBYZNL1NdcnSbVJgGTnG8RCQQYbC
	EWGBtGP7WbScu0saxq5Zggey0GIlFMGH4x9SUFXvVgQ4aJF+EE2UT44dLbVLemrFjPIK8Zb2FbD
	TaH3mZ5soLDbO/A3oglQDd2A4+1mPrlZ6bH8J5gpx6ZUNuJWatblTHID7xmlqKASCzvG6fV1kD3
	LfKMYDhM+F+OEP50ZCgqZ6Ge4CkP/JKr2HMk1W/DCL+jtAIz/h/f0le5X0diFLMPvZQ0GVk7ewk
	aBkBqsfqtV1t5WHPzr+PB5lZ7Jc1ZBduy3p4Vzg3rIm3+2CxHQ2XOA0XPFSKnebEU4LXwersT2x
	W4W1gQnfmsPxrJQ+/4PiJRbpU/p9CZBUQpdlpUUkXDIxginVIaeYDUdUPWq0kn6gDxxBUX9V12m
	8n24oiuuyus3nrR38eQkQi26Jqvv0Qafk1vEGlEIFD4vQt/cgjZ9hbLVT70RaicbZGgTuojZebc
	p0JaOsuaF4Kz9J5LhjhttPct7R6Rm8MIG54aRqeMHTplaO3i1gdAMFXpfc5AbC07cxTTl64syqJ
	xo9ovaDluNTyvi/bmlluJAxWApMo5CwNxmVueJ82IaEtlZGiqOmhVnTPYGHloGbzg3iy5lP/exl
	KSQ+kX+R5hqQBTRU=
X-Received: by 2002:a17:907:7294:b0:c4c:ddd1:cffa with SMTP id a640c23a62f3a-c59ea81c1f1mr440230466b.29.1798060604245;
        Wed, 23 Dec 2026 13:16:44 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6386e5sm361757866b.66.2026.12.23.13.16.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 13:16:43 -0800 (PST)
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
Date: Wed, 23 Dec 2026 22:16:42 +0100
Message-Id: <DNSFADI4LFRO.2EAN29JTKISY4@9elements.com>
Cc: <netdev-bot+sashiko@kernel.org>, <verdun@hpe.com>,
 <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <hkallweit1@gmail.com>, <ratbert@faraday-tech.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
 <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-4-5b09ed224277@9elements.com>
 <179787964602.3147.1865819792049186051@kernel.org>
 <DNQS97RVBW38.2T8Y0GJN7PB7Q@9elements.com>
 <e10fb559-4ef5-43d2-a1c4-c69caa7fe58e@lunn.ch>
 <DNRDFFK56LWU.3USPL92JU0SUK@9elements.com>
 <d47172c8-6f0d-4c63-9c08-65e42ec20eae@lunn.ch>
In-Reply-To: <d47172c8-6f0d-4c63-9c08-65e42ec20eae@lunn.ch>

On Tue Dec 22, 2026 at 10:46 PM CET, Andrew Lunn wrote:
>> The MDIO as independent dev was how HPE's fork modelled these. Tho, the
>> reset line that is used for the umac also covers MDIO buses, thus I mode=
lled
>> them as child nodes of UMAC.
>
> So it is not clear one way or the another. But a shared reset line is
> always a bad idea, and often forces you to make two otherwise
> independent blocks of hardware one logical device.
>
> [You should go talk to the hardware design crew and get it fixed for
> the next generation of the hardware.]

I wish I had influence on how vendors design their hw :D After all, me=20
and my peers are just doing OpenBMC enablements on whatever vendors=20
provide.=20

>
>> What I *believe* could silence the LLM is to allow
>> the nsci block to yield only the MDIO bus. Not sure if its good idea (my=
 gut
>> tells me its kinda dirty). Do you think it makes sense? Or leaving it as=
 is
>> woudl be fine with you?
>
> I would leave it as it is. As i said, there are other SoCs out there
> with one MAC providing a shared MDIO bus for two MACs. They do tend to
> be symmetrical, both MACs offer the same features, so if you ever only
> need one, you pick the one with the MDIO bus. I would leave it to the
> poor sole who has to support a board with the wrong MAC in uses.

Alright.

>
> [I would also again go talk to the hardware design crew, tell them to
> stop penny pinching gates and make the two MACs identical in the next
> generation. The saved software NRE will probably be cheaper than the
> grains of sand needed for the silicon.]
>
>> > however extend the commit message, to try to give it more information,
>> > to avoid the comments. It is just a tool, so don't get
>>=20
>> Sure, I just didnt want to make the commit msg overly verbose.=20
>
> We have an interesting problem here. LLM generated commit messages
> tend to be way too verbose for a human and we ask for them to be
> shorter. Human written ones are sometimes too short, missing important
> details answering questions human reviewers have. And if the commit
> message is to keep an LLM happy, they often need to be more verbose
> due to the lack of context between reviews.

That's a bit out of topic, but it could be interesting to see whether
sashiko could include the whole threads in context for the followups.
Just a thought, there's a lot to consider in how this could even work
and ofc more appropriate channels than this thread for discussing it=20
(i believe).

>
> The happy balance is hard to find.

Indeed.

>
>     Andrew

Best,
Michal
