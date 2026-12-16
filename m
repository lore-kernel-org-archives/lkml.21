Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432461;
	b=w5SbGcGrPitrwO8NdkN5Vgs8dFsTrECWdCjti958w30lETRsbGnJZAMggid9yi/hsra8
	 GYz4FxSm2K6ebA8L93ErX9+uNiFEGlbAPCRJxreSUb8ydXVbPyVzBLOGbMtfmdTHaNfLf
	 B4OeNvxwsqvha/AR9t4yeMOhSy0pJ/oZEqFGegeER415M7CAyQ+2vNudYD5L54zFW4SjG
	 9m9pJvWHWyJw0FrkuZHg1T95dMaNhI519MK6lFV97Fom6OuIVP3HLVhCksQUygIF01e50
	 r3pcGhbTLUfkXwiUS7okwvMSwYeddGXT/ZsMBM1DC0ZSLja0+Dm2V2VVsjMNtllAF2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=tpgnXQZtCiM9JhEhlSRbEzY54YOqFCuQ05Jh+ASZHmY=;
	b=wK75t9m9LUe5dmzH0pSaK6PcFfOqNLOku1Pm3Qr0WhoSmKOBSTn1162oJv1FePDkjvk1
	 MrFDNFcB6k3WOASo010BiK4Lz9hp0BHqhJZQmUW18Okls0mzGQmCLkWSbkL1GxRdk4TiV
	 xvSPgpgHB9plDol5ih2qtl17eRf5knf5e1omvAAXVIPZv2Y2oeJiUKXviKQ+dkwTd3my+
	 Xfy7PjoiXiwLEmIxJtdptRGWM6Bw2gs2bN1e0X84RI6MTk7Nay80LcBGfgmhccm6QAh51
	 Fng622ni7ZF4fkUPKxOtPVqguxZYy/J/rZ//dt2vsfy43Ur42iYxpZD/M2zh5UOFKUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=TNHPQ+Gz;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83800606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83800606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=TNHPQ+Gz
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so18286965e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797432459; x=1798037259; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tpgnXQZtCiM9JhEhlSRbEzY54YOqFCuQ05Jh+ASZHmY=;
        b=TNHPQ+GzVHJKqv4LcgueYcmF5xP5nDBZRXiAmFe07Be8pxDiCR7go+D5P1A+ELlKeS
         +GuFLicQeUUjvRO5/93N9Yjbjo/PzIf/EoDI1v8+m1uzbX50PyLbr3jcCh4YJ7LPJZ1/
         1/zJ/GJTJVLb18zAmRrGxmwpEZwOe4n9hJHVPpLuEuNRP60q6ncSXhR7jxPcnoDnFgEt
         8KumJsy1/G2VEEBFA2tspDDXu/PCSAHtziKtCOiqs7WGWCDtWbmXidc5ZMA+69zkhNYq
         QBj5ysaf1LuZvlxjefxS//0Kdy4IjsuTmFTeGxcNB9RSmot22T/RUrd2G++T3Qjo6pyo
         vDEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432459; x=1798037259;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tpgnXQZtCiM9JhEhlSRbEzY54YOqFCuQ05Jh+ASZHmY=;
        b=dEFn58oI7FgtJOtPxcVg5VTjuRUTJ16U2vapphcD6B3UG6SDUcJoHElxQmQzPCkwBk
         0E8KLdVZvpVERn7bvVviG+kGqDRFkqQXS+JASejLE5fo2PobSyhY055k+3GFXEeKNlIu
         Z9lTIoJdC1STo2uNbWMM5Tz4tI+UcwgO76OaLzowcmOzwGe6ShVPc3J3VNMtnjgdYX3V
         XuyTS+O7GAx8x+OdrZJyUv5BfMWMowAKi/FdVZnQnwNKd8gI/u+gRVRyxCadO5W8Fw0P
         Q4Rgjdmlkz9O/pQho8IfFyb8rd0s1xNJCGlcFyR6vUPaxArUDaYJ3AoNjEogbkw7JaQI
         8vMA==
X-Forwarded-Encrypted: i=1; AL+hErHCn4ZnJsGCiC5iCBBuY2fn4csv9VS3bSO6HKbRR1R3fTBmWHxwuXWuXxuacUK8RsrMY784zimP5Z7jH0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqtfh0pVpTsYnkm+mex6H0Mw4OezWEFSI61wYjIXF2oqpErag9
	yPrQ4kkGpMuKP5glx7bgN5ouGp1vIgzJlIVUAdV5Xf64gOvxJ4CZXDeQafJPIkYyAg==
X-Gm-Gg: AZFdTZfn/POJZ1GhDIspa0cGoFqXC8IAOxUI6fBx8jsNPwEGiZ6VWIoGwUN3HAlkyeO
	OsUzFGI7v1eM4hMFJWsolvW1eonh/zYxT+rjmnZSyQ5BZ2kUGNLGZKDux97pJfwXANf54gRwogC
	SjNnIrPULyDSIBOT3UFsloyTyOj7Pdf9JbpLNlu9k6skAJhsX3q4kp45Ki0ruoyLA0JA4fVH2Gc
	GSOUwrddoEwdot3zjIpGg0SNpKlp5RVYGxfoTuQXlpGCj1fb6Ckv4ZPFAxSffPlcGd9QqtlTkVm
	nCLue8oeSDeEM8voNvJoBAEnsxgDDLmbHlvpwoywd60mEiXwReHCb+nlqGlGHyPlYDCPA8+ngyv
	6aX9Vhfx0daQbdSTszYvTARrtFPV4yp7ZFPftf3nEE52EaZWI9a605QIsKOxclELmQZWx7HTa7Y
	svrK9wLvmk4P5TlkqoaQi7W/f7WuvKgVUa3yNElqsQyNEiL1uC87NQ4kGc3UUf4FEvZmoPG/aP7
	1fPvncBvXXn3nUbwruGdysrRaLzHh/wmuY07HbHVnMFiNnRf/odxcRiiBy7ML61WNxOvOrl3y2j
	goZkZJzwNJggmzRCqyMGdwg0521zakVvW1Oi4WDDmQop4jF6nPSDY0fgymCJW0aedWGMsvjA6w1
	kDw==
X-Received: by 2002:a05:600c:8b86:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bd936cc2a1mr39982525e9.29.1797432458678;
        Wed, 16 Dec 2026 06:47:38 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348a0basm45025665e9.2.2026.12.16.06.47.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:47:38 -0800 (PST)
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
Date: Wed, 16 Dec 2026 15:47:36 +0100
Message-Id: <DNM8MN8AJSLK.18Y2F6MW6JE2E@9elements.com>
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
 <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Conor Dooley" <conor@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <20261215-hardened-wilt-936ef44e4a49@spud>
 <DNLLXIO2T1YG.3EABOPVNM1PWZ@9elements.com>
 <20261215-caucasian-onward-5ff9b25317de@spud>
In-Reply-To: <20261215-caucasian-onward-5ff9b25317de@spud>

On Wed Dec 16, 2026 at 12:27 AM CET, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 10:00:23PM +0100, Michal Gorlas wrote:
>> On Tue Dec 15, 2026 at 8:20 PM CET, Conor Dooley wrote:
>> > On Tue, Dec 15, 2026 at 02:56:06PM +0100, Michal Gorlas wrote:
>
>> >> +
>> >> +properties:
>> >> +  compatible:
>> >> +    const: hpe,gxp-umac
>> >> +
>> >> +  reg:
>> >> +    maxItems: 1
>> >> +
>> >> +  interrupts:
>> >> +    maxItems: 1
>> >> +
>> >> +  resets:
>> >
>> > No clocks?
>> >
>>=20
>> No. The only clock (TX clock selection) is handled through UMAC's
>> config register (UMAC_CFG_GTX_CLK_EN/UMAC_CFG_TX_CLK_EN).
>
> So the source of this clock is entirely contained within the UMAC block,
> with no external crystal or PLLs involved and the ?APB? interface of this
> block requires no clock to function?

I don't know for sure, from the public sources (i.e. the HPE's=20
downstream that I mention in cover, prev submissions and u-boot=20
upstream) none of the fixed clocks modelled in hpe-gxp.dtsi is
attached to the UMAC block.

Best,
Michal
