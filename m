Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659895;
	b=IIGToK7DqBzbb0HFC2OhBOvvuBPUsJYwhm6nIpeoiYlHqHJBpYfiPTb+ox705x6I0yIX
	 115fBTPYi9/RzZ0hKbuB9PjQbFBxD7v/12UHuMSsXnBcF13z58tOYSNZteHY4IeWNF0Es
	 R2Pwo/sp3Y6oXOZUgQRGoAlb/JYr8A3I/sZTdMm6WoscPd9EB4LpvVZby32CLO5ZVoOUf
	 iee7lqcx1Ur1qRnsKbhZSdQ0SzTm5esNtGhOdXw5jRpnhiH+GVP9CK3LNen9yUXQKihSK
	 n7QsJpYn33HvFtLMXbuCjB2Jth2B7phKDrgkS0OqQpZv/p7pWH0HGGWOoWZuYM34StQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZSTyHHknIwp/AlAyXIWoX9B2OXf1808ob9ULUgt2poo=;
	b=HgRiBBNGAJ6gid4ZQRGbih3654WTHD3PXHOJMEWoYFgBQFX8VE+OOjLNgqnhLV0eWKx9
	 4iV8kFyl4Y146AUXPYQdkUwYfeVse3n2VZ+MgjAKuFhXvvBakkHGUJJz9ziJmhPABJQAo
	 61wJGyIQhYyi4Klc0AfjBVEW3mj5F17XHQIGspmnWaU0s3hVsH/ObqHS8ObkVeiUFA94U
	 Zu1htyMTOqA1wy0aEt8Tkv8IjhFRMZ1Hqizfm2l5HCzapk5p8FO7TpYzRQKSfyRNKj5oV
	 hcSGcF61RB04zkiLS6vESBc08pKqSBJIoPgetdWcXuMEASA0sJZPDuS6sAdgSqxtBfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wswmtsVa;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 436F6606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 436F6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wswmtsVa
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so50599895e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:44:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659894; x=1799264694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZSTyHHknIwp/AlAyXIWoX9B2OXf1808ob9ULUgt2poo=;
        b=wswmtsVaMvf9dBN3ZHWRtKfzg/eWiOK7+pS4G9YZtT6wwIyvapEvVzQdukOEIANIm1
         POnL7uIRmmqWZIrj11AarkTFBt6mbF/mWluOzrp45wNY/+/mKK51oFK3xXw3AiFB1wYP
         sb8U84NziLgoEDQ2MahdaDEoEz2khrB5xcbc/vYyxccEdYf78aTaYFwxCCGtCSKL+VPs
         KSWSXgnrOL2Qnqrr6Z9v3LYyIZP9rrmTRSFwcWHqm1oSiagPOyds+logRKCoK4uV3cAs
         no2pp0QlR6WZ21OGGGDlKYxvGiV8I7dl8pt636ebAYDK2ST6QEgzTph7xiVxE0Lyfbdc
         nmzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659894; x=1799264694;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSTyHHknIwp/AlAyXIWoX9B2OXf1808ob9ULUgt2poo=;
        b=uOEXheHQPT3kb/3x5hSb5jRal1jzBV/XoEd2i2CZYMenPd69273Pp8osmfWTPU0+BG
         VId3JPCyvRivDb1laN1zf6aXqrPmluhcEw+pBV8EgKySDLyzTpaplczQ0tJ462VH7LDO
         vs30cMk6UOH1gD0aXDQXcmkrL55lF8Bn4iG26PkdI8WluGGJv1SfID1sGTFuue1MqgPZ
         1GJJ5omlQDZACsbIFTuHx0UqD09EA4p20ch1K1C7oErNCnj3X9chmk3yPFe8VUm2Rohx
         rM5VEp/s+YKF0O/4GSInJnSUVfu8HnNvfrvxpR/anERdMuMpFpCYbZlLI/clRSfiYp8K
         Bivw==
X-Forwarded-Encrypted: i=1; AL+hErHcSG707o+a560vIF9FDugGLOvduRzxEK4U6X6W2zi8zudRDU98jQdtvWR4Kg9DXsBgirKSgCUEC0wYFng=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNLpnd54lb6pkdpsi9CDYpJB57IHPSL7ERxVzPBbkNYiFLwwLY
	AaOQCHHn7Alr4gWyf0j18wXXiZrjWs2GEaL/TkFs15KWjtBmAhu7tGlsH+XZuNqo
X-Gm-Gg: AZFdTZdNXM7ZcCYAoCMKEoSxkVjoiFoPggVDKk5sMC3j/th/wxquvE74phnnYH8gQom
	1ohlCob7gr1Df8e3vBP+zW4qvdff41tf6V/geGkgnvpvO8VG1tpoxA2jpV/jF5oieMohpPcWNfe
	Ndukc66T1KXr07Irsm/zXI/9R0nJcIzKwjuYc8lnYvWxLcmyFCBfPvwmvpp0fj+X2ud838TUaiL
	IBTcV0D+kmarJhlkGuwkiyoKBDQ8+ecobBSniXKm8I+GwFcnGWSY3YVhUBXHfXK9iUJMscTP2ox
	Sv3GIONvNONk8hkjX2hoNbEtEHb3D/wG1YN4LUjuT9RL3kmquW95e0dJVCcp3H9U2D+V3eGM0Tf
	U5jdUtrFCdvT3govoHMv7Fri5IAAm9Y63jDbnQtXIC3bbXNX1agWUvABT7mZClDxg8oFwZlgieC
	35Jte0gphovqHai12Q5gD5nxn4Go5enqPthSxur9nB7jBTVHLqUDIP0a+NMIa3XJN8jdbUZRBoD
	+TjsRPH2bYeIgJUGSG66vPXRZ+a0qnAV7rWhCcf1OGUgp44m9cRJVyfVUlW3zQYzLxYm87uLdHo
	hMaCKIA6e48IOoWLEfdovG/fuFbfRsVP6C136jxIm3Es3SWF2fWhWgsOR+Mb0zKILc13Pmjy8yG
	C3gBq054EJDM=
X-Received: by 2002:a05:600c:3b8b:b0:4bd:be32:98b2 with SMTP id 5b1f17b1804b1-4bdcf891323mr408149515e9.9.1798659893639;
        Wed, 30 Dec 2026 11:44:53 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm757402485e9.11.2026.12.30.11.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:44:53 -0800 (PST)
Date: Wed, 30 Dec 2026 19:44:52 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?= <linux@weissschuh.net>
Cc: Willy Tarreau <w@1wt.eu>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/5] tools/nolibc/nolibc: detect multiplication
 overflows
Message-ID: <20261230194452.761074b1@pumpkin>
In-Reply-To: <20261230-nolibc-strtox-overflow-v2-1-5567bec69a72@weissschuh.net>
References: <20261230-nolibc-strtox-overflow-v2-0-5567bec69a72@weissschuh.net>
	<20261230-nolibc-strtox-overflow-v2-1-5567bec69a72@weissschuh.net>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 30 Dec 2026 17:35:26 +0100
Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:

> The 'val < old_val' overflow check does not properly handle
> multiplication overflows. Depending on the multiplied value, the
> overflowed value can still be larger then the previous one.
>=20
> Add a dedicated clause for overflows in the multiplication.
>=20
> The test works like this:
>=20
>             x * base >=3D (1 << 64)
>     (x * base) >> 48 >=3D (1 << 64) >> 48
>     (x >> 48) * base >=3D 1 << 16
>=20
> base <=3D 36 so the final multiplication is guaranteed not to overflow.
>=20
> Fixes: 0cf24d36bb27 ("tools/nolibc: implement strtol() and friends")
> Suggested-by: David Laight <david.laight.linux@gmail.com>
> Link: https://lore.kernel.org/lkml/20261220075925.47b4482f@pumpkin/
> Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>

Reviewed-by: David Laight <david.laight.linux@gmail.com>

> ---
>  tools/include/nolibc/stdlib.h | 8 ++++++++
>  1 file changed, 8 insertions(+)
>=20
> diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
> index 63024d383667..2019093e38a3 100644
> --- a/tools/include/nolibc/stdlib.h
> +++ b/tools/include/nolibc/stdlib.h
> @@ -494,6 +494,14 @@ uintmax_t __strtox(const char *nptr, char **endptr, =
int base, intmax_t lower_lim
> =20
>  		nptr++;
>  		old_val =3D val;
> +
> +		/*
> +		 * val * base >=3D 2^64 if the top 16 bits alone force it;
> +		 * the rest is caught by val < old_val
> +		 */
> +		if ((uint32_t)(val >> 48) * base >=3D (1U << 16))
> +			overflow =3D 1;
> +
>  		val *=3D base;
>  		val +=3D c;
> =20
>=20

