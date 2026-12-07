Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657573;
	b=5mjCuWxCpecMbNAklIZTQt3oL9DBg+lwu+LRaJ/6DdCmGfQbTAyuZLhIFgNySppTE2wA
	 PQA8UKaf9ugc5Z6t6QheiCk6swHZQ3e1/HVBvXpaqzn18m3a9WpfZYHrSqeZLQxdO/5NC
	 qO5XJGEo9DQHB724aUUulEo+t5ci6enWQR8E2Mku4InSgc8RTCR6kBMlYgpkzZbsX15ms
	 qwM6mH+thAQN/WoHTA8hw1DtdcSoGUbL5xKbz4eqFXN8UThWhLczFEiuoSAke1hGZ06vr
	 HJkqPkc/djWtGULliUx5J/UiWP0TcI93uSIIn94z0bmKTJuDtXWoR0HSLjv3CSozbWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:User-Agent:MIME-Version;
	bh=kc4N7uJXzPNwYxZ8LpVxmTTcRs0w3RD/T03d+/xdDFU=;
	b=ncaHPsjb4yMT/ZlGmsp9j6ui7tJ+1Vs3juDnOUYVWH3IAdbQwCSBrm+ZISi5kWNuvcfo
	 MJhFyuYrMBxamYI4gkBLRGjQSeAd0/bHDlY+J4cB5lehdMiEALMOCeZHRkdaSBjvsYt1v
	 JsnUnXPVIaIqy/1fWlDSXgZWvbsLZ5gW7qyQQIcpELYiW7B+6zxRkzX2pscsni/gmYhaf
	 SM+DAEUCQesO37pbXIdJcLAsa1jbe78y7oDXDu+KODibOTrnY884F7c5g8Bb0r0gY5Mzx
	 sRuLkQXZG0Cy/+xO6kIff01xHfcyhDQPQFlpIAkmcnRF07oFwiaNswPYgIUr3CReDgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ndufresne.ca;
	spf=pass smtp.mailfrom=ndufresne.ca;
	dkim=pass header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=P0uBC8c8;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D067F606A33F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D067F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ndufresne.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ndufresne.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=P0uBC8c8
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f039516555so343927e0c.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ndufresne-ca.20260707.gappssmtp.com; s=20260707; t=1796657568; x=1797262368; darn=vger.kernel.org;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kc4N7uJXzPNwYxZ8LpVxmTTcRs0w3RD/T03d+/xdDFU=;
        b=P0uBC8c8PYRGZRKNgkMRtDjbabR/z/WKAplJ0JjuUePpGcUhhn0exKkYnifBS5ab0u
         YnpV4m2KVOsCtCZacJ0Vw8mMUKcLqH88JZ4es5G6keooDI8vKaK/8vnf1257FgodtLLJ
         xuzwobImnAgwkxAEd6a0R82nJsSd7sXRaqmUmLRsyPePQArn/A2aoyX28gsvCVhxqfWK
         Y9koht9/khwSaVTJI/pzTrUbjSoC+JhMvEdBr3qsVryhrWuJAPj+fnaBhTwozpaYFwo9
         bexNHMddyC4YO4JRXQTDnBct9uTZwkbHIpsM3hA4nzy0JLFTU0l7tN8LErD0RFTueh3h
         dCCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657568; x=1797262368;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kc4N7uJXzPNwYxZ8LpVxmTTcRs0w3RD/T03d+/xdDFU=;
        b=YHzatLnWLO4GuQQHetFv02gc+iGMPH5aR9ZdlGrIPxWxp+pm2QOEn+0VrDZVqBRovJ
         Z+/2Oy68/gdOuLGGRigu92vhYhCWD8p+vy3jzJnjF0mtfnkPgRVdIxPn/XwZBBJL6i0Q
         Oep8IpJQ4Ucz/7J9NkS/AIV22JRcfA+Xf4N1EW6ClgSn3eer2uyELZOZ6H2+/paszp1A
         S/V2DsutgjvMyedB41l+77U2XVNmb/fn4KyQD8OXVbwG0PTtPIWqQDMUV+FykoBe4iaz
         xgwakuu3uDuuIuaec27hBXoZNd58vaUBhsd3VZ4AAWQwFe5cgZvSzR4ZuWR1p+1Yi9Pn
         48Wg==
X-Forwarded-Encrypted: i=1; AL+hErGNbTORHQYdKDvBE84ze7Oa0VqZKjpXKFoXL+YxpZRvhh3+GxqRrC5s4H6f3oct3qqU7Ak6DlONQOd7WjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMMoDcY+lvQAPIBDN1Czb6aVye6n04Lx9tFjjq+p9a9qW7T2mT
	0a85H2SPRwEQhdwKXvmRujnxWVwTxpwQYp6g7U0WkUOoiYby6HfrZBjPeqQiFKVT3tg=
X-Gm-Gg: AZFdTZcUDcBzXPV99RNEfLXC16ZRrnX9ex4BizMofr/U9siL9r+yYXCxrbaDLnytzMy
	P34MNsFs9GoU/mu4YmL4frSRFZW58KhFNXpYQji5z8wwEoTnTiGKMh4Lz1pwUlNgeBkCpCDnPlL
	xFJ6+f9r88nsuqtLlhvqZ7UmrHBCa2006bfTWd6Wf1p/4yrWfivindHV9T8jm+AlyBKhkzxLZNF
	K7Y1mD6cv2svOVGtjmzqGCAFIzDNbKqifrQAlGNBqVEGXksEHd2HziLQGCGGcNKaRxVSkIp27Hi
	xBvfEQnmMtmhQnPq3nNlHuq2mgB7SHAwaQwfksfgOCg+vZlqUxbB5csV57x9TIR1q35Jf4Ph7Dg
	9kPIfRalk0WCeMJGDz3NTWAYxzzykkXK6+qPbCRXgQjhJwY3Evtf3JLITcE0BAR4+NuPskV6ARt
	ggmuP7AieQ7AF1uiyrDrEGVtE9k2XN2Z2YrKpRAJxCng3KhKZSmA0s21xpQBtc9j5gR6eI9K9cU
	5RH+5np8VI83keKZlAKalb4X2VSN2r6VKM7LC2tOqBo2Al8q+TDl5+ILhKTTMWy3fTGX3h7H4Nx
	OJuPjaSk1Ng+ak3a0z0DsxIApejN85zUOlqY0x0245FuCUjddJTmB6Q=
X-Received: by 2002:a05:6122:1d46:b0:5f0:3ef8:6369 with SMTP id 71dfb90a1353d-5f03ef868eamr1700513e0c.9.1796657567739;
        Mon, 07 Dec 2026 07:32:47 -0800 (PST)
Received: from ?IPv6:2606:6d00:11:8ec9::c41? ([2606:6d00:11:8ec9::c41])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3ecd41sm7136412e0c.12.2026.12.07.07.32.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:46 -0800 (PST)
Message-ID: <55da4e709ffb199b2e3e661cc81459de0b7d1261.camel@ndufresne.ca>
Subject: Re: [PATCH 0/5] media: iris: sort out the 10-bit support on HFI Gen1
From: Nicolas Dufresne <nicolas@ndufresne.ca>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Vikash Garodia	
 <vikash.garodia@oss.qualcomm.com>, Dikshita Agarwal	
 <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar
 <abhinav.kumar@linux.dev>,  Bryan O'Donoghue	 <bod@kernel.org>, Mauro
 Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil	
 <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 10:32:45 -0500
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
Autocrypt: addr=nicolas@ndufresne.ca; prefer-encrypt=mutual;
 keydata=mDMEaCN2ixYJKwYBBAHaRw8BAQdAM0EHepTful3JOIzcPv6ekHOenE1u0vDG1gdHFrChD
 /e0J05pY29sYXMgRHVmcmVzbmUgPG5pY29sYXNAbmR1ZnJlc25lLmNhPoicBBMWCgBEAhsDBQsJCA
 cCAiICBhUKCQgLAgQWAgMBAh4HAheABQkJZfd1FiEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrjo
 CGQEACgkQ2UGUUSlgcvQlQwD/RjpU1SZYcKG6pnfnQ8ivgtTkGDRUJ8gP3fK7+XUjRNIA/iXfhXMN
 abIWxO2oCXKf3TdD7aQ4070KO6zSxIcxgNQFtDFOaWNvbGFzIER1ZnJlc25lIDxuaWNvbGFzLmR1Z
 nJlc25lQGNvbGxhYm9yYS5jb20+iJkEExYKAEECGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4
 AWIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaCyyxgUJCWX3dQAKCRDZQZRRKWBy9ARJAP96pFmLffZ
 smBUpkyVBfFAf+zq6BJt769R0al3kHvUKdgD9G7KAHuioxD2v6SX7idpIazjzx8b8rfzwTWyOQWHC
 AAS0LU5pY29sYXMgRHVmcmVzbmUgPG5pY29sYXMuZHVmcmVzbmVAZ21haWwuY29tPoiZBBMWCgBBF
 iEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrGYCGwMFCQll93UFCwkIBwICIgIGFQoJCAsCBBYCAw
 ECHgcCF4AACgkQ2UGUUSlgcvRObgD/YnQjfi4+L8f4fI7p1pPMTwRTcaRdy6aqkKEmKsCArzQBAK8
 bRLv9QjuqsE6oQZra/RB4widZPvphs78H0P6NmpIJ
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-QpqBAf+uEw2nvH2z5W7n"
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

--=-QpqBAf+uEw2nvH2z5W7n
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le dimanche 06 d=C3=A9cembre 2026 =C3=A0 01:09 +0200, Dmitry Baryshkov a =
=C3=A9crit=C2=A0:
> Implement missing bits and pieces to properly handle P010, QC010C
> (P030+UBWC) and NV21 on HFI Gen1 platforms.=20
>=20
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
> Dmitry Baryshkov (5):
>       media: iris: give the gen1 encoder the visible frame size
>       media: iris: decode 10-bit streams on HFI gen1 platforms
>       media: iris: add NV21 encoder input
>       media: iris: size the encoder buffers for 10-bit input
>       media: iris: encode from P010 and QC10C
>=20
>  drivers/media/platform/qcom/iris/iris_buffer.c     |  4 +
>  .../platform/qcom/iris/iris_hfi_gen1_command.c     | 80 ++++++++++++++--=
---
>  .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  8 ++
>  .../platform/qcom/iris/iris_hfi_gen1_response.c    | 34 +++++++-
>  .../platform/qcom/iris/iris_hfi_gen2_command.c     | 38 ++++-----
>  drivers/media/platform/qcom/iris/iris_venc.c       | 91 ++++++++++++++++=
+-----
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 36 +++++----
>  7 files changed, 218 insertions(+), 73 deletions(-)
> ---
> base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
> change-id: 20261125-b4-iris-gen1-10bit-fdf18085c4e6
> prerequisite-change-id: 20260708-iris-vp8-8130cdae989d:v2
> prerequisite-patch-id: 626f96eadaad3cbdbb42fb21afbb1bf84deb3c78
> prerequisite-patch-id: 4bf69def16b7dba300d296532d15e98e249d3a2e

[ . . . few hundred more ]

Seriously!? what is this based on?

Nicolas

--=-QpqBAf+uEw2nvH2z5W7n
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaxbRngAKCRDZQZRRKWBy
9KLxAQDjwFMqgBgn/ltQen2vDc7gWFS3eVRwUD8U3T+LPin9cAD+OGimGtCbEYbT
LI1WvfzeDtOvoTTTbyUcpvPru1Cx9ww=
=iZfi
-----END PGP SIGNATURE-----

--=-QpqBAf+uEw2nvH2z5W7n--
