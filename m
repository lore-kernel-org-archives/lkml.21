Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835133;
	b=EQllQroI0UEcmmNhLQoC2fDEgTH/lsshOcMVYc+F7jqMqOwA3bKUWKtM3QipVgXECvdi
	 wF4S/3GpMIg2CgsAr4PmnDbpP8mHqbPkzAca+n9Y/5bQhwomYHJRz1ZoeKNKY7nTKfXKU
	 NDd+HroFr9aT1pTd6RogZfv5QZ9FwW1UAgQZG0S72gWa9JfgERvS/OhJKX7X3ROz1LORY
	 H/LBKFHo1sbvVfCFQDRGE5KSUPU4uBpDyajpAOrrWgdiLCVby2Smxi4TbtXgwqA+cmNOe
	 SA5sRSJkcjGdeDtF/9IkptgiSsJ95HtuQ7f7wcaBBHgN+ZBz9WT6r0YV8rrGYGuF7Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835133;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=FVXz/sRHbY5O+I51+yM2n8+821hqvjFxEWfK0haBYxY=;
	b=UYZ61x/acX6aBq0dQnz3vR7lYY3CwJ0fIvqIph030QBVtOj7J9zmJRwltta3r0kJFW7f
	 aJdjVJugvmepkNgG1XB2P8p/LsoXy8OLyLa99bb03qyMLaImBsW9EOtjnyi/gUPz/0w5Q
	 FzceLd/V0hmPvUHlwMhcJ10SABQCt67xeMgbCxk0lRWSqjq9vszFj9tZgGvncFnc67Lti
	 6hDuDMemg3PLdXNF8t6++Cg0z5HWLJRwAlo3tphk1n7YL33gtcwkjDF70CLMAUL7XP4wK
	 VUZ2jpFCWueLCjCKRRGAtUwu0SZ6JN/BuseiQR12Il+WPU5Ue+5Gz+Zl5+8H2WmagcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TJimbtLB;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D8E606A6A2
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D8E606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TJimbtLB
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cd69954c755so779903a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:52:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835132; x=1797439932;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FVXz/sRHbY5O+I51+yM2n8+821hqvjFxEWfK0haBYxY=;
        b=V6YFV2Wmos7P65ddOho1Dh7Dcv2+3s57ixkqPUYU0q/HfQdASvrKWtggc9/UZnUvza
         mpcuS/NAmDK8d6zMYlx11lz5U0u1mF4jrdCWeGzx2t7GUbg8uik3SHk/SOa8y7AHXl2/
         kqNkHA9P9k2uWQ0G9/cLp4ZZ1AcEC4JQSdOXzNxG66h4yUyZw8Gni9U9VZfu9m2AbLpe
         gdk7W6tbXo0bfBHEi9TOEQU6djuXJuj+ZKlacOxVg7+ruVlIzVVSD6+AtLxIjwKjTmQ3
         8mpum+exoLtruZkxn8uRYeWivZB75cwK+iHwaOJNzoRD6RGT5+PjnrVJ5Bu5FBHRiO2J
         gj0A==
X-Forwarded-Encrypted: i=1; AL+hErHCMWZeYBSE49t76msBvLkeTn8gyjy4oRfJP/Ps/xKm2rovmoNZxoK29fPtJwfKDpDcuRUD+wCwKeyB/to=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj+EA6uUjbicW1ikhS5quwOlK+VHcW26G8yXQsEkY1DU9ELZAd
	37GELdZ0+kUtwauM96g8mPemApdF+unrKevFcYipx86HdnX3qAY7vCZPsSp1LsbZYDA4tvXW6YG
	gULBMHNKit8WopA+5R99PSBD+55DnZAdqqQx46oFq8WNkrE+I54pt6GvMzO3lM2vlv/gR6GlART
	QfkBeMwlCaj/ACmXTYarozAcwhhycAmEFMnhcB8PLwv+zsSqQxbfw8vgrWEg7vsxZMqE6IXUY/F
	FLT78hpyHi6+Ba7vJ9m
X-Gm-Gg: AZFdTZfE4DH7CtqHTR0D2VPPvlAmD+sk6oTPj5ks0xPLmcqRo6IuG8F4YPHbZwLLcpg
	5qKClbGfRfEJgYmPM4Of7YaDorB5ACLC8fiqmABJfFlToBhEpTLlvhJrlrSz+fH6Sor0TD132iG
	Bsk+aOimFGcFSFlMCONiHXY3eb6uiODWL1a5tmUGekcefOmo93qrcXHg/tHrsUEvF4NhgP+YdQN
	k0fEzsgvWmnDHOawixis57nRGoeIe8mLjHxTrmpADaFLtSzLItiYOODK4/w5JSuFS5fJ90JHDN0
	br5TnW6MiedM4cScHEIDW4SUBrNANIEk0FvW4gXiNkUWy7PKrwDFHjfof8KrzV6qCiSuztkXu5z
	ul7bPCQCrQrKJ1Prt1UhSBRfcwHeQfn5201SmVjDfXRNLAJ7uvuSpLO2SiH8OyfrQ6kr0spYn9+
	xphnRzPaIBYyMJWQNFlG2ni44WIdDk+NP4WTGY
X-Received: by 2002:a17:90b:1843:b0:3b5:dd3e:91a5 with SMTP id 98e67ed59e1d1-3b86f38739emr3599619a91.33.1796835132164;
        Wed, 09 Dec 2026 08:52:12 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8731c83aesm730200a91.4.2026.12.09.08.52.11
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 08:52:12 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67dcb5f084cso1873360d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796835131; x=1797439931; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FVXz/sRHbY5O+I51+yM2n8+821hqvjFxEWfK0haBYxY=;
        b=TJimbtLBZ2952dUkFmltkbBD57ZJdVa14UL85NB6y8V16G0+EyxMrh76lXsEkJf0lq
         3i4XZpYyvOEfw6Y40OgqevHRwpkghS9d0uV9Y8vefMUxHxLb1KXI/p33aZMhEHvBcsku
         Eu5lFE1vL6ESlvFFV4o/8YBEtgdZHTDG80XSY=
X-Forwarded-Encrypted: i=1; AL+hErGWW03KaThvrKVElimxfMZAdYctgGwJyrP3OyLwr+LJwOHe/kjGChB+R5zcq3VJB9XPG7oPLADT3PSoi2s=@vger.kernel.org
X-Received: by 2002:a05:690e:4796:20b0:676:8c05:8426 with SMTP id 956f58d0204a3-6802db68784mr716932d50.130.1796835130722;
        Wed, 09 Dec 2026 08:52:10 -0800 (PST)
X-Received: by 2002:a05:690e:4796:20b0:676:8c05:8426 with SMTP id
 956f58d0204a3-6802db68784mr716913d50.130.1796835130357; Wed, 09 Dec 2026
 08:52:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-4-wafgo01@gmail.com>
In-Reply-To: <20261209080629.24676-4-wafgo01@gmail.com>
From: William Zhang <william.zhang@broadcom.com>
Date: Wed, 9 Dec 2026 08:51:57 -0800
X-Gm-Features: Aa3M54o7lxOQ6t7EtPa3kpD1e5n6t-9d3Sta4-43EJBtHuFWU8cYxzVdTBoSobQ
Message-ID: <CAHi4H7EHJEoXvEALrLZ4u_O8zTR4xXpTD6dDpKmF748qbBGJ3Q@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000b67779066236476f"

--000000000000b67779066236476f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Wadim,
On Wed, Dec 9, 2026 at 12:06=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com> w=
rote:
>
> RT-AX56U is based on BCM6755 from the BCM47622 family.
>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  .../devicetree/bindings/arm/bcm/brcm,bcmbca.yaml          | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b=
/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> index 354bb1420cdd..10635b056610 100644
> --- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> +++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> @@ -98,6 +98,14 @@ properties:
>            - const: brcm,bcm63178
>            - const: brcm,bcmbca
>
> +      - description: BCM6755 based boards
> +        items:
> +          - enum:
> +              - asus,rt-ax56u
> +          - const: brcm,bcm6755
> +          - const: brcm,bcm47622
> +          - const: brcm,bcmbca
> +
Sorry for the late response but 6755 is the same chip family as 47622,
 I suggest we don't create new entry for 6755 separately.
Can we update the existing 47622 entry and would the following work?
          - enum:
              - asus,rt-ax56u
              - brcm,bcm947622
          - enum:
              - brcm,bcm6755
              - brcm,bcm47622
          - const: brcm,bcmbca

>        - description: BCM6756 based boards
>          items:
>            - enum:
> --
> 2.56.1
>

--000000000000b67779066236476f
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
0z2deQbZ6zyMZY+fvqczZoiOO11AdTYRkVkYolsS6p4wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEH
ATAcBgkqhkiG9w0BCQUxDxcNMjYxMjA5MTY1MjExWjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFl
AwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzAL
BglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEASMk3q4kDDo/Oku2e1BZAkr2/6Hsuiah3zmqn
ycAJbN3aT7+D63TM8ethgI1896Zzzb+6mxUBuD+r+FoV2QLcyLiMX5J3zjX7QWiaswlxe0HD525U
vqw67KWzuoR+v8iDvyIeHm7CGVr17F45rpoTW2zg90BDkGU5w0KHYbqJxRLW6+DrG9q7fzTrN+Yl
bUrpw5jSXJXd05UMBuOQIRra2ivE6WLPzXoLnyHuzqwI7qrexXbwRvpRamWjXoA+KJOdN0Bi2mgr
U4whEfsn77NlADmbBthpTPbso9S79Dh71ercFronKnX3r1ZLWiwWnGFnIwmi2Ym2o6hXLS7h+OJg
OA==
--000000000000b67779066236476f--
