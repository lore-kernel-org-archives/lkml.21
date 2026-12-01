Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156540;
	b=jbGSAvfQ7PDL8xkfPAs+8PMjobP3CH5tNg3s4o7nc5TFA1ogM4tb1/5qcrFf2c8Q27h7
	 0vuITcZf4kW3y3JPCBzYht8n1JCmhYa4f02BfBpW7QqvjjeRnYIlXNU7N45vWPMSJ54Nf
	 JV9GNXesoncSCEOs4wOd/Eeo8TGfkO/SJP5mgNLN4yTa6KpK8rQ+1x8sF6GKKUTGjioSp
	 HrivjUwnV4mvYvQj8paZ+zJSZrjYduf+lzduMcCLofbQ3WZaJwEJ50tV4BjMV5PSJBEOK
	 ERaZkwmV8VRVjWb71+hcyUvHltxS/EY7xPg/J4UQJlT+/waEp+iZR/r53+MPi0M/OPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
	b=tDgtsx5sfoxgaNuV9yPtp7pqJvFgHkHgFsl1EGQQ+P4oo7pDFN0wPm4hTYipWnmExMCR
	 FAMjjHmzVUJ2PxYZUFEOCZJ64xgIDVZkRCYxVvwnNAiSm80ZhBKdgWMS3f553NFm3hlbP
	 kf8E+S9ZBU80FWsd/9ZD6ByHlutTn2sWIcH9+zSAx8UcCkiZvDOUKFTUB9SbwNVxTYJMp
	 FSEpBwKTRBQU+LP181CHUngEnIxL4I2ARu3wWFxy7tFXJJytgPZ1kE2Ccbdw5KfztP+1z
	 GBOSDGWSwdhAWJaDOqfdUyma7fHe01AvG0Fln3SYgL3MkuYvG/sT6YQ+d6++vZ4fvaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15141606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15141606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so8843001a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:22:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156538; cv=none;
        d=google.com; s=arc-20260327;
        b=gdeduIZwjoIALrqEs26P1mgsiq55DXgPoXbWKGFPW7gj4gStIVwkZ5jvUYMwDjc5vF
         k2/kLqemimehc5Iq0qjaYWKZgcgQtqLGJH01eNeJCQrmmPZmtS3aOZYwwRvxA6IsKRy+
         TrXfISyMY8KDnj8rPBlvbMmDSW0irFjGP+RsM5V8BLsKmClRsvExGbY9P1r2T3RaOuQ4
         0Vohcbwn+A4TJGwsU/ovckFmA5u2Mpk83UeaP0Z80gl+nAKtpdkCieEK+zguSHshvo6I
         mf1mNHsmooJB5SChThZsVhIFPAQNs5HMVNkq0KP1x8Es/Q1OXYtJ7/FZJKyO8+8XgNSe
         IWXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        fh=mFiK4P0Xu8HsNkcTm1Ckx+VqM97c8oBmD2sTG3Or4Eg=;
        b=Io3eVE+mt1PqPqKgHpAvUwftPZe7GBiAqHFdt1BdEHvcRlyOyK/qcrKeQLyOv0shXW
         DGyupNzgtQxF1UXko/wvWbUdQUdHejpcwo7ZvKXIFvUe9qUZ1EvwbadbQyGGWXvt4ma1
         65GD6jbt6ZpjQAjsMwDeVd9gJTJLCayJMAkzDhIX5tFifu2Hw5GaaroPOtNN0dF+mT+2
         BAVab4O7e3WowR8xJsKYNSA9bOeQlgw7Q/aF1yS6qPrKRflgLoStYFs+xpKRxQsUjEVd
         D4E42ZqGm6EbwDrTFLukuBcSq0fM9ToKNP0RHoMiYb8/JrcTwsCKFWflKZtyGrSlbOOG
         OiGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156538; x=1796761338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=feHDS44AVqM+7+7glFDNRYVkJZJEpQ73h974LPrnr8enG9HGjhV/x07yKGnPuEseJn
         e649jAeQUK76JSzbVe3PWOIEELOBA/PO3PFyKL1/YIMQszFojiZiR/AOBFE5pHe1y+ti
         rViCdYRdfaDFgFGK2wnZ1VoG7SsY4Cyto8IltsmChh56nwaH3flQ4N2D5xbLDcRPDMxw
         67POoQVFdq1AeCLGb/+os/KCK9Ebh+gw+TlGPKBduWISsvb2Nn+VlR2YrOgejkxSSYow
         xdWAs6IGbc9m79h4R37r3V/rqmqQhp043LkLleT4DJDrLe2oXsgUTPsG/M7KBX5/+QCr
         3dgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156538; x=1796761338;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=tJCzntZ7e/KHNWbwh08ULgtxjCynI+bOkgcQRFaPFQueyuQlke/w4nTgoJagp8Hbsb
         fnI6eWHOT48iE8inFec/S8EShieGZg8Q18riEi3Ckty5QuZOEBIIwa6R999qGo7CAh0T
         HCXVSaQd2vmnME12a45Q03A/kYQfhUpmQOuN4cnYxk0KtGX58bcA31GUwYjjxVOCjaAI
         +F3d/kmmiNPppRRuedXbtw6bh9FWwLH+YiQcaH9zV00LrMa82vdBNIwdvOfBAsEmwFIh
         r2uJY/ij16RvyUPI4XTAXB6hy0oDc63QOW+Ry0EcbvVD874pBYtT6rCwSWyn15jqZBYR
         CRoA==
X-Forwarded-Encrypted: i=1; AL+hErGIx6l/O0zGeoE/lLAGIWY4QCoFpzLOlbF1k/mEJVlBFHSA35qeRLMHbyXg1EVbP5IEEuwr8u0c5nFQC80=@vger.kernel.org
X-Gm-Message-State: APuU4Z81m1JW7L8Z5apY6WdvrpttW/QbjBNu9e3IAwgmJuj9ltNS6VyN
	XMS8p+2vAu3wdr002hVhIZ63eXuh3ZohMKSYypeEHgRJBxr6PzTa8tAz2tYzOjIJh2Yc+AM6nv5
	D2gclp5BIGIX/mwj/8BGXXf5lRYR6nbs=
X-Gm-Gg: AZFdTZfXg+Q9t4NmIi1+YqveyxVMDajkmLacXRuId0e1Uq+yNpEI9RWKYhRYbWUHG3a
	Deumhm3G3eGNY1BPjf+fODnb6XVjxn3akOTR4/RjYCcl73LYq7AYyFnjnybnEqgjLT+1GWyEMW8
	u1a0vYdXTIbyKPFlip0D3mukoFa2kknUXfCkaGHE1JqbwMk6FMmpbqWHaKomUf+XURzDG2zO/40
	hgyBg+tGfSufpfik1mu3eVgcqzKP0vO6LoMEr0KaMf1fGdwXG1BiHLy/M+cDw2LQifqKpf0vJFj
	Kw0MxoItZ7qbNmGPLVoJrXQWDck76Fpf9hUjQYxrlI/i1xbirB6sgQGTAXFtOoP3x6du9xjp8Z/
	aR+m0lXKZHKPKCYibYdRzN83dJyIFVdkDQKLYYVcwV8TVCt6B7DfpUmhlSXhQ3UA3dXW5jQ==
X-Received: by 2002:a05:6402:13cb:b0:6b5:709e:2196 with SMTP id
 4fb4d7f45d1cf-6ba37ec43e9mr26435670a12.40.1796156538030; Tue, 01 Dec 2026
 12:22:18 -0800 (PST)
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
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
 <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com> <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com> <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
 <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
In-Reply-To: <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 21:22:05 +0100
X-Gm-Features: Aa3M54oj-d3LyFAUqnwRz3v0K6CKB5ViQpEOtQPfU_NHy0JGK6AEFsEDF3p4gq4
Message-ID: <CAOQ4uxiyTc1z9HZSAapcmwA-QaZi9FMFBOu5i6D0JU7Cv=G1ig@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 8:51=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Mon Nov 30, 2026 at 11:54 PM CET, Amir Goldstein wrote:
> > On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>
> > ...
> >
> >> > This is exactly what I was looking for.
> >> > PROJID is only singled out in one place (here) when defining the mac=
ro
> >> > and a comment above the macro explains why.
> >> > From this point on the macro describes a trait, which has a very cle=
ar
> >> > meaning, without mentioning any specific flag.
> >> >
> >> > Good job, bot ;)
> >>
> >> Yes, though, when trying to change the current code to use it, I'm not
> >> liking the name too much, since it seems like it's a subset of
> >> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
> >> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
> >>
> >
> > IDK, you can try _[GS]ET_MASK
> > it's a more accurate description.
>
> (definition reminder:)
>
> /*
>  * Writable xflags used to check and convert from masked request to unmas=
ked
>  * request.
>  * Includes FS_XFLAG_PROJID because masked requests use it but unmasked
>  * filesystems that support fsx_projid don't know about it (because
>  * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID bit).
>  */

If they don't know about it why don't we strip it?
This comment does not explain this at all.

Let me try:
/*
 * xflags that can be changed on a filesystem that does not support masks.
 * The VFS converts a masked request to an FS_IOC_FSSETXATTR style request
 * for such a filesystem, so these are the writable xflags of that interfac=
e.
 * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID, but it can change the project
 * ID via fsx_projid.  A masked request selects a project ID change with
 * FS_XFLAG_PROJID, so it is allowed here and converted to fsx_projid.
 */
> #define FSX_FSXATTR_SET_MASK \
>         ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
>
>
> Which of these do you think is better?
>
> FSX_FSXATTR_SET_MASK
> FSX_SET_MASK
> FSX_UNMASK_CONV_MASK
> FSX_UNMASKED_SET_MASK
> FSX_CONVERT_SET_MASK
> FSX_COMPAT_SET_MASK

FSX_FSXATTR_SET_MASK is ok.
None of the other names make much sense to me.

You could consider FSX_FSXATTR_MODIFIABLE
named after FS_FL_USER_MODIFIABLE.

I don't think it is better than _SET_MASK, but I could live with either.

Thanks,
Amir.
