Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953801;
	b=ju9W0RtTDC5tFgr83lfrnh6cjqOpAZq/CE1l/LYHJxnYcc+Xo1ckGFfK+LjtBpWJWbGg
	 T42HOve8Uq0U8aemZFE1Zd12tCQoZqhJ1vzYjK0bwVwK9SVBcdkpeU+pQnK8ErsLl+nXx
	 CPtkCh4ewJFCCIeCJvLOuqAL11W7g8fA0DVuRGWHiFQF5SxIv+XmIlYnuarw7lgcDZYT4
	 BJwGo1ca5BF6O8MwnRihWd1ANJ9dvd2lEJldvv0ma+bSeTvk2D3N/mSTMFnrG3IBb1KXC
	 HAuFoIkg19frtzQzM64a/5FNTdobafYa8Gugr1sgN88PSO2Sj+tp+PLDSsGNUhTch5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=XFy82n+R2n3pL1TtR4emaEhh+Ycv6d0WT2tdlKLliO8=;
	b=WzesTKiftSNlgiU5PUz02ksJObEXfdNBdRkc7y7ruLy37LxFGBMtVd/txVxNYWqMBi2q
	 WgUbYcbwbq8+0JWMhSPBHepvxtzErWuwYZ2rGT7aoK8WRmRNKKs0oaOuc4haOg259vfY+
	 B3bc1cqabl2c9qnNdMNcbzE04s75pfax5GuRsTpHG5TJmbW9wP3ExmKkt4xtbvBJzpk70
	 M2WzYpW3MQjSuoWaYKbx0V31OMtSK3rw9GQtpYKc0zzLvsx8rB9bCDKA8y19kTxI+a5Si
	 VnOso9lfplJqdjY++ZSLz0VTaKHr1/9tVTG0u5scckmhTvxk3roBROH3K1KY89CqOJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=NwPL6Rtm;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C91606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C91606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=NwPL6Rtm
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f06b3122d6so561150f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797953799; x=1798558599; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XFy82n+R2n3pL1TtR4emaEhh+Ycv6d0WT2tdlKLliO8=;
        b=NwPL6Rtm5ZYd3aX+RmZ2lLNNhiM8hvBdRqj7ooAaz0ekJRmymrisIFF2kJ8bJDKE4y
         2pmtE4ZnyV7S844ElQ474pb9rhgBKG4/W6MI9jRG9eqN+ODZbEwy8JjJbce7oy1OJkC4
         vz3LEtpANU13XAAmZduKZQE2EtJQlsCDxIxjWouzk1dlYVhjdOastdBWsa9LhBXu0bDe
         Ty55FY0aUqb6KNMvybTPRwVzC/eekyUfwMEgXGWZgfbuMiuH0GTdhFxOOLNVFlAdEeeJ
         7JqTNHkjTTK2f22nLH7+CREKXITfRBpaLEmopeOHcG1tgeJYG6EsjscePYv/0Vd5X+04
         l/CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953799; x=1798558599;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XFy82n+R2n3pL1TtR4emaEhh+Ycv6d0WT2tdlKLliO8=;
        b=ihy/j21V5Iayp1ttSjYf6xiz7yvG8zxXoh+D+j3qzA/cKjRwsjRn6gzrgBHlW1dyL7
         YmsSX0sepLVAKDj+Mg/l0XSmqTFGmewIF10jgaRx7HCJxcFkwcJBnUwHB2NRAGGi8M74
         xJjFRbGj8xKUBHT3IFEoUCnYGtRyk64h0zvnHaTgSFBCD9bTGfD5bRUXpcZPj1X6vSCH
         Dg0cNylMJfL2CBeUE+wNXo8rxtZqnbGXw8bPaIHHr0VPi+7BlyNLe8jnM/D93JwIvzbI
         2BmHRKSPWSA+hv3SgPrtJw33B6C16zVM1qFmUCp1cVm1peG4Od5ITNdT42kEdEcIFs/F
         2XuQ==
X-Forwarded-Encrypted: i=1; AL+hErFnHm3+15AKkTPdsF1+rNcXBasge0xxvUjZQ4P/DA/uJHY7y64vzxdsLHdquQo6q9y1mcdenmJTKGINRVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvLnhMRtBeKUmSNJXnQ5GUc9TYCpiaO2w8p681zFPvsbo4kprq
	gGht3p5ATUBCJ6cSF4iSAEdmIwlrMdW358sjJZQna3DIJ7RNYD0qn43os13nymGW3Q==
X-Gm-Gg: AZFdTZeTCDUy+wvQhgpwOqw+I66u4wm8To3a0vDV7tSu55l+E3Oql2OrdaRByZGXEtE
	+bJJLJxEEd5/R6pUPo287kFhcCZUHg7YFy+3+M3ES41LE0UD3x1/pqsK1M2AJF+XBBBew3YebGY
	+GkLQocOkO8eXiwvilGXcBlyj9TA/Hp+80sF1UvBRVEOEgXRNanajPmrxq0shp2n+gMjcTIRNuT
	40xQqxakbnjP0IaiOg8FBZdrD4Gv3/aQWFHhFYxJ0h/9fp74mA4ZXH241SGIaDVXPIzDBmu7NuC
	o2JpH02wzBniksAGwMn9IofDF/Fd8pw3lPPfmrFMssLcyH36ULW3KIhnjIry0tEoU/pqIsCyrCx
	ZGvSYOdh/0KuoRLus7dfrn4jidsflz3bIs4brBirYudCqbWY1W0Yl2nuNqfpgIDaEvfDVL2NgAy
	Iub84eNd0lin27AuRfY/pIQJu51PT9oykzBVVnHJUG40ougBpKpNH3f9yPDZ6Rj+aa5uzeeUZ1A
	3zKBM1Su4vmrw5+IO97m8givegeUwW8rD/ZDcZ9kWjszhP/HQ9BDcYkshfIXfYFNQ/DWIoAn7Ne
	F04gzDs4H3cJ8OTkDsCpvq7uD77Gcelb0GjJVhVW9V4o/rd22JNvhg2bMwdbNb3V7glhIA==
X-Received: by 2002:a05:6000:41de:b0:4ef:21d8:f24b with SMTP id ffacd0b85a97d-4effb7a2484mr5486235f8f.3.1797953798981;
        Tue, 22 Dec 2026 07:36:38 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm4025418f8f.7.2026.12.22.07.36.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 07:36:38 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:36:36 +0100
Message-Id: <DNRDFFK56LWU.3USPL92JU0SUK@9elements.com>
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
In-Reply-To: <e10fb559-4ef5-43d2-a1c4-c69caa7fe58e@lunn.ch>

On Tue Dec 22, 2026 at 11:20 AM CET, Andrew Lunn wrote:
>> > [Severity: Medium]
>> > How would this binding describe a board that uses only the dedicated-P=
HY
>> > UMAC and has no NC-SI wiring?
>>=20
>> Already answered in the previous revision, there exists no such board.
>
> The review bot tends to consider what is possible, and is not limited
> to what has been done so far. Are there BMCs without NC-SI? Would the
> magic smoke escape from this BMC is such a board were to be built?

Yeah, I get the idea.

>
>> > The PCS for the PHY-connected UMAC can only be described as an
>> > ethernet-pcs@N child of the other UMAC's mdio subnode. The MDIO bus ha=
s no
>> > node of its own.
>> >
>> > The if/else above also requires every enabled UMAC node to either set
>> > use-ncsi or provide phy-mode, phy-handle and pcs-handle.
>> >
>> > Suppose such a board sets status =3D "disabled" on ethernet@c0005000. =
Its
>> > mdio child and int_pcs0 are then never populated.
>>=20
>> *If* such board would exists then, this assumption makes sense. I believ=
e that
>> I have described in cover that this layout is a consequence of the "weir=
dness"
>> of hardware design, i.e. the internal SGMII PCS instances are both reach=
able
>> only through the MDIO controller of the second UMAC block.=20
>
> I'm not unhappy with this, there are some FEC based systems which have
> two MACs sharing one MDIO bus etc.
>
> But what i think it wants is something like having the MDIO bus as a
> totally independent device, so it can be instantiated without the
> MAC. All Linux requires is a phandle pointing to the PCS or PHY. It

The MDIO as independent dev was how HPE's fork modelled these. Tho, the
reset line that is used for the umac also covers MDIO buses, thus I modelle=
d
them as child nodes of UMAC. What I *believe* could silence the LLM is to a=
llow
the nsci block to yield only the MDIO bus. Not sure if its good idea (my gu=
t
tells me its kinda dirty). Do you think it makes sense? Or leaving it as is
woudl be fine with you?

> does not care how the MDIO bus was instantiated. That could give you a
> cleaner architecture for the oddness of the hardware.
>
> The LLM does not keep context from one review to another. So don't be
> surprised if it brings the same points up again and again. You can

Was not sure that this is the case, but it makes perfect sense.

> however extend the commit message, to try to give it more information,
> to avoid the comments. It is just a tool, so don't get

Sure, I just didnt want to make the commit msg overly verbose.=20

> upset/frustrated by it.
>
> 	Andrew

Best,
Michal
