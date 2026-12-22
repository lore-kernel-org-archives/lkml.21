Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971402;
	b=mNA4ncEyvk19Or+CzUiYLmmx9zk2NNUF8hd7D9f1p3T7T4r1y/G70zAeBgwDEPJJ6ZFi
	 TIsZFPIQF8+X7SFuRVDWEzCHgR7m414dL9F196DF1JL0s3l/JJGvAp8P5UejCgW+dC9ts
	 eIFRFnzEyfhmf3Q2waLkfH/Xa3VUucGnvgr/QB5zC+htRlSr5LKUk/0fht90prs0DyYwp
	 30pHGby+6zekrmXpyF1dCYPxo57ctWxIWIh7DviCworl9woGPg1ewI8rY5kggrl50cihI
	 ZMSnwGWQ/TbuAN6DFDpNtmRk69H92hxheEEMRL3qpRuUnuutdFV35GzyiVEds5sCOnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V2Ckf2xCJ9ZE8RAT2EVpniQ9VSWDwUTK9zhAbmgrMHI=;
	b=LXbkmtQ5cj7Buk8wbjJcgAk0CRPDhdS99z+3riTcgCFlv2/Z1tQhH3fGnoHgk3ujRsx+
	 HcIy1Cn7ro4dSnpLfv+9HKc/yNW6jRJbmeM/KUzE/9QNLX+7B9BwkGmkulaIJZgvKmGyE
	 Cm7hoIPVdnwYmTXtrJWbZV9jQ/3DE4jF48IF9Wj8RsuyJhC6bq8UYgoc3m1fDjDs7hxeT
	 9EXndF/1XLhxxF9ekXY7CpChU9n/TbWQNbNaPtcdiZEAAjuRe0aCe4KjReIpKjo8VwyTR
	 AqTPbPnvKonrou6Os3fSWBxJwby2UBU2/KqULD56WJnLTe52HKUN3GzkOE8mcf3zbiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=V5DGDKs3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E3A606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=V5DGDKs3
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55ca0025c1so201785666b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:30:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797971400; cv=none;
        d=google.com; s=arc-20260327;
        b=M2MXhh3i9UY7j77n6dc4ylpThqX9/K0ZKABwbaQI8334PeVgdE9rvQwnAKYG1cPS8Y
         UGupEi8EprPoyPajgPk/Y0zOfxOgZQL/6z5GQvTWAVgfFmo7FAFgn26gMeh2N2N0EfVx
         LxwKOciTsh0MTahonsppWa2oCkXAqXDGXO7ZqMyUO5xwjljCfrzW3VGM/Rm7Pc8vYG71
         4M/8Xqh/uDUkxDTdfdGrggR81dWVZlVvmZ9rKXN3VQODu3PNjggY1fBb9j0gNAUGzzH8
         tBlbyNPG8ME4xI0AIICUZlChug8EE97vMlAK5C487tF8S9q260ETU3LKj4A6FXKSIQMB
         XkMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V2Ckf2xCJ9ZE8RAT2EVpniQ9VSWDwUTK9zhAbmgrMHI=;
        fh=uSy+hGTVW42LcYlT7ivgeGHy6L0SufWX3iuQUuXwbu4=;
        b=OAKBCEg+DD/flH9AW04MzvwWHyy7ITYuon2wmlJCrjtBJD03Sugk956AcSj4DDbbCL
         27/Y8f9U4YSRxwrP7mAVky8h9In7Wd+oZaWIEdMSBrCuZ8CxDAkipoT3yW1o5wqBPwkv
         s3xl6LYm3denjC+e3fHHi0QXfqqlOWMejVPT0DWFjMWZ+reU78+QI41PTcMEq6gJaaOR
         NAFgH+byZ4JNsD0E6DoAQcVhqYOZRqlfzuX4L2i2NHEiZVM+7lHvu8oOTr27dspqrgUF
         D+rLfR7nHF4eMKnIk70riwVaCWR9pOIZNcV5oMcFgLTP7Fv0v+rzmmLA+5sVBbLxZlLQ
         i3KA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797971400; x=1798576200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V2Ckf2xCJ9ZE8RAT2EVpniQ9VSWDwUTK9zhAbmgrMHI=;
        b=V5DGDKs3DOK/cQEWDZWQai4dhXnFYQueWGRM5upfLpyzhr7S5A2QCyAJF8EKwjaUxs
         rGiLdXP+wE109Yv3KafT1Ht+C/T4TBhs2POhv85TRF0oXIYTZj02eBv5tG3hX2dTRGso
         89IUe8f0uk54H/lMi5GG960zMWDfQsbM9A7I5W3D0kw8dbkuqqQ0Xk6X42CM4RKqyUv/
         ifGxolylDJAhWKWHdJhaQgjy684wXiWHDU3drr8i5Zuxc+0SOv/Hqy2f6lDY4fLVOSBe
         /ukadzZPHeWw03631tPvXByBwxt31r7T5l8pSUvyw6T7OjFUdhQCsNxY132fVOnvSL7j
         D8Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971400; x=1798576200;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2Ckf2xCJ9ZE8RAT2EVpniQ9VSWDwUTK9zhAbmgrMHI=;
        b=TReXi3A8gBbmaiy1A651IZNQrwcuZNBZIcDuy97Ni2dtHU7D5+Gnzf1WYOSFjMNhCH
         ktqYW8lPNvGqCVuDZ1Fxzcz9AHChdOcZtxzdtd5sKQt65WX6QV6n0Vw9r1VMjsCOnPAS
         H9GUdZ9jQl0HRq9fz/EE9zIq0TY1QK6W62RkHD4a3I+gg6d6IgnJ2OlOu094xN8O5vg/
         opFKOF8YSD1dYgqUY3rx0rdtMf71xZo1NG37ZjG9O4hX8pFOMlvHyKq/H9L3j5uJh1CD
         WGHXDjVxtM3LEDi4cwIKzps8A9OVBnGPeJEfdHjDAYN5/3QuJ/Mkvo69sSAMyloysRX+
         lY4w==
X-Forwarded-Encrypted: i=1; AL+hErFWlWYQG5tL3kTdq4KzrCy8SmxnD+UN/o03E6xP5nCi6+dMhv9cKdI0QnoMAxZd/cZQ7HxKZKzDuWlm3y0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYkv02JFysvFAKAzpHoahkq9OuRVY1Jg9DHim7x+a385uXOceH
	lYcedz/mqtJ3poUNPgckj0cC8UDXpQiZY8IW3hGkRi2szZYMBgAfhc9gDhqZe+vSP0Pb/qV1dIj
	wqVP/Q/lemA9KHVRyzejHkROBdfL+cu8cMtjA290gPw==
X-Gm-Gg: AZFdTZciH7xXBeNfDS2zq+UlZDLwzaaPtf6ESvDFysZhvKbz8/1XbyIzPYvjYcPsZtp
	DZ4uinCYnBirKAD8FXGHSngWndr5flg/Gy+rXM1C+GaZUqS5PfnbJBh49EtBP066NpdWB1sgn7j
	BUsj9iMRnAZQS49G7b1IkUc+CnBT7Bpee3nuJaGZOX3dq7BvTnswK5M1fPvmG1e1tVk5wcFMnS1
	HVcY9reOQLaDHzDrPP/8BB2ZqZFqul9EpB8CmmYtHFke3ya5gHSEEUgg9kcwMLoBsrOn7mUgaUJ
	yyU67NfNnM7YGkwcoDVBggLFHvttGTYBK8O0FzAWJAQ7fA5odkfSnYXq4hLm7GsKWASWinNN0jZ
	wD8NaM4oYoW5/M1R01NrAHug+mxXDu3pgUfDSHbJpuSuuJhCt001gzfXfopukoDQJpuDFOJMbXL
	WlsJutxUU/STs=
X-Received: by 2002:a17:907:86a1:b0:c51:5589:355f with SMTP id
 a640c23a62f3a-c59ea5e33f7mr243327566b.5.1797971399788; Tue, 22 Dec 2026
 12:29:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221134958.810317-1-max.kellermann@ionos.com> <20261222183434.26197968@pumpkin>
In-Reply-To: <20261222183434.26197968@pumpkin>
From: Max Kellermann <max.kellermann@ionos.com>
Date: Tue, 22 Dec 2026 21:29:48 +0100
X-Gm-Features: Aa3M54o-C5kFPvZOo7RcedwBarH_wvU0IXVtoskuE3VsfbVZfSVyidmdxzgi1cY
Message-ID: <CAKPOu+_1YsTfGH+nFFc2bw2oCMjUZ91ZLoAXEWvZD0Gm_cMY8w@mail.gmail.com>
Subject: Re: [PATCH 0/3] ceph: clamp the MDS reply result in the async callbacks
To: David Laight <david.laight.linux@gmail.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, xiubo.li@clyso.com, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 7:34=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
> If the value is likely to be bogus isn't it also likely to be something
> other than a linux errno value?
> IIRC they aren't even the same across all architectures.

True. The most common errno values are the same on all archs (those in
errno-base.h), but some are different, e.g. ESTALE=3D116 on x86 and ARM,
but is 70 on Sparc/Alpha, 151 on MIPS. Same problem with EDQUOT,
ECANCELED, ENOTEMPTY and ENAMETOOLONG and probably countless others.
If you try to port Ceph to completely different operating systems,
you'll notice that the Ceph protocol embeds the layout of Linux's
sockaddr_storage (which is not supposed to be portable).
At least for errno, the Ceph server has src/common/freebsd_errno.cc
and others, but some of these are incomplete, and of course they
hardcode Linux's x86 errno numbers.

The Ceph protocol is a mess that falls apart when you leave x86 and
ARM. (But that's a general weakness, orthogonal to my patch set.)

--=20
Max Kellermann
Principal Architect
Hosting Technology

cm4all | Im Mediapark 6a | 50670 K=C3=B6ln | Germany
General information about the company can be found here:
https://www.cm4all.com/impressum
A member of the IONOS Group
