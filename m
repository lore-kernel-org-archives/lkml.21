Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990957;
	b=s9mMVnMkWlan/XcSxA7hCN15lMNl2SaHBiM4JyAHzaHC7Sz7Bmhvr8Z+y3QE8PK1/QME
	 vm395sP8c9m6RaHnERENWPryb31s7hEf4H5VB/ZnTSb/GZB4s+sBtqP0xocm3+9R2Ya0K
	 zQJ8BVPmRkBhiAPSwrsxqvhxo4XTXuiExkSft8wsQc5dQ/x1WWtwVbnCqJfVebiwinclO
	 fZFl/ZRVUt2kZJhtKnFDLTANn0iRjThfcGeIrEErN9p+xJnXOxJ1vFeXVl2EiGJyzey0x
	 HFW+4AwwjEzGPVM7KUReQsEERdfB/MmrG5YM+V2QH82RCF8AC/PWU5C+mp/E7VAyHwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
	b=urGhFDQtya9BgKX6EpkS5Na+kyz+htw9SAmAoLedgJ+116gupZKki9WkHU1DFIJ8zH0G
	 dMNo1GxdkYkF+9lYHSn5dequKm7EDntEqSf4gftOqneb3yP8zCJWix16OygcAmL2dnsje
	 KquJe6VAj1UuEfO34WxvWMyt4/F+G2CY6vHMIO1KHb+UsnOgqiNA1qaYMN4LSveBWefmK
	 M9q66XloBmAZlYYYxvsLxEC/lEU3AIjOilkp8Dn8gnp4tLWxmGta3ojEAgArrbfOq370z
	 6iITOG8AClAvCehU9lFOL6g+x8VRbYtsT6Uecu82JQ5znMH8YtJDVOnE4JxEcJQTL4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HoyBHa;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2700606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2700606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HoyBHa
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so8230167f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795990955; x=1796595755; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
        b=s0HoyBHaorChJt8CZI3dS/c5vN26l0neITWJhWonFIKutLYeMpxvHGhW3Oe9ltfOo1
         Iw7a6N46Fv0iZrQk6Q/mP2CXY7TlKyWlH8QV4aDjSAEBqUJtXZwJX0UFB6PCHbG6yLbf
         qEtTCMG7n2whGWvvvTQWkrv/z75Ry2VT3y86BDGQG01fGayJ8F8JX3Li2vOm5JPzR0km
         nfscz5t+yNpiej3OSxyFuAEvHXDtj9Bh+Yb2bi5+2XI/4nJK7JkAjDme9vkFxAClkDzk
         XEo4L2KsipDMXkyVYNfhU0PfJ162LnrDCXCUSz+pvD1Aigg/SSDV/0uQmAeFqm6YO2yi
         jY4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990955; x=1796595755;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
        b=pL4ygRiDG1JeimAQ+3v2P6QUVZmjtuyxe6CVBPQ1c1cMBU6oa11Xlhfe+6qNXDUY5H
         6FSetGv1rdD8xuQgYmPxwB+o6xDREagtjlgZ3VzHm8OUWZJcXTmpvOI34HG1yJGaUZAS
         xq3aZvY2RrF7HrXIBb6EoIzNMw+irLRQtWmxk+uFZfvIoC1VBkg2of0THaQM0cBWqy1+
         bOE9oKis01F7dtBLXxZtKYjP3JNmd4rQt3Ym/6cldl9b874tVcf3w90zY+ts0UpPLFcQ
         TZyDoHW9UjJYwADXo7vnpoRJzDA+6jwhKI6tPnjC1rIriyK1FiWd13+VqsG63EIklCUl
         yg3w==
X-Forwarded-Encrypted: i=1; AL+hErHmxq3HQlvDnYgKV2SkHvkvLGqtFiDJrrNKDLSqXmCV2/SE58i5ZovYWzuPOBnbaGKL0TPUE+6GSbndmo0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/S71HL7XZmS/8k4Ayx2aorea/tGVl6iO+i4APvBZSIh3ulpTZn
	oolw7oNa19uKNssAiTf/O88jBEPzr7Mlbq1FWv1CVCSjBX2Jz4t1VJHe
X-Gm-Gg: AZFdTZeuBrGZuni8fBvv/gURnogRQiXV33zeYnf86kuVkmPRyRG3nYTlhtc2SzASGOn
	WrxzweFRY5KlVClhFkEpRoJA2SFydUAx4YlyAd0ifoWPKjTulDkk8xYwg76QMt/LWjkWYvxfbqq
	RFULQEiYYEb6ctKYzq234bCg8HxkWtohPc1PyhiNxfHb+yRqS3e4G5CQ7aujYVb79UMzcT+coEB
	igKF5RS03N/+HgGZnd+fPFga1SB2hsWnARL/odDGp2nNLbiOmTdWMwzetPuHkFAhfr2aD88DIot
	KClRFZHmHs+3dAA+rplLbCT3FZhMz+lXUWMCslTv2EW+v4A+PTWJTp9lqWKBsVEjqn3Ntq/O6aF
	+Oo+tofVSnON2YJJmPMYx20JUve1yzGr3Gih8Y+qp6ki5O7UobFT8GbxgUDmNhItfW9tDSmCE7d
	U8OFiq7iPp0UPbY0bRD0hQ6T7tqDxDSq9XjbgrZyigeFEua1pq4k1FwSUyCjbvHyZYcHMvLnRCB
	YYIT+I154fotqwqSjMfF+HU+5DCyLHHWfT3TdDjQDZHZo57xrpkKhM2+72GM2yM0aEpb9PV2hA4
	Gize9oNjbSJMC0xkMZC03yq2mB0Qkv4+xMy1VujtMlUa6T8=
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr66472767f8f.6.1795990955122;
        Sun, 29 Nov 2026 14:22:35 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm59213157f8f.30.2026.11.29.14.22.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 14:22:34 -0800 (PST)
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
 boundary=3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 23:22:30 +0100
Message-Id: <DN81NODDHO4S.UOA1QW8CH6AQ@gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Amir Goldstein"
 <amir73il@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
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
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
In-Reply-To: <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>

--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8


> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 9a8de4190133..a5cbec020f16 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -64,7 +64,8 @@ struct file_kattr {
>  	/* selectors: */
>  	bool	flags_valid:1;
>  	bool	fsx_valid:1;
> -	bool	has_masks:1;
> +	bool	has_masks:1;	/* struct has valid masks (get, only out) */
My bad, this comment should be only /* struct has valid masks */, since
it should be true when the struct has masks, not only on get.
> +	bool	use_masks:1;	/* equivalent to AT_FILEATTR_MASKS but for in-kernel =
calls (set, only in) */
>  };
> =20
>  int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __u=
ser *ufa);



--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawylpgAKCRDmj22qf5IG
XJ7BAQDo/S+5K5L/ZtrxHQzfeFPlYRREfbbpOAYiHHjqKRmPtAEA+BHoa2iu4SYD
GQj9TCbhCh8CeNW24x8sbsE+At/d6QI=
=byti
-----END PGP SIGNATURE-----

--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f--
