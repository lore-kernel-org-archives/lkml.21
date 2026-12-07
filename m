Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671733;
	b=3bGpvWE4xbgsm/DyDDIKLr2Ekq1thuVFivkpUOIeFylTlluf1lFNqh8OHTtEkuKm/G0l
	 509pbQI/jx1UIy76MADu8wE17YIlnsORWbrBQpYMr3LapoiHyJUHRoajmliHHA3xb7oO0
	 UGa4c/orzQDtIj+8kNjfHazxdl8HZBEuwX5/zyJZHYXhuGI2l56042CF2l/UDVSft6lkK
	 6Avouul5nLDNVrUpw2h4O7pLuQ67ijGn2HZGwTHIURV/6Sgvy5ta5JdhrEwv615AdG95q
	 VXoPKxfkNe6ttCqmMZuxbWOz66rWMCrm23PSqAdjC8t2j20xU5a/YpCtl66g5JXWyZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671733;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=Es9HtaKYnG51cASXp2n0Tpu9me5frIVIh+Z35nV3eN0=;
	b=DpT3yKlYw1sH2DgAah/4D8zRF57n7jixzGIZ1MNy8+fInJFcbngKX0oB5a0rxNNs7L+6
	 Ph/MoiGsLn413wUvZdorv58XyLaUtraUBrZRN/CxeNYT4M98ng8fgJPF/ydF5WgrcNWiP
	 sfQrMwKD5WbQPvNeC9AgtEw+aAe32cul+Yy9b7P60+eq6a1ivpwgzzlbo9MnLWAVgKFJq
	 VFyyJW0vSYXyVFxDUulHss+dBqH9aXzPwZm24tGzqbvdjzkM3Kr/JQOTA9I/I0FxUL6Fr
	 3538MHURW/X+MDalwTRASw2j6LGCLoHqzdB3KPyiDD07FPiXLTPLIWqqk4QJ02M+vEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NBa4EmAP;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4F4606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NBa4EmAP
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cdb2893531bso1958240a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:28:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671732; x=1797276532;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Es9HtaKYnG51cASXp2n0Tpu9me5frIVIh+Z35nV3eN0=;
        b=V3Icb2ITUkBKU+ran1MrtFDt0PfVI/Lsxlul2TWPHwWnEBhopRgjo3QdhAmbbtgPtB
         pG0AKM1tmBclemn7X1BDdNXkp6gBoWKpViC9E05Wb5GI90r9GutvRdZio2zBQLZmS1xs
         wmmDoBVGtElY3NW8FoU3efKkgi4B9qH8PH973nhShZYopMWgUaoC4pnfO3xPdy1CLbfC
         kkYTfRp2Wlg7eJZut+M1vLoHt5wXNOb6ebg1nx6uES6Fzgjm1sjTd7xmYC4jN+skW+V/
         zi5TZ9HWg2vSomRbvJUJGY/Zu2S05o1yQtUaToPjRPPeVXvmNGAwtylHOuiHgZmyqUpG
         3ozg==
X-Forwarded-Encrypted: i=1; AL+hErErbzTx5VB4ieZRZ37M6qVRfSZJsFCwDbKrsM5Bq5gY2aoGV2gEe2RYIyfu1EQCClK6BEjtdTzl14rvvZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpg0rqA9ZYM38DXTkBL108EIlxSJL3wb6eo0+rGKevM4P7X1z3
	otp55N6gypI7FtYY1T1HXMYlc40Bd8mothsFuqeziLsB6dSEAineQML0W6W5qMSfoJwIW7FT78G
	eNdGP2980WmNe/R8I3A0cenDnEDdMi90RiCBLt9ONSxTR9PBxwHKF9Hio9Rr/JYkM0ixrDTXr54
	DS75agcv8iaIFVqDw63KR2n6QA6NeqgCvPdcBw+Z+AfJGK3J+QarL0Ib2RyXSyNLWmXVo9rmGNh
	jTu/aAibp6lJ9dDVKuzNMJtliiE
X-Gm-Gg: AZFdTZcHU1c6gn3Kjo545uubPdDW7h7q51wdHghucBY0Rua3GZSkL4dMJdPBjIRLgnG
	Gbtq9VlM89kl1yaf6OkQPwGxdR9ifIsGWrRBNG5CPZjsMUouwuQArMsROuWoOPelYs3JYO5FYfR
	9JIm4EANG4GhrB1UJwkL2inpSPViMU4Idz0ZTurO+M3ym+8Pj0SwbKL3WuHaYW2m4J8CKM3/sEi
	rlly406Qu5L06anEtlyQoYuEhTnaNqoeP9t1ISJXaMLtK0MrbNKQWDOcvwxS5pPsDaTbzMmYhia
	8Of438rh8g5D/EWp/dQ/0xTAJs1L8bBy65T5OOvcOtfdrL0CRTaf8YdQwf85HDfbvDK2cwtIBRY
	Ov63JraC1qU/BnxZA1fQrwYCOgb47MH9fW24CtAMS2HlPHbMizjwBWIaBT9cGbTcXp+KQJhYadO
	KBGGnqUZir4ZmbREQk2TzuB2ng5jReFU+6c/fNt7fJSOEg
X-Received: by 2002:a17:90b:5886:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b5e0699913mr10606079a91.56.1796671732048;
        Mon, 07 Dec 2026 11:28:52 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bda42f7sm239521a91.3.2026.12.07.11.28.51
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:28:52 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99ebf2756e9so454317241.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796671730; x=1797276530; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Es9HtaKYnG51cASXp2n0Tpu9me5frIVIh+Z35nV3eN0=;
        b=NBa4EmAPqz/8mcKQDceGi5yXIs/b4iL6CB2qrxUWrr3cv9C81kt78WfoMu+65MNOkW
         XKvWiHxHfW0mM7BD9HAz5N70VLZs6RtHbn6U84M4iYdYIcT5EzZ56Qc/+TaPwyogQFof
         5952b5cdj7vbiNYl9Yl4SlsPecArLfZd3Ksf8=
X-Forwarded-Encrypted: i=1; AL+hErFj4PU1cdi3joLaLQo4QMpZ8M7uWGVUO/SOeDmdE+PfwmkB19L723ueu+1nK2unH2p8Wn6Gfd82mn5FAhM=@vger.kernel.org
X-Received: by 2002:a05:6102:a243:20b0:7db:af8:66dd with SMTP id ada2fe7eead31-7db0af86f17mr4178335137.18.1796671730260;
        Mon, 07 Dec 2026 11:28:50 -0800 (PST)
X-Received: by 2002:a05:6102:a243:20b0:7db:af8:66dd with SMTP id
 ada2fe7eead31-7db0af86f17mr4178327137.18.1796671729824; Mon, 07 Dec 2026
 11:28:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202213821.22333-1-jerrin.shaji-george@broadcom.com>
 <20261202213821.22333-3-jerrin.shaji-george@broadcom.com> <cb36d040-e98b-4496-9843-6fc813ac76cf@app.fastmail.com>
In-Reply-To: <cb36d040-e98b-4496-9843-6fc813ac76cf@app.fastmail.com>
From: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
Date: Mon, 7 Dec 2026 11:28:22 -0800
X-Gm-Features: Aa3M54ryES-3S7eTvV1hj5IYbo6eHQsY2txP4-nhr_JEz7wBB0xrCxeV25uEVoc
Message-ID: <CACKNADWUokr-UPvk1ZaiNJtzWE3fE5Zv8dwamAomi16huc551Q@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] vmw_balloon: Add arm64 support
To: Arnd Bergmann <arnd@arndb.de>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Cyprien Laplace <cyprien.laplace@broadcom.com>, 
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000486eca0662103c09"

--000000000000486eca0662103c09
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Arnd,

Thanks for the review.

On Wed, Dec 2, 2026 at 10:55=E2=80=AFPM Arnd Bergmann <arnd@arndb.de> wrote=
:
> CPU_BIG_ENDIAN is no longer available on arm64, so no need for that.

Okay, dropped in v2.

> Can you clarify the requirement for 4KiB pages? Is that not just
> a bug in the hypervisor that will eventually get fixed?

It is part of the balloon protocol rather than a hypervisor bug. The
protocol works in 4 KiB units: each batch entry is a 4 KiB-aligned
address with status in the low 12 bits, and a batch holds one 4 KiB
page of entries. Larger guest pages would need a protocol extension.
v2 notes this in the Kconfig help.

> > Return -ENODEV unless the guest is VMware. On arm64 that means the SMCC=
C
> > conduit is HVC and the DMI system vendor is "VMware, Inc.", which
> > VMware's arm64 firmware reports in SMBIOS.
>
> This looks like a layering violation to me, I feel the device driver
> should not directly look at top-level DMI data or the conduit, [...]
>
> There is probably an ACPI device that you could probe for by
> changing the module into a normal platform_driver.

Agreed on the layering. The firmware does not describe a balloon
device in ACPI, so there is nothing for a platform_driver to bind to,
but it does identify the hypervisor in the FADT Hypervisor Vendor
Identity field ("VMware"), the same way Hyper-V does on arm64. v2 moves
detection into vmware_hypervisor_detected() in asm/vmware.h, which
checks that field. The driver only calls the helper, and the DMI and
SMCCC conduit checks are gone.

> Please change this to the regular smccc interfaces instead of
> duplicating the low-level details.

This is not an SMCCC call. It is HVC #0x86 rather than HVC #0, and the
hypervisor handles it as a trap for x86 port I/O with its own register
layout. The arm_smccc helpers always issue HVC #0, so they would
reach the wrong handler. v2 moves the asm out of the driver into
vmware_x86_inl() in asm/vmware.h, similar to the x86
vmware_hypercall*() helpers.

I'll send v2 with these changes shortly. Let me know if you would
still prefer a different approach for the detection.

--000000000000486eca0662103c09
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
AgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQg8MrELyOk1kFIXJdhGVfc+omU+bbqcRILSjrkn+97cEIw
GAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMjYxMjA3MTkyODUwWjBc
BgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoG
CCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEAI5pC
yNL+yfeKgFLKMu9VhoMk/9egiKCkxKfDCurovtZ8lI8OwCJjv457yL00iMfOiVyEuCNIAWkBiG1p
8hJCALmDKDR6dxhZDp6JH+QPnQWIqDRGYevRb/l3WMs8bCjrtIhPOcJGaar+lUxA7DdJIrPskbVe
RzmKwhmSnHciVLFkuoKHgWFdSezSIywwjgeMYQIrU51c35tIoR2i8Nk3vt2Z+g56Vo22zrHt2iO4
82Wqy1xUbKaBkr+PxguuU7acUJu3OAgaHpJ6d8lNxrZAdduG7z+ipwolOCRCUYs3uJJ/jO0B1JqE
Q6EaNsMEn2aabzAgT0Pxu/BY5jRx87oPvg==
--000000000000486eca0662103c09--
