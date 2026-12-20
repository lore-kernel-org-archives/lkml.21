Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738982;
	b=S34AoEAgzRYrZMtP9Z/upFYz4hBdsaLi1Q8eaXSjg0qEJRcGBYV0XL/msKAbQmOxKj+l
	 PLjRQIrwcftzIjvqRz50fBiDynz1d5jEfWNu+GbEpzS76mNHBhzAiu2rrCWBx3HBW0CvW
	 mZTYXoA0xwdNZ3HdgeH4SCx3qLqQEyNX8JKrkApRV0kPw16f0V/MmIxBZYKPgQ1fsZZr7
	 4uMFJIQEvexYXnrZ/5L+xUB3z7TpxOTOjQcVuVjpopl3KrqHvjBoCP9/RtEaKANmMZF5A
	 9NJlIGLqnvw2otVolTOkbPo6NEoo2VjwYzv6MkyCAGECHEjrR925ui7goQwbMKYTcDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738982;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=tSgoyeFIMWNSgDu1TyjuEFieEBPNn8u9mv7Xb8cYhsU=;
	b=nu+L9yzaO5bzoLrX/LK9cofMCJ9rMWkJNXMPXo1ijybkvneExr5CYoPAsAygKkeFJ3rs
	 Voc842ipioJFcHdcawYKNjZyqtkYiSc+QkDjHAXWNhj3P9KQZ62fwSSJ/0iZ7CnVtmmMo
	 vlIuw+6NWY3gs0Eehw5R64uRALvJGSXrBrdhq1oRoGdJbdO1jP3L/2VhFAWUGCyqHTZlw
	 tHq2fnPQHcRG3n/dhvneUE1GQSUqt4s7iUnCdMrBNGpLeIJjX2uuJWnZ6BYXrfB2MyDbD
	 HySlRQjiUW0BLrdpYhFKfd1V5qbLRozkUCbm1bEJufOwGtNQnIkBtv5Xk4qDWfXsNbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="MLW0Z/RW";
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9110F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9110F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MLW0Z/RW
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1624186a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:56:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797738981; x=1798343781;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSgoyeFIMWNSgDu1TyjuEFieEBPNn8u9mv7Xb8cYhsU=;
        b=owOzQQEB+IG/u9ts83bNU4vtRrj07bZSqE6G7ybYG/UFDC27ZgxBxA0ElmyRwSn4HG
         /k3PO9b+ZSioF+EW31MH+/2oq9mDF0xvShBBcVV7AHHnfJGmEBJJ2KyA+3+8lS8xCUL9
         76pn/rnq4/zEkbKakV8FC3vfYw4VBlW3p1pGIuVoYz7b2cm0pwiDLJ+Tc+S1PzGImYMe
         yRi1oSW58J3Wn5LfTMS80UPyzxh0wF5JYymDLdKhjUHqN6h+fOthoXbViRcgYZn+1Wr2
         bxorEzfVt0wiLg+0w0cAcTju3S/2uoCSjhNejwHLU4F+nyNjdnWb6k9TaX8ShaehcR33
         9Ylg==
X-Forwarded-Encrypted: i=1; AL+hErEk/VvhTDi9ifBSWCQRVAM1UKEG9yhpixjqPB/4V3gnuRIgfdfA4ms7I9VjBz6Vo87O4/r8M4u6MDr7nhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDE9DckewXf7eq52S28Od9TmUpkoaG9EgPW2eCTeuu7YDAtGyD
	cHR9bvoGVtZo1ifENfC3Do+Kr0RE4jG8u1/ajOZqkdem0/S5ZOa/Sym2ncx6F5R+0f/yLnaf2z/
	zH588WDRWkmpNS/4NfnKyeuaCcQhVQmM7qy1ILIoiwe9dcGileFwwixVCDBikViB/uAVRXWjlzL
	MTJPP+ps60HbLxdwvEVni3JNSJaxoKCrOHAuMA/S6jCQg7fZ7TAQjjETsjEguPQxpdPgkK/Ie3L
	Bo35oC2VQaex+Tbtw==
X-Gm-Gg: AZFdTZfpaezU5iEyJRUKRmN3s37XCe8T7+LmsccmI7eLHLHcHPfg8LfG8iZMQOh/fHj
	SnHsV0BxyRw6oNUGCB4lHIk5s1XOTxJcF/QIDVkGveK7wqCUTMOBTdnfSpoThAupykV3PMuBhaj
	RPQHSXYMpB5VGK3oHCby/jCkJPBOksdu+rRviUUWp91zHWoKUZX9GhsBIhs5q2bE+AFZPZBMCmO
	48cyUd8nk9Fw0GbxOR6Br7ESSOVCtV/psdNJq4f7g6yA9sUDsnEKNri5aPZHbm8ymXY9oI7+Kxw
	w688itHK/BCFM0D6FrXmFGMcRAwCgIJUD0JFIPUhwCYsToT/QPGqtF4KInqR6+K+ArpzQxFdFln
	SdVc1ZtCy3EIf10K4cpyC4rRAMo/IWL8dqeZV2GkabjXl5Jlv3GovmzwD6DEw53m38amGrPTTUs
	tKdX01d1TLPZhc3CJ7LwK1ZIiuijzHy1mdEOw4TP6mjQ==
X-Received: by 2002:a17:90b:2782:b0:3b9:7d35:41fc with SMTP id 98e67ed59e1d1-3b9b69654abmr2373064a91.48.1797738980742;
        Sat, 19 Dec 2026 19:56:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c9340f6bsm1314923a91.3.2026.12.19.19.56.20
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 19 Dec 2026 19:56:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1470fce41so2972736e0c.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797738979; x=1798343779; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tSgoyeFIMWNSgDu1TyjuEFieEBPNn8u9mv7Xb8cYhsU=;
        b=MLW0Z/RWfOu1vDQXqTQsPviljYYev5iwkhSfJ/i8WEbjnunUwWDBdRhrX4YSbatI+K
         zReAtehceGIpPw0Y3hALJDUBYvvvC0UuU+GvGZoeKTPwUW31eRsTXABLI7YvWSnRKnGY
         8cPW9gXMlv57AX3dillzcC8weNk0ZU5bezam8=
X-Forwarded-Encrypted: i=1; AL+hErFgl1gpkBuSrkSImxxK9CuuPv12fMNFVedfm+to90F0WQtllvxINJT/7AgowS70CvXsGr9q3AwJRMvfmCM=@vger.kernel.org
X-Received: by 2002:a05:6123:2c7:b0:5ea:d03c:f0cb with SMTP id 71dfb90a1353d-5f1d9a279acmr1010174e0c.0.1797738979569;
        Sat, 19 Dec 2026 19:56:19 -0800 (PST)
X-Received: by 2002:a05:6123:2c7:b0:5ea:d03c:f0cb with SMTP id
 71dfb90a1353d-5f1d9a279acmr1010166e0c.0.1797738979214; Sat, 19 Dec 2026
 19:56:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201132011.2705569-6-vikas.gupta@broadcom.com>
 <179648197746.3146.17151739096735720714@kernel.org> <CAHLZf_vRgPf-ExvHNa7nh8KVLeSTv-ErDFv66XsCQt+rZ_CGXw@mail.gmail.com>
 <20261218071859.5672865a@kernel.org> <CAHLZf_ticqZP0P8NZx8pW9+YmPkfY-BfwDaSsHNnBSzi=JAByg@mail.gmail.com>
 <20261219062255.5780b374@kernel.org>
In-Reply-To: <20261219062255.5780b374@kernel.org>
From: Vikas Gupta <vikas.gupta@broadcom.com>
Date: Sun, 20 Dec 2026 09:26:07 +0530
X-Gm-Features: Aa3M54oa4jbUzIZ0HYCAiOhhM5kEzxxiUv8G8YCM0zW8-anF6zNxW_oPhYYHdVQ
Message-ID: <CAHLZf_tAA75=qOmG-vT8ZJ3OjRNKPKm=ZkY4K_M6W8ZEHsKjpw@mail.gmail.com>
Subject: Re: [PATCH net-next v12 05/10] bnge: add ethtool support to manage
 RSS contexts
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev-bot+sashiko@kernel.org, davem@davemloft.net, edumazet@google.com, 
	pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com, 
	vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com, 
	dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000004a13e3066308b90e"

--0000000000004a13e3066308b90e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 7:52=E2=80=AFPM Jakub Kicinski <kuba@kernel.org> wr=
ote:
>
> On Sat, 19 Dec 2026 10:43:57 +0530 Vikas Gupta wrote:
> > Thanks, I agree with your points.
> >
> > In the in-flight series the runtime firmware reservation is gone =E2=80=
=94
> > ring layouts are
> > validated against a local pool reserved once at probe, so the firmware =
can no
> > longer grant fewer RX rings than requested on the ethtool -L path:
> > https://lore.kernel.org/netdev/20261218055227.1230321-1-vikas.gupta@bro=
adcom.com/
> >
> > Please review the series above. On top of that I'll drop the
> > extra-context resize/refill itself
> > (bnge_refill_dflt_rss_ctxs() and the ethtool_rxfh_ctxs_resize()/notify =
path),
> > so the driver only refreshes its own default table and never touches
> > additional contexts.
> > If this looks good, I'll post v2 with those changes.
>
> What you linked doesn't build and net-next is now closed.
>
> Please post just the incremental patch for net-next with
> a Fixes tag to remove the incorrect handling of additional
> contexts.

I've posted a standalone incremental patch (with a Fixes tag) that
removes the incorrect
 handling of additional RSS contexts. Link below:
https://lore.kernel.org/netdev/20261220034942.1530928-1-vikas.gupta@broadco=
m.com/
A larger series that redesigns the resource-reservation algorithm is
planned next, that
design also never touches user RSS contexts, I will send v2 of that
series when net-next
opens.

Thanks,
Vikas

--0000000000004a13e3066308b90e
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
ZKzsTDzWEhPsCM5DcbMg/B7eD9n+rBWHxsk+yKJKdkLpkpTKdxxTd1Y5Ln+k5KCTjxlCUQQ7Q2Zz
qYU8bfRq5ZMwUVJD3NZCqEKbEIgSX2vXFS61zdPwnLyHyaC/erAWmgHLu4kzpk/V10NcnUjX9FYK
f/Ggi9MeMNG20gEIUbCg3RgYf89YLXUJDOuoz/Yajw/VuiVlwS81wF44DmJhAVcGzrI00uydpksG
oQY2qVlhYsvNTqU2V/uaBrKQnyM0PkU140cCAwEAAaOCAdwwggHYMA4GA1UdDwEB/wQEAwIFoDAM
BgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3Vy
ZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcw
AYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIARe
MFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZo
dHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBo
dHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIwYDVR0RBBww
GoEYdmlrYXMuZ3VwdGFAYnJvYWRjb20uY29tMBMGA1UdJQQMMAoGCCsGAQUFBwMEMB8GA1UdIwQY
MBaAFAApNp5ceroPry1QLdugI4UYsKCSMB0GA1UdDgQWBBQI6pBWVwIN47wGrC1m7lYfqN94QjAN
BgkqhkiG9w0BAQsFAAOCAgEAOdSnSEyuTvTtsnmEilB0JfgRKx1MM7kNdv0pfWcINJhssfHD8Fc5
wm+JzenYR9yJAkntX0Lr9yv+OG0Jqhvy7u9gKljfI4jXO4qxZ2jf1YvI+fDK29/NV3JAQuipT3Vs
IxBI73CQO11VwMePOTsUNM1s+9cWT5zLuqOEEu+95jRo5KEtH1/4nahrToLU1Y+flylsBaAUhB72
KoBBzdewa+psa32lY8X23AWDoczIlUBmPt0hmApBvHOUCYszSiBu4/VhVDuq2iMBtnYAj2j9Q7Ct
pZHPj6fQv247S9dTDDym05r8arHAsUw7B29KvPfxeaqexL4gwQQjIsfdZeh88XYLXA+mvEej6OlO
YO3546G7bczFxIjO6V9RrvYEeAb+n7udXYymuIm02XtxIkr/Uk0gRuFoOpG2Dw1OH8xsOUER1+16
qGb2QKMgaKL/IIM3gXAuCxNVBOT+Fj/wh5hw7MFvTTXPFA8IKusoHZYpxdrr9xjoJ/wt6j4/E6K4
IO/WuSc4nM6kshiwIu5c6r97213ZtJFOrjoITiBIYFP0WQsTsEbWvaBX/7daT5IVr9rvCOCk2JA8
bOWwP4OYXCKJY5nZOntb0ECSI7RM0kGelGY4MAD42+OBWHxKU1Qvt5WK4kIXdKpdFp9Drv17PyCU
dR4AvAJyWnkqZyi5QuRg/hMxggJXMIICUwIBATBiMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQKExBH
bG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAyMDIz
Agxt8eaxmNwH4eu5pUowDQYJYIZIAWUDBAIBBQCggccwLwYJKoZIhvcNAQkEMSIEIN2iYhcRMQlB
nrI6xZrY4tJwSgB+zeFsxV+98iF3JRGUMBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZI
hvcNAQkFMQ8XDTI2MTIyMDAzNTYxOVowXAYJKoZIhvcNAQkPMU8wTTALBglghkgBZQMEASowCwYJ
YIZIAWUDBAEWMAsGCWCGSAFlAwQBAjAKBggqhkiG9w0DBzALBgkqhkiG9w0BAQcwCwYJYIZIAWUD
BAIBMA0GCSqGSIb3DQEBAQUABIIBAGxSp3doUBMKN4JdDVfJPhKdaAI8rtEHsX+ZU1gKtM+zMfPY
0T/43JNS0ooiiWpZrhl0pAq9ylnTaE/uvAVneO+ylT9JEYAI28m4Vg6n7z8058RaEhPzOl36bvKJ
7rmwwCW6IU4Bn1dDZdYfcxGsz9vaX0mpK9ec9PkBIUMGNnClF5PKIE6e0Ndg8Ty73/gpHMi877wB
Lfs/mylxaDpVYsz/DNEN1v7vQcG32T6dP/qGzAm8vSrvHQMOpjhTyVEp5QGmbOxGCT7/zYdPQVL9
E2s0TGA3pDIso17AHy5xIuxya4FWyqrivVDEbkBljXjmIfSSMzWaOXgQJ0nmBcUYFX8=
--0000000000004a13e3066308b90e--
