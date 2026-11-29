Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920461;
	b=UnxDBsabcDVexg4vCLpaJTwn4TgBIM9j87625lwmdEQEgEWznfuYRTLCogb8tej6QZGI
	 cDRLxZ/YRTVXvewjGQ6SEO9j+pWXhcIFR2dkUMmThPJuY2P9cmYI5/5FffT3eAat0MU1B
	 XIQ+F1KeHJEMBGZNgEhK4XRgr3ynoMeJSbn/I1B5y0LTEdjD/Xy4krax6yoybxuVkdZ/T
	 3wFY7edqhFgtEMbaBaFUuSk0LRXDdm/5UUnDWrMHh8Ws9wjadAKP/cQGgaqS4KJbT88RY
	 L8xrw6iB9H3YK5M5Z6omX+2Jj3V8/N9vTNTuBPqu28NJPDWU2u1XCkFZZX5KkOg5M+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
	b=1qATX1kovV/Mhgn6eXQq6dD6pwejZwF/WhPgTkkiG8lqm4M1lLdoRA6AFOzaLkPQZ9uM
	 EJbO2rfpiTwVYNFwtNBCuvBPJ7mFbxlDrvnFSJVmFALVBZ9Ccot+lv1kOhApgGPTMpDvv
	 jTgLelSLGNUz2RIof67uKS+uocGDNG8oR+kEhNIzzlV16NopG48yS8SVVvWHAZ43Q8pXD
	 74ECZX+qXhDWVeb5ZyMlRvj0+IFXBQJaynynqNDwCdKXMrP8JP9Yp2BAv1XjOWcI3nTam
	 nEJ+Hl5yNr++VKGmxGTLTdu1APMvYfsdFPinypivj1bDq1gL79VMF1ghplTSwm9nTiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="td3/sl7A";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E89606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E89606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=td3/sl7A
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so8445233f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920459; x=1796525259; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=td3/sl7A+WXuvoEEo3h2Z9rc6FUdbuWy0Ivlw2vEzRaO7nupoRNHidLn23X0Jx/IyX
         dAyrka2FGwvYNYJQLyzdeL9/vUr6f98tPF8fsCcwR7iuJoFfJHldLROzB94/CDglD1Wa
         MSx6XCK2UHna/xJVwHUG/YbJY9qKXJXiIX+qBzc+gPkrSBxvt/cjPpijFYK1sFXB7KqP
         5GKNjtsIi2XpeqXNWZyukNIscIVYzxQHgDZ8k/Gag/BFS4bk9HX3glHC0fu+MC9JZ171
         jm9crWQfiRn+ults2Jo8ZWSUhdaQ/91LFzm9iEIEZnhmaPz9eRUmzoX3OgiIxDQao6Tj
         Bocw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920459; x=1796525259;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=BD1N53NCIDX9dR62Dg+bE+615VkwPERO19ZeiuSMskxkcFrXohEhpgCx4sSlAaytdN
         Qkp7XvTm6MiRQJVtRAWlKhgCfIjUFi6IRSvpe47449r3zK9cxZfAs+GCGe9N3ptqeOhZ
         gowK9hTPz2eLkFs0/Ovj0IUUBVx9YvIx94F2b3nzMYM2x6CdeI1HZ48V0755CDDChauZ
         N8GrKonTVG3q3kFLd294W/ICya6ZpHpzH2MjuQtxgbc/HutW1fQMKDAw5qh+tPKogZPg
         PX5eVBTTZK8xy3yOaV9K+WHVfMNAvVfUSrBaDTQFxDXjTOHY8Frgokg3h5pPR5Y7Bc1x
         NC2g==
X-Forwarded-Encrypted: i=1; AL+hErFDrfHXXmeeXI+fUy7K8MyH5ffvijAPkcdBh4QTjJhuGN9+gK96ETUuLEiBHlTdFPn1bzXNOUH2vefoc5Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GdDPuA1FLO9zyA6WIVzI3msnSnIyKwxNfDMhkKPur0apyr938
	RNqcvmhaCzPHZQEfjX82Zqe9QyUHZUCLBnYg0fShmdV8Qze5XAF9wLIv
X-Gm-Gg: AZFdTZcGObWUFZk2WreMxYQ3hbDnJCCFSs5XvQPfGFRUEx42uDTypuB2FRxODZYsrt7
	REVfjE2FewZwalfGCNUynQ6NghcIGM/3j8mAuRx/enVsvDpnRj05QbcBbxGhcaaDzSLoEuvUo8S
	ZgsLrdQdAS4OQv5HNBwsYHIDJbg6fmPtZdGPht4sxZ9FA7htO3zLMekwXuQs+9PoPRN+a8N1Ces
	ykotQHfLg+mIqken/kIdXGjQUenUAHUjugfutJ10LmAe1V8hYE3gf0vAQGUgKJXVtqB3M7SSdPh
	yPRUKyheDkw+L0RCVtudN65ufQzBjQW2RHA1o5yz0Ob1WIoNBK/oN9/0DA0ydKszlxyVB+e6yCj
	Gh6tEHyc5V/v182I0F+VsQD+2GSMdYHGfADwj76aTpfFMbRtuiB+1AapK1yQfByO63lKV2SbXZj
	nIfgPg1S74ceER/RqzE8yOv92Dkv2nXSULyYgp/76WqviNEo8dTyKkN2fL7V/t/dZcv51O/rpDf
	7ZAqhVD8mL5zoXmS8jocd1M2nJEfPErhc5YrKlq1v1bM7L0muyH/Ad5EHdMuDAARQy/k1wLlaCy
	+4/BgZaqzahy0vIfw665BjLt7uiYMdZRf/35bHp2lNtTA9SqSc20FhdJgcX//mHJ1sZ4q7ULa2e
	1UOM=
X-Received: by 2002:a05:6000:188b:b0:4af:e519:cce8 with SMTP id ffacd0b85a97d-4afe519cf4fmr48254184f8f.34.1795920459360;
        Sat, 28 Nov 2026 18:47:39 -0800 (PST)
Received: from localhost (93-38-122-106.ip70.fastwebnet.it. [93.38.122.106])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm64385658f8f.14.2026.11.28.18.47.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 18:47:38 -0800 (PST)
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
 boundary=2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 03:47:30 +0100
Message-Id: <DN7CO169EDVY.1EYSF07L5VNGK@gmail.com>
Subject: Re: [PATCH v3 0/5] Add f*_xflags_{rw,ro}_mask flags to the fileattr
 API
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Namjae Jeon"
 <linkinjeon@kernel.org>, "Hyunchul Lee" <hyc.lee@gmail.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Eric Biggers" <ebiggers@kernel.org>, "Theodore Y
 . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>
Cc: "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Chuck Lever" <cel@kernel.org>, "Jeff Layton"
 <jlayton@kernel.org>, "Jan Kara" <jack@suse.cz>, "Alexander Aring"
 <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

...
> [4]: https://koraynilay.neocities.org/linuxdocs/fileattr

And of course I had to forget something.

https://koraynilay.neocities.org/vfs-masks/fileattr
				 ^^^^^^^^^ correct link for [4].

> [5]: https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs
...

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawuSQgAKCRDmj22qf5IG
XGkRAPsEQIKTw9jQMSOJEVyq+lWPDBymiyIaGRxCy4XCrSCNhAEA6qucYhcj65pp
AV+gigiVTqiLvrc72bQitX3xl08o9AQ=
=/3QR
-----END PGP SIGNATURE-----

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44--
