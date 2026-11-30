Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796072687;
	b=g69CHrCinmYY/A23ObcoPy+QrctkNIZsRC/KxVfXHeFfyvDjNd/PN05tNk1OTsCVTsMB
	 T9i8WNsTwtprIcHFIuLST13/E75XaTPoD4dDJNG/wO+RdaqyhoBc12KiwU2tsKQPav8NG
	 RvHZyzH6bGhNxWNzDpCDjDSTphzlIUuCJUNpmlasQhMcCV0r1ZoXEu3ZQGMD9GwTWVEkq
	 zIsHTm0QPl2FpthR6GnAGf76LlgoKnh+KF3drJ8D9OEt/+Hb4wdWHilQzQIBzA7nn51CD
	 EsewnmtyF4khqPXkU3W3kT1704XogF6iVbjUS3iEJiBKPy1TkJPIToaLuHuNTW2r1+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
	b=jlmfvYwFQkf4HClOrTNaR8GQs0wrV4wpRSeUGoXlRKmrdiizhiQdD47z3JLzvlaNhxG4
	 7nuDGIEFRn3N6jadKM/y1wGmuCuqwDdlDwvUivLGRj3VOcXe9FOtmLGoUp59PVjULlPRY
	 tdsNftzXPNhtOj/hSESK5cTemMulWAE4aA+DCqxyowH+sYEdO8ML0D6/801xP1XKu4oF3
	 N0aVNdJ8wtJhElWWnJ7BRooiQVi77OiHj9J1Gl/+MR+yS6hZBDn1mKVtqBxrDv9aIs4uF
	 kkCvOkxdQYVzGNJW9094pNVSsU2QOO42rkPutJZs20uOp+PQTjqmlZH6dt09bdQMjqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4jrY7ya;
	arc=fail smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2F1606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2F1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4jrY7ya
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso13159945a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:04:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796072685; cv=none;
        d=google.com; s=arc-20260327;
        b=U3vTKYnxlySe60RU0wVh6/zCrBFYIaGs30rKXfhVS/akVWKJlAPh+ysJ8uMHS2pI8B
         YPWUT3AP6z1Or7oKsB34M48TaaTSLz8nFo7tdyYzQD0e/7BLRH//J6MnXOYvi5cbIWFn
         jJUZxRq9/qnYO70RG8Wz6Q1vUS8UgpqKzd85uFgLwiGKLZ7cqOhzn4zXlx+Hgtkwa7BF
         XE9oSNFFGjwwr1DtzFOFY+ghnyjtyZhEBKr4o473qaCpI6rHeYCYk9H/4VN8vCFUV4aU
         X4B6gA9+hTkCpHitVHx5dkF+JddXT4slc0soT1h/dIvD8UusAEtuVcSMyBwNM2/BvtdI
         VOtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        fh=rUfKv1ln7HzGFvIo6Y0SCb1C96Eu0Ot9V0yZLBIR2+s=;
        b=edx+b6wyfNBUNGVI+ySeNGhhJY+m6iNYl8VX1gJcDjPlaUvPsPbKf2/3Nj3wBHJHhr
         1euiVWagUvapr28tH+PA0cKX6y8sD49qsapvT/0bRxsZDU1DmreckwBxM7dl9fTuaRh3
         /4M0biBdDCXcEVu30FABFhY1wGUmdBsCrB+90zpv6793l2NJVhkIXH1kK95RnEXbDifH
         gBF3R0ufesVPmiBKgya3u/ZWm0pEwz2q/aaeCA+DzB+WKSnEigWiYSwd2R7JXZy5zEta
         mXfchZq+TSKLnt+PFzmPwwIarF+6u7sQ112yc23W/jd7bOPEkA5TipRDZA4oYCvXP86T
         RB9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796072685; x=1796677485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        b=O4jrY7yakYszGdUx/W6hxVuUlKfdK+OJQFN+ndvpzBnHGuzuvMf8GrxPGDCl3TOJ4N
         0Mdq3m070WUPt+V+eTl8/KLQDJpTx6AOilTDKerzvUZ0K3+ZpCHW9sVftRsjiA6o4naz
         iLuh58jFe9C/CJT+thVL0YGMTsA6SNHt9lNQGaW8zKKVM04JMiJBTKHa4lPRIGtKuHSE
         RkvcrtBhiv4CLPFW/Z1mH6ttHfT4xu4+S/mHjhzms8EbWcthR2TaNkcU2+oZQVgtMRmg
         yQmeMNVAV80/raPi/XR19ZI3d8tK+AC2kN9N5pBOSdCb30/OeILMcYQl/TMd9DS6u3jm
         +4mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796072685; x=1796677485;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        b=l9z2kCclqjhem4I27/BIpwvXaL3ESPOd5D0OIQKJZXGOhnGOwiIObAsT/+emcfIMyM
         TETGSpxpJ3ofvMl9+awSybbGrnvPME4qEgWBpVD8csQrN6YjOVUdXUM08hTDCiGM9018
         UakIrA8LcwAt5QeStg8l/zUiGlgaAhRZLsdBX8CNOaYMy0EHfe4l+HFrQcJHSzmg1SeI
         5V+S9bkqTR6QWkKNGBcVFJ/aFXgAIOHgsFV6n18z6/Ysw1N/vZyRz9hfgcsU5HvW+EeP
         9qs/VMfxljj5bbshFn+kpZv8koB2nBXX9RM1GzbEanaaOL75aFMS9EcGrU47yt0ocH9h
         g6AQ==
X-Forwarded-Encrypted: i=1; AL+hErGwTAMHgDsTuT1PPzSizbEfAwBwSfiVhTFf6Xxm5Q7MvUvsHbm0IcsUKZM+e2BZLVHHW/n7su/Vveq3I6U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KRRS7X9+GPwPfz/aRZnIa/w+uFMMJWw/nW9QEycfl6tKHi8hA
	gweA5ftYR/iG4/V7qgdXH7J3oGX8APmXQMmdzT/mdw86ttd/g0nWDesyb9tTJiUcNSL7+2EyyzX
	sntofylE4EtQKnq7plDIe3QDRd7fHYtY=
X-Gm-Gg: AZFdTZf3SEDo4JqGr9N8++4HYavg2aSx18Md8Xt4VtCr6ASsfcIOSD45DIBCkIOlPO+
	ld1WRG6qQss0f8GwfOTWXlhqjaol6eB7Jbb1HONdLVyD/jQ8TrFLvBOw4mzGI77AjGp2CMqH83S
	jWk2XWrI+pPLqCokbU/J5widC+P9J2k3QKyhQLpe6V0l/x2EcxZMux2mu3cpWbRiDuNH/oMXesr
	4H4UXHLuFBYaqt8GAQsD86P61yPsc2KC6hew+/VILDB2FKJgRQ5+9nX/87kyJ0TBDzugUvpNo9g
	0S7HDh/FWFELS+KGXMRlvmjnym7/Oc4Od1ab4epVyhJhhqmk3ATuI53X7VpbWP+WGsOLeREmAie
	NFVWffZGTf3TUJAjILppkmvwMz/SBOFOrc9jLCBGgB/URotVQHFsIm267oDOoLBT5rORYmQ==
X-Received: by 2002:a05:6402:42c7:b0:6ba:bdfe:e46e with SMTP id
 4fb4d7f45d1cf-6babdfee623mr17967235a12.44.1796072685313; Mon, 30 Nov 2026
 13:04:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com> <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com> <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com> <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
In-Reply-To: <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 22:04:33 +0100
X-Gm-Features: Aa3M54oM4FVK_jlgEZpzwsMu3Hf5id-wXwtWl2sRd7yfV_963rQO7N_K2Z5jRbI
Message-ID: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 6:22=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
...
> >> >>>
> >> >>> For PROJID, personally it could also just be put in FS_XFLAGS_MASK=
, my
> >> >>> concern is that it may break programs, even tho fsx_xflags is alre=
ady
> >> >>> expected to grow (as per your 276e136bff7e ("fs: prepare for exten=
ding
> >> >>> file_get/setattr()")).
> >> >>>
> >> >>
> >> >> I am too concerned that this would break programs.
> >> >
> >> > Hmm, I'll ask the robot a bit about solutions to this, but...
> >> > what about adding an exception for PROJID that it must never be set =
in
> >> > fsx_xflags and only used in rw_mask (so for chattr -p)?
> >> >
> >
> > I don't think this is the answer. Let's see what the bot has to offer.
>
> So the bot said that keeping PROJID outside of FS_FILE_ATTR_XFLAGS_MASK

Don't you mean the other way around?

PROJID is in FS_FILE_ATTR_XFLAGS_MASK and not in
FS_XFLAGS_FSXATTR_MASK?

> is the best solution, and suggested adding
>
> #define FS_XFLAGS_FSXATTR_RW_MASK \
>         ((FS_XFLAGS_FSXATTR_MASK & ~FS_XFLAG_RDONLY_MASK) | FS_XFLAG_PROJ=
ID)
>
> to be used in the code/docs.
> I'm not sure this is the best, but it would simplify reading the code.
>

This is exactly what I was looking for.
PROJID is only singled out in one place (here) when defining the macro
and a comment above the macro explains why.
From this point on the macro describes a trait, which has a very clear
meaning, without mentioning any specific flag.

Good job, bot ;)

> Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (and
> so also FS_XFLAGS_FSXATTR_RW)

This reduces readability considerably IMO.
There needs to be a clear separation between the
flag macros and the flag collection macros (traits if you will).

> And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
> FS_FILE_ATTR_MASK, so it's not too long.

Losing the FS_XFLAGS_ prefix is not good IMO.
I did want to offer a change to FS_XFLAGS_FILEATTR_MASK
to be consistent with the rest of the collection/trait macros.

>
> And at this point, we should consider all _MASKs to be frozen and only
> expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
> flags.

This is something that we can definitely document as a guideline -
use the latest v1 syscall uapi for new flags, with the exception of
xflags for existing FS_*_FL flags.

However, a filesystem can only report a new flag after it has opted into
masks, so if a new flag requires converting many filesystems,
it may not be realistic to maintain the freeze rule.

Hopefully, the work on the may-share flag came just at the right time
to allow for the ro_mask exception, so observing the guideline for
new read-only flags seems doable.


>
> so:
>
> FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
> FS_*_FL converted ones (same for RDONLY and COMMON, etc)
>
> FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
> (MAYSHARE, BTIME, ...).
>

Yes, it sounds like we are converging :)

> > Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
> > FS_XFLAGS_FSXATTR_MASK?
> > Is there more to it than that?
>
> Currently it's set like this, and there shouldn't be anything more to
> it.
>

Nice. Looking forward to v4.
I hope I have some time to rest before, but probably not :)

Thanks,
Amir.
