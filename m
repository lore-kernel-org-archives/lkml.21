Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796490741;
	b=yC0KIPorVSgrFLT5vbjnD1CFi/tfHzZ8VzhRIwchDn8kYju/Umvy5pCqf13Ve5fk3VyK
	 85IJ/nQzn+8C8A0BUw/tYM79OEuk0SoUv0YQIhGjLwdIJXBYRFF3uUE6aqTXbL6FDTKFU
	 b01NER566jlz4Tasu3H6+qr8H3CtmmYQFNWa2ZBWO8OfnRKgNjS7+e5pDg/61fOgdaJoa
	 W490C4m+4b1xOdltZ2lv1C82pt9ppwXv9taUwVH/vR0klLSCk5ut6LkbvqUsicVycGUZX
	 UpjsiHjSShxXYkOkLWg4jo82KYxfKFawFs+vGl34UILAkgh4L+MTknoB65GTOJi/qEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type;
	bh=3H5zcR/z+InLB+Gcx/CJ+DI3YfB6Z6fwux/Sm79zDAE=;
	b=M+mObma2cpQgQDsre2Zgog8sA/UdDcb0/3j9IUfQtYJTYMBXCs48060exDSuid+TNopv
	 GD/tNakoUsiSLEZ9hszTFXJwjhbK79bLZH4i5nrWVKTR6scz9MpYX3G/iX/X0BVceUma+
	 r2BluxOaJ1JBO4Ey+RpvwrPzRl3Ml7wcMzAZ8tIKvQHp1EXvZC1XDIFtLIpLlazcZMHBs
	 4sB1Cj6A60HPqy/gFsGZkWxaZZdBR6AwJ1u0lK4I7D/L8uarHm41IgS0IBbKRor71jlfT
	 XHWYs4Dq0J1qfHH/jWuY1d+suWsZwcGlRmB/0yo3WabOjhsBZm4q4RJhjQAQprnMyKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OqW9lA9b;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09C4606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B09C4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OqW9lA9b
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so13634855e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796490739; x=1797095539; darn=vger.kernel.org;
        h=content-type:in-reply-to:content-language:references:cc:to:subject
         :from:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3H5zcR/z+InLB+Gcx/CJ+DI3YfB6Z6fwux/Sm79zDAE=;
        b=OqW9lA9bgo/mTUM3G2b87l7OSBB5GiFqbcVeSA7D7buyBVE4ug4Ryzkwzln6NUDp4r
         QtoO3CAVUM8GpOw+nzL4ZVI7Wy8JNQO530v5FELgWjG6b8DTYC4cl1ZVM0YwZ3PW++ty
         BK41QYZqcZk37TKK60NSf3gIP9NqzNzOtvkcbXFbDuW33nK2/rKrr9t1TrR87T4AxdK4
         5ogtsSl70hLa6G3xzp40zX1wFIXtPtl+tAd6AdGBRR7HDRZh8q5XXjaQepufM2A5L0Ce
         cf0rgqAdgf6Tr5lOPUxkmnmNgNBWNwAW5g/dd5dwnDgTDc9nlZyRbRfzcCakb6WxdzCY
         bQFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796490739; x=1797095539;
        h=content-type:in-reply-to:content-language:references:cc:to:subject
         :from:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3H5zcR/z+InLB+Gcx/CJ+DI3YfB6Z6fwux/Sm79zDAE=;
        b=rEK9zNzvSuu5HuexYW/IJGLGEO7p7TxvhSk0L7wRKE2c3rG/Geb+R47WaDq2CBfJhg
         Ji0wunATgpvqqthysx2eIB2/MfhxSjF27QLEj/pAdss9NNK2r0WYZiHzxfEp9XiWP4S4
         wM26NU6ZA51p9i74NjZsBGh6vUlmq73DXcTfV49Bpt8WApz0wIMRS0EUJ25MffXJ10xe
         BKIDlvGQb/mGYKC7SmEwgstgnjW1ikQUsxfkKdE2g4jcMbgQwHpkbOsJEZAduKCZc6LC
         7vjun1vNXNz6DMUZX/mghcxAgmnrRJNmhe/3I1GMPLjSbVqrsRGcuVAqijiNMnGC8Krb
         KBow==
X-Forwarded-Encrypted: i=1; AL+hErEwcSo3iPxKGt6ZKQifvQtIattKkO5o1C7dPeshNn4KlzochQ5qe+FQ7mUc2ieenAeUIZBugf0KKldlsm8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LONRO06k122aKLfPwog7+YMMghsUhilR+3cznotowXyEHYAza
	10tqrPfL1H30IFmWlmP2Pf/oF4btpbWgp8b5AT/Cz9OUIUM02FE7h7H6/APpKdxzq2U=
X-Gm-Gg: AZFdTZdjjbuzXd+b0kGLsgS/Wpfuzy7rTjQqQq0z1e5XpLpd6KuKoDLHWMOq8lw3v2B
	FgF8jmFv5TwqEa1dVTuWuPuKFdoB7/MM/aBX08EjKjF2c9YUDFOwBlg08+YY3u6dRqMfNLm4mx7
	TUTmTbn4M0MKpLp0gY9vIxnEfaL+uHiYcojgPjO7g2gUhkDl7jXftUv6PQnyE5nCcyn/kpQzvkq
	OVpQA5z/NAJZpgA8ih4YGPfbI7qWw6tpMQYPRnYce0n/iS8hLs4Q5gdVV7o7LQjI60XhcaskCpm
	eyWJXNYF7cxF6UIBj8M/yFVa97FFuvp02B8IeT3lAtZNtOw5tWZnlaa+YBU/6GB0CLRa1t1ePJ9
	rS9/QjDVHR8Xveoz8cSj191rSyjRey218SORqMmUt+jLHX6tVOjHkWM+E1F8YPl+YEiUVHsLMxD
	8YojI1wccDSwRh0jvwFeE2BStvXTcnkNoa4dk0QfI/SB5SGD8eHUUDZD/Aiob7O6FWSyg5W76rt
	Ig0CBoci0YBfZ1zXpUc57v6TuI1fNd1SjlSADyVPgFI1I3Y5Bijz9sdXnNu+GBu37z/tv42h9lV
	moOUxW6HZqwKy8Z/aQlSGQT0T/5HrH6Y2CWfWhzHgZFU6EJHnmtUt/SxsYwZRzG5h20o1aFfjdV
	noCiTovEcrDlVbCJ67di6
X-Received: by 2002:a05:600d:82e4:b0:4a7:76fa:87e9 with SMTP id 5b1f17b1804b1-4bbeb8eb938mr117710345e9.21.1796490738968;
        Sat, 05 Dec 2026 09:12:18 -0800 (PST)
Received: from [10.128.10.232] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e29b89dsm13639887f8f.8.2026.12.05.09.12.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 09:12:17 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <602b6a65-531d-4bc6-a8df-bcf68abbb01a@gmail.com>
Date: Sat, 5 Dec 2026 17:12:16 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Julian Braha <julianbraha@gmail.com>
Subject: Re: [PATCH v2 1/2] kconfig: randconfig: parse KCONFIG_SEED with
 strtoull()
To: Priyanshu Singh <singhpriyanshu9838@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: "Yann E . MORIN" <yann.morin.1998@free.fr>, linux-kbuild@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201062210.88995-1-singhpriyanshu9838@gmail.com>
 <20261201062210.88995-2-singhpriyanshu9838@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201062210.88995-2-singhpriyanshu9838@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------dhbS4LC2d1a3PBI0ZJ0GLgeZ"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------dhbS4LC2d1a3PBI0ZJ0GLgeZ
Content-Type: multipart/mixed; boundary="------------0MhYg2aOZGhRW0v0Ihf6qeIh";
 protected-headers="v1"; hp="clear"
Message-ID: <602b6a65-531d-4bc6-a8df-bcf68abbb01a@gmail.com>
Date: Sat, 5 Dec 2026 17:12:16 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Julian Braha <julianbraha@gmail.com>
Subject: Re: [PATCH v2 1/2] kconfig: randconfig: parse KCONFIG_SEED with
 strtoull()
To: Priyanshu Singh <singhpriyanshu9838@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: "Yann E . MORIN" <yann.morin.1998@free.fr>, linux-kbuild@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201062210.88995-1-singhpriyanshu9838@gmail.com>
 <20261201062210.88995-2-singhpriyanshu9838@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201062210.88995-2-singhpriyanshu9838@gmail.com>

--------------0MhYg2aOZGhRW0v0Ihf6qeIh
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/1/26 06:22, Priyanshu Singh wrote:
> set_randconfig_seed() parses KCONFIG_SEED with signed strtol(). On 32-b=
it
> hosts where long is 32 bits, valid unsigned 32-bit seeds in
> [0x80000000, 0xFFFFFFFF] exceed LONG_MAX (0x7FFFFFFF), so strtol() clam=
ps
> them to 0x7FFFFFFF. Since randconfig itself prints seeds via
> "KCONFIG_SEED=3D0x%X\n", roughly half of all generated seeds fail to re=
play
> accurately on 32-bit hosts.
>=20
> Switch to strtoull() so the full 32-bit unsigned seed range parses
> identically across 32-bit and 64-bit hosts.
>=20
> Fixes: 0d8024c6ebad ("kconfig: allow specifying the seed for randconfig=
")
> Signed-off-by: Priyanshu Singh <singhpriyanshu9838@gmail.com>

Tested-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Julian Braha <julianbraha@gmail.com>


--------------0MhYg2aOZGhRW0v0Ihf6qeIh--

--------------dhbS4LC2d1a3PBI0ZJ0GLgeZ
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaxRF8QUDAAAAAAAKCRDElYPCBXNxIPpC
AQDfsPWgCdvciPumm34THVsU5JHpyY40sb2QV7BgPX4d6wD/Qrs8+vBmFUISzo6hxFlA/NmRtNoW
y9gbLitKywJeYQ4=
=tG4R
-----END PGP SIGNATURE-----

--------------dhbS4LC2d1a3PBI0ZJ0GLgeZ--
