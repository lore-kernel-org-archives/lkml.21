Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796542009;
	b=yPtv1ebLOXfREedLxzMTcbh7EfQrXH9ISswJwNtNDUZ1ZvV4WR4icuJ1JEmVuFqVs7dn
	 VoLZVyvcsDnAG+RskIFgm4VpGcsc6Zi0K+l1J/6CPT/XwJGtWxdpD7bMDGFH9B+8LpYgA
	 U/U1qTyMnldoqXPi54yl1CgJf8XN5yLV6oZ4TzdJga1JnE5cCTWAQsOZNNz05WqA8up5R
	 dxGF/uwLd6n4T0RbTGmOlTEYZANzkz1O3nCLvsUg2roOHXrjf8jY5BrpdoW8RDjmReT7K
	 nHHdkfu+mC1I/8okVMQVW+nHmvtUj4ojt+6lmvZ8nFFNzHQkBd3alMYwTTfDJ+s1RnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796542009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=;
	b=yS0Gqasq8ulpHXScS8MF9HvCV/TNj7Los6uuH8hVPSLLoWeY8/wNyrgCLLXBatxmhL34
	 4WWk6gw60+Arv7HdjQ2NY5tDqnBBDvHF0r7wa/zo0AfiEncdDtzSuSzEAy/Hb/H8HoRUC
	 5mpTyryOdPgGcqBpZisX7t8Q6Odbpy4sQuE9WtFm6Oid8TfGFTnVyn5eZRneYiWEH2rXD
	 XhY0po3oO1lMs5BFOgq+yerR312taWgWhl73BTDxu1WuIy3kcyVf2PZqKnPJHtuFA3kMv
	 Eoc9U1Xj/lbn4OujydYbPkWdUEWvP5FQz9NHOSi1YrEFMTzY/+etf7ppf7OLY7A0sHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxaBYSZn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BAD606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96BAD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxaBYSZn
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4932b13c4ccso1321076fac.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:26:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796542007; cv=none;
        d=google.com; s=arc-20260327;
        b=BpcVun7G7eYCwisVM3ewI7WZo/0Do/wNrj87eDr1psMPZqCJPeDE1yDV++L0iE231z
         PatkdU9I6axErg/qcRgoUv3iyR77mQLgfsCIN105K8jIISCfdLlg/cPmJr1oIEhIibcd
         PrfM5HggsDFvaTcJohMN/xrCShvw7uLRIe2hNNv+OookctxOPiOQInmb1IkaZaMWjLCo
         7lfRpWvgbgNWMdT9AC5naMHpJ0uC17zMBhObd3/UeGGtfCsxJyUTrw5hRhErDe4mf45S
         1AK+7X6ZlYiCmP8fGSYznr+JKnbhbdX9TczKG6oy9FUojhkuboocVPVcGE2SZaEBut6D
         NA3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=;
        fh=ykyv5LAEiZqGmAq5PAoYHYxPgqZ6Kk0i/W3gJ8VW0Kg=;
        b=EtDDGcLBxkN08YHHVN18IcxQzm2BbdzXp5Ap1ToHCLakK53ihw9rUBmDrlLm7UpaDt
         onqHfzq6SNg34XKI+KCxSyL4Loq9kB65B9uALiDezuxbI88P0DkjyeuOykoecEXsAge1
         x+hRRV+yB0NBgewt9fgYodbSJP+XLWHQDGycmY/bAw8ItZ7uDCkfwb7oQE5h3rGQ5Hgx
         VjHXAnOU+vHTGgp04zauljeIRXlsocUaQTF/nBc4KYWQCR5WIVx7XtcgNS/spYiuAhZC
         3Djtr6VqG0mORLtRihyd4kvgsw+9USVctBsYgZgcrATKXK5He9P5mX8P/fw44TZiQkLq
         TVrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796542007; x=1797146807; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=;
        b=uxaBYSZnFHiwSZTiIU14DIxGp+MneLSS4WiVpSRx/hHBtf3/M5B+IQ39DrSgtx0CWS
         gcVO9YMJhUS56XfEo3fLpsdWdX2G3FyMmZkoFLBT6Uraoaf7tQOZc5GG7VS2Lta0zELV
         StAhGnUPWh88ne9Xtq4uVdUjssuuY2r1yMDq9+CxEptMlbE8h5ZsItg+p5oWfeznUR4D
         DhF+w3Wc0+IkYMoDVTX/mJU8TrUnL8SDZRKOX/nvg9ey+8xB3WoTw8XT3THMZfRXVKhG
         k34swNWV/Qw8qeLKgSCorXvQRMSOIomQtVPdYr3zX5v8siA3Rqf+NaQ8MUtMCcKY45Mr
         P0gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796542007; x=1797146807;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=;
        b=KnPsa9FyEgqr7ZLesK0SiA1mxl0u6b5A48RB0UIoqvL3ZUQzscO/nWNqWxuQlUi+7R
         GT3MT35vvZRM7ZY/kIH6LdTZtk1WCJhHo8tSMQ4LOofAMBMUwP79kAK9gwwpvO1jicqs
         4s5yVA3jBICx7Rikzpqy1PSXPw7Q5HaD8o1WQJSs8vWEOLIzMHg348hVDVxLftFvj0b8
         IlpO1bTDBf7dhDs1C8ZfN7mIHv3GvTxQJ2gYnvvPdIKd501kJ0pi6MKHr7Xvclyhq2jr
         eglDIq9Q1td+67raKPD5/AmAqeB3q/qZSOy6rKSQjVXFxXNa1c35YZQ7iKquUCHds7Ym
         OmAA==
X-Forwarded-Encrypted: i=1; AL+hErGrQTeH/7U/kPvcGpzoXkDDkG51FFybfCDlVrc2Bao87tJZFeO9PZSz15aNFesUexlN80VHBdsmicCfjsc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VaIqz8DacU9tLjc6gn3mCaZrjFQLrla3EQ5HC6s1zb8GPC+qv
	/hhHAHJ7Jbq6MClAyCD/ROCPNPEaUuAQ6s64zXLZoglPI0T/XTEl4Gqz22Fhl8cI2BMg7lk81I+
	CtakYLAOGSqoS4V1fFrH0q/cMVnjBcRo=
X-Gm-Gg: AZFdTZfAKFMD9m6AzGupVUv6ZBtyaW2PbHGFmighyZzs99/b/0Ovrqq5alKF0JkT1ul
	Ge9MwqmB+ubmYvpDWX5iodYGfEafXmK+0FO+pqYFSOz4V2nXDaQNAMVAhea4kL3SuEyKxBgvmSj
	HVBXWP14fsfDWom2zasxhTFUpbubP4d9SKdU7EnAfv6Upsp1nu6iz6KEYV6Q6zWYs+j6W2oF5N9
	D6LkqWsomZp9whepeD+1/LjWBLYHS+Z8UDxr0vuoIsMHpO4TE52nE1PKXUw7e1LAXGAMB+5g7sP
	jyHYR0XTDDSl9baSvPPwNSDHJ4xzonKDZP9qLAQdB1mDThteQLkmMSOwjAStdCSioNWvzkbdaHm
	3/JNZfn4AddK78E9uMGRxAkXX4DNG/Z7l7TkmKfEI1G/1WiL0LG+L8D3xCaMH+GkoMN4sKB5uAi
	6Av0/viqv346Ijs07QfGZa7HjvKzcawbk=
X-Received: by 2002:a05:6870:9d9c:b0:4a9:4cd1:416 with SMTP id
 586e51a60fabf-4e3d6612109mr5653110fac.23.1796542007604; Sat, 05 Dec 2026
 23:26:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204143652.386911-1-wafgo01@gmail.com>
In-Reply-To: <20261204143652.386911-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 15:26:11 +0800
X-Gm-Features: Aa3M54oEGw4wH_fksqTkck3ZzfKDzye9qY57xMYIsbL5X3vT6Coq2sU8uvL4jAI
Message-ID: <CABOQOSVfr-ryxK4WW22Dpnj64DsoyxLeB5+=V1QMxsXLakwuZA@mail.gmail.com>
Subject: Re: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Russell King <linux@armlinux.org.uk>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Sun, 6 Dec 2026 at 15:15, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
> family SoCs (BCM6755 on ASUS RT-AX56U).
Vendor sources note this as systemport v2, but since there is no name
collision with bcmsysport, I guess it can drop the v2 part and just
use bcmbca_sysport.
> UniMAC is the same as in bcmsysport, but the DMA engine is different
> (DDR descriptor rings, 32 byte RX status block, TX completion written to
> memory, other register layout). I made a new driver and share only
> unimac.h, like genet and bcm4908_enet do.
>
> Questions:
> - Is a separate driver ok, or do you want this in bcmsysport?
> - The controller is reset by the PMC in the vendor code. I use the
>   TOPCTRL flush instead. Is that acceptable for now?
It might not be not fine with TX frames still in flight.
> Only one RX queue and one TX ring, no Broadcom tag yet. Tested on the
> WAN port of RT-AX56U.
>
> The board DTS using this is in a separate series:
> "ARM: bcmbca: Add BCM47622 SMP and ASUS RT-AX56U".
>
> Wadim Mueller (2):
>   dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
>   net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver
>
>  .../net/brcm,bcm47622-systemport.yaml         |  57 ++
>  MAINTAINERS                                   |   7 +
>  drivers/net/ethernet/broadcom/Kconfig         |  13 +
>  drivers/net/ethernet/broadcom/Makefile        |   1 +
>  .../net/ethernet/broadcom/bcmbca_sysport.c    | 891 ++++++++++++++++++
>  5 files changed, 969 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
>  create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c
>
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.56.1
>
>
