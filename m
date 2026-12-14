Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275719;
	b=nqsBi5lsv4nj3HCJuK+XwvZXkN5zGX8IdZ9rQvQWtU8mJ4gDB9maQ8Df/kRedxopht4f
	 wxjI1i5AUvLjkQz2qWikMVI8w5pbfDuGUcCmAbSkBFlIV9TUzHVKldRd+UgnQ/oKur2Bi
	 MzysJ4iwMFnWnzOyEoeKp9a4W9qRgAzoG8FJSBrMNocQKlb7Iq+NiCKX7vFtCgyFCaKJa
	 7uLicmlob2QywFHU6JKGro7CIhULRdnEhEUy8ECnJZohn8XmjBKw8TqH42leX0j+vhu+S
	 yw5ROuOxf6ATje0kmfupBlze6OctekbEu3DtGhLFkNSXz96jQNrell1b9AT1UceOKqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275719;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=Lr2qBMbfA9goSzlznu3o7+JshGsdwmcEwbHLAWn22qs=;
	b=q3r3eEW/sNV5NYNpF8JTA2fAF7SVejr8F9hEFUfjXZWh0sDHzNm0IqoL7V8C+f91n+1S
	 3zZZgQnQcN015Vm365l2lU8da/Cr/m2c+M0S9qRt4q+CJOwYUOI3EV7FtSFMYzVWn5S8U
	 S2EdzS/rRcTwlPdkbrmhRT4Xs6ln+4eNUendLu/OsJ1WFvPqMjwJunZz1Kdl1SsKrXWzD
	 xBe6rk2fvHU1pKj1R75HiPu5LUj2ztFJMEHVZ3DSPuqnLDzgt2xe3oenwqGJbM6Z0d4Jm
	 hbt4l+9BZ6Aso0h7/OGmhTqoRFJ9ETTRhao0MQL3DQeDEhdzNhW02eX1SwZUNsOK/8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S06FjZNY;
	arc=none smtp.remote-ip=209.85.128.228
Received: from mail-yw1-f228.google.com (mail-yw1-f228.google.com [209.85.128.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAC8606A6AF
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AAC8606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S06FjZNY
Received: by mail-yw1-f228.google.com with SMTP id 00721157ae682-8b7a47e4595so1376407b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:15:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275718; x=1797880518;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lr2qBMbfA9goSzlznu3o7+JshGsdwmcEwbHLAWn22qs=;
        b=WGpCseRCNdpcJjrjmz1GNSKL36z7rwyXQA79TGboyozDsMoiJ9OWLJSSFaqglUscwz
         0d23oj/EqkGWF1e76SZwzWd+EuyjoBzKZZBC7TaB+KdQFZwODvL7VsxMRT3XnzS/zjxm
         wofKykbqbjWtAxrLg+zKeuDKWbgt87q4HTeo2Tin40mjIBn9YoU1ckGvPjxC78xlOwND
         Fag3GunnrolYNIbsIfc6VBlpwEpeUfG3cv/Ufn7HpP7m3MW4cJQUqDFBmm0wZsWhBaKw
         WDy1G2LOllAABN9Kn59sfPJiq22TZUo2d2cq1poHFyUGJG0zgoYJ735u2/LHMwWpXjYT
         kALA==
X-Forwarded-Encrypted: i=1; AL+hErFYpV0udO0C0lROPwfrSKQRFrJLTwmlNbV8Jz0uc3TXwXpwkV4lHaRmQ3GwgBVCL+I798TzCnE2Annoy6I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj5U82wEuv/nv5XZZM6QhGtrd39DL7HtzvIUG988dlMLTgMI6o
	vTJJ+kpvUobDDAVhSIRz3CC1k5zCQrMMJkT8JT8h4RGIZ6KRJFfhKf9a88W9ysukY75fYQpe0VE
	ISSV/VORYqG5BtyixHXYJKWPLHsvLsOxWXwbk1F6teX6aoLqtND59w1U56FmQ/HE6qWk8ncPuz7
	ysr5DsgGplHBAh2To4kdHlsORTTtx1ZbJMy/AyqWdFjUMQDKD9BYJ8M7rVqHz1FxebJpDzHonw2
	JalcFOTmDqL3Bnct39RvOElW6Sl
X-Gm-Gg: AZFdTZfMy5OpZPFdEGsqHPfut0SHCOv35PchZxvNgL5u0rhYHYg+Ra5l2PVsSkT2+aE
	6AeRGFNX3b8RufezcqSZtxrCoX0MJB43ZMQrZtq2mzcSf0J6DkDpiNUnncSBvmcBRJWvmTBF5JX
	nkDHumk6cLFmCW4j7XqFN2BdohOqo3NRs1B4rDDPGb/J/6x2BlZMhGoQjs9bfJopyWcAmlMJjIj
	6P1LYUqGahIHDOWoS9PI1fD87//QBLrLr4vV/RQUZjPgF0zAPJDzy5ZTpIvMZvKGut8QouoUKi3
	xbqYY/nZ43mTKdw7K+/VYP8sf04SXpbWGDJbOjnJv2ZetLlAPpLfKoLdlb3SYqcQaNiuQa/Fh0T
	pEyxFaLdkkr4Wekt61gGTnxVn6po1hRhM7fI5w9vmMAJySWSLAQcVhP93zU2CDhMP+tUP
X-Received: by 2002:a05:690c:a86:b0:8b0:e13c:2852 with SMTP id 00721157ae682-8b7a0ba6b05mr4375877b3.7.1797275717935;
        Mon, 14 Dec 2026 11:15:17 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b77b7e9c49sm713267b3.25.2026.12.14.11.15.17
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:15:17 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a16cc41974so130192241.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797275717; x=1797880517; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lr2qBMbfA9goSzlznu3o7+JshGsdwmcEwbHLAWn22qs=;
        b=S06FjZNYXnQNq+ZKlsHdWUc1TrORFkeHhqTytMyEVC3mjvmye/dw7olfApY6xDWtOu
         zMtiBQ19+ZOzgBDuNmVm2fdZacqIpJuV0jH2h9dcO+jfooh6A9cIZR1ipbjC5InN2QF8
         YEevEZ9Y5QhxQ5MAT2kkAk/0cvbId49ta7tz8=
X-Forwarded-Encrypted: i=1; AL+hErHDGu8G5pp9u8TSI4UEXoMA5HzUqW3hedJE4mwH4SGdI/rjc0j2xe3mhmjPhqXDDQnddGzdf3+8fnlwUaU=@vger.kernel.org
X-Received: by 2002:a05:6102:4423:b0:7c4:613b:2e22 with SMTP id ada2fe7eead31-7dbbd3ffa31mr1514137.10.1797275717462;
        Mon, 14 Dec 2026 11:15:17 -0800 (PST)
X-Received: by 2002:a05:6102:4423:b0:7c4:613b:2e22 with SMTP id
 ada2fe7eead31-7dbbd3ffa31mr1503137.10.1797275717040; Mon, 14 Dec 2026
 11:15:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
 <43522704-a79e-42f4-a77f-f018bdbd8152@app.fastmail.com> <ax79TPglCJCb-l2_@willie-the-truck>
In-Reply-To: <ax79TPglCJCb-l2_@willie-the-truck>
From: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
Date: Mon, 14 Dec 2026 11:14:50 -0800
X-Gm-Features: Aa3M54rp-Fz2t8lMCwGUVJ8xDmKT4pYPJeOU2EhyBD39Y91Q1AcFqfNGyIOgWN8
Message-ID: <CACKNADXDs2qCVdfD0EOYM_taWREiGw54fHQQq__eCEFFMOXBQA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] vmw_balloon: Add arm64 support
To: Will Deacon <will@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Cyprien Laplace <cyprien.laplace@broadcom.com>, 
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Mark Rutland <mark.rutland@arm.com>, 
	linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000b7fab706629cdcf2"

--000000000000b7fab706629cdcf2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 12:17=E2=80=AFPM Will Deacon <will@kernel.org> wrot=
e:
>
> Completely agreed. There's no need for us to bend over to a broken
> interface for new functionality, so please fix your hypervisor if you
> want this to work.

Hi Arnd, Will,

Thanks for reviewing the series. Before we change the hypervisor,
would it address your concern if the hypervisor implemented the SMCCC
vendor hypervisor UID call returning a VMware UUID, and the driver
checked it with arm_smccc_hypervisor_has_uuid() before using the
existing HVC #0x86 interface?

Thanks,
Jerrin

--000000000000b7fab706629cdcf2
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
tJVewHuOmXgWQxNWV7Oiszu1d9xAcqyj65s1PrEIIaHnxEM3eTK+teecLEy8QymZjjDTrCHg4x36
2AczdlQAIiq5TSAucGja5VP8g1zTnfL/RAxEZvLS471GABptArolXY2hMVHdVEYcTduZlu8aHARc
phXveOB5/l3bPqpMVf2aFalv4ab733Aw6cPuQkbtwpMFifp9Y3s/0HGBfADomK4OeDTDJfuvCp8g
a907E48SjOJBGkh6c6B3ace2XH+CyB7+WBsoK6hsrV5twAXSe7frgP4lN/4Cm2isQl3D7vXM3PBQ
ddI2aZzmewTfbgZptt4KCUhZh+t7FGB6ZKppQ++Rx0zsGN1s71MtjJnhXvJyPs9UyL1n7KQPTEX/
07kwIwdMjxC/hpbZmVq0mVccpMy7FYlTuiwFD+TEnhmxGDTVTJ267fcfrySVBHioA7vugeXaX3yL
SqGQdCWnsz5LyCxWvcfI7zjiXJLwefechLp0LWEBIH5+0fJPB1lfiy1DUutGDJTh9WZHeXfVVFsf
rSQ3y0VaTqBESMjYsJnFFYQJ9tZJScBluOYacW6gqPGC6EU+bNYC1wpngwVayaQQMIIGqzCCBJOg
AwIBAgIMPhWz7TvgaemfZoJJMA0GCSqGSIb3DQEBCwUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQK
ExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAy
MDIzMB4XDTI1MDcyOTE1MDEyM1oXDTI3MDczMDE1MDEyM1owgewxCzAJBgNVBAYTAlVTMRMwEQYD
VQQIEwpDYWxpZm9ybmlhMREwDwYDVQQHEwhTYW4gSm9zZTEZMBcGA1UEYRMQTlRSVVMrREUtNjYx
MDExNzEVMBMGA1UEBBMMU2hhamkgR2VvcmdlMQ8wDQYDVQQqEwZKZXJyaW4xFjAUBgNVBAoTDUJS
T0FEQ09NIElOQy4xKTAnBgNVBAMMIGplcnJpbi5zaGFqaS1nZW9yZ2VAYnJvYWRjb20uY29tMS8w
LQYJKoZIhvcNAQkBFiBqZXJyaW4uc2hhamktZ2VvcmdlQGJyb2FkY29tLmNvbTCCASIwDQYJKoZI
hvcNAQEBBQADggEPADCCAQoCggEBALEshEPVB42Nx7znlkld6mdO9o5aLvCo8UddRY82LT1qGen0
TsRJt5DEKh709nHmIHw3zNZpIH8rb6r4a4V/6k81uNfzDAmFvZS9aFZoJpLzJmtzU6dRFPMHQ21u
xkRPbdOxGXyMdGKftNY5URsTq9//msSE879GGbxkZgt99GZHVLc7u5PyI7tJVHgQtWocziM4TcYM
UBhVd4hdsy5lIoKCYYTxWaOci/ubYq4pBrUHnh4tIMKvHyxSSofRGxkfcsJFgBc6dpmgPV3VTVy0
9gSfxJqUOuv9KPyMMZgObCih6BBv5rhjgW+seqiRSFxDnjpEMgx6hOlqX9f4AQFVHBUCAwEAAaOC
AeQwggHgMA4GA1UdDwEB/wQEAwIFoDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBG
BggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNt
aW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3Nn
Y2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYB
BAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0
b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZz
bWltZWNhMjAyMy5jcmwwKwYDVR0RBCQwIoEgamVycmluLnNoYWppLWdlb3JnZUBicm9hZGNvbS5j
b20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAUACk2nlx6ug+vLVAt26AjhRiwoJIw
HQYDVR0OBBYEFNzwlIsT9G1gvlN4ZOxVZ7f4sXZHMA0GCSqGSIb3DQEBCwUAA4ICAQAtTYRRcLyf
LMvrD9X6SJ9UZZS4lgzWxoHEwfB1/CRT/psbN0XeIpxt0xizQOgRhO3HtUXW4eCXJwHkkHhwC9cf
LGZATJH5ylsg50WBC268I4jAlx610gdnmBX4xlJhuqZZvyhKXbyB9KaZjyHPJOhpbyS7ng/L1Hz3
AbkyBj4Il5LQIBG8HULDlUYmDXtzZUa+OcZhsYQp0O1j+sLG2jCSMM3d6q/VnPn2AKWd3r/SjCSI
DHIyCiCZDUZNoNh+yWV5MEvLmD5qPvv0MUkWu1I9GQmgJheGqVWCEmF/T5vnYDmztgZ/rhTILUb4
7Ie0RK91y1hHj2gaNqY5uA4mPMM+CAN56o+bgicZ1eVyjxdf/timEkfZKsj37HHIwgdHFEyiveu1
5ITN7xWQg8a2Q+Ld4HL45WzMWAXuDSJjFpDdyY6WuWoHOlRFHvPAXd4yeNGrh6+WlAaps9qL3lHj
ngnA2OU+Qp0SdBjQ+xiR2axG6cTCYq3UiweEn76j0ggkdcETSHaGr8zG9MQhGJU4tHzv9oHvhqmi
uISITvK33cxCY572OYyWqYPrcpzjBmoRBhcBPF3VBU10MquxE/wI15PGYBRSwKhd7+UcBOnskP9K
XcLEu/gKuSOZ0Dw9nDx627ZkPeoZ6VWzZ6kSY2K9FQHSIFOtxJ41KNVDbG40jnt7VzGCAlcwggJT
AgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2JhbFNpZ24gbnYtc2ExKDAmBgNVBAMT
H0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDD4Vs+074Gnpn2aCSTANBglghkgBZQME
AgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgLSAy+troiFpICnpxh0TtU7eWCwsnWUX3H9CCYSdFfFow
GAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMjYxMjE0MTkxNTE3WjBc
BgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoG
CCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEAkB/a
jPiz2xJhEM4CkD5CwhsemmlpaTrNHWDRlfsCPa0luT8YHl5mT6/W3yJxDTeL1FUzMOZPUa2+gVoA
BVcYHDUoeC1V49XoFTLvKo070gejUAEStZKthRyKFKRVaIVOZMsoze7M+54UZTpaom6MVxeMMucR
Q2z3OCrpriSsxMtPx0+wzPLUYQXw5FhZyBNWIdxyBgpRBHQtcjvoPn3SwfgV+nB4RF/PjxmXGMiC
yGkKA/XPibC5rRo19r1/tuhkYI43Te6GGPC7+TeNSYxaDOf+Z82eXkDg6pxHDx8fUgCKZXm0Kvds
UOQ0Yr0BA1SXM76+B7yaX3I5gBTTktOCuw==
--000000000000b7fab706629cdcf2--
