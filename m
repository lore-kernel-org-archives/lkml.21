Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955951;
	b=zVqmLS1xdtwysesg7anu1bbsUMqrHuu2WvOvjY+Vt2RbO8xSQRQ9Dz16iGLD2sFXPdND
	 PVE6AHy2y6rTZRvM9PfWB0WmAXyMIYid8/bSzu5Gohbc/6QpgF4frq/zGc0VzIOVMkiXY
	 fjQSixhhwym7PdS4hxUc6B8DS4sGCzsxkjwr5tc895glw+9JRrESWEcc30/JvCGDdD4wp
	 RUDI/3sM9j2QbM/f5KTFUp5r6ev8+9EFtnr3PVdEH7kPwQ3Dz64iWQoKGmrAaROjtkJlt
	 7FfezdbpJoEQkttxilvztzLVziGh5Wn94njD+0ZsQSXYlL/yjxqe1L5vA2TC/K9VIwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955951;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=PbEenONjNunler0OAQWgdF/BoloOEBZ0EFdcjohrL7s=;
	b=vFVVi+DF3zhguiZfU5adFRf1ORLqm/VeiT/QzJM6nWxnnMNvtSxB1fY4XzmHuprUqZnm
	 iyxH7PYo0AAc9Ds1z22jwPUZaR471T/mCkwpqRfGOy/rhmTkGULMa17XYj799vWx9OXX0
	 Q63ycfyvNxk73SI+BmN6o6EJ/TNvUyIiDXxtbMBlQNkd5G1O8RcKuHD1NUv6SQ3vL2L8P
	 bXIL/yOW265AO9jrsVYeM9N26QyhWDG1/kH787lRLRza23USfUFnBj0qlmq2I3A/gBmeI
	 QipebmP6Gver8XqpBGjYxQUF/522qD1u5QnuOPPmqNZhuzQvf6W00T+Zodl3gZejoZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=M5cssikY;
	arc=none smtp.remote-ip=74.125.82.98
Received: from mail-dl1-f98.google.com (mail-dl1-f98.google.com [74.125.82.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00DF606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E00DF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=M5cssikY
Received: by mail-dl1-f98.google.com with SMTP id a92af1059eb24-1a2761c69fbso296825c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:25:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955950; x=1797560750;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PbEenONjNunler0OAQWgdF/BoloOEBZ0EFdcjohrL7s=;
        b=W5axXUt6Bz2oKcusthzwSnCCcbWhV+C9fHhNZVwpQ1ztHWNvMC4mtsUbzf/a7guUJq
         JOXb9w+4cqbqQauuVfGdyk9v0wOi60GYmfgmp8QOyH3BackdSzsfDuN+lAwcCsZJac1W
         aW3gh3Z1iW9Q9OoiuAkaHZ4fdqH9D7Bnk4yXn5Fb1MhfFPFOdRLGzQFDkUbychHUnFPl
         ibOPsrbBq7razTSpZ8/bv26PzXf7zAlia2PnpbfIsVEfS/iGMB5fqj4Nx5luH6bMoBwy
         J5DNvwj+2GPvSnYSpRo+AiazVyUU7oKh3VVptFcmi9CaAEyn54stToX0iLiaReIqh+xU
         vkZg==
X-Forwarded-Encrypted: i=1; AL+hErFbMMN3s3xkMXfWvdPDuVm+4FRTYAiu+eDVMKOWHa5tAJ+YeAKyMP/7BohbTY6TugPDj+Nml9F1Q2L5dNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTNetxQ+2qvRCtGJYlsgBY7owVPRWIfxCFUixW0zBtso6rmsdq
	x3qRe5K9d8AreT7lHuy/ErP+NnTa4FdtchK2LW8Kc3MqbJq/NVAZwAia8QASlmIrMIGx90MQDRG
	UyWz67uYDDikwIAQispxWYHxfzZhtvtOyW13cztah7VE2KV0jvZKubDkuPLhxvUzAY/iKVY1hNn
	J1Nm0fks50yMwtligBmwHoziZTrOWjS9GZ+hIr3KigbRbRvKjd1k7XA0efZ77tZNpn6gdoQUGRO
	CY/XeMdES2qT5kTuinf
X-Gm-Gg: AZFdTZcbNJlX1k1ZUKemI1oj6dVDS39k3/W2dYCkvzywY4wa09k2WTvpsJhFbt+4oyE
	afqYRuybp6gYr6ZHuemPjGaa6IqOBRKzDtgep2YdI5j2pKipxKlEoBt0uVaSqPyZzhEMOiePDKw
	1kClbJpMp/cOqG/3hVEVRPUjg07+/7h4vjjSfPihXJMLl7vrJKXRkYfYivMkKJ+yoY5pzcjW/s+
	+TOtYzr7wDPdH0+OHfHl8ZaSObxk0tD1YaK3WHfiRulT5RbenkAtvloYrO2ElvLpUX3H3pqGXGn
	mfq6DflOaaw30qXUAgqveHKimULkUVLV33Jc8rdx0QbqncngBX6txdiAvEa8aCK6iT2nF48ACam
	NocdOScKm91zJ/940WNGUQLL2C0L3KMqyiBCG5s3bXA7nEedSc9OC03wrcxLH
X-Received: by 2002:a05:7300:d517:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-389e361d0bemr1280441eec.15.1796955949783;
        Thu, 10 Dec 2026 18:25:49 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389e7765d2asm27823eec.9.2026.12.10.18.25.49
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:25:49 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b75ae54f09so3293127b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796955948; x=1797560748; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PbEenONjNunler0OAQWgdF/BoloOEBZ0EFdcjohrL7s=;
        b=M5cssikYmk+gxJwRdIe9+6HBDEAzjMPDOT4iU1mCRnFTAPk7k4hSIbyWhWcOyBb/X0
         oEENwvGSKfPtjpWORD86TU28tMpmYi6HbXr6Jn49QyiKTUTWM+Q/qOp/IpVIiQWyLWOL
         vRPsK/IM04K1RAee5ojA/Om0P6bQVjZr6Wfkw=
X-Forwarded-Encrypted: i=1; AL+hErGcB38LLMuPpEWhFufNgWssZqlLUBNvuJ55xxMsXknQ+cJ2WVWhM+khvdfMqu9agoSE2Lsm0ikQHOexTyI=@vger.kernel.org
X-Received: by 2002:a05:690c:c513:b0:8b7:5954:a729 with SMTP id 00721157ae682-8b75e981aa6mr7855017b3.2.1796955948508;
        Thu, 10 Dec 2026 18:25:48 -0800 (PST)
X-Received: by 2002:a05:690c:c513:b0:8b7:5954:a729 with SMTP id
 00721157ae682-8b75e981aa6mr7854907b3.2.1796955948117; Thu, 10 Dec 2026
 18:25:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-3-wafgo01@gmail.com>
 <CAD++jLkM7FfaDj2SMDYO=_Q2DJBTyhjBmpZ3cVnYwTJtSVJgwA@mail.gmail.com>
In-Reply-To: <CAD++jLkM7FfaDj2SMDYO=_Q2DJBTyhjBmpZ3cVnYwTJtSVJgwA@mail.gmail.com>
From: William Zhang <william.zhang@broadcom.com>
Date: Thu, 10 Dec 2026 18:25:36 -0800
X-Gm-Features: Aa3M54qey0sLcFV6Q51KX98vOTed_fQ7DozfbrlST7aromNAq6ixBZ3o-cRUPug
Message-ID: <CAHi4H7GmEmaPwHnyWZZTF7xjt+rLzxRu=xnoM4boCWkEc=Sc0g@mail.gmail.com>
Subject: Re: [PATCH v3 2/4] ARM: dts: broadcom: bcm47622: Add TWD and MDIO
To: Linus Walleij <linusw@kernel.org>
Cc: Wadim Mueller <wafgo01@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000000081d10662526943"

--0000000000000081d10662526943
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:52=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> Hi Wadim,
>
> thanks for your patch!
>
> On Wed, Dec 9, 2026 at 9:06=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com> =
wrote:
>
> >         axi@81000000 {
> >                 compatible =3D "simple-bus";
> >                 #address-cells =3D <1>;
> > @@ -126,6 +134,19 @@ bus@ff800000 {
> >                 #size-cells =3D <1>;
> >                 ranges =3D <0 0xff800000 0x800000>;
> >
> > +               twd: timer-mfd@400 {
> > +                       compatible =3D "brcm,bcm47622-twd", "simple-mfd=
", "syscon";
> > +                       reg =3D <0x400 0x100>;
> > +                       ranges =3D <0x0 0x400 0x100>;
> > +                       #address-cells =3D <1>;
> > +                       #size-cells =3D <1>;
> > +
> > +                       watchdog@80 {
> > +                               compatible =3D "brcm,bcm6345-wdt";
> > +                               reg =3D <0x80 0xc>;
> > +                       };
> > +               };
>
> Is the watchdog really inside the timer like that?
>
> Other BCMBCA platforms do this:
>
>                 watchdog@480 {
>                         compatible =3D "brcm,bcm6345-wdt";
>                         reg =3D <0x480 0x10>;
>                 };
>
> There are indeed a timer at 0x400 as well but no-one
> bothered to register it yet.
>
> The Broadcom people should confirm whether the watchdog
> and timer are really related or separate units, because if this
> is better all other device trees should look like this as well.
>
> Yours,
> Linus Walleij

Timer and watchdog are two different blocks in the bca chips.   Agree
watchdog@480 is the right way to define it.

--0000000000000081d10662526943
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
PRi27wH/XHTDMdyL0Org+kxniXue6MSNJvcQwaLO/UQrmgTygBlVGa+Qg9ZFfS00xvuqeYH7tImO
48WiXeu9rgn5KTH0IWP1+R74KIgxJQ+65la+caZvxwC9V3ik5p/LOGA2qS4GEjGuaYF8QKhRTR4h
/QBSktqZLbzVxpjJXrqFTA2BLlYRp9hPhqNxbn46WuLufpMWhFtjUoQi/8fRRWRsMAY0o1J0f+kB
6EI8FoxPTOpvuLRonqHIWMHk5YRnDdqJ3G5Oc8zmV+UCAwEAAaOCAd4wggHaMA4GA1UdDwEB/wQE
AwIFoDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDov
L3NlY3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5Bggr
BgEFBQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUG
A1UdIAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUF
BwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDag
NKAyhjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJQYD
VR0RBB4wHIEad2lsbGlhbS56aGFuZ0Bicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQw
HwYDVR0jBBgwFoAUACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFHjI7pbQZurVKsSRE/a9
7gUEyVCkMA0GCSqGSIb3DQEBCwUAA4ICAQCFA4fU1GnG8sY7kyUXp5tle+VeWveoWb272jPauU5R
w+udkhVXmnR0Kg7RgkCD00PLTKHNRyegXXDMArs3N9NhO3s9eSp9KjDh+h3WuQWCJH3QBHLGW0qE
fyV87wUtBIy/QsHwO4S8OlOZiXECR7V1EGIF6t3s0W+3UzgYeHL+Ttuhda+2wIVY0EbS0eNH9Vob
4YG17VTBBe7hyobXFpd9d1JGENFzIWncPUshOE0Wv7KlkrRc6aBOpL4p5xO1pHi9h9w8utyHkMoV
nefXixkn5YVHnuV/jbSF/IM4Mlqt0E+n/TRp2c0eR+1AauZKENV2syNBo4aMa0BkmikBjLSnDjt/
TYQdwHNWdV495n71idvueWwTFUhUsnudYcnh42eZENopBOYjVu2WhsffyrNz0hsuR85LriqSuBbf
drd9DMo3DgtfJ7hh4sEAhSw/x/Br86rfLBftZMU02htlnkOI9Tp1QuDsr9+MsqY6AjKeXAy67m7H
TVAZ9uyO9N20yU0p7igESOWKR1ccL1TPA1jrSHK18Y75ot5199FNWeE/UKoDKSML39iPZho9XPh/
/RlsfRFiVOPrI5Gwi4YfIfi0jjEWf310/CYEmA5jrp5gUQSdo/+FgfXLKDFiEHCf5b3B1l70r6bR
WkDCNNacYJWZtSp87i6jmw+l5xx7OkEJ9DGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAX
BgNVBAoTEEdsb2JhbFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1F
IENBIDIwMjMCDD2ooFIye/WiO3KgZTANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQg
D2a+yW4CY/JdI5iGbA6s9MsVaTtoaayjJLDahLb9vUswGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEH
ATAcBgkqhkiG9w0BCQUxDxcNMjYxMjExMDIyNTQ4WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFl
AwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzAL
BglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEAPF9RAecM1zMht/NR5ddEVFFoB9tpGN8tZbQI
1gYAZaz11fpa+VX2MmM2LUUFRP+tOC4Wcol32mpCOuGLigN9PNv+GJ88rGd1sk34iaJ1zgBoOivU
eaDc8w1VMccQ+L4OUy3mxNTA/K3AGtIpFhguj3QXhfCcN9zBmbfC66Z58VD7zAr44iKt0YV9m2Bu
XS0iVvwOIAwtQzniKYI9USQy798cgnfYmZg3QIl1Q+A46wxhI1HmMIPF/IjxmEzZwKUR5WBVEJGm
Qab/Rc9jS0SeRcOb5EkqYjwW9D65ownVAWEoJI2PiKl9ou5ajpVrGc9gp2p+wyX6j3KK7/fcr5cw
xQ==
--0000000000000081d10662526943--
