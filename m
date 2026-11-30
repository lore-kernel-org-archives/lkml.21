Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076154;
	b=1VRzIM868WaKmxbaTFgsl4ImEyAiSjk5f6H9ffaaWxQSemU0UKYbcYc4kkFfEbGT2Djt
	 EwsvaXh0Es9igM1vR2FixeUkLr3mG5e4tpQIGXyMqqrdShWi6lvMsxTOyZNn3PCNkyQzS
	 uW2hQzQ59YkxGbuL2WF8CTs9SY1afNuIhGqeZLRm4tB36CRJl6Hmk2xbwHnx8tQhaNO65
	 neTuAyi0t2JZk1NLXOZs/sXi8dBgkEQWLwOoQGNmfQZKAnqVpQ4AxzRq8V+c0QKrmZWog
	 8k4dY88319j+GCSK/7gYa4ooaIM9Hn0axlKuXJnk9rfpNbOwF3nsbw1CjWeVh0aPfvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
	b=T/iQs7vgVBBeez9mnf5d0Ek6VrxSmpLpsTCcQeh4ZbY52gXl2KxXryWNZy+8GT0OHlMc
	 fUBrg6gXUluaF66e2DFtRAjEc56kSz8BIvHdaENljH38H7Rye6KgWY2zgzAymFWPuXoAV
	 j2+SOmbaNa3GJ24OeURO8sqVJDnZrn5nWUfe5YCdG6kvjYL2HgqAmZu7W6yeD0J0HFC9V
	 3kiQ695kLNE3igyED/JWbw4eqeagHRx6Nj2QtJs1jfFWAhFl7Q/vsfGbcAi8TenIGa7Xs
	 99te3G+jmV7LSMu0NAQHtOdRMh1d7UluJxef5oKHy+FxrVHTBjujKSgHs8OeTaCaubQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WxYV+r5A;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17727606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17727606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WxYV+r5A
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e09aa5264so6476618f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796076152; x=1796680952; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
        b=WxYV+r5Akh1UgFcPEPH3AJe87Kk5EBKZZf0mZrZ54AxDyIAThcHOBGrRgI0DKPZFio
         yLJ+pjt1VO36RsUInUXZqMa8CYlpYAqiSyJMWq3osb3VnCja1psi46QpfWVv1uB9tA3y
         ZCb9HABhSY8cVbz/WZKMbk/H9OYjL/gMI8Dy0goV4yuGENep+Bnmr5TFDIssoFPWhKPn
         b5HBuSqfNnRArg7DCV0CREtZtV8GXsA7726vPJujxyreGWpkoeZNItUgAToojkc6YI8y
         HFZ6L7za97t8bozwQE/rxeCrYZBQRn1BJQS6jrA88Fw1Pck/StGHhWyiASKZ2hr7fBm/
         TzEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076152; x=1796680952;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
        b=VE+NUFxT/MDzDyC3Puw82nMvKq/pOgqECNqZJeCp3glgIexArprpq+JuS07UNqLtIe
         K4IXzrcCZOdFXmwjvXsWf2j4TbDypE50LOpmVrLF7kLS3JvepAsa3CEvo4b105D4q/cZ
         dBBpsxiDSXggC/mj8H9BpXFIafe+A40ApiRqZOQRPFdn9rmtsWCKRe9G2Aw4qSbdL19J
         KPffa3NU5b04XQn/N2UYy5JBoR9eVNDPWSLs/y0HGAeDy4V3s/IfgiisZ5hllPpy9cGJ
         TKP9GnzllrnrypVFHH66Q78dyidXyJ7+w8ViekLIrQQqmVrq00pheiM/iSEPH/HMdvAr
         CP7w==
X-Forwarded-Encrypted: i=1; AL+hErE813lDwHqG67sIAQCtSo9KRP7uUPzmEvyGuT2U5IKir+Le0AETWNTq6GE5VRlxJxVcfOl8YbnJylbPdME=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ix09UVdt28yLHe4kQYGTXeRvVVIhbAkw/sIg4kSN+TQMbjCsy
	hToD4Su3iI+yMuatMqyqYGm5Vmc+QnGPDpPUHLzhswtCOaebq3Ji89Uj
X-Gm-Gg: AZFdTZebmVvM0AJn0B85B3eQhzswlbAoVILs7r1ZRTzWAWYL3WdiTA7Eq3nnJOiALLM
	74/Up8bxyjE1hqrdyqGGFlv4LtQZYlkw/bH1tYsPot7PcQbphuFMhgN1iFhGqXuG6BetWl5wO/1
	zOPQ45I5bbE4fJ5BADaCXIvmKci0KdKdhBTyW+6OxiAfg7HF+LTa0VS8wsbCh2GO61fWInQ1b6B
	/MiuMXZcROZ6+W98ys4pwlSdAVPSc52anGDGMlDrIaH8r2g7Ks/RGQi+llwuq7Zf2rB5UdhZxuZ
	Xdv4JYmgpJbhQZ9UolyY5qBHzozbdEXnygJ9CJcBrp0cImlvgfkaqQhJEDDO7iCkTo7BcpwCiKu
	lhP5uD8JUyKRYTQw6Dl9IMbwKWyfy/AI4VWlgAsTPz16R/C24i+XDgLoqKqISyclWS9AErDCB85
	+tpWEKzA0F5RpSmfXF5R/nYFsW7p5SUnBiCAjFUsPWaV7rILPKgyhbdqFKOCuo9luIhOJAQSW1G
	OEs2xYSXfk1eYufPTUsA4mntGdwflkXP+AvWv89TqahuSRkGIN67xjQxwOidRBih70h56tkjbMh
	hW7YCCRHC+MQlkw1AdzBwkOvPA==
X-Received: by 2002:adf:e189:0:b0:4b7:6a63:89b2 with SMTP id ffacd0b85a97d-4b76a638a20mr45411239f8f.20.1796076152234;
        Mon, 30 Nov 2026 14:02:32 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm67690706f8f.48.2026.11.30.14.02.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:02:31 -0800 (PST)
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
 boundary=c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 23:02:27 +0100
Message-Id: <DN8VUVEJQ98V.76UKE5S7N78E@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>,
 "Christoph Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Lauri Gates" <lauri.gates@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
 <20261130194435.61572-1-lauri.gates@gmail.com>
In-Reply-To: <20261130194435.61572-1-lauri.gates@gmail.com>

--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 8:44 PM CET, Lauri Gates wrote:
> On Mon, Nov 30, 2026 at 07:43:54PM +0100, koraynilay wrote:
>> Hi, can you try with this diff and setting both get_only_masks and
>> has_masks to true in ocfs2's code?
>
> Tested. With your diff, FS_IOC_SETFLAGS sets and clears all six ocfs2
> flags again, so the may-share series can drop its VFS patch.
>
> One case broke: on a reflinked ocfs2 file, file_setattr() with
> AT_FILEATTR_MASKS now fails with EOPNOTSUPP, setting or clearing
> NOATIME. fileattr_set_mask_to_rmw() fills the unrequested xflags from
> old_ma->fsx_xflags, which then include the read-only may-share bit. That
> bit is not in FS_XFLAG_RDONLY_MASK, so it reaches ocfs2_fileattr_set(),
> where fileattr_has_fsx() rejects the request.
>
> Could you fold something like this into v4?
>
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
>  	/* RMW filesystems expect to not have any globally read-only flag. */
>  	new_xflags &=3D ~FS_XFLAG_RDONLY_MASK;
> +	/* Nor xflags FS_IOC_FSSETXATTR lacks, e.g. MAYSHARE. */
> +	new_xflags &=3D FS_XFLAGS_MASK | FS_XFLAG_PROJID;
> =20
>  	new_flags =3D xflags_to_flags(new_xflags);
>
> PROJID stays because the code below reads it before stripping it.

Right, that can even be folded in the previous line when using the new
FS_XFLAGS_FSXATTR_RW_MASK (or FS_XFLAGS_NOMASK_RW) by just clamping
new_flags to that macro.

We could actually also remove PROJID there, since the if below checks it
against fa->fsx_xflags and not new_flags, but semantically it's not the
best.

> With that line added, all my checks pass on xfs, ocfs2, overlayfs
> metacopy files and ext4. Tree: v7.4-rc1, v3 1-3, your diff (zero
> rw_mask returning -EINVAL as in your tree), the may-share series
> without its VFS patch; x86_64 under QEMU.

Thanks,
koraynilay

>
> Thanks,
> Lauri



--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw3ycwAKCRDmj22qf5IG
XCDwAQCawhmQb9wokKU2YhXgBRuRWN6CMAo6ZWyio553HzU5DgEA3127OOeNtVXi
Vq461+7bbvacx+20C/0RHLM5icY06Ac=
=2lYE
-----END PGP SIGNATURE-----

--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54--
