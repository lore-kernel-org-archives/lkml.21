Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355408;
	b=qM1HJYPePlyT+rd/5QZsGL3w1GruUg29CWBsls7u/rJotXLMC2issUjX7dJYhkj30o4F
	 w6yII/ulNGQnx3TRQk171ifBpbTbI++FGkbLFOyM65Fqp9glMifp75oCogB29cLVPCsLW
	 UIsgje92mMCPLdKCFrHC8/z2bwEyLt7JXnGEJbrr3EVKqk+g6sFJY5spmV03d4+Nnga2D
	 qhAeNQoAoh5my7ji3FGX7iZeTlQjc5MRRqgPyjwEyDaaPx+l/N8e6cj400T5lBPMNYX8V
	 55JZNAmk01WQKAtwwGQB+FE7fP+0sGgAI+rAbQzQrF2dAuDHxD6eemDNVMhWj6AKn8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355408;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=6z8W06mQqVy2AgthIH8848+xB3AcitIhmlsgpxJpVKw=;
	b=1jpt2Ufw0VyE00mRl2mDuT6sl3+fhHsJ2Er8OVG61fY1tfTbKMD4S9+Zz3egrImlPLzy
	 KfCwu4cUJFeDLOiebZsoVfeDLEi7D8ttuGnsJxwECWyCtcq8PDGUIVd9h+uas/OOTA7H6
	 BoVc9jYqztZafKHLaacOf2D1H6rr3KE1xfiiSfr7f54u+Ez439c8BX3pfLZwP+HBJSlpy
	 NVrJFJvQrp8aEqqD3c5hLN2tfphHJzkGvK5qpZXJI7lHfb+adGhAK8MuRlIWEayEra7Vf
	 o4O4LhT4xOJTyVrRf4fIwhZpYVlDI0EcxWAVqY5rqrvNfifw5cjky8wlpwEyUBhZM+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BZBqA3MV;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8602F606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8602F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BZBqA3MV
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso590644a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:23:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355407; x=1797960207;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6z8W06mQqVy2AgthIH8848+xB3AcitIhmlsgpxJpVKw=;
        b=ucGnFYCKjzn+vvr3RCrznkT7vduilpPWcKYNnmg6wNr0O0WqEZQYHMOHRjm/aVB2yP
         RwfYBG5kK4JtMfGUT2+KjjgxpvGN3+wSe13bvSURdirHS6XRVA8jh2byfcN7hEiHAWcn
         dkEJTqqSa9vIBRJCkd1RW/68SzlP5YUP91Hmwf1NcKGobKFUUeihLUxYlSAWIU3/Lqg5
         BJ/rTc4UkYtWeQWlFkjQnn5lGhxnoNr0bNYoggNgQj+AUG+X7gfeqTJnlE3UxrVIOa6z
         0+o7E04D2XNW0lRbZXciZ4xQamw+On0JNz1Z8WOxVWuZaavoZotlysqtiDuBNtDkmJnq
         4SrQ==
X-Forwarded-Encrypted: i=1; AL+hErEXcq9eCed3TgkbvOxORHdoapZruAeFDVbc/yNxw9g7lSoHJkdpzRxz/8DUto38R6W32le3ZgQPV1ztAZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uELSHTtgqgNy+ifMe+4VUZwnajS9DvwntZiWWaZvhm2fZ5yR8U0
	FuRrd0nQWqlPTqLg+pyUiP1J+PpZamtYDhuHxvBKnGonuQjTmn9+j3DP0NnlfSNiaIXQO8u+aze
	mvS3Enq3Tou0feseK74Exo5E6N5eZmgAP53A0QLD4u8qCibhbzeagnu+iPMxBEXO6csGHryckG3
	iEndTPwuK3mKkUK1WM5GkcYqa/fa07LGTuIzZKHaRHXAuT8aW2/FsQli0g4lDEQIqMHGMmlksdd
	YrancMS72D9+f4ZAkH/
X-Gm-Gg: AZFdTZf36WejK6aCs5T9l3JwSx2CUAAUkSTbv55pPwxNmy+Ev3iTMl1zzx46GDFUo+r
	k0/ZSIE9hPJ52GcMTub/dP2usmysL0f/2WEbbqLc0RZlFlPVncI+cHcPAkgUPnA19iUYOGmYI7K
	VkInum5reLcGIGtuJ9oSpZ1mdcDEScAySgFafCYFewerbV1tyqBAfatUyTFY4f0992RlNpup8iR
	1U77UtB6HbKuqmgH2hE7xvSUkwzF4suXWlsyQeqh9aEKAbME3SjLFMWsd28Z1ryT08TcNR0sW9W
	ZbbU6h1VhKnwp6S+tmaF2/uTrbVHYTvQIaEeMDSUCMumu7JKJUWHkNAlY4IE40iZIH+uHLUWbDI
	Wx2uL1amxsUvFc6VDLBzAGeUc7VzLkgWbZggF1K1d1qe4L9sv5q6w8RasgsQCJmvrhUiVSKA=
X-Received: by 2002:a17:90b:4d86:b0:3ac:7116:434a with SMTP id 98e67ed59e1d1-3b945ee4509mr232608a91.15.1797355406631;
        Tue, 15 Dec 2026 09:23:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b945808d57sm47602a91.0.2026.12.15.09.23.26
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:23:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67c58f18a42so1710505d50.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797355405; x=1797960205; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6z8W06mQqVy2AgthIH8848+xB3AcitIhmlsgpxJpVKw=;
        b=BZBqA3MVGuLTLZd3Mf9BsaKYik/GvxbRTIFmdt79yy3b1Oe9B+gcLmgpVg5DMBMVPP
         DzOMTt6t1brcZxMoriDNx4OUfHX3I8k8Sbt3orsUHdhffy/9onYPxK6hRmrBpskBUCr0
         nYZf0sQzs0DP7XzEKlUYuurL6MsoNAAr0YzT0=
X-Forwarded-Encrypted: i=1; AL+hErE7wbAbaGUGlbN90TqRhoInSSbuqNlyqb5B+RvnMyHkfIniYUgdM1esViNIW4hPcl9dStDIciJhqZu6Jqo=@vger.kernel.org
X-Received: by 2002:a05:690e:4881:10b0:67e:63cf:63d5 with SMTP id 956f58d0204a3-68067e3ec04mr2447575d50.94.1797355405302;
        Tue, 15 Dec 2026 09:23:25 -0800 (PST)
X-Received: by 2002:a05:690e:4881:10b0:67e:63cf:63d5 with SMTP id
 956f58d0204a3-68067e3ec04mr2447566d50.94.1797355404929; Tue, 15 Dec 2026
 09:23:24 -0800 (PST)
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
 <CAHi4H7E7mrhaTwvOh3x0Y-By5Qh8Ak7havM2xyi5-XCr88xA-A@mail.gmail.com> <20261215090233.3679843-1-wafgo01@gmail.com>
In-Reply-To: <20261215090233.3679843-1-wafgo01@gmail.com>
From: William Zhang <william.zhang@broadcom.com>
Date: Tue, 15 Dec 2026 09:23:12 -0800
X-Gm-Features: Aa3M54raDGkGt8hcUlkISYawtMoyThTkMCbSJDmsJEYt5NAoS3Hj9IgqVbMcIAg
Message-ID: <CAHi4H7GLaAaY1H-Tt_D48hZqeyhwuF4akAZvP_pMBSnJ+xKPYw@mail.gmail.com>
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
	boundary="0000000000007ea9ab0662af6ada"

--0000000000007ea9ab0662af6ada
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 1:02=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com> w=
rote:
>
> Hi William,
>
> On Mon, Dec 14, 2026 at 05:21:16PM -0800, William Zhang wrote:
> > The reason I suggested the enum is to avoid adding an extra entry for
> > a variant from the same chip family. There can be many variants per
> > chip family. I don't think it is a good idea to create and duplicate
> > many properties for each chip variant.
> >
> > Understand it may result in invalid combinations, but  it will be
> > obvious mistake.   To enforce the valid combination,  can we do
> > something like this?   Or any other better idea?
>
> Your oneOf works, but for the schema it is the same as two entries,
> only the description is shared.
Right but they are within the same chip family that is under the same
description.

>
> The file already has a pattern for a chip variant: the BCM4906 boards
> use "brcm,bcm4906", "brcm,bcm4908". For the RT-AX56U this would be:
That's the only exception. I am not sure how this got in.  Maybe I
missed that patch email or maybe it was before I was on the email list
But we want to prevent this to happen again.

>
>         compatible =3D "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcm47622",
>                      "brcm,bcmbca";
>
>       - description: BCM6755 based boards
>         items:
>           - enum:
>               - asus,rt-ax56u
>           - const: brcm,bcm6755
>           - const: brcm,bcm47622
>           - const: brcm,bcmbca
>
> This shows that the BCM6755 is a BCM47622 family chip and does not
> allow wrong pairs. It is still one entry per variant, but each one is
> small.
I don't think we want to have 4 element compat list where we have two
SoC names in the list.
I would rather we remove brcm,bcm47622 and make the 6755 a separate
description if we don't want to use oneOf under the same description.

>
> Krzysztof, would this be ok for you? Then I will use it in v5.
>
> Wadim

--0000000000007ea9ab0662af6ada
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
02oL6qff9jGgsmCQKOE8vJ8R5XpDiO4UL6N7V1wD6h0wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEH
ATAcBgkqhkiG9w0BCQUxDxcNMjYxMjE1MTcyMzI1WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFl
AwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzAL
BglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEATPtAh81njBVqbxbRhoBjUfiCksiAHBpqE9D+
7+3Ki6PlxXqXQbW5tCqQrcK6F6UrtVTKAQExUwJKDkTkmtLY5UneRGGYFmLH0QiovO0J+2M2TUZl
jwHUuqYCvD1qVngL5fdpXh25cGeX388ADrjgBs4OFJWoc/7C9NdBbBqwm1GefWbzkK/m8zFyzPH0
+J+fImPC1ymFAl1Ywm/ki31BfLQesZ+ykXBUeVfy5g7q86BNY/SOMmFAH2ECEaOKcXFjUo9kx3Tr
lIeIbivMmDN3Xk/q+hdghYJDOWnDn9wCUHDbsXzo4dEhQ7yimRSCpe4nGu15AlIg1mYVfBvdMGok
ng==
--0000000000007ea9ab0662af6ada--
