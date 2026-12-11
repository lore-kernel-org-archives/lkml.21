Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990035;
	b=ejB94jO/cNPtEsHnL1eFb7Gb/IavXmMXU/+fEmOqrX8tdmz3Fdrlc8SMkItYyYuXCZJc
	 mnMydvJUxep+d5Nb/BVyqWz1+l7MY/z8+tmBrOj92BwzSbDenevO9g0RYazdPECTrBq5L
	 loGR0gbuNvx+hcmZrjv+cUCFHO1myCS1UZqt9nVk497wh1l9uV+WMMlQLffc4U2REzZoZ
	 rQmPutqfsYxFYbnfQnsm7hzV6p4n3I9usFQGaOgbNzWwG1gnJUHQB2FDnAEt5D3kNsCTT
	 aWisSFg2txkOxdKFm9ZG2wDDTRc6HsscDLX6yft/h6p+obKv52WTOeq3fldoENxqy9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=LxYBf748rptkuIZ2uxQyDqofigu2YwgARxnUfYUnyd8=;
	b=UIhUDT/EkIZRMQFpsw+ciulqT5wMq6D563JunLPF52Ddkgj4GyJUlSx0Z4hNT8QtHohI
	 h+2trRaNQqtz+1VtgUHwh9dQF2aAkSLxkrhBSPvxwQ1+XDqa3qKb5NBM8QYlKyn732Bka
	 zx1GWuMhbyHlIIad6JIolIygchfWIkRvTRhbpJrmly2znlFzplqBEtmO96rCGakfG70y6
	 yyQdFfUbBDEXmbuNc99gfA7TaKkHwZS+qkDQOeGVnHrhzZaZOQmnd1sOt6VmbK6/LHS9n
	 Wj+d3XrLhXSkn1eohABL1yib3vrjANSb6MXZs+cG34HADr3g60IgpWwElVKFVK3z6BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NCXXlQV8;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3DA606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD3DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NCXXlQV8
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso4852325e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796990033; x=1797594833; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LxYBf748rptkuIZ2uxQyDqofigu2YwgARxnUfYUnyd8=;
        b=NCXXlQV8zHswyFGzE73Ed6cW2C+dZWoYdGRakDQVq20TBoQ+KtSxugtSqitPwDyvLS
         4lrORTJSWnmANaqpzM1e6jPM2UqjT6crnj45+vqEgwmIvi3FDn129SSnTRHJu6oCSQWO
         v+3wzlVSHk2Lmqw+ZIdInnOy3v2DcKBAOiIv30K758NXzNy2lv8/KKlnGBuwExAWKe8y
         HGbSypsBMeJFndmLVHShHDyF/pkyplYAzmvwRjfr6BeRtMfKDboVOQwmc46pLfq0JVGB
         pIpo1xBuHdZgvikR2PN5S6Rzolg7LdhCxp3zggev08Qh57ruxlXN1poLvtf9DJbhFolx
         yXKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990033; x=1797594833;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LxYBf748rptkuIZ2uxQyDqofigu2YwgARxnUfYUnyd8=;
        b=b5R+APEB8j+9A5+9RgHkvdq17167NDS2FSg65b8lB3QotMO8jMazQWUHqGcf1N4Cqs
         Tj89gNxAJIGrZEHmZ+62+QHP0DCgFUZVcfP6SDaLWPrSJcVlHofNEt4DvG9H05WA/n/Q
         fsywPmHWm1x/ByZgv+WhgzS6De/yXrkOhhjhtgJcxoZ8Na8EHWbzvtBqVbiUCYAwWRs7
         Y0wPfL5N8JnfJ5IB/fSU/F0TOatyPVxw0z47RnDMi5hZAwA2nTF//3ZXr7lfAZLb1+J7
         YugFFVr+9jQRBEvPgDh+VLVtdNimjkdpvu3UkTcTGgRRUMXGrRvPwkVGW3OAjjSmLLvf
         9/qQ==
X-Forwarded-Encrypted: i=1; AL+hErGw16Q6jLS4AOHRnqhUD9FqvufLSmiDFnrgq6JvoWOdm61FGqhawWlR9N+qPHMWubHU0nauxrpUfhKj/mc=@vger.kernel.org
X-Gm-Message-State: APuU4Z81f8G8MwXyat6sbJc34JUOfk4H7/Wvoz4aam5j4XEbgc+vVKOD
	/Oefz6zPQ4+32Yt+iiKBunwxNMsV0WhS+somxr4aBu7oncGIzdJooliGNXDH5nQjClWh
X-Gm-Gg: AZFdTZec99FwDB66ivP6v4Vf1tezQwmtOFED+Co2OJJnpaMEg8fJiWHEKIHyBfkGmxa
	3LtevWVXqLIJ/INd7Vv2XZYO7U5KCcX77A1ymDyJKFXWRAqUBTenzFaQ4aVhkRhng1lbpwykBpa
	VCU84a760SejimpM6tmv/9kLUkeEqbFfUgyvhyqpkkZE4wrfYftVs7M/BmLjyHhzaLMJuSfZgWR
	ICpqFD4wKlSzzb6G8ddOGhubYZ/8NBwJrbziMLmrjP41B5koB7eBUKTkWw+LWVrKXzD9q5zoj4R
	e7hEXdzKBBLJKKpLPITN680bv6izdrg8zQvMJmL3yQnuL3BuhzeZp9brbkWl+3UnEvV65W0Yg/B
	NiG9AH0Zup0547AcEBP55yhGc7X4JzrUJ27oyWr9z+nf09xr5B/q/UlIq71UJLnhYbfrPq4GRYA
	XP2yy3NQrjkdlugDeIYI8m2tIiUw5nPtWVF+6e5s2H9PMPq3S6JsWPPAcvrMJ845Pzc1ySX9UTo
	pEnW2SDXBy7jzjlq5sdpCTpvoZLpv6Ppc51Tkrau40d2/OywQ+iip0CLZ5+mGFrwM0fM70HFc5R
	C010z8z39YAgOGyFB+6i+o11zLqBm1FSuzP3gy8iIVlvMDK7VxJ+O4ruO/LMPUQ=
X-Received: by 2002:a05:600c:8519:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bc27a543f3mr44974785e9.35.1796990033205;
        Fri, 11 Dec 2026 03:53:53 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm34623955e9.1.2026.12.11.03.53.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:53:52 -0800 (PST)
Message-ID: <0492a03b09ed36e72adf5978df65a41ba47a3682.camel@amutable.com>
Subject: Re: [PATCH 0/2] pidfs: Add assertions about historical versions of
 struct pidfd_info
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Thomas =?ISO-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>, Alexander
 Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan
 Kara	 <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, Emanuele
 Rocca	 <emanuele.rocca@arm.com>
Date: Fri, 11 Dec 2026 12:53:51 +0100
In-Reply-To: <20261210-pidfd_info-assert-v1-0-ec2389ca24a2@weissschuh.net>
References: <20261210-pidfd_info-assert-v1-0-ec2389ca24a2@weissschuh.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-10 at 23:28 +0100, Thomas Wei=C3=9Fschuh wrote:
> The compatibility machinery around struct pidfd_info only allow the
> addition of new fields at the end of the struct. Any changes in the
> middle of the struct will result in garbage data in the fields after
> the change.=C2=A0 Currently this is not enforced in code.
>=20
> The invariant was broken before in commit 701f7f4fbabb ("pidfds: add
> coredump_code field to pidfd_info"), breaking the supported_mask
> field.
>=20
> Add more assertions which will catch such modifications.

Hi Thomas,

>=20
> Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>

An entire series LGTM, please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> Thomas Wei=C3=9Fschuh (2):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pidfs: Move the struct pidfd_info assertio=
n to the toplevel
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pidfs: Add assertions about historical ver=
sions of struct
> pidfd_info
>=20
> =C2=A0fs/pidfs.c | 8 ++++++--
> =C2=A01 file changed, 6 insertions(+), 2 deletions(-)
> ---
> base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
> change-id: 20261210-pidfd_info-assert-5e43af07e620
>=20
> Best regards,
> --=C2=A0=20
> Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
