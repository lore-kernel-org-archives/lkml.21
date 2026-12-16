Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442895;
	b=weZ7HImChHoCpPEPmDIzEemqsqqhVIC5p2P5Hmvq3ZwwFfF4X+VQ7fpfzy6gJi7woSSx
	 Vogmmrwnrv/+/mObGVSmnPnPkDa5js3erwtwODBti9FyOZOxWa2BC8r+PdYsngmwCXl/a
	 KL5u5Svi/rPexsnxJU76BUaQ/L6uRfrcz25QJTKb8ot00+5L3yFrHjG4c5ZzRIQ2xigMA
	 t/quEeCseol9lIzTMsIVZzykDHWYzBqmIQhtjfBen3/nkpM9MXcDL0U+qFyhrwcvnrVTP
	 duNjvq18YEN4YEyeS6ibXXI3/BYCJQBS7AQKNG+K/4iXx++gg5Gs0aehRSVBB+3aOXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442895;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=xXF91oSW1bGhEEHw0dz5MwSVB5JxlFEm1o1IBuQ+AEE=;
	b=Hm64cyYOZ8xy39PCl5Nutdj+YgKtTAiDGG/Kvss2VKddYat6E9r0lP5Q1WIoUZlfD4yq
	 SAdNDti6mKs+ZaKhVQygQKukT2N/VQZ9r4To/mVQ7RgsjUhk9r3Ie6P98vXOI9sHt5AQR
	 jVpFGfw8j2woGbjEe0/HdWm8EwR5dzXjy944GFkE0FXfcguiXyHWBtDQEjdae+jzLMGU+
	 5rZVcr80Wfy+O9Ge+zhGfkO2zMlz3kd+P7BftjcR08V8yUYdQ+z3XtCgv4N02fGHRfH0j
	 VjNzJBxmGeEtr6WisbeshMk782QHtkRhl6NLn6pRPRGCD3TMfS9iKydQ11eb4YCQyRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CzAZ9E0v;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3D0606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA3D0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CzAZ9E0v
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3454019eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:41:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442894; x=1798047694;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xXF91oSW1bGhEEHw0dz5MwSVB5JxlFEm1o1IBuQ+AEE=;
        b=OpV+e4/k4D9wBqgDYwYGeKBgnsBvsRJMZUpGjLiif4jpUsSEP8FPqm2SEHYZkTKfOQ
         vR5xUpP565PXO3V9q161AthbYs0plGS8ujEpJj8iubrXW1oEK50TPfnZ9n/DB39Dc/Up
         p1nCXJe9YxTMCju++HuhXm+puDbD2mYjEnoBLohTSWdG/855m7vRjybMIF91k1vIGTVA
         XbOMyg4SRprk35HYA26Z3zKpwvpX1oe5u4DElvqBu2VHFSjFlQSZPdwoYLgne+5IqpCT
         HEzApNXFP4+wWI24twUNzzqwOdHvHZuaIEDwAX3r0aMgJD2LqXdpMZAt4G1JNlkNrQim
         mefg==
X-Forwarded-Encrypted: i=1; AL+hErGiXmaSJ/lNvJrS4mqrP502SQvckgPvSDDW7eCkwZPGNmNk3Bh6lIcfgmNZdc/BnoTZ1cUU73E5mnQl5Os=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEFJ46mFHP5cfNuN5+pjY37PrRtwuyLvjFsmWLWhjKMXf6+aud
	y+YLvViUja/Wepx/tyiUD4lxl12g/kFLjRI1DRU1JmHZHuZ6ktd8u/qVW4/psiUfXTwL7FO0XPD
	TaTlaBn2wxw1WtivJQZMxIlPgrzbdxfxtCQ0avWabEjl1RmYCFxHEx1MooiqqZj3wjlZBKJtOUD
	n0VoCk81A7zVDB7UbrgKw5e62DGWAFUR9ZkgtfV90u3Xtm9BWaWoI4lApI64BFvV5dobxtjgrFT
	9HIMAZObnJlj8I5ZO2C
X-Gm-Gg: AZFdTZe79Daginoh4HkZJGPPqya2kafIzWFAdsbWrwjAEzmojhTJalyHt20JttCDuG3
	8ecvtLYo5Nzg3FK1o/1m0OhwFopUR71S361Gz/58OIlzhvWumtJEku7lTzkHpuV40ZQDZwBkEP/
	ZvAvy83FWwx3H4H4CUOdzBa+JelMf338PP1jnL8HuDzjL+QpMEYrVojFIcaPK1sJRX4UQEd/I0n
	5kfBQXQl2G2xM90f0fH6x6YjkUl8LpryQRXmZOUAdk7imNdop5JkB4HJJj2xXP/mnKyj/K3dKtD
	pf7qzGqUqvQcC1I8w4xPIZuS0zy99IeExslzlvFAQG3TD+kpD5/vfqXJeIUhqt9tmlEz5Y7fZUR
	8vbAf9h+CN0woiIvzTtk93HqBnoiVvfVFVNPWANY+rc5gD4tQT01g9cTXBzjOaCY2hJ2x2VSzdV
	2+xBe/PR0ygL1ccLLnMmN2nKhb50W3nl4PBMmiqpJAzYIh
X-Received: by 2002:a05:7300:2201:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38a542fb013mr5307523eec.20.1797442893730;
        Wed, 16 Dec 2026 09:41:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a4164adb7sm603090eec.2.2026.12.16.09.41.33
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 09:41:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67bda487981so2289633d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797442892; x=1798047692; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xXF91oSW1bGhEEHw0dz5MwSVB5JxlFEm1o1IBuQ+AEE=;
        b=CzAZ9E0vIeTUlUcy0OIiakNQY806dy4ytoMXjUZOw+BJnQt353fxTH1E+OX9ikNx0l
         jqKcRJ8wtSYqn/3yUkdGoSJtI3xOV2RKUu9hClVbrKNdhiMgsydj7snZxDAV/Hpc9YnJ
         Llgz6x5ES1f3QJSO0NKkPGqWJV1SSCbxOYwoc=
X-Forwarded-Encrypted: i=1; AL+hErGKlSlQP0/eLEZ+QAkS7a7O07Ju9gEHsb4ncnT6QtrKRqOh3aUj8VEmUtlQVbGYJ72DJ6Ous7cwXR51zMo=@vger.kernel.org
X-Received: by 2002:a05:690e:11c1:b0:67d:ba83:cd1f with SMTP id 956f58d0204a3-680a3df014dmr1049647d50.1.1797442892418;
        Wed, 16 Dec 2026 09:41:32 -0800 (PST)
X-Received: by 2002:a05:690e:11c1:b0:67d:ba83:cd1f with SMTP id
 956f58d0204a3-680a3df014dmr1049634d50.1.1797442891859; Wed, 16 Dec 2026
 09:41:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224738.191955-1-wafgo01@gmail.com> <20261215224738.191955-2-wafgo01@gmail.com>
In-Reply-To: <20261215224738.191955-2-wafgo01@gmail.com>
From: William Zhang <william.zhang@broadcom.com>
Date: Wed, 16 Dec 2026 09:41:19 -0800
X-Gm-Features: Aa3M54qWz_pvdLhdGgsvUi5GMVQyhaQ_1TL_PIHA68KF4bd5EFQiTu7SEMCgjD8
Message-ID: <CAHi4H7HzcxveQGYGTOF7z561nq=9zFpHuok_uXNU=bRks-F+ng@mail.gmail.com>
Subject: Re: [PATCH v5 1/3] dt-bindings: arm: bcmbca: Add BCM6755 and ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
	Scott Branden <scott.branden@broadcom.com>, Russell King <linux@armlinux.org.uk>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000021ad760662c3c9d8"

--00000000000021ad760662c3c9d8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:47=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> w=
rote:
>
> BCM6755 is a SoC of the BCM47622 family. Add an own entry for BCM6755
> based boards, like for the other BCMBCA SoCs, and add the ASUS RT-AX56U
> to it.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b=
/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> index 354bb1420cdd..54f248a5e845 100644
> --- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> +++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> @@ -98,6 +98,13 @@ properties:
>            - const: brcm,bcm63178
>            - const: brcm,bcmbca
>
> +      - description: BCM6755 based boards
> +        items:
> +          - enum:
> +              - asus,rt-ax56u
> +          - const: brcm,bcm6755
> +          - const: brcm,bcmbca
> +
>        - description: BCM6756 based boards
>          items:
>            - enum:
> --
> 2.56.1
>
Acked-by: William Zhang <william.zhang@broadcom.com>

--00000000000021ad760662c3c9d8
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
g8wkewW/iccvAjhQgoP+o2UQ+rdjCjJC1Z9uAoIDNacwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEH
ATAcBgkqhkiG9w0BCQUxDxcNMjYxMjE2MTc0MTMyWjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFl
AwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzAL
BglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEAfU9OChdGex9APvJ2fEuGvcpbytx6rZxjDRfD
bTBndBKnHLmVtd4H7+8eMV9HQHLGsG01CzjhfuqNHWEoZ3fZX0ZOUByGBHvB3tJ9EWagjqkM0HLU
+a6AQuMpPBEcNBz9pB0rTOYvwNwanwfXv46ULYsanFrultPeyxV58zRNeMOZZXZ4Gb+rUHuf7Pgc
2YGFUT8GrC9ryZM+pwjoVmvAL5Uq9XTvrHo/xVJcDYsISCfaN8YvUBx0G0w5yoRsgK7e8j5/J7bq
u/zeOvylKz2OYttgh++AzGO/ICbe7ZZczqsWXZS6qdmKJH7yUDMGHBBt6CORLK1C3/ri19ZNswko
wQ==
--00000000000021ad760662c3c9d8--
