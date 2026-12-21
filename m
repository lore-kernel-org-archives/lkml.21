Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797864818;
	b=mhiHPik/5Iu3R95FhX3oeWpd8nY6TejON4e2bPKYzGOvakNq7MEDi3LHTFtF4EpEh+ub
	 nidjUXZmeg2tBT2JhL+caLRtvo6hKzOrBJkkQgkSeih6a7UpPJJ9kWhArYgTBYDPxE++l
	 8OKJM2Q7Fxyhwi6FuL7hpP40mJWEUznJn5L5Wb766jXEjXQnHEvXezLJV1I/z04/LhpN+
	 V0JNpvOFt389Brlwob6/mWD954m+No6OmjsWKBbgeGGM8oeWGnk23BNhIUUEnMIk2+r/M
	 846gXxLxBjqTzOuyGMPKCVQGGhnKWbw8Nyym6aJD8pPdXlGjKu7cMAQXKlnoIpupAtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YnaViQfKvTUPGgu1b7J8H+LHsgOGBEJQMG+RwkF7WGo=;
	b=Lw8SoRjsVB8stEYAH8vaRC27UDvPxw4Xbj3/N6/2T4VViljT96Z1nScfNzaj3FRxJItW
	 XCc+6gAhsN9/q0YbfIW59Mj8dDv/vNHfcxjiFgXpfYv4ZDaCBKRW2vefBjNe7La+9R+be
	 GzA+f/+YS0RQWsublwdLZcY8aMs+tRqOuXmmyTmZY6vA7hyob18BqzzT6fUCNi06yOXAs
	 zx02YNtCHWnyH7fdnDhuznQYRX7DpeeTK31uW5Pvgyn5Hflnu5lWG/1MCH/asPndOkEKn
	 veld4npb+71+FGpzwAqU+KL2jOqdn5pGbbmW6dQqGF/fue13rN3olVQgc7L9Dn7tyhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEidUvlI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C920606A685
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C920606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEidUvlI
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so6457811a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:53:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797864817; cv=none;
        d=google.com; s=arc-20260327;
        b=PDIf12YgAwiaWipGG5tSq48mu+EegiLnLAMj+RV/KKJ6vZWgC7bknja0uIeq5Bw6mL
         XZIvC1aJE9Sx9jgTrd4OOYgpev1juJ8XxUEqeV3VWCYYIvndxOI2X0HcqrAHJMcxUbTD
         umXaZpfuomskQyXyW2DMqB7s6PhHQOwsf1toCoPj9ZAHtbo7vX7NZNjUT+nH96Zrh7Fb
         9nAENf+L/UJfnjREfDCyNX/BGjWlgYFUNX0+vq2DICN5xymEn6qSzLoRJWudfiQvYb27
         YeyUzAZKuLyNBuUK7OQeRQ5Yn+lL/sd7O9sm6TNY3nzblpDsltCw/vujxOLBSAJGmfDr
         gJqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YnaViQfKvTUPGgu1b7J8H+LHsgOGBEJQMG+RwkF7WGo=;
        fh=l5qnVKTGJCY2KPR2tB/43cSzJrbA23OLKd2699U+1ZE=;
        b=fprkbwyW6V81cb6R3ulewfAlxv3hTQoEAAcDyYgfwKgsMxeqfmWk5n/GUTBmfzkoUJ
         TTHb9LAvyKwYZ7L1Z4KXRcybtc5MxBiy9+K3zXyJYZMi66KtDtci06XfesacLaBxH6Cy
         Qe/eha3/YzA6hK+ZmE1IDIz2IFZUxLrK1DXa+VqySPZoqiQHsklkI70b7HdaKotzHyjb
         cwLzI+vp6JhcXT6D1MBto06fjNsxmvhNqnQm3xVlYVc3YIin2M9dk/Ve2kUAh/Yj3WBK
         Hb5+QQqRfCguVRHGSVZPPviKRKPx74fhmYHWvBLPVcxUBojW+DwYeotFxwmlBMXRXjf0
         yRSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864817; x=1798469617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YnaViQfKvTUPGgu1b7J8H+LHsgOGBEJQMG+RwkF7WGo=;
        b=GEidUvlIitDa1xx7FTEDoDtbnD7amTwwNpIo//ynm8Lp8L6Aw5n37LBp0csjyqZwLA
         9B/arH/Mjv8ZA/UFh9SUvHrpE3EB+zWSrQJpOvqVRCt040qCEqmwN42Oqd5ZLWpwsc/3
         D/bi7mrxQ6ApdaCGL1YeeNGjk+7vK37d7jnDeOLpagGv9jph1LdCdP7pzn1WjKtYFQ1K
         jBph/zkpURgG2HUlv37Y3/ZTWCFFZhbxCNLH4v1+vpz8is2Zi3nOs61xpR3mJU2IAwK/
         UePpsHa4rnRhxlCF9uak14bQ7obKdo0KxXkY6a9DS3GcDmTlF5unKD90KkJQF9HOKh6v
         1bOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864817; x=1798469617;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YnaViQfKvTUPGgu1b7J8H+LHsgOGBEJQMG+RwkF7WGo=;
        b=WrNPm8QGsuwfcY0ULE4bzyu9OVbTY0Ha8RBwV2Sef9gZ7k34sPaz82uz9G49A6sFLv
         kJTu51GSMhNNq8fgTLpxmtYI2Owxp/UbaSF4nFj7C/0imCAFI8edgENS0k3JmmPC8f4H
         J83Q7eh90HdAXKyj4VV0+as0Uonds1JexiT0T4BHqbqpOJtzXBzOibgDHlT5dqz7pi6/
         HjsqEAIZajXN65WLv9F7pniv4Rg+S+NddetzPm4BBXjH0L0Eq8B/Wsa1IrN1Ozs4M6kC
         Ez79Mrtyewu0/ou/pK6mcnoObaNluJw06xvWpyZwcHvFGCccm+CU0iX1dV+vPq+Pzu++
         zF6g==
X-Forwarded-Encrypted: i=1; AL+hErGbn1Sanjq9qrVFKmtmvaMCMJmjKncZK8GM0IAlJT6jGvQHXNa1eW6ze/lhtjnMraB7mWmw5E/QTTbIJh0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0L6SUxc429S4iT4pqfvm4CgGVVDRcXT0CXh/FiVdrlWaDXCzt
	grwks/ZLyR3JklB2VwXZVRuMXV5jEVey7P6Cn0OIgkXwXuHzeY0nRDfjz6Xf3ey+TBoXB4sCQzi
	CRm9osQICzjC0YtedsHI2syGuQ+P8Ckg=
X-Gm-Gg: AZFdTZf0HgVVDL7A1TL+kSMFH6S3Yy3xHP/4mazwHOANgCkeOnExtSlQdqRcfJZJ9lc
	Y3/nW0unYgdqLV5mfqcZlvtNoj0ORIK0AUzUdVUYnKGB4KdS71MZW0TpZV1Wv/leZxnD1EuWM9f
	NRTGKCAQ6AIXc8mNEBVlzGS+Fq/CVgrq1nRUAuNCJGNTKQq1ImLMbIAyHTmll9WNXc9Y6HdzpwL
	2tnHtwO6FKosokKxpspRIOCSJJwA1U3pci47GFl+uu0xBIim9uV4gC6N3C4XVZO2my80nwUSj61
	p7uNx0u9ESM7q83yHrEemR5nYtK55D3g7Q4hP8IqJJq7TUHFEpn4Ms9Tk7Tvg/H2+cqIiL9RssX
	Q/45qoKXhk0dHSA/wS3fa+4R2uxNpEbS6vsM31a9M74/j8W9IAMlWw4IH8OBbQ4Em/y9nU2cu4x
	O8m4QCTnoUlsLSiNjN5w==
X-Received: by 2002:a05:6402:c6d3:10b0:6c1:e2d9:c7ab with SMTP id
 4fb4d7f45d1cf-6ce63da7738mr2432462a12.30.1797864816439; Mon, 21 Dec 2026
 06:53:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
 <20261212082629.81478-4-jerrysteve1101@gmail.com> <960cf106-46b5-46a0-9be2-92dbdaff4bcf@lunn.ch>
In-Reply-To: <960cf106-46b5-46a0-9be2-92dbdaff4bcf@lunn.ch>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Mon, 21 Dec 2026 22:53:24 +0800
X-Gm-Features: Aa3M54rnhZyXCXEvi3JhKI-lx1TGdGSHGBJX0-AgvbCn9Ock6OHXh-LqbpI3Wrs
Message-ID: <CADOC9A9wTGoLkue+Tzrk7GPQdaat9Vfgt7dvENq8-gUGViqDww@mail.gmail.com>
Subject: Re: [PATCH v5 3/3] arm64: dts: rockchip: rk3328: Add Meibeike
 BeikeYun P1
To: Andrew Lunn <andrew@lunn.ch>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andrew,

Andrew Lunn <andrew@lunn.ch> =E4=BA=8E2026=E5=B9=B412=E6=9C=8820=E6=97=A5=
=E5=91=A8=E6=97=A5 01:48=E5=86=99=E9=81=93=EF=BC=9A
>
> > +&gmac2io {
> > +     assigned-clocks =3D <&cru SCLK_MAC2IO>, <&cru SCLK_MAC2IO_EXT>;
> > +     assigned-clock-parents =3D <&gmac_clkin>, <&gmac_clkin>;
> > +     clock_in_out =3D "input";
> > +     phy-handle =3D <&rtl8211f>;
> > +     phy-supply =3D <&vccio_3v3>;
> > +     /* TX and RX delays are applied by the MAC, see tx_delay/rx_delay=
. */
> > +     phy-mode =3D "rgmii";
>
> https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bi=
ndings/net/ethernet-controller.yaml#L287
>
>
> > +     pinctrl-names =3D "default";
> > +     pinctrl-0 =3D <&rgmiim1_pins>;
> > +     tx_delay =3D <0x26>;
> > +     rx_delay =3D <0x11>;
>
> Try removing these two properties and use rgmii-id.

I will fix this in v6.

>
>         Andrew

Regards,
Jun
