Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759647;
	b=zANFsEbHk1kWp60SvPdyr5TunK9QsH6hRJaD0wcW6qYhFqM403T0bChfDd1dTU5pxuGK
	 6h+Q9swlJMw5ajIh20zrwHrBr56PpV8D6H+q9lvGjQlcPSmiZXF83unbf1lLX8RJfKeax
	 P+IcRZCduohE4gsBYEDTPdc70e7fieHoRSRvrT5gFAasOYH1oHlfZwSoiHGoLKgfYwcTz
	 TEajFNc+p7YIwtFT70r07BWPAi8s9IBin5/U0kNzm29xnP6Vt0EGn3OURPSsH2Lc0X8cD
	 E3HPpQFBCE+bsO6ayAZ/h3DbMLyG0w8yR8fGv0sYwEUJCeJNnSqv6QqBKW5FmYEfGyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
	b=3jPcFzLHSEFeS1rdMNRfxZrv9BWsj3KZU+uH7cuNMGrYgQyd8pf2LCVRbMrLOwWu0usU
	 rGuVpWvCK4zWcep3gHIXhRpgULe10+9ntAPYdr/7v1DdsD39N5BlJCXhKc+hGQWnRkPpZ
	 IEiE9GHsZfyfBg8agJtR0EwlsMXkM4SU4L8zzLJQbPGELTj0Wejpbot/XZjcRoACNEoZg
	 xgu6JMnccxAyShuvSHTneqn6em7xPemNLCQZTKnlJqJhIBAfLEGXp6savUYpEn+rLStvA
	 Vj7odFp0N5k9K9xtY8tqm8lxWkE3K5V19TcsMyAmUT6+imAVn8eMwl/Ve9lGGU9x4FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaPRil0N;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7A2606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B7A2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaPRil0N
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso1299695e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759646; x=1797364446; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=IaPRil0Ng/YAEvyYllfqek+eCSU70MLzzjPX9fyX556RVRKCQjVmtoYrYDyVEyHjsn
         BVZ4qtryL8xpJn9sGc0EFIwvk5WuGiT0IqeE/+e/bI2IHBDpt9jmDEiRIMa6SFYX4Wql
         Hst6kn/hgouOVo4mPXunW1lLMUC8a+dw/ZeU/UfurHZJpSgWvbesLhlLlV5WfDSgbZpt
         H784DmMvRIPGKJNmeSfqaNec2LFMgpfq987mJLg4JdWyq9W2XdokmkBjFeAZIEkKQ3pm
         CsvR9sWgvW+Q6OZSTZkdYE/pGVyJ2Y4chDu6IVAQHbB87J5+r7Wyj82Cq1pPoO0jm4xV
         fPYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759646; x=1797364446;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=Xyl6z+azO+g33EJUO1D46efWaGKtkzr79XQfKp9jwMoyeRnyi/Yf+7/PXOArMOccHU
         2U1wUsQto0xdDnABe+vm8DT1BAVECQIFqHuRBWtdqoRFKQ8T8zkwafCJDCL5wkAWbCZ0
         wCdLFS8pZS00d881cm23G1cvwhVn34ekTyGUAaLbBGEwV7UIDIIUFGJbiYeQUiVwiibR
         qTrme1Rtv6t1taH5JSSJe+RN6jZPWRM28Uae6qGNhx12m5MYRB/3o+vY8TNYRK+wvbKT
         jnXBYSZPcPWoBA6Wrx3S6CNbqe/O0SVofiJeu0pDbkNh1l4ceh5a2FtHKGi2dzG8x2Lk
         jNqA==
X-Forwarded-Encrypted: i=1; AL+hErHtfNfz0sz8uLVmbqu3GvtzKDDaGEiev/W3QJwQGSyg6JrbOoMfidiHjZfqPQmIzoO182wFF7+miaWVWjI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+27KyMG51o0OC/JEReHTaROLM2peL9YDrh+P9nTBiuubOj/yCR
	Stzok7quFasQ7Mg7MTRxA93Z7XngT+OPljuPuiIh58tS4y7ijKhrWLWo
X-Gm-Gg: AZFdTZerbsl0azLvPPIzVAfJ4Zom1uOpK18q0Gl62M4xPVYPpOC5f+r2czHBFoZqipV
	iJjSGDN27lmclcACf0/SSjSa7tu5RSQ4pTPYPxOlmbaB52pV6YMKHtIqfhUnjUi3qYJ/2r+3HT9
	Ko9rxA7ULNeRxUElVkWU19C2CLa99AYJOSKmzXRGUj8kdtzFp6CWFaAQBwK9Rl05RJ3FR+5gtBD
	K3DWMghTlE0Gx1aISMLONG6RIV0DdDy/A6jVLmDQKn+hf5yOCq95QGNxs1jFx3e+qd4CVPmqKg7
	AWVSdbw7LYV2PAo3mSrzTzfPG0i37suKA3AFZVMswN+1QYfGJSkaKYf/S8B0+/ebS1McLEEPc7x
	Q/0X1IWzgXeso5fiUWOoeXlTvgo+xEvihR/qnQSF1zIh/zQwTCuNT42urm5fBZit4yuU8JUTIk+
	wjbAL0vbGP4ctW7kSRKEVnUxGgdAYDMFPTuts1DKByA2teq/flaSxQhavqcAe3cOMLRdalYpQEd
	YQA20PF5uxrtz8gGoSFc5eYqj1WCIGZs9naxetrV21FcvyRHRjMTYg+S+V5LQWrcJi6BKR5TBvd
	baVhGwrZ+vqqeaslN4Et2NKVPQ==
X-Received: by 2002:a05:600c:3489:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bc0ecc5628mr7053525e9.2.1796759645540;
        Tue, 08 Dec 2026 11:54:05 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm870728f8f.19.2026.12.08.11.54.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:54:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 08 Dec 2026 20:54:01 +0100
Message-Id: <DNFM4W2RM276.UN05XYTP6XMG@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Theodore Y .
 Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander Viro"
 <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J
 . Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, "Lauri
 Gates" <lauri.gates@gmail.com>, "Christoph Hellwig" <hch@infradead.org>,
 "Dave Chinner" <dgc@kernel.org>, <linux-btrfs@vger.kernel.org>,
 <linux-xfs@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <ntfs@lists.linux.dev>,
 <linux-nfs@vger.kernel.org>, <linux-api@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from
 FS_COMPR_FL/FS_ENCRYPT_FL
From: "koraynilay" <koray.fra@gmail.com>
To: "Eric Biggers" <ebiggers@kernel.org>, "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-4-koray.fra@gmail.com>
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 7, 2026 at 10:30 PM CET, Eric Biggers wrote:
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
>> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
>> _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?  To
> check whether a file is encrypted we already have FS_IOC_GETFLAGS,
> statx(), and FS_IOC_GET_ENCRYPTION_POLICY_EX.
>
> Also, the proposed documentation for FS_XFLAG_ENCRYPT also says it is
> for fscrypt,

Yes, sorry, I missed that detail in the flag table, I'll fix it in v8.

Thanks,
koraynilay

> yet this patchset makes ntfs return it for NTFS encrypted
> files (which are unrelated to fscrypt).  If it is intended to have a
> filesystem-specific meaning then the documentation should say so.


> - Eric



--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxhgWQAKCRDmj22qf5IG
XObXAQC1EML+WkIwRSIwpunYTDXuZGtP61IEuCtVSlgtWrUdRAEAr0ykZyqSbM9m
yXV2fYhSqXGPCMdejOai0l1IFTTvzw0=
=WXzj
-----END PGP SIGNATURE-----

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1--
