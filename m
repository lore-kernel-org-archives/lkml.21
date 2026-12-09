Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783347;
	b=TcvoBklaoZis1isJ87nxj2XbWG+YeAJfdccVOiv2ZXPlTFw1iKIrHUMFeEIftpHk1CEG
	 5pjlp4bWFrEKG80lfxVpQeh3lxAsmMDP8W7LvLR6R7+OpNuIiIK9bxxZR6cKEhFKDjrSi
	 9ts88E/s1K39knt6Sm4EKt2BrvfLCYAUa/vxvyHle+11a6FvY6M9aoHlYIDBvj89YPuBG
	 M+CLpgCuRKpKp2h0JHB+zsJyRI0miQjGFXmfe62gMTSgzqZ0H5ppbvGmTqLUP8h6QvFIN
	 p8yJc/6bnIVEkpPK1eRHuKF+VpHrN8+l3vRpCjWMjkBEgQlOqdJmYlLcouoGrli6HZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783347;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=x4tXG++RXjkzRqblYi1QMTheNInvWTnCyYhoq0LZOgs=;
	b=m/0EhwHsrGwzmWFYqLAwIZ/UV8RlVvaiTNxpJ3cJ/O21nQlId1PJmXmztyLTGKxPbqnL
	 jpN8Ubnu27Si1fvjd/NEQdKz2/o/7RDLZLPpVmvc8g9o4GPzY/DgSqRK7Gh0zYdvL4TfS
	 EtGqzQFOqWIIongHnO91L9fpNnqkGNFEQotr7Ib2sz03ZQGIpChVkXSxB7sgNgmvHnCaD
	 8yP4DUGw1sQWO4YsfXzMUv9le5VJjc+3Hf6sGkmSHO+/Dk9TeOeRW8VAEjMDdMMudgBoE
	 qzyxK6/Vqf4DpSdu7zcz9FFQVA9gO2Jqvc71bx6Px2K4CHlcPQqW2XnvRxrm0bgss5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ulismwkr;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F3A606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ulismwkr
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-3866a784546so647722eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:29:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796783346; x=1797388146;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x4tXG++RXjkzRqblYi1QMTheNInvWTnCyYhoq0LZOgs=;
        b=Z+t4cXzHqrgpG/gAUTYC7SzYPzdMEkSwFK7vJtaqEIXqWothU3KPKtkiLf35UUeO2t
         tLb6srYgrobgdie294eADr/z1KS9v66KAqonB08y52+AijCxdjo1Jdqr/gmz8OXEb9O0
         dUnfgJ0Ckf7qGw/7i3PR71igbJTNFKr0e7Ed2AaYbZalVqzsq3wUDDQvfG2DQbO5UhEZ
         VMTW/OmgPDhQOZh8Juc8HKL/5qKg3pebXTDE6CzkqUVyPhnciL/6X3tCklV8c+xY6FLx
         tIgC1EZRtl/06mP1Tvz/tv9YVH5MV5djdsjCkzlsW368KIy7UH/E+xhlh8yC60wZBS5s
         Inhw==
X-Forwarded-Encrypted: i=1; AL+hErGnB2aMBy7wzXs3BTq/pfKGfzRhC/h0Fx4kE7hv/9fnmekRF60q4FiB+12ZXXNBwS5HjrccZSSNfhVNV84=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxoGnWlDVsYh8BPM2rBpQm8eZeSkJZE1523P/T36zuWmXsFvQw
	OiWmj6hcc342lcoEAk18rEFOOX80ZPJvdfjtgvq1vqxhAefmxcTWzAeuAP0GkKu14BZPOJbmbHR
	UlnDz49jZapJbMx8/Com1/cyKOOBrgCdGD41Pc/jX+NRfjaaXG+CF+MGn+AS4ycDItLqw26booU
	bcqvVSIKL2+SANGnq/EhJ5bJpcibPaijxy3aWpOUy7FN7xCG1+zACgTTjesHkncppop6ih7SUmp
	a47CVOMcpKTsgd3
X-Gm-Gg: AZFdTZetzUlgN2TlGXc3qw6qhIWRDp1GDt1DE1nolgf3x2Kac5sO7nhwbnHrZzS30V7
	5zpm5Y1Ms/hIpDJ6D5mRJT+zQGbXrFkCFzmelEamCQ8tJUjyWNaZ25a1VjKQv5XDSfl4ddERM6F
	wIOH4FL9DesSBvFH7lcSRRUfjPv9Wtmo86F8y7vrCyR1cLnrt9WHNBvwq/mGUUYR6+lhm9fv1R2
	bWUzdpH5pKgSi0HPn4RUCo3/GHycrLAax9KDVNVNJNC7dkWsykVT1ws6p/g5QP/V4c9F/t9cqkB
	DuHbe9tsTkF2v8YwzMtRIfpNfiRznPCHKJEgvtg5WyYLsJH0OFOi5eXSNnK5PcTguOCVY2gQy3E
	Dhylk/YyUcYCVlmMOuUcI7RM3WG/aUPOzwaiuB8lxY/2/IJlEBvJhUjVcy1NH6Sjn3WVzG3OjaN
	4foixqea1rjvcZLIvjpXlbmMItkpvTJK96
X-Received: by 2002:a05:7301:6188:10b0:389:9468:48c9 with SMTP id 5a478bee46e88-389bc129bd4mr1186450eec.0.1796783345462;
        Tue, 08 Dec 2026 18:29:05 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389becd04cdsm150269eec.2.2026.12.08.18.29.04
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 18:29:05 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c39d76f778so106446e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796783343; x=1797388143; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4tXG++RXjkzRqblYi1QMTheNInvWTnCyYhoq0LZOgs=;
        b=UlismwkrV5tei+04Tu7Soq/Qfez5fhtKJyDn/pJk1nqCmXfq/YnzSk58FtRkP6OV9v
         ZfZQUOMscpaEY/480qlGvoy/Q8sVRNRS0Ph7hTrdUQE5VEva0eusuLOfcc8ps0v5FOvF
         OceEzmKtg4yk67Y7AJ4AN11CzaPf+GU4ZeZkA=
X-Forwarded-Encrypted: i=1; AL+hErFfBY0gw82jt6RcNEjajRZbrU/GrDk9BfJWf1Ymk0NJHrDXIHYjno5lcW6BAxHLX7wd9dav7z66vBVy8IY=@vger.kernel.org
X-Received: by 2002:a05:6512:2343:b0:5c3:6b86:cfe8 with SMTP id 2adb3069b0e04-5c3b4a6cde7mr286119e87.7.1796783343183;
        Tue, 08 Dec 2026 18:29:03 -0800 (PST)
X-Received: by 2002:a05:6512:2343:b0:5c3:6b86:cfe8 with SMTP id
 2adb3069b0e04-5c3b4a6cde7mr286112e87.7.1796783342743; Tue, 08 Dec 2026
 18:29:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260504073422.1130008-2-u.kleine-koenig@baylibre.com>
 <de7acf2e-e07c-4a94-92c7-ae0c9311c8a5@broadcom.com> <al0N1wqMD-_z8Uf1@monoceros>
 <avQufBv3rTXt6Qvj@monoceros> <axgLg4dDJ5zLSfl0@monoceros>
In-Reply-To: <axgLg4dDJ5zLSfl0@monoceros>
From: Zack Rusin <zack.rusin@broadcom.com>
Date: Tue, 8 Dec 2026 21:28:50 -0500
X-Gm-Features: Aa3M54p5Agkx583mFV1blk2mIpC8UHFgd8BnsDkQPXmd_hVm2IEk9i6ZVItjGJk
Message-ID: <CABQX2QOwQBjYQB7PEs-=1C8wc10aUjC=iRugU01PufEqMVVsZw@mail.gmail.com>
Subject: Re: [PATCH] drm/vmwgfx: Don't use UTS_RELEASE directly
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Maaz Mombasawala <maaz.mombasawala@broadcom.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Markus Schneider-Pargmann <msp@baylibre.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000eda77906622a38ec"

--000000000000eda77906622a38ec
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 8:53=E2=80=AFAM Uwe Kleine-K=C3=B6nig
<u.kleine-koenig@baylibre.com> wrote:
>
> On Wed, Nov 11, 2026 at 10:00:46AM +0100, Uwe Kleine-K=C3=B6nig (The Capa=
ble Hub) wrote:
> > Hello Maaz,
> >
> > On Sun, Jul 19, 2026 at 07:49:26PM +0200, Uwe Kleine-K=C3=B6nig (The Ca=
pable Hub) wrote:
> > > On Wed, Jun 10, 2026 at 03:04:07PM -0700, Maaz Mombasawala wrote:
> > > > Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>
> > > >
> > > > Sorry for missing this patch earlier. Unfortunately our maintainer =
Zack
> > > > is out for two weeks so we'll merge this patch at that time.
> > >
> > > You're saying I can expect this patch to land in next around end of
> > > June?
> >
> > It seems I could not. This patch is still unapplied =F0=9F=A5=B2
>
> Another four weeks went by for this trivial(?) patch without feedback
> :-\
>
> Does Zack still feel responsible here and has this patch on their radar?

Yes, it is on my radar. We just had many fixes that needed to go to
drm-misc-fixes so I wasn't queuing up drm-misc-next changes. I'm
planning to queue it up sometime this week.

z

--000000000000eda77906622a38ec
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
xdExxGNLq9uxbP924CHmyEC4CbxC51I9mrAXPS9lHdlU6xAddGvOsgF70Bl9qdvgqAzj1EpTpjqu
U64W+0sU72yqJX/gmuisptReYZIRQz6Pycuv0o1F6x8Q1ZABN/MYRSNGjuoNo4dwWnjiLlAUUBBs
/2Rq/kW1NPtxWyYb2m/6a9T+JXOO4EG9g65Va3bk1hg6QDZhrL1jSlov0AjpAl3PYyONtYcNPfvS
QOAqrLQIhWcCl/shEIMZ1qxZlnYGH4cCAwEAAaOCAdswggHXMA4GA1UdDwEB/wQEAwIFoDAMBgNV
HRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5n
bG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYt
aHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFww
CQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRw
czovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRw
Oi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIgYDVR0RBBswGYEX
emFjay5ydXNpbkBicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAU
ACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFI+Az1XxL634aylecqemNI8B3e1QMA0GCSqG
SIb3DQEBCwUAA4ICAQCnVvUwRitxjbMAX/hy7ILE7exPOp91wk6BPgeQ33wyzdNUH87fGgWfp9e5
QseH4a6v+1k/d/UfSZnAmaQ02+/l9iqVqPxU8UN+DCcajAOXFUUDgT/04Klk+ZyaaK9XP+I/qdeC
0vOrZoBIOeVrjknPk+H3Vibtgz5TZgf1VVkzYVSbtxzgFmb+qnuGX3uF5gCxLpUzveLjzVxUcQRi
140uDh2gT6r7wD85MiSP4NWzwyBoCiGoecapUSOGBmIH8OLPeFNSu0tm9oMTdmP9pRd1U8vJ8KXi
HEK2s+G90bCBWKbDUYIPtNEGaNbYHR+39bfkhKh5MW7QcjY8Lps1AMg6o57ZpUzKoBaQvJDSapDE
CxGWyl+LhwqayNSyN2YJ9xdfJ/px9KWz5aQck3pcn6Btf2knvlsBwup/Bd4U1WGPtvaalI6EqTlB
5PjUxGUky8Z9HPhrAxmgC7RVpUQfyCeUboYBlq/w+ZF+bW0R65ITuJ9FLcpfvS78Byfe4k0bBnJl
SNd/GwH7Eum7lKVRYQfV6r6kBfOCH1KcOboYxFZzGGvijaPBSZK5tajkpnccTtuYB+rAqwhcSHJG
acn3OxGYi9WPM3V3cyH7C54e0tCDhade9Igbt9wJiaoGF8lUxa7fi13bsQXD2DXxoKNDBLD1skfa
ud69Jmnvttt7sZyhhzGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2Jh
bFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDCqU
2SIMuM8/fjS+izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgzo96T9P80qJYR7zL
srqp3PQNDIExwyzO29+oAn51m8cwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMjA5MDIyOTAzWjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAY/DjS5SkiKAyevWTdUGTGLAcuQ+xu4hgr0s2ymrXPSDQ2N0zRPbf
TP5N9rjqvVwq269tHj5r9Qg2N6xr/W6yOW2J+GxhdLZuzPDwgShl2AGoGSjGL9YNW5Ngx6gv+QWj
WT+0TsZ+TSM8t+n+0ruxZ8trJjBausje8Mma0bKErY2qc9JBHUbeS4oCCsPzpiLN97FB5md1AUbw
8D3rMWkDxh8YjITSR3HMcFB5tNp53/+IPltsdYtSTDr+0oyxoruYBuG8qk3EIBLwAp7nI5SYz5+z
tSJt8tAFPI1Wvs+WnrO7W+bF/evUonkvJcAsr4UOgji5q/Ta81dHvskEThBRqg==
--000000000000eda77906622a38ec--
