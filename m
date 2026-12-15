Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363477;
	b=5rQ5WUI4wL7vrfog0lm/aGh8i6tXtN4+m6KXp8TFHaf2Z2ghEb9KfIDW7QIuV6xVIBYV
	 svmFyweoJRfMGkR4tb+Pw1Gx5c5pRw2UM9geGr8trbPLOSYl2GXL0HtDduYIVAKu3UrHs
	 xmOMhuZJsO9BFrsuEaNwetNUUty3NI1DN1zrRIw5QxmwGBMR6nHbuXLlK7O58H8hgukXx
	 1wQLomClcZRoEwBQAV3I/phsE/kcu6BcKDYkozyb7LBahCqrqKjN6xjSPpkTZE99R1yfd
	 YJ3ObOp8CtwLfstRTJxb/TANB4nHaxsI3WU05qfppxP7shy3ssqnGJaTOtTXNnuQ6DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363477;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=fCVIqaLMzeqJKB+BSmYgeQ7W6rwY9six2hY9AjRXSSE=;
	b=f8VQAsqH3lZQCBbEXN4DyFEGYZlafr+A7JXa1LksPnOEHQ+gS2qSWhlL8/WumkgC3xC7
	 9UgmRTWwStFBz40aNxJ/8CiNHwPKzzixhVNXdV/xtM8jnbzQviMg7ECFvNRzDOG2BDkTn
	 9rcoLC+2luPXAXhCLKORTsW/a4tmc58depYrKc9DyC207OiCnvEezoql1MR8+5X+G1TJS
	 zdsARSLqiSeIpMkCtZ+p+tFieeMpNXCcSFKJAymAFGERd15dmfAFXDyFiRqQzZ5gLfo+i
	 Tc0qNGcbK2hDYaDO4MSaKVg3nMEkWwGUy9J/j2OsrGns9buzTn1S2q955OIDLi5FHBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UYGvIMCD;
	arc=none smtp.remote-ip=209.85.161.98
Received: from mail-oo1-f98.google.com (mail-oo1-f98.google.com [209.85.161.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11A1606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F11A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UYGvIMCD
Received: by mail-oo1-f98.google.com with SMTP id 006d021491bc7-716c0217635so1039597eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:37:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363476; x=1797968276;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fCVIqaLMzeqJKB+BSmYgeQ7W6rwY9six2hY9AjRXSSE=;
        b=ivoYupPaeXokBV+er8I1VQRgEx0EySdMUpRQI36ChcfIekzdwDnC74lJLmjlxOvcsd
         eULGf9AmrSsacCuNUxKNR2dFuqyA0O1o1fXz/g0NybXoN+JvxLHlOM0d62WJnjxSPBge
         G2S8P+YR+HJ4ZCuy6YiyS03LISE764YjqTtW1WH3kT7xzZP4rInJLCWt+Q9sMqICMnEC
         uyCipoCraPkxLrPUUkR6WIa/1H0mT73DSF0Z33sG21Hui8sMUW0EGpfd5EKWxrKyxUBj
         kp+rKSjFrTVQxs4ZUdlXXBVLwGp6RbScW8nJv8kM4LnrvCMoxWeNIFgHOzfCjYuFV6rW
         o/Pw==
X-Forwarded-Encrypted: i=1; AL+hErFHkDtoIPUd2+JghSgVMcxtdqsMmt5h6P1D1hyyEq0HsUhSZwFoP+DjHzhZBaPr+xRAmvn4Cdd2Xm2SN+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcmzSfKQdV/o0OrfPL/WED61m0DORLJwcDbcrvZsaQpw4CC2tV
	q6PRLNL696EwkqfocnbNCCV3U5IUd3s3vskGAl2AcRAZmgY4NccEn7eD+LZpVlHsls6SbvYkxkx
	yL2qHqOojAkbq/9RbvDyX4ISPO8WHG8NJa3sOIDuAVIdAi7XYNrA7vvrN7a8EsNznNqYCI2Dvyu
	jv/nX1M25yG7qz7TZpqdJFcAOpTBBgm+zcluxSBk+B5KHUJz+ayfMSTegO5tsFTqcFrb92bGbMm
	Ork7vTnrfBo4CO+
X-Gm-Gg: AZFdTZfg/0LtVCZzr0fxQ5k/eiTTO39pzCa44BsSrMWNNBg9BQHxm6x7odPToF3Qtrq
	Ppzj+q0og35AOkORYFJzc8h6VxocjhA8s8JlXB9tKXST4IkfDMGOu4hbKKARMIo5J2tUkVzujZf
	hY67Me5+5OyoPHnjggM/Q0K5EoBbKduEg2LrgSdHylBmf0zkH6kLxY07ZrfzASpAxl38VYw7F6G
	Dr2jrZl6aayh+3/GPj/Gwm+Ba9iEiGTAlx3T7OWt6s9V9BR0EQf5zL6rz5JUXyc9Rgzm8c5fkXD
	Ty6NnuRmZfVy6ib2YyerDXjsegrDH2uuuWPcP05IiTKcIKKk415A8VwXXEkalNz5R0MtbBz/MsY
	9DUcQSB0p63Sd82mSGi6Vev4OYxSJ12ZuEGTjp46622rIgtTNUU4TZEpn
X-Received: by 2002:a05:6820:1f06:b0:71b:7983:c1db with SMTP id 006d021491bc7-71f6b193956mr71299eaf.44.1797363475804;
        Tue, 15 Dec 2026 11:37:55 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 006d021491bc7-71dfa285e71sm107025eaf.15.2026.12.15.11.37.54
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:37:55 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5581cc1d81so89747066b.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:37:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797363473; x=1797968273; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fCVIqaLMzeqJKB+BSmYgeQ7W6rwY9six2hY9AjRXSSE=;
        b=UYGvIMCDzne1jS+kIFwyzcqFxVn61tWuC+Qsi6K8euwIsCeS73oyYtJJGX3j0dyk4q
         QPwe+haH1wQQmPNJF6NATWjiNuaH3WlkdYv8X1QvuVutzegu0z4rohkHTW997PgbrADh
         LQHLyLcgmNHZExp2wQcPNMGWTcnKTYHmftxHM=
X-Forwarded-Encrypted: i=1; AL+hErEW+I4bD1zAYQl1/njgOb0352gmi9TaNLGflled5f2oo4XEPBHIhPHzU93A8eTZPJfg1PISHi2u4ixcH3c=@vger.kernel.org
X-Received: by 2002:a17:907:8691:b0:c56:6eb3:e083 with SMTP id a640c23a62f3a-c566eb3e192mr41264066b.17.1797363473308;
        Tue, 15 Dec 2026 11:37:53 -0800 (PST)
X-Received: by 2002:a17:907:8691:b0:c56:6eb3:e083 with SMTP id
 a640c23a62f3a-c566eb3e192mr41262666b.17.1797363472836; Tue, 15 Dec 2026
 11:37:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109-uet-ib-core-v3-0-3e7e7ffed2e9@broadcom.com>
 <20261109-uet-ib-core-v3-4-3e7e7ffed2e9@broadcom.com> <20261116144105.GC34010@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
In-Reply-To: <20261116144105.GC34010@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
From: Eric Davis <eric.davis@broadcom.com>
Date: Tue, 15 Dec 2026 11:37:24 -0800
X-Gm-Features: Aa3M54qamctzJspKfNM5NDpZPsrwFpu72_PJFihwULG3kbGLbnNn8-CZGfNgQT4
Message-ID: <CAMouMYJc7Zy4vjdpj5cpcTRb71ZdwMsMfeUet77ek4+ufRp=Kw@mail.gmail.com>
Subject: Re: [PATCH rdma-next v3 04/13] RDMA/core: add the reliable
 unconnected queue pair type
To: Michael Margolin <mrgolin@amazon.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000060bacb0662b14b5b"

--00000000000060bacb0662b14b5b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 6:41=E2=80=AFAM Michael Margolin <mrgolin@amazon.co=
m> wrote:
> The QPN checks here, and the EADDRINUSE on a duplicate RU QPN, seem to ex=
ist only because restrack
> keys QPs by their number. The nldev LQPN get and counter bind could find =
a QP by number and port
> without that key. Would allocating QP IDs like other objects work? Duplic=
ate RU QPNs would still
> need some way to tell them apart in nldev, but that seems separate from t=
he QPN layout.

Yes, that works. For v4 an RU QP gets its restrack ID allocated like
other objects, from a range IB QPNs never use. All other QP types stay
keyed by QPN so nothing changes for them. That drops the QPN checks and
the -EADDRINUSE, and duplicate RU QPNs are allowed. This matters for UET
since a node can host ranks from more than one job, and relative QPNs
repeat across jobs.

nldev will still report the QPN as LQPN. A lookup by LQPN tries the QPN
first, then searches RU QPs by QPN and port. If more than one RU QP
matches it returns -ENOTUNIQ.

Thanks,
- eric

--00000000000060bacb0662b14b5b
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
THSLCC9N61nO6/woOMp7U0lttATSMIeibGPNnU8AizWyI5DxXKkIG5jv1EosjdJwBsJ8ZntvpfIx
+KplEkYfqN7Sy+7LOzXXkl5KhTkDELRuftv+sahPNzVHW1cJgj0HjMb1sCrFjzcAuO27JA4geQXW
cl+gyZDv53xtHnMSNmIoqDEINo4yoSHYPGK+cTtGC4K9a6yCXdP2zyLkkSQtZ+hEUOru4dQ1gIZf
4bWVHOILQGaMbqVAVA1OrjpUNGktgz0CAwEAAaOCAdswggHXMA4GA1UdDwEB/wQEAwIFoDAMBgNV
HRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5n
bG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYt
aHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFww
CQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRw
czovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRw
Oi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIgYDVR0RBBswGYEX
ZXJpYy5kYXZpc0Bicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAU
ACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFIjgxJwMJZ5pkTAB1796PUvJ+W7DMA0GCSqG
SIb3DQEBCwUAA4ICAQCM/INVouXcD/gHdJNCPtF31BpLUwHGTj4BlO4083w8xuxt0iSjyb0EKv7S
LBz29Dw9scSTMRS/sY9dotjJ03vVvzceiGB4FbMIZNSKHTy1PTNu0oZR7TwhBEEZHC4RtST9S2hU
MvDagOAWRM/56PG6FH2i7dnhwtcnsBX8CMeVJQc6SB21LuxJVqgULli/kbrkr1DBVMh2f7oCFHVu
0VgtvRtACeQVi7ny8wspKNV/WXN2IqT06c0vtUmFUPkidlgGxMzYCfQXbXcE3YvA7+xYqmCY0zdQ
f/ira3VJoAytznhfRSBRV4gmlChdSg8yoaM6LHNE7igDDqhVFT2QCqkRkIcPOCQYxNE4kViiDKKo
3VFnREnYmLzRbJkdGY4X3m+N7HOU8R99Zeatx6hN02eJQH1vZ1J9cH4SqxuqDxKi05n3SGE7J4Wc
oNsgfaIDL28JX+2JBG+gKr/vvjocja5y9G43gvIOs9yEzGBt91FCuuwPedXIIREUcqJtq6+MOvAq
ZMEsct9jQXibihTD7z9wLTIkXqOHumCc6f53zhsQCRofr8m7Tm0YrckGCHd0BowU12A6oVax5xEQ
6j1hyszkhFPrlLKAlaFU7VuIwlcjKvN9XYrmOfXfTnYoVV6f1IDwhgbtJNlKnJksqoCzfsbAVd0e
usA704DOznTCfAYJqjGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2Jh
bFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDFfq
Ldxf930IzIe8izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgETkl+foSWE1quK+O
T5rx/oaA5LrZAtJl/bHqW876pdcwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMjE1MTkzNzUzWjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAVhUdOfppJQ4XSspyT3pVdTzt5aj5hxWYfijFKohYPbRp5w0uIIdU
W5KVlhbX4RVb64Z5n4/9BLLQw7Vv6xB7rWpTqabJzUG0+Z6mfe+NRith90pC1nhBSqJeZ9WpsnKR
GYusKuvy7K1pBJqsnIUFWTt94czb6wVJjY1qUJIzT2k4jfgeeBh38z1oEqxJdHyZdq5AHtBZPmB9
quQJIVG77J0ytq5ApHxicO+X2CUTQH7DF7c0nuzPIh8JILa0qrORMLGEV4cb9pPspFkhe4W2XCTh
SmmopOVMav/Jq/6gjBMovrsNoRzuJezGePugukcpDJ2yKGMFu8jxpRPJbUViww==
--00000000000060bacb0662b14b5b--
