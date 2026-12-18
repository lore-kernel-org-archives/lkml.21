Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607602;
	b=jVwl8KJjlLRT++OnkMS8kSDPYn1fgHx9CiSRJsmV4ExluwpzxzZwjC90XACG1+bRpPY8
	 2/pF7vsxo7XmbHgHzVDvQ01h4abgLqaJTYWtVRlV2aGoUQlCSAop6LXSciEBMvb1m/65X
	 N4BCQLhC3dQarY0eEnKw0IneIKDZ+fEqdwXqPxtpMU/tJ4FLDu1zjEIyf73Xs9kZtj49f
	 BYm0TXmkAqqFhcyGwTn4P57TU/iPtf4NKzEXCjLgIs3m2T5rXFCBt44eEZlzkOwjWmtKC
	 ERbbbgq1DGFVIqlBuBqBHz8jDz+x2I86MXZqUk1pgJxzyJDedwR5RZ25ZZm8I88B3lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=0xuW1fZzmhf1fj/VTO+3kpkkQSPJ0+EgcKAm4fFQyFM=;
	b=SV06OVDHEPxVctdRfJjdoZkBye2RMdDTynWRcMFwDccI5kBHEl1OOHoFfMmOgiSA/G87
	 7fc88mlvI3ExHsQZkQXw2T+4CEEokrHAbJrUHESt9HSxVgcfyCCQGrI0CpbRPXZNFGwCZ
	 rbqzyRgQ2kG4SYf5p4JqQz31yR6Vds+x20tENlVjT+u1wcSagE73JZ6t3qJV86sxurKT3
	 Ejy9QnuDnPhanfPecRfiSlVNW1GAOsgRDOepq/CDjnRxLy4PKTVOji1euJ4UAQwFBhBbd
	 kXycbMfFFV+HOa8tz5QADrLMRwlsQXMWIxj7XfWsmYftsFyDtLzWk1HxxsHnx5/Uk+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=AwhxnQup;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959EA606A685
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 959EA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=AwhxnQup
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so2243203a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797607600; x=1798212400; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0xuW1fZzmhf1fj/VTO+3kpkkQSPJ0+EgcKAm4fFQyFM=;
        b=AwhxnQupcC5nigCUtuvI2/c/Q8Ae+g8UHJrhS4Ak1QVu3cbpWpdUmATRYJ2Z8JWl1m
         TGUMGiPPYWYAlVhSsWboL7JbRxv5Ocn7VfK7SJZIs5Xfy0m/JzLOZQvYqE8sAoNBRq/i
         IWte8zglRRSGkWof0RIa590tYsdGc9LwQgcObCPw8YuW/hzI3N7Qg+drSJr3dfBffzYD
         fblPQwnYVRH2i6tC/CaRBPVk14vua7MOpHSQgFLsFWffZTj/FfSp95aUilXPEoMQlUjF
         DhIrSJPL51LMpNnvy3AXSXVRHArmyKZBqesdGlfbdyfC8rtKhVVFDeA2+dpEEi35ytBy
         UCog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607600; x=1798212400;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xuW1fZzmhf1fj/VTO+3kpkkQSPJ0+EgcKAm4fFQyFM=;
        b=x4U0QTyTOqLWcu+Rfl/5ehzKI+RWy26Tky9dfUC3OwlA1nWNO0sH1+WE/Zi2hFQSBQ
         3QHQvFj+f2NHBcCpIk3guwoL9qBCDi702DgpMcVg0aoIoQUGoF9RSpxCdrgMszBC431k
         +PHxSYatK2H8tvR+CDwiTPtN0ty85f25z4BC3ZkjzvNx1eVUNV1tfxEzqNod132zdUvh
         kc6YirQPSgb/Uiz/B7uPkC6/XNUJoI9jEqkXxksmV/JxvJj5osV52kcYkfNfgStGk3+w
         EGWto+uDyYHpYE/G2wSsCCJHQ4FDyZTTSTKzzQFWSuV3QB7CKPkw9nwd8q7t7PIRyzwh
         hNWA==
X-Forwarded-Encrypted: i=1; AL+hErFpsyBjjvibWy5i/UqVXSwEVAMniWmqs2Ld6I/E/bCP22htX6Lb+0TbAOssCClNGac57jdss8W8EjouFUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn2BXjmr2nMbbdUOSP4RmB1nFkiVOSk70fGoCw9pDEHNxbymni
	lZN3ImClJa1KKZJbJawSHGskbHOUmGpDaQJ5c/r2wT1YU9JBgnaXC60udkTxTxJlaw==
X-Gm-Gg: AZFdTZdSDzARqCRms0n+m42SDxb7rg4HAyoaVsWU/TnqC6EY0kfeZBhigi93rxMLhtj
	74Nz6ofCSls5KHFCAuDEGOsU7jxYNSqnHERo83Dk9J3l4Aq0mjDCLuOksKKFkFSBJIBQO87sAUq
	/I219ZxlpSlBgqL3crZK/pWMx+a+rIs92QTwwSlon9kg2dEuv0gS1yMdobQyI34/c+S3GQ+qh1T
	uGhS/aFooagrIWpHL9xpAOQgZ5wTZlT8VtAw+spDK+LxaGzlCT+onUQXA0WCb61MVd7zUo9Cjd/
	haOqqmZhP6hXK8stKhOKCJMgRxx2jg9KJBtjnEMOkYvn7/0V79DCOKNynPUtuNLvHLuD+t4CtMq
	XbZapZEid2MIfyRAtwIepA6nm+MpeEEWY9ujqWGtBYZBMOrwuE7lvolVLFnxpjwhMxXYFUzw4I3
	wKynnfOrK/rc7tD45tqc7jE1LPVOCF0DYbbPyhnveGPAQT2RkVcY5SwVOGccWMSGT1HTYf2KR5O
	KI/wUzegdNIoR8HuxXM8eIY9hmogDN0hRi5+eTBQ4PIkGbG/h5oRj8ZmbgsgRL8KyDFi2byVPQG
	RHHsqSSucUl3gTNTo8EBjoTRx5Dy55JB9/Ny7HIAsyn305WDrTC31snJ8MkJjEBR3THzgXsuZ7N
	3wyXdAw==
X-Received: by 2002:a05:6402:3553:b0:6ba:583e:8ca6 with SMTP id 4fb4d7f45d1cf-6cb3557c5b0mr3485070a12.30.1797607599893;
        Fri, 18 Dec 2026 07:26:39 -0800 (PST)
Received: from localhost ([2001:1b81:8ef:a200:250f:209f:fdf4:5c77])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e7asm3959797a12.7.2026.12.18.07.26.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:26:39 -0800 (PST)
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
Date: Fri, 18 Dec 2026 16:26:37 +0100
Message-Id: <DNNYPM2C13TX.3E0XCQFPD1H5A@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Po-Yu Chuang" <ratbert@faraday-tech.com>, "Marcello Sylvester Bauer"
 <marcello.bauer@9elements.com>, "Russell King" <linux@armlinux.org.uk>,
 "Tan Siewert" <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-4-5b09ed224277@9elements.com>
 <81851d45-b24d-4931-9d3f-b8a64665235b@lunn.ch>
In-Reply-To: <81851d45-b24d-4931-9d3f-b8a64665235b@lunn.ch>

On Fri Dec 18, 2026 at 11:01 AM CET, Andrew Lunn wrote:
>> +    ethernet@c0005000 {
>> +        compatible =3D "hpe,gxp-umac";
>> +        reg =3D <0xc0005000 0x100>;
>> +        interrupts =3D <11>;
>> +        resets =3D <&gxp_rst 7>;
>> +        nvmem-cells =3D <&mac1>;
>> +        nvmem-cell-names =3D "mac-address";
>> +        use-ncsi;
>
> Shouldn't there be a fixed-link node here?

Yep, will add it.

>
> 	Andrew=09

