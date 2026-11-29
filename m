Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795987854;
	b=22Na+9PE6ldhA4cgSvUqdddHxnH9WjdHpwuWYzdhHY/05gLO3dziabYGaKYyddxzDD1w
	 UT6EGfoRjFEeBgyHnEXB8Je9DkrJ8SP+IKb8wq3Xlrz6nHvEvWhUOpTdOSVJWdn6haVtg
	 dIu4UWFv/CEQA4c5yY0Z3ZWHmbKELUwNmeB3/+KQItp1GojmBhkrW+kfKIJcPcqJIaQAn
	 MFWlwiuxUtiRIfoVGQXDtN4JyCgO9fQtI9GYPA5Z//7aBhY9Lvaq28yq8vqi19aSJJPWk
	 N4K6ooDkk9GwX93Gw3tqhBuU6EBvCVoK+LXYNfDuJ6uFQuOBGJ2teAgh2rUVRiS2n8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
	b=oG80FG5lZNQJfwyfl7gnjKZc0ZEWuXIyUr/FPYM46TcHRFXjRBMUhBtbie52BHKoBROo
	 ho/lwzjhbLZkx4vIrr3KcG2Lce9Op0qVsoecsIuS30bpr3W6kTqWzUD3ix6cFfhyRU6bM
	 eiaceESGuLr5qpvhSrZgt6I2mtM/d7xwp/2GyxNR5EfMx6JG+juUyx+Y1YXa1qF7iW8Q1
	 vn6fRfwK6JXumgY/RI4VoEGolnrVINNPcotoYu/LJGlXJcuHjZgWw1M1joRfhVRbj4oDH
	 KsTR8YguMEE6gDEGL7WWfmhxhxaYY9mCLv/OPwF2mvXIPpQKXUnhBrDIr6yDCJ55A3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RJf/lVVI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EAA606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77EAA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJf/lVVI
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so15279133a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:30:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795987853; cv=none;
        d=google.com; s=arc-20260327;
        b=DCRGm+lHd1mLgi0QtK9jtYZ9Mys2fVP5qtXgIBVp6T/nbSvAUpenO7xHlHnZpCBOmv
         5+KgZnFBQ2NlULc8BLGr4an4X2zB1blie5ogBHAacosud4cj74IS74xFWDkFUahnsEJF
         wdXPGFaf+okItoc+1lrpfzbxk/gOn9Nr69a+H1JmUbkvrYuGQHtZDd+8n+DT9Nt3Osph
         YTJY74OcftYEVOpClfZRRZ60+aj0w9iNgbpudDqUNaB3SToZiI+7uap/B+Fw1yUqDIfD
         mEFt68sPA/EHtj/hOScjOxt/ftHH9hYNFxvaPpZHlKntJFsfjGdeheoGXm8axt6mgRce
         xr0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        fh=+yRIUtPXMclxZic5KExE1qeGSW5mcnLafzJbARNtyX8=;
        b=n/aG6sGcglfzAsWtmxn4i+foByI310sPiiNwynDDGwn9EOyD9IJnVKJxrU/LOajYo4
         0gLjtzttW+38QDMZzf0jPMpiXD19LeyAbfWva60FM00aaPPglg9C3PWvj0zbcGUieIPJ
         7AOJJMlT33FTriwwoBM4jnZVO1Ck1lRz+AzHCv67GuICsOXgufXWdcf9ERONNQZ0oRbk
         RM4rrnDEy2BngLZu6j2UiSMaMypNas3JM5zTVFY3lPpOt2iE2iU9LQ76koBtFDNAeypf
         n7ySJuCIJl4xAs9WLqvm2n8Nm4rlItDqlVTSg2zk4AWfkC+DfnqCn2y/nn7kEwLgxBp4
         1lpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987853; x=1796592653; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=RJf/lVVIaZt1ITw+HOG6xP/4jE7uADa3lXjsIgVCVwpsZI0E38uEeou4Yp2i2cg8BW
         vhd7+1we861aLz+lFM34CCyMW2o7quFGlYJ0aenGl6YVm1va6rLYiqVuk+Mp3nJhAKpV
         MDOdt+f1sDr+duSaAeB+ZRqPqSFfTvIY7P1DOpvdgSK0huJyjO1x+yp4fqnol6XUISAG
         wMobSSfiBmyNh/DpGk6E9xzgl04rg9z/lrZMoc388v+NpQubG2yJiJaiTtnuA2Wf2iLN
         SMbN10MmvM89u4ws6MbkX9yC0R81m8y0pFnM2CbpUC6n3+q6t0x4elZgNxwYbIddlK5s
         q+QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987853; x=1796592653;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=go9YrdcQOPH7KK6N9P9m7YHSFNsnhQc+OpeNWQSMxBirzazJS1il3rH4eabPfNF6LQ
         RocxaEchi7ZZFEDHZq4M2q20/FULl0PWPIDNihnMMSmSAkDKwUBpWIY5M+2vXnvGmiGY
         MKjF8XDMu6IybnXNClNHGWxfNXs+euix034tDdSniUnFGdDpuj41iR2ncvGpiJnkSkPt
         7Xs7ketEwHdmny6UM79pgML5/VSTPJYWIfweRdZWgj/NRYuRoZmg5U8CvcWgYrg+rIKN
         1yD/0v8hZOxsH4u9GhSGlXTxuiefdla5d/XWvRxQod7/eFMr4OTanMMdYbzuTGx26CfP
         ib2A==
X-Forwarded-Encrypted: i=1; AL+hErE2IMTb7ZQaYwVn//JoIML+8py+4JLpYDiq8xtN7eFiuXrXr089d5nt8M8VPwfycpTc8N9+vl3k4p6aMeQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PN9/3QmHCfPGwrwmCQNH3DA4y6wUXpr9Ifed0MEytsyt0h+p/
	XAm0jqcEXpMCZ+pgkNTgK+S3uig5pdbc9/W1XPyuQuUtbgOVg2ct47aRR/t/j+Ya0BelRwidKOW
	Po+zb4VZz7HaoxjgYfrHjnP1uWwDjMXo=
X-Gm-Gg: AZFdTZeqra3VEJS65WYObT0S2jRIWU9sjaMpU6+OW8y7rJNBK+Aa11VVowWx8dhhbt/
	kjzULFU1+56RTNz2Ju8KyoNnRxyjj8DOuZ+MZW12nzUloVL/n1Kx2cEJI0jF4XwnOyVJ79eb6Ps
	iBI3nZP0DmhAFB4dEh9n5/llBB/UTwqLR0Rc2BUjgM1BCkafqL67560kcZN24G5g6ZFgKvq/vHb
	Yf6DLmKF3VycDwutGRqkFgSFgr9qr8UDOGt5m13RCOO6Mcf1/ZhaT986sTVR0umuCckdBUL9Hn4
	f4t/Aa34r0QYy/N37hlSrOlrC+blWqfzd4uNttA+O8L5rBQJYekJRSL9k0y+yvou6wv642BUp1h
	M4LvdbsFdoM8DF0GhZy0bAcbywblgMcqZyI53Oq3es28e91TjFYUpx95PSuGnsEnM+LusNA==
X-Received: by 2002:a05:6402:1ec9:b0:6bb:d5a2:721 with SMTP id
 4fb4d7f45d1cf-6bbd5a20917mr1828612a12.5.1795987852496; Sun, 29 Nov 2026
 13:30:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-4-koray.fra@gmail.com>
 <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com> <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
In-Reply-To: <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 22:30:41 +0100
X-Gm-Features: Aa3M54rtRnrAm8FjaX0AtohOiw4mb6SyNC4NvlgBEcoj1E23NDOyvlu-womVzfc
Message-ID: <CAOQ4uxhZSebgF1NBBtPg4UXZeUNOeaN3ORzxyyzbx=BnX-sryA@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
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

On Sun, Nov 29, 2026 at 7:20=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sun Nov 29, 2026 at 11:11 AM CET, Amir Goldstein wrote:
> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >
> > "vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"
> >
> > This is not the best description of this change.
> >
> > A better description would be
> >
> > "vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"
> >
> > Which is exactly the behavior change that I asked you to spell out.
> > You spelled it out in the cover letter, but not here.
>
> Hmm ok yeah now I understand what you mean.
> I should make the commit more about "let userspace know we have these
> too" instead of just a "add missing flags".
>
> > The commit message should also mention FS_IOC_FSGETXATTR
> > but for brevity the subject above is enough.
>
> what about this?
>
> "vfs: fileattr: advertise COMPR/ENCRYPT xflags on get"
>
> and the masks patch could become:
>
> "vfs: fileattr: add xflags masks to internal and user API"
>

I see no reason to go there

"fs: advertise COMPR/ENCRYPT xflags in file_getattr()"

is better because it names the actual syscall name.

fs: is more standard practice than vfs: in this code base.

fs: add xflags masks to fileattr API

is just fine as a subject IMO.

> > The commit message should also mention FS_IOC_FSGETXATTR
> (And I'll add this to the description)
>
> >> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> >> _masks API upgrade for fs/ntfs ([1] and newer versions).
> >>
> >> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
> >> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
> >> for some filesystems and read-only for others, to avoid breaking
> >> existing filesystems.
> >
> > This sentence is very hard to understand, because it is missing some
> > important information.
> > The CASEFOLD flag (and now COMPR) is only read-write via the legacy
> > SETFLAGS ioctl and read-only via the xflag apis.
> > Also in your documentation patch, you list them as RO/RW which does not
> > fully convey this meaning.
> > Don't forget why you started this patch set - BTIME is also going to be=
 RO
> > on some fs and RW on others, but in a very different category than thos=
e two.
> >
> >>
> >> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
> >> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
> >> all filesystems.
> >
> > ... in all the uapi flavors.
>
> Hmm, yes, but I should mention both "uapi flavors" and "filesystems",
> since casefold can be toggled only with SETFLAGS, but not on all
> filesystems, while saying that ENCRYPT is read-only for all uapi
> flavours doesn't mean that no filesystems supports setting it (well, in
> this case that's true, but in general there could be a filesystem that
> decides to expose a FS-specific ioctl to enable/disable
> FS_XFLAG_ENCRYPT and that reports FS_XFLAG_ENCRYPT in fileattr_get).
>
> Anyway, I'll change the message to be more easily readable and mention
> these cases.
>

Just try to keep it minimal but also accurate.

The fact that ENCRYPT is settable via another API is very much
non interesting for this context, so just need to find a phrasing that
is not incorrect but also conveys the rules about when it is ok to
put a flag in the common mask.

Thanks,
Amir.
