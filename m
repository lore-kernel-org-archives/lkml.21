Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892656;
	b=Sd5Ts5sVTlSJHudV1sfdykr6PhNlNj6pXmKPC+DNka4i7Pxa1IgP9hNt471xonPV6Fax
	 +ihKbcvzWiZri4JgndP1rDUO05ZvD8PeaRWe3wC8sKQTf/A6y2rqYVY+wjp3xDTGBrfvE
	 JbI+oHyDlTaqQBTccE3kzwTayX7671B4eoMm5Xag6JSfKZtjc4Y40umceMxoHPRJQGE3N
	 1s05UISvB7sbKmqrL1Aurk2iKGepHdH7LgETWEDHlCw9zo14VXuyLNs6GcnxE/WZH4Inb
	 RBjI1spz0l79VcmqPJEnyBtPSDh8QHUeCVZqdRCyjJBRSl8GutUsyIAoRReUK3uQfYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oHSItOP54w65WNnrKhfip7bZb/BN3OA3vNwmTI9mbCI=;
	b=XuwPgY/Di015Q2S3kZEiF+XUM5+pqPs0ZO/gh5E/9+7RbxMf5UQ8cwIbltRBB0pqbYlR
	 TNdLtfKCD0pIaozfzU8AL0hGU2IvCyktLwOvMfogqkQV1SRi3Pt3jrlWdl50X8u9bSeV+
	 vRYVZUMG5nUDvpeutQrbk3aY/J2GmxucRq0tT9Nud98sj9pj6mN+E5MphRJeYwOZ+SnB+
	 SQI7LUEPyIfx2T4A8qqb7FR5x0DMH4Swl2MEyVGyl/pXaYUSk1pqSuY6STh/FzJAawFgQ
	 1nEkOve+wr3lF/xsy2PkYNuFWABc+9Z28kwkfOeP8uKz2tmHUtc02akRFi7+H+TidyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTHzhH6Q;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B444606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 12:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B444606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTHzhH6Q
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so66718885e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 04:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892654; x=1799497454; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oHSItOP54w65WNnrKhfip7bZb/BN3OA3vNwmTI9mbCI=;
        b=aTHzhH6Q6Jf46lpjbIHPIgG5Sln9ayumcz8iLL90msuwyyBxWOj+wVyw6+0u9pn/KH
         tIy1vqEOL2MXe48bonH5gxH5qbfIt1/eFFtYgi2Q2ArN85xCXhgJCd8rbhlk6+9LyS4K
         17RX+l4YYlsjWyfkINT5gQQGelgdQlmSeiMlvfGTDRtTrF9/ShegWeWDnPNT9Mx8RmDC
         e/y6mza5nkegRJCk0yGsQ/lA/+gRrRhiXeaN9Ymi8PBmZed7kKzKHcoiRuBVTiYmmIrW
         xhCfrqAKOQOLPFgVckzvafHoIP0LL5CiisJ1r7BLcX3IZRZM0aIhGIrSJlNPsFRobnKD
         2Ovg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892654; x=1799497454;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oHSItOP54w65WNnrKhfip7bZb/BN3OA3vNwmTI9mbCI=;
        b=FLnar+qDMF+TnBQQR4ryQP8fchT8eeIqXlCH++GZxqu/JH49JqOkfXRAjXYaroIXAp
         zpUuOoCJN3s6bglIxPSdTUpXQQcfzmqeBLM+7Work5p2aCnWm7nhDv1nAIFPA9WusTyR
         SX6HXzL4XU6rurPoaax2iehLa4sVqDfsoOIBYtVWz9lD01D1fUAS008cgDJ/Tv3hP1aR
         Oq7grxd0EMpfVHu8lEvCYFTkqRnOQyxLLQuz645d+aFA11sUo0xxml1IWKXNYib2f1U1
         YXSzVSEboB+95Mo3Ik0b5RRkkor8RlVAZh3SyvvaFgs5f8K/MIAiKza2O8uM7cxRO1a9
         plMg==
X-Forwarded-Encrypted: i=1; AL+hErE5Bk8VzY/pJlyykbk74247FswprIiCB6srYcZ6NuuHPdRcwfVEArtBrg8KrPeyV/ikL7eJnF9BeZ+wQKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqilsADlwvnM9xfW35tQB092QEApDfJdsLWW9BnhqEiOAqd/lX
	yXmYqZeqgAYV6DgkvyBgycXUxOfW3uk6TLd1GYnEf6UJT7ZHwGY9EEy3ErxFcNcw
X-Gm-Gg: AZFdTZeYrfVvaQvgKmR23fLFDM33XolcbIvyKgtWFx871sjCS+MU3SKnaLGSDSs/rYC
	+F3z/FKQt5ganBuGi18TgM7uhjp8q/nlMj3lvYr1xTBXRbcePHkA3gfD8LgPDMi6IZkAJlh7USN
	abpVD6j6Otyc5R5zVxF6bDINmPl0WKZm719qmN6cC/L5eC/+BcH+oAmJXqUBZj4/eZeq0ZZMqvk
	q+qaj8iHfRYxq4EHkvZF+2TN/6s5O3Hh8RhdaMHvsgVpQV3vk7eurraDLNVpvN3R/5wcrhi6P5V
	0xW+SFbho0m29ctWdHWgc32qMOvQMMjasZYCSpVuhHO84N44YnlAad/LluqiFDhP0KVDeuNSU8w
	ZwTGAAgfw1uoA/jaB8A+qIBfskzAs12KVE3ek+TBkslgyF+2ZVylDj4aDFskpAT3VfhHmYkevyK
	PVm9s5zuwvHIl2xZy3ykCUIM0xeBoQe6XedmJC8Yx1qsx1uzz25GeyrsVCr538JzDEtS30Jdw/n
	QyODvS1qbfEKajcIOudfJTWGFiyy/MOA+dA66JXii8NfwtUzedzUaaAEeop1kkWanFCrtE0PI+p
	VTjDYrgpe/h9XdQAUt7vPryAg9mV+UlUDbWZfiWqUAZAsXZVXD39CAsHPfgxxbMGRyvMgLWDzv2
	B915WvAD0jvyBAqymK3wVZXDprzo6R6i9
X-Received: by 2002:a05:600c:4e90:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bdcf8b5cbemr556571715e9.16.1798892653878;
        Sat, 02 Jan 2027 04:24:13 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm1106177725e9.0.2027.01.02.04.24.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:24:13 -0800 (PST)
Date: Sat, 2 Jan 2027 12:24:12 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?= <linux@weissschuh.net>
Cc: Willy Tarreau <w@1wt.eu>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] selftests/nolibc/test_file_stream_wsr: Close the
 file on all error paths
Message-ID: <20270102122412.5fc738eb@pumpkin>
In-Reply-To: <1c5351d6-9293-4e0d-a5d3-457a1c0c314b@message-id.t-8ch.de>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
	<20261219-nolibc-test-resource-leaks-v1-5-8152e297c9ab@weissschuh.net>
	<ayewjWabCw9Vk_dL@1wt.eu>
	<1c5351d6-9293-4e0d-a5d3-457a1c0c314b@message-id.t-8ch.de>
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

On Sat, 2 Jan 2027 11:58:36 +0100
Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:

> On 2026-12-20 11:40:13+0100, Willy Tarreau wrote:
> > On Sat, Dec 19, 2026 at 11:28:06PM +0100, Thomas Wei=C3=9Fschuh wrote: =
=20
> > > Avoid leaking the FILE when the test fails.
> > >=20
> > > Fixes: a5f00be9b3b0 ("tools/nolibc: Add a simple test for writing to =
a FILE and reading it back")
> > > Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
> > > ---
> > >  tools/testing/selftests/nolibc/nolibc-test.c | 14 +++++++++-----
> > >  1 file changed, 9 insertions(+), 5 deletions(-)
> > >=20
> > > diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/tes=
ting/selftests/nolibc/nolibc-test.c
> > > index b3bdde487c0e..2db25a62cd20 100644
> > > --- a/tools/testing/selftests/nolibc/nolibc-test.c
> > > +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> > > @@ -1040,19 +1040,19 @@ int test_file_stream_wsr(void)
> > >  	errno =3D 0;
> > >  	r =3D fwrite(dataout, 1, datasz, f);
> > >  	if (r !=3D datasz)
> > > -		return -1;
> > > +		goto err;
> > > =20
> > >  	/* Attempt to read from the file without rewinding,
> > >  	 * we should read 0 items.
> > >  	 */
> > >  	r =3D fread(datain, 1, datasz, f);
> > >  	if (r)
> > > -		return -1;
> > > +		goto err;
> > > =20
> > >  	/* Rewind the file to the start */
> > >  	r =3D fseek(f, 0, SEEK_SET);
> > >  	if (r)
> > > -		return -1;
> > > +		goto err;
> > > =20
> > >  	/* Attempt to read back more than was written to
> > >  	 * make sure we handle short reads properly.
> > > @@ -1060,17 +1060,21 @@ int test_file_stream_wsr(void)
> > >  	 */
> > >  	r =3D fread(datain, 1, datasz + 1, f);
> > >  	if (r !=3D datasz)
> > > -		return -1;
> > > +		goto err;
> > > =20
> > >  	/* Data we read should match the data we just wrote */
> > >  	if (memcmp(datain, dataout, datasz) !=3D 0)
> > > -		return -1;
> > > +		goto err;
> > > =20
> > >  	r =3D fclose(f);
> > >  	if (r)
> > >  		return -1;
> > > =20
> > >  	return 0;
> > > +
> > > +err:
> > > +	fclose(f);
> > > +	return -1;
> > >  } =20
> >=20
> > Yeah the classical trap of the multi-return function. IMHO this one
> > would be even further served by using a ret variable: =20
>=20
> We already have the 'r' variable.
>=20
> >    int ret =3D -1;
> >=20
> >    if (...)
> >       goto leave;
> >=20
> >    ...
> >    ret =3D 0;
> >=20
> > leave:
> >    fclose(f);
> >    return ret; =20
>=20
> This would stop checking the return value of fclose().
> I prefer the current structure with the explicit err label a bit more
> than the 'ret' value coming from the default initialization.

AFACT fclose() doesn't return an error if the 'error indicator' is set.
So I think it is better to call fflush(), check what ferror()
returns and ignore any error from fclose() itself.
(And ignore the errors from fprintf() unless you need to abort a loop.)

But that doesn't help nolibc.
Unless you use a bitmap for the ferror bit for (say) the low 256 fds.

David

>=20
>=20
> Thomas
>=20

