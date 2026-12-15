Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363888;
	b=ItOfL4qz9HbkMsmvRtLxN6rWNvEXbR70QOWXE9YXQWfal2yu6CjdJ/wE0OPjweLbeQLh
	 ML4mliGq5Fz4kbzD21LVQHv6gZbyQ86T1wbReekqXddxZZ7yV/cvGkbTIuFFGUmfSonCy
	 tX5DZ0qcq6XN+rFByKmacmjj1lJ1S4ufJxUNBHKDdSvhNxdcsSL28cqdNtduGdNtae09B
	 SEjyH/M8Dq58RZu9XtMxHVrv97ZmoAe0c/4DGTmNCMH8Le57Hdy3ao+RqXNuy32jTrSv+
	 6olM1FiPkD046DR9hJLyAIAZLBgpgTdGwYNO5ePHvjCcRiCI1HCMPjjkBQTHwRVdaog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363888;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=B6i0XOvWch9ClXKNk2ksSdIk9JUBogGT9LCIXdSP0pI=;
	b=cMTyaED6IINZ8zkFKn5xYk6vW8dLpjeYUGa1v8N3FLsRraU6coMBd5r9c58cOrPobspw
	 UYYV0ST6pP9erHXdqgjkDFjWmvUhsDhliwciToezvLAeoTaiXeiXrwskgKhhhikQ58w06
	 9Yp5H6QcEWKGjSfPnJf7l1wb7GRwyFTejzTRFzybXRZmuCLbb7fN6dW3GwSPhkA8DDhWc
	 rPXi04VVyEbJ5h/BBWWGpIXus65VQu2OP01A8cVonwnqBRw4rtALzNlhceDXDrRSfUeHF
	 vtGyXQg7aWosfRrhmuuIyevvX95aSwV4ZnX34eJI9mZBkRmbRCyOrR+0LD5uXpzkFXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A0dJp5wp;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F25606A6A6
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F25606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A0dJp5wp
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1723364eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:44:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363887; x=1797968687;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B6i0XOvWch9ClXKNk2ksSdIk9JUBogGT9LCIXdSP0pI=;
        b=HuhE2JY1V+5Si0aLrrjwuibGLpHRljXTmfFYWcCkYrmTSxItnX/n0tDQPqaw/UxlvE
         EHDOpnsR2CGbOibGgPOuv3+YFUSRwmNb75kkrXYMaBwzf+DeQW+jhASqI8B+eyFcII51
         8d0hCnbue4KqqU5eBD+bLR9Q145bLLLtboI+4cJoq848kCsF+6rjzD0BdBIUusCO9RZu
         KlBm58t8XqB2qmMHiecNNgzGTTpnpt4jCOLJZhFwb/9W/9jBSlqlVned4OaIoyHKfK7R
         oJSow60hpANGFtvbcGgtZuSC1A+o1VMm2XKn1HcXG3nbO6jF7c5sgy6RIVDu+mQYzI8O
         SYcA==
X-Forwarded-Encrypted: i=1; AL+hErH2bHbjJfyzRj01jUcKnEmJ+EAA51rLVS9BQ/abngIIl61eRjSq7lhGqsFp3Ev7VhL8KibUx1pusM6elHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfhXs6LPkcaXLgjz7q2dDcEu9opCxs0GVU9JoVLgvSBuRNdwo2
	U0V9PLxabK6a3vS8/mMnhRjNG815HtDquo4X+BUBj2jUwMVr1WB/Z4k0pAxGDNrxteHdo3s6ko5
	tNpBO+YCuwN5eXzP4k4MQGEsR+mlExH11GdG9BkIuffS3uOs8rD/AhTSaLpMY76ViBAmpmbPNoJ
	uryeQ4co8twDJhOQli6z06E6J8wmDwQg6Oe+9erHH+I5b6SWfXHLFc3E54C4l5LwIoiCW4Ia+Hb
	W3wp+q9EvtowWxq
X-Gm-Gg: AZFdTZd0LwAiYSXH4xn/3DXqDDmQHueCBZA6uv900vdOgIRtpI+00oJ3NXGPbvoewwV
	OSpOKxHFsNueT+L/ZQbhxCW0ZE59JKyHyzCIjfntvTUms8OyGDwmT7ntumZYNGIP53zVzg7WOQl
	3+c+clRxTH3egpE7N5J87dpkoVoC9bKsmeIn4DxLTJ7/LhUhBi9t1hIPUvYRfWgSSsCBnmwYuc7
	OuWjhnjLXUMoHFA6C8pNb86nlJBH9PPeznOHyIeKupfkWVJpVGwNrxkK9Fe7se1nZ0ajD3x38Z5
	ON/AWZbqA/NJNXlMyqePHXh/FXQFQZ70SNRVxrO19cjarsyU/h25/NqoeOT43tzniVi8JsSOclD
	mA7KH//vyxGuorzgWhk4/VophwesXaQn536jP23PF5p1BVCQUIxw0QddhGiAVJM+XTAIYPx+9za
	NN+hYUoksLwq+No34DOA04ono1JisFgJfl
X-Received: by 2002:a05:7300:148b:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38a53e31a21mr579268eec.4.1797363886886;
        Tue, 15 Dec 2026 11:44:46 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a419709ebsm283309eec.18.2026.12.15.11.44.46
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:44:46 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c5596c1c291so106518166b.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797363885; x=1797968685; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B6i0XOvWch9ClXKNk2ksSdIk9JUBogGT9LCIXdSP0pI=;
        b=A0dJp5wpvWJCVqC+fDJCdnHbznVol22SOb67GL0Bnm5X9AC/YTZTvf4eraYevSDFo+
         MMOaydeX08yLquV+X88Ix8Gv0ml1G9Itu6UdJAL2cIPimrE7uOWcO2ZjOB5BOdMwferS
         x7CjWQQnPPWjA/KQLiXJgElXBuHb2ilbF0ejg=
X-Forwarded-Encrypted: i=1; AL+hErGnFGY/dD1IDprY3jFXkONJxSDTOAD/PYm5GJM8MyseQNlpMu4gtUygleXl3PXV/iT5fPfA1MoxUkH9b7Q=@vger.kernel.org
X-Received: by 2002:a17:907:94ce:b0:c42:82ac:b6a9 with SMTP id a640c23a62f3a-c566e63267amr53660766b.29.1797363884916;
        Tue, 15 Dec 2026 11:44:44 -0800 (PST)
X-Received: by 2002:a17:907:94ce:b0:c42:82ac:b6a9 with SMTP id
 a640c23a62f3a-c566e63267amr53659266b.29.1797363884463; Tue, 15 Dec 2026
 11:44:44 -0800 (PST)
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
 <20261109-uet-ib-core-v3-9-3e7e7ffed2e9@broadcom.com> <20261116145357.GF34010@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
In-Reply-To: <20261116145357.GF34010@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
From: Eric Davis <eric.davis@broadcom.com>
Date: Tue, 15 Dec 2026 11:44:16 -0800
X-Gm-Features: Aa3M54o53iOLq5FGV6EGl-P4qGR4z2o2Lm8tUMVd8lnVWXdabw16eCQNmAyaTWU
Message-ID: <CAMouMYKPbbPQcT=5xCUgThsEqXPJR2drFz54eq5GF4fsmzYfCQ@mail.gmail.com>
Subject: Re: [PATCH rdma-next v3 09/13] RDMA/core: create a queue pair ready
 to send
To: Michael Margolin <mrgolin@amazon.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000e9393a0662b16346"

--000000000000e9393a0662b16346
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 6:54=E2=80=AFAM Michael Margolin <mrgolin@amazon.co=
m> wrote:
> Since this gates both the create attributes and every later modify, anoth=
er RU implementation
> can't add an attribute it needs without changing core. Q_Key and RNR retr=
y are examples for SRD.
> Would it work to have the mask list everything that could make sense for =
RU, and let each driver
> refuse what it doesn't support?

Yes. v4 adds IB_QP_QKEY, IB_QP_SQ_PSN and IB_QP_RNR_RETRY to the RU
mask, which is what EFA's modify takes today. Core still refuses the
connected only attributes (AV, dest QPN, etc.), and the driver refuses
anything else it doesn't support.

> Could creating ready to send be driven by the attribute rather than the Q=
P type, both in
> create_qp_attr_set() and in the RTS step after create? UD and other conne=
ctionless QPs don't need
> INIT/RTR to negotiate anything either. A driver that supports it for a ty=
pe would accept it, and
> others would refuse it.

Yes, v4 does that. The type test goes away and the RTS step runs when
the attribute is given. The modify checks still run for the QP type, and
the driver refuses it if it doesn't support it.

Thanks,
- eric

--000000000000e9393a0662b16346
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
Ldxf930IzIe8izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQghHvjD4VPZlYWiSqm
yuBFx0BhUS3hHc+r45h7dA87jlgwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMjE1MTk0NDQ1WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAo+MwX2+uEde2pBbJgGyAPK667iMWNXbXT77/t7vTPkNgzeE7VhZd
awNevaskvL4QRWaHm/CDSFQuGQrFbOIQXym0CGzgoxMYTsVd6mVAAnd6NhEgJTqKt0Put+0opQEU
1ly+1gEUTKa0IjLhjFvczt2Trcu5SN5QfgQ32pBVkDIwJ3Vq60LO5WhIwTBQOJ+b4H7oOm4tRYKz
1/VT9iHYmLjMHq0TaA8V57RUyNq2dyHI3EcBNcRuxG30ndYLBXeOpxMzhnImuxgXAq7BFbToshjd
vWgsuv7EpcT/YEl8UqJX/c67rmQuKyh0DPvqrwB6m0+Q1G7DXjX9Hm5SLPFTjg==
--000000000000e9393a0662b16346--
