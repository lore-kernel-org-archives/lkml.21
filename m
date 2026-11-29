Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943124;
	b=3AGVOzQmOxgAHbVGZkZEF4pr2mrnoBVCWd6qkPLQ/V/w5cuX+xgWoHNnKYJ7N/up/xXO
	 BVMnTa1yF5krUPmBk0WwXOk+808BYuRAVuEaAIlai5qR9+pFTcTNn7BMRALoFjHXnZ/n8
	 tlpUewCm9A8F3yAx5oGSt/FB5uEY3iwgIDYv9jkY/rx2uCQUy8uu4aEauCcZGCuB1RXnF
	 oN74qjuz2Vk1DqAsnPGyjs5Z75BGnn2Ov0Ev9W/xO62mrD6YN3oJ06TWfRkWNEBQvLspz
	 jTcPDhV3Vz8Txna2MujeebIi6sbXIm0p1IqBog1t3UtawzENEjcfWxTY31H+KbIs2ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mtg/VDrCi9bmgVd0thRnd4T2zCaJ+uus29siotYoc3Y=;
	b=UWZID2LrkDODtNwTUG+XulVNHIJw+QuuL05eT6hjMhPD315eXcaCkZU/i7g9MbZEhaZM
	 rvdxuNIg0n2PVGGnzBrCDSY1kuzU2pVnD4wefvwDhncux8kN8Sb84zovhqcA4pWgwNQny
	 26BnOdnKq3qe1eNaeLKHXTQJ7RufM+M3umSc37cQZrPulZ0Guhz3azIdnTi1e082NAdUI
	 uP+U+2DhfZVQPDk9vaOgVTaZ24E+WklX1RKGETPs9iRFxhegMaxY5pv6u9P3MJRL+PUv3
	 4xA14U6080DGaYn7VQr3qpBD79R/944ShVrlPTJ2XwcUURBFFQx1nDJkUvej3OSvYXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8h7HHSf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48B0606A685
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48B0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8h7HHSf
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-380c28f9e35so10372044eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:05:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943123; cv=none;
        d=google.com; s=arc-20260327;
        b=lZ8ecWMeoQIT3PdwMyM68or52WD9zIXE4gFslKJ+CRIqrcl6+pzxrfCLce/YRh0q0d
         S1WLewT2cwLni/bOTRj4Kg0yCAO9Roxb1v01gcedFALyiNW1ISK1f5OsB7ybcpgpPlV8
         U8VjADi7Kq1aOFPQBjW3OSP0KbIjsQLByokGPMVBD1vUgM82RLVEts9iwgcvHHLwOnzf
         twkQGZio9a1wRm+C0HlpEIJ/83w11+giy2ymWtK74FsyQMjTgNREo9sBwdgOCQmG4lWA
         9b4BpXFoICU4Ui3inOT2nhyGqh4NE88PYgYGln4N+IypBVaUH2ON6ckNsKBizFVGl6We
         a9YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mtg/VDrCi9bmgVd0thRnd4T2zCaJ+uus29siotYoc3Y=;
        fh=osQWLQQ5+ENYOrwB9lWyjIravgW+bCw2vtnwZMde13Q=;
        b=JSj5jUNmWbxca98euAVr0xqBXPFk8N0hHYFNIRQASHzRvVlI7d+SKe/Ovfv2qh0u8F
         SWVWSVatE+MleFP9+v0uV3cvuBLeQZHqMt6MK4XYtFg8YqJRWdQyQVTFRQh0PJg/Q3Cf
         b7kV0GTS6zZbFgfhMmmgNjEiqoEJ2A8kvkP0pHeagTloXdNZi4rO3rVy+yp7Oq0mL3Xm
         ikm7Mk3j9vGsmWKs/lYqoLXx4uOlXNuk2S9HW2vRXnQAlIWoNOEoGqjSLDsxfIWOPvia
         Q19UTuPYdsN0+rKMOkvfddd2AkIeWyYiCBdP0LMAV28BytfPDIlffgnu6p7vifvmRXHU
         3kUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943123; x=1796547923; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mtg/VDrCi9bmgVd0thRnd4T2zCaJ+uus29siotYoc3Y=;
        b=P8h7HHSfCBjHohZGdBt4LNxJbJx5PMw++1nFtEpp4amopHthRm7V+x48i9OXCYaVsU
         zpp8KPEvOQsRjESFmrgFFG+tpOlou36k/YqFpIMZ6XqgF4Vwz3Eapgo/o0jpHvPisRnn
         BGx0l9jP2Ie0ADn4/oUXb8OFaSRxygf/8vvO35sLpid3FrplADc3Yh2cWL2tuHItMSEE
         6giY3gJPUCBFGZRLdrE8sA8wSIMh+QssIuNlg0vVjsg1GsM96nqUTmZWxgWKCk0MoNrU
         7C4v6oNZ+/5k00FjXlk32zDvmE5MkayvQhvdv7AKjcKi6JDVjadH4dXTGgKNjnZ5wJ+d
         Dtuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943123; x=1796547923;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mtg/VDrCi9bmgVd0thRnd4T2zCaJ+uus29siotYoc3Y=;
        b=AFDeLeWDIPhJ7qruplFYoICzyxqg3zmLltBgAWMSOuiqMq9D8Hdo+Ovx6ZZhEEeoyq
         g4+L8QFF8mEp86bt1Scg96+po44vX/JkTr5oTkMNmEYbmLEEO6UPpry83mPcVO2jXh2I
         OlgNGSiuWZOhgTcWTaaakz1Ld/rxdXQ3cnQUweMcVzza8ijw/GUEvu9WcAXBtWse56QD
         t7ouMeSU1ciFUhBPwCXAzz7Tq17yRcrKyrpu2G2RV1eFXfya9HQOTia1tP8XARZKKlX+
         GXKYm/PS2Og2C9FqIhVjJt2oeapdFwTmYY7eZPo15SCUgraw+x2VmU0OUEE1IolmYYvB
         oTvA==
X-Forwarded-Encrypted: i=1; AL+hErFalpA3zDVnKMK1+kAFWlZtDBqImTSg7r/Gsca5fZ2epBOQz0GX6Xhfcb74uIjD6TdwBVcbXm8lnhzSAJ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z99ntWoVSxkkihl5gClo4kLw29XBDC8EWUy+3TKxr1Fw+qs9Qeh
	DtRWjRZ8XsWqam9QaurgEBUwJpxBZ780pm/El4zQOXXHWamYW3M1Cz+mpvQ/IjTrpTSFTt+JqPg
	dPXiBDid4WY74nG5OlwiIti0kgCAQpvw=
X-Gm-Gg: AZFdTZf2gsHDZ8h712PikbY7y2tqT3LMSJoFfWdhk3RGD5OVdv3Rj61pgeYh9n89kLF
	KOCxfkHSDe8kDctM8fzkNvoPT6v2Y/wF6ulHLozEnx3kgGCduUCvQq7QzSs/dufZiCFOkibKt9K
	qteoAutfphHrTqoWF8VRVotR/7RLiBF8/46MyGAJWCjVvPoFTrQjm2Af64s1O0TyGcbHdGObnPm
	Go8F9Bvgw2uenzWWHNdQ+oslnikifutE4Wj0+xMBIqhv8nHk6Av3COGj8HkiEViQGaofQuwVEme
	Mfa3wihETttphMiUWUx658SksefsHYuTGDOinurNmpRpBItF4mNufnqCkCboid+fblb3JEbhDQ3
	Rs6ers5yVT9XTL1WKTZEOdYgDZPQYurckT+3D7sIh8XUrnxMSEFZXRDhM8cQ0gS2sGBUWsdk0ky
	UozNx5D+4zmz5yezviYHJYaiTk/azpYg==
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id
 5a478bee46e88-384b398741bmr42607182eec.5.1795943122885; Sun, 29 Nov 2026
 01:05:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260930072450.61836-1-clamor95@gmail.com> <20260930072450.61836-2-clamor95@gmail.com>
 <179305276926.4032096.5720095014424223708.robh@kernel.org>
 <CAPVz0n3-63X8fQbohNERGJMdytfpqRGSOPOMoNRpWxgmMaMrUw@mail.gmail.com> <awtODF0eJU2Ri7ge@venus>
In-Reply-To: <awtODF0eJU2Ri7ge@venus>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 29 Nov 2026 11:05:10 +0200
X-Gm-Features: Aa3M54r2ZwWacnBbVuTdA-_6LEZ6gyomTXG0hoxxA5_JkFCjHuIBWhiciIEOkLY
Message-ID: <CAPVz0n2Cdqw+HjO+e4NMh+j52_FCuPYn8-X8jNzKAh149A-qkQ@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] dt-bindings: power: supply: maxim,max8903:
 Document MAX8922L and RT9524
To: Sebastian Reichel <sre@kernel.org>
Cc: devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	"Rob Herring (Arm)" <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D0=B1, 28 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 23:5=
6 Sebastian Reichel <sre@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Hi,
>
> On Sun, Nov 22, 2026 at 09:33:36AM +0200, Svyatoslav Ryhel wrote:
> > =D0=B2=D1=82, 27 =D0=B6=D0=BE=D0=B2=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
00:12 Rob Herring (Arm) <robh@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > >
> > > On Wed, 30 Sep 2026 10:24:50 +0300, Svyatoslav Ryhel wrote:
> > > > Document MAX8922L and RT9524, which use a similar charging control =
pattern
> > > > to the MAX8903. The MAX8903 is set as a fallback for both chips. No=
 driver
> > > > changes are required.
> > > >
> > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > ---
> > > >  .../bindings/power/supply/maxim,max8903.yaml           | 10 ++++++=
+++-
> > > >  1 file changed, 9 insertions(+), 1 deletion(-)
> > > >
> > >
> > > Acked-by: Rob Herring (Arm) <robh@kernel.org>
> > >
> >
> > Hello Sebastian! May you please pick this change, it is schema
> > adjustment only and Rob Acked it. Thank you.
>
> https://lore.kernel.org/linux-pm/179418737983.1255445.1422508562467772507=
9.b4-ty@b4/
>

Apologies, I did not received this letter. Thank you!

> Greetings,
>
> -- Sebastian
