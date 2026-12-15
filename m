Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297689;
	b=EqJdTivhiAlpr0jjff0yTn1/7SN7qUKDGUOe1AO6KDsPjbBUjMZOlERgOUlHGk51mYSG
	 8DPmPf3a0UgqotY8Reetr7RaclB3sxgrRdjxZQuZg6d4RCgbc3HTAiT6116TmxyESUhrQ
	 ilFNMgWhzcnkPXD3fiAbM5hT2o320EJgLUv3SiS9f2mq7bsmrL7aLRFO/laWg5khd3U5D
	 TEVPv/HwliUkpOoLLHaClri/ul70VDHIhdbSOLLl6AjtpBI9RAhi+5gfJ+lyLvnW71YYt
	 OEYCiReGmqIZrho+KwoTn+/FuXTHOYzeG6QvpZJzFSs2/aY+5M2G5nbg9TDBAyyP5nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297689;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=yOlhfdh3/sRwJwT2+nXlPxsosU+EX5hXsX8KhZjwaW0=;
	b=XneNTgELmdilIgWtdtbC6CyixINz8rELpvbWk6yFV08yon7NnMeVn1XqC2rnBhGyAg3q
	 ftIP5FYLLZJYnCx0dkuJMzAm7xrclrJvE7HS+IMcz5kJDB7dIPwTHWvOVPy9qjIsF0Dsd
	 gJEsLRIhSkAjvQWQBsQds9TDlZ1L8JoWLt/uper6Spoy3WIEbwElZSbpOKBL1y7ZAi0GG
	 m1Xb3Cc1XUMuMZso1Osn0Z1VTwI61JVNAB03aT4IqomSwcFFe++9xWbXHwp3yxN2ze6RA
	 fqlueLyd5mdJK2s7Lr77FEDk4vo/XJC4z9vMmIWjKa2XMgxtLvmFx7ZTjywBojAIaWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F8aptgkR;
	arc=none smtp.remote-ip=209.85.128.227
Received: from mail-yw1-f227.google.com (mail-yw1-f227.google.com [209.85.128.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727AD606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F8aptgkR
Received: by mail-yw1-f227.google.com with SMTP id 00721157ae682-8b7a47e4595so2754797b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:21:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297688; x=1797902488;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yOlhfdh3/sRwJwT2+nXlPxsosU+EX5hXsX8KhZjwaW0=;
        b=cwx0W5AXhp4z7+A+51Y9nDOnJRsZyWhejmDodoepNQZyG0h5bfxA3JHu83wpCgettL
         jpocgxXJ+qiTK0WWISPCjkf91emC0EAsRmK3D44NNGAo8JJUAqvgjKsNvut4x+b5lkHl
         6PZJ0wHl8gG4VlidxGCweSV6f2nmpGZnX+8h+XpDs7SSAteBWLJ6QM5D3s/+TxADRIB8
         Ldy1nYX3IxGvy2CIpQ/1ERh+byiTpLONAqFw85p7JSuQvCShTtMP+hctGGlH8jg6dwl/
         T+0jiqfG4OWlydEyub2fzq8yQ1L4bh+iSdCAN96LmmsjSOF9+R2QWWXqybxevi46+z/4
         eW5Q==
X-Forwarded-Encrypted: i=1; AL+hErEhPXSgazOXOr3bDExM4wkMlUu51OUaIhzWJRbctVdKQTBzUiLLSvA8C8ZnDYr8IEbgipGH6o6/tuEG39U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwneXJ+WMgptEhUc+YgCnqLnQS4F9MxrHHiZ92Ho7M6S0RczGY
	WNFqD4TLDiotgpBZLP7tvtffOmSZhkmyWgBGl1I3lN65vz6U2q5agTntHk7nHXJ+j6REtTMIZhY
	u6CRHTnxh/1+Z9Bjr8NRA4MkNjQ4aGXlhwKDRIDBnn61pFP3hlPpAzi9ovpsabLIdbXSwsW6UOV
	udgmzStoUe5rc80Co+lwNq23nHCJN1KvODC2puYz4nVJcXcu4xp3OlFMNdph/torX7ERu0TVBeZ
	1AV/Tf+vlHBJBfstPLs
X-Gm-Gg: AZFdTZfMi6NWqDqQI8ISKsimTHy9/cnjc4B6ou5qe87J7rfvkUbuVTFrznEfyiEof7P
	YrU4CApVKdfJ4s3bbPeQmHoo9MhfB+wc2YySLw75cROKDqMPgLUGdidsrwDQWl64q2Fa25nbVHU
	vjY5/ImfeSDOEUrOQJN9B0ECNsgylyHy+5Rera+XmISLlSfEEeN7M7TPUMVB5wvHgqX8u+F4H0y
	EIp/UGrV7a21d1PwUhEcnlWZKtOXroS0NDIvLONjNtU+hlhE2XKsuOohWuwQs3wKRVc2ifizwJO
	AXvYu3rDCCQTwSLmstLY4EUeCCAlQAv0/MBDcyfjkOn8k9H+HJCWswKPWNfipTuotQcskmolxqm
	HoRUnVG/DqDrDTbZCyjcNmsjRjvN1ZtaageDKDqPOB3A47cN8hj5OIlLLq2qfpu7iCrEDgUo/FT
	moyfP2dPOgPjN5ytDObmAEfVu3WqtRfThfuTxB
X-Received: by 2002:a05:690c:3801:b0:8b4:cc06:286b with SMTP id 00721157ae682-8b7a56835b1mr3964437b3.21.1797297688258;
        Mon, 14 Dec 2026 17:21:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-68095383f7dsm9533d50.32.2026.12.14.17.21.28
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 17:21:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b0e878f574so3787727b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797297687; x=1797902487; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yOlhfdh3/sRwJwT2+nXlPxsosU+EX5hXsX8KhZjwaW0=;
        b=F8aptgkRf4k9j26jn5NsD+0AGRM2fJfiQMQtACVnLgLQuEP1154+xLoxQV9nPApBR8
         yfFj5pPH0AYYRYSoQbRZheKr3nR/7z0xaIAz3Yaox6mRmxQ0dGZZSkUNxdGIweKNo2fg
         8n4CApZnvkH90Mqsz19BHpljm4Vw3P2hnQvjg=
X-Forwarded-Encrypted: i=1; AL+hErH8BjVedW5VQJZpLngZ46yZzFqO74dmeQv7qpZC8no6AwJiaCUpyq01g8DRngPLSfPuQTbSOnCOfE7EcLM=@vger.kernel.org
X-Received: by 2002:a05:690c:2902:b0:873:5c6b:a321 with SMTP id 00721157ae682-8b7a55bc9a8mr3629577b3.27.1797297687491;
        Mon, 14 Dec 2026 17:21:27 -0800 (PST)
X-Received: by 2002:a05:690c:2902:b0:873:5c6b:a321 with SMTP id
 00721157ae682-8b7a55bc9a8mr3629467b3.27.1797297686994; Mon, 14 Dec 2026
 17:21:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212125311.1494299-1-wafgo01@gmail.com> <20261212125311.1494299-2-wafgo01@gmail.com>
 <CAHi4H7EJZNmOBiarYob-SOLFvT96ZWrC5BYO2p_rkyQBAQ4RVQ@mail.gmail.com>
 <20261214-prophetic-debonair-ladybug-5f5282@quoll> <20261214125309.3215135-1-wafgo01@gmail.com>
In-Reply-To: <20261214125309.3215135-1-wafgo01@gmail.com>
From: William Zhang <william.zhang@broadcom.com>
Date: Mon, 14 Dec 2026 17:21:16 -0800
X-Gm-Features: Aa3M54pFAA53KBzCWV08yYJmL_evkJJz9qtalSTjh1lphQuX0HY_zHoFhiX0r_E
Message-ID: <CAHi4H7E7mrhaTwvOh3x0Y-By5Qh8Ak7havM2xyi5-XCr88xA-A@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000003e49ad0662a1fa1b"

--0000000000003e49ad0662a1fa1b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:53=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com> w=
rote:
>
> Hi Krzysztof,
>
> On Mon, Dec 14, 2026 at 11:37:31AM +0100, Krzysztof Kozlowski wrote:
> > Sorry, but commit is obviously wrong, so care to provide some details
> > why do you think otherwise?
> > Since when SoC part of a board compatibles is an enum?
>
> Yes, you're right. I took it from the v3 review and didn't notice that
> it allows wrong pairs like bcm947622 + bcm6755. That's also why the
> commit msg doesn't explain it.
>
> v5 goes back to an own "BCM6755 based boards" entry with
> const brcm,bcm6755, the BCM47622 entry stays as it is.
>
> Wadim

The reason I suggested the enum is to avoid adding an extra entry for
a variant from the same chip family. There can be many variants per
chip family. I don't think it is a good idea to create and duplicate
many properties for each chip variant.

Understand it may result in invalid combinations, but  it will be
obvious mistake.   To enforce the valid combination,  can we do
something like this?   Or any other better idea?

- description: BCM47622 based boards
        oneOf:
          - items:
              - enum:
                  - asus,rt-ax56u
              - const: brcm,bcm6755
              - const: brcm,bcmbca
          - items:
              - enum:
                  - brcm,bcm947622
              - const: brcm,bcm47622
              - const: brcm,bcmbca

--0000000000003e49ad0662a1fa1b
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
kBVNm9UOVWsuT+E4Itp4niRqLkUcnxh2rMyPsKcqinQwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEH
ATAcBgkqhkiG9w0BCQUxDxcNMjYxMjE1MDEyMTI3WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFl
AwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzAL
BglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEAP4JmlQdHbFGcDn/Yd9ibh7qgyX7BGAjMfQuO
ACwKSXnot88/fog6iq9CGLmAZUaUqTvXiBdQYQvoA4LwjN/+o7nNwBSZLEyutvUorvCGfynPu7Ph
ltNCdwgcxCOQcu4tbgvgkZ8n43QdbP34cn2JR3poLNGMulBMoxl6q19V9uAa+HVI8zmXkaSM9DHX
KT1gANqRCosc4EVW2CjvtZcFFBxgO+NVxDq4lkU55sB8EaF1lzzWlZvjembGXR+Eo9EvtiCJbgH7
P/tm19+MZ0En4pLa8e4Na+3ig6GdMgmVwF8L6eBKf9FdTcpJAD6Bw6NpnCpnVf5V/EnhP8j7xmx/
og==
--0000000000003e49ad0662a1fa1b--
