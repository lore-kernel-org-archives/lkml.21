Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363201;
	b=CxttBN3265BrmO8NsGQN/KXMwRrdtEUEZ9+geJWWpgSt3cmUQvbNv8G6Vo9kMcE+vrbd
	 uG0TYXC4yHNZvXzgYT85n6iMwM4J7AGY7JoFeaJbVHoAzuUuEzpmKMRYhtMynfd/AoZTK
	 6PtVSAbu2kIuK10+JsI+d6WeQmpfvkeELdQW1lhQwgMlAaDXe3vyvffygaVdhqBkmLm6W
	 hF8M180IOr1Zg6HkpYrxjCQ8Tq3eaTWBkFmFHPFyegZ6dvunAISWm71DnHh0jN9C44Neq
	 RzlhW3GiWNYjebq7H2nDROf4voVOs2trHdib9o0uzgOM1YOP9wDQL0cdKYPw9ZJJdXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363201;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=ig7nGQcQDAEFyq6MRnQNUDQg6oL5auX6FeQW2Aqf7bU=;
	b=Rm6SN9+QsLhVUPKdH3f/I5tvtZ5WlWcDaoP6x0zERfEaHe7zOvFys0sjo3OZvlcBLjql
	 chJuMs1bQrfw/nI/NN6fDkWRT+AYOEkUbjR7wdwo1eA8PfgRMxpDn6uS+mEu0HFAVoKGF
	 J+votoF+jlIkzJmc6orQP541FqZlnlioRr9ZWH9SZhiZjWFsg7pizxUrZdMKlOv2kTrwU
	 KBNAYZZ43TKOKrs8vgHgEoN+eGM5RkH6mWT1G1Edb8HRKUQnLUiQy37en4AMHhBDzOvns
	 /nawVD4nQqmhZirHXjtt3XxizbnHWV1EosZRL9Qtt3pWq9b0STzgV5VYHjlqXmQhjyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MhaDSVVa;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4273C606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4273C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MhaDSVVa
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-38a4e434818so501441eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:33:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363200; x=1797968000;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ig7nGQcQDAEFyq6MRnQNUDQg6oL5auX6FeQW2Aqf7bU=;
        b=sxVqAIcQA1ssSt9xXwUGimHyTk0cTHtc7a/mKYqE0NnyPm5N223XYjntYaA3HOW9dM
         lxYpPl+5XYivwjcQIseychAzt/NeuEbIaBezUQB6dBIu+JKLbqyN7FgYVKJJSk/PztfM
         xOhE8kDdPxkkLaveV4qkr+1fjqqSI1oET/LVW20kif4iZqFoM0zshB1IyCSnkv0gP/IN
         lg68pE67xMQbUq5yN4LTyN1y3TEiI8AMh7zLiidyVnbmZKMfVV7IGCblaS5XIqD4nEYK
         rku9fun8g1nld1TINiHFSU4ryLOUL3pviyX0pC73uDzaEMV8yg6l9Cj1zxFHHdktfP/i
         kJLg==
X-Forwarded-Encrypted: i=1; AL+hErFa7G3FpayzhTCXATOEoUj8Rq5vecyqk8WmDwI5fV1tKZ1dGrqfIkpvCGcUrdWc2uYBF4Y0Lmx6oqDFhoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVc59IoqbnveN2lkZ0vCSRoNQalpphmsFQIdt4wpe2LpI/Ikbj
	SFWoy237TXRSWXuN/ZCn4EUMs+77TPagECD428ynTiqC2PxDuIy08iw3p4QsJNrv9nUJgQ6V73Y
	aWQu3rXzb8gEA1u0coj6vH4uDWbnYVqFuO87ZljAyucLrAkS123gsDyjTFUseDhuVNbgcpqT1YD
	MOUM1ejcx+Lai4ey94H7PEw9+XyYUHJ4a+J8K9hoxHRsJc7PyknZNq62JZ0OLOET/6gf03u+QZV
	mYxK/0ipUBNBGgY
X-Gm-Gg: AZFdTZfV9vB6O0t9n0dpaUsu7zGqCbz7+kJTnTj0bwe6WrHRyLAnZOlTGloTn1VnwxH
	Uts0yEy+OJq4g8/D4q4m4gBZaD8JdiLMFukIG7M5rIKULsJ4JrGtsarhpsUgGf2Q1KIrY9DjwVa
	751NP1h/WPGybULQnVDe/inxhMKJEbsxo26Pq2h8sZpvNoMO75njJHtaXXXA6rek+VjnjNMBMsY
	nGgny+WBn4z2cx4uNqoTucShqGAMV1fwuLxZhOjc1Ch0v91wKlCD2Qht8fcWsnOej/R5bUTlawV
	1qTRNvDD02zAQS2c9NUEUKlWmXKUpT38pMhHQAT7l4eJNXjRnkjO4PJRf4X2Qqtehg5H9mXIb4S
	XR3inHV/2wAGWHXmP31FfZiHXi4kHgJ5cNxaWD88h0vK6X32nCiGlz/f4e2XUMg0Mg2+UHf3fBY
	Kksp2G+sPip9JuxBCStQI4N9sZkPfPaw==
X-Received: by 2002:a05:7300:7a1a:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-38a3e88168fmr3690701eec.0.1797363199927;
        Tue, 15 Dec 2026 11:33:19 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a419e1626sm292702eec.28.2026.12.15.11.33.19
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:33:19 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c50c9af44d6so109113966b.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797363198; x=1797967998; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ig7nGQcQDAEFyq6MRnQNUDQg6oL5auX6FeQW2Aqf7bU=;
        b=MhaDSVVaeyFuy5xln8pzmuZVqlVoFxeH7lxgINO/ebmFS2iZCF8/HkGz9s1bPApy/U
         r2dC3v8sEVueLOMktvdo9677k1dj7QxE5ZrQ5EGhZ4H2LiLea0Js63Bq5vMVND67yD2z
         Fnn4KVHDu3bzt2qL7lA539Ajb2D2eRylL2AZg=
X-Forwarded-Encrypted: i=1; AL+hErGSRwFD19q7yXKHts8zEdsLDj1bzng6oCQQB2aP9fmESB1NjY1GMnUjW+TfQ8pGZekg0+x7cbrDoorqA0c=@vger.kernel.org
X-Received: by 2002:a17:907:72cf:b0:c56:7041:d516 with SMTP id a640c23a62f3a-c567041d705mr31818066b.13.1797363197873;
        Tue, 15 Dec 2026 11:33:17 -0800 (PST)
X-Received: by 2002:a17:907:72cf:b0:c56:7041:d516 with SMTP id
 a640c23a62f3a-c567041d705mr31816266b.13.1797363197428; Tue, 15 Dec 2026
 11:33:17 -0800 (PST)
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
 <20261109-uet-ib-core-v3-3-3e7e7ffed2e9@broadcom.com> <20261116143818.GB34010@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
In-Reply-To: <20261116143818.GB34010@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
From: Eric Davis <eric.davis@broadcom.com>
Date: Tue, 15 Dec 2026 11:32:49 -0800
X-Gm-Features: Aa3M54opjybysn_W7xoYPxqQ_Yj8eJziEBX_7Qv9Q10SpupIG6z4gkyv6ZfowmM
Message-ID: <CAMouMYKXK=u+9LO4Maw3hbpNMSEBxnsTb7W=bNwZFEKnWZ+h6Q@mail.gmail.com>
Subject: Re: [PATCH rdma-next v3 03/13] RDMA/core: report the reliable
 unconnected device capabilities
To: Michael Margolin <mrgolin@amazon.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000f5b3ee0662b13abb"

--000000000000f5b3ee0662b13abb
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 6:38=E2=80=AFAM Michael Margolin <mrgolin@amazon.co=
m> wrote:
> Does RU have to imply jobs? Leaving out the job ops works fine: the objec=
ts disappear and alloc_job
> returns EOPNOTSUPP. The only way userspace can tell is max_job_ids =3D=3D=
 0, though.
>
> Would a separate cap bit for jobs make sense, so IB_UVERBS_DEVICE_RU mean=
s just the QP type?

No, RU doesn't have to imply jobs. I'd rather not add another bit
though. "max_job_ids =3D=3D 0" already says the device has no jobs, the sam=
e
way "max_srq =3D=3D 0" says there are no SRQs. In v4 I'll fix the comment s=
o
IB_UVERBS_DEVICE_RU means just the QP type, and say that jobs are
reported by max_job_ids.

Thanks,
- eric

--000000000000f5b3ee0662b13abb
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
Ldxf930IzIe8izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgqD+0+Eniv+aP2gb3
BLEN86jvG4UsSLwPz9PRjT3NdG8wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMjE1MTkzMzE4WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAt91jP14jagdYotlPvQAHzV/OIur8vVEUCF9sltHB9VB32dVWkBwK
5s4Wzp2Thf5SDQC6ew7p6IymVUeE+9k54KSvKdKvqvuEPZGaUmlENH3TgYacEZHru+6yC3UgnAVA
rMM/pmE0l6nxdj5hMvgYtwof6mpenRS390b9A/sFGwUQoqQB727YPAbARB2Ry9B8AINMi3GZiBNM
IcDa6YiUTXzTYSW5D1kjMDoEW931dyNSYURhyhbPA5F+UxlCEtz8dJfLIwKGS5GURuvQBtGjs2a5
ApRbXtChhu1Zk2scmSHoWA44gzXhg6erZM0trywUrnPwnxreYKF/6P82y/Ljfg==
--000000000000f5b3ee0662b13abb--
