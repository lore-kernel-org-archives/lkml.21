Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796319793;
	b=zQ7S3A0MaJuZdRHVhh8FjZCH3IFJLfXNKXNuwG9k1kGCvuz/cjvj4Lqh1ds1qax4VWO1
	 368ICq2NtqRDXGN5opJDSZ2uWZFzuG28YbbwNtECCZUKAT1CX5kjXHklh9dHZZdL3x40s
	 yl5cqMJVNvfA9c5BVPr8sKU4JdbQBvgZtcRE2dTToetU6leoqOI8ky52gLYvuKQ813TL9
	 TBoHWKbvAlqei7Lm11S3I5OfeCblOdBPwqDW5l2q7Gpm4zikFlQuYJZSQ1LmBdXBRmU6P
	 lVi3AxCUxuh1TOOkZ/be/84E+AX6AkPaEw8KoKRpmP5agKDZf6FRDtxlDi2ss9APNHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c3UFe45T3F/arUwcv7Jk87G69WX+xtesQEUiNDQ5HQA=;
	b=us/BbOGlkHViZWky2ITC9NdwXZI3xH33QNhAk8FG9utsJFzQgzx8RMr5ma6NsyxOJCEH
	 e4N10/bndZTBeZsZAyPLUgGCi3hP1XwpzZqFuGHjI3sEOUNxbC3pC7YwRbQncAHMqwdOe
	 oI6ZxXrQRbykPsLDjmZWPIPU04AE8P5O9tU7mGESrp0mjUL8eZINuONzB+01/8q0e0d76
	 AmJbxH7M7LSWvE5uJPZOYYxYGy+j56qxJ0rgdPH3iRYs4GSkHBfQbDn7UQ5wxs8DVD+Gy
	 v1sYwrFyF8ZPyYWjXphXWooNr5gk0nCbVvujW2h38NcDws5AQcIpRXi+d3aBIpwlevA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=HcCUBcFn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7A4606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF7A4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=HcCUBcFn
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0464dd6b6so1086245ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:43:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796319792; cv=none;
        d=google.com; s=arc-20260327;
        b=HMdoiGaS6Ez5m38o5GTRjnjqOEgy6bmkf/TxUqnMzQ34V6d6y5WU/LgR6VEnjqruJQ
         9mlsv15HbbEmyF36sLwEUe7BcGGWqBAPL3ksPteekvCxHjCADAesOZHptaiNGgTV5mYj
         T1D/kljaTR5W+nwA08FkqyWNrt9QLkSaQlqTKLxDZUl1UK7VT3+Rtge6g/5PGAxRboJS
         bfOnOUmAdJSp5raaKKWtn1+++HAC2X+JhuIcJaVWyO/XMtLv1Bz8hZswPDEKteVQATCc
         yokLJJuQEXTE/H8mJCS2KAg7/5VERbkpC91OocmHhGeykWs9ZWF7DmdbqTtTAJH9jToi
         NR3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c3UFe45T3F/arUwcv7Jk87G69WX+xtesQEUiNDQ5HQA=;
        fh=wiNIuG1zLBTCgw2ZZAv5rMx023rI6uSoBM7MO9BkmSg=;
        b=sIGECXqE62eAhGlrfgrH589KKDOIEQseH81q3AKUXw/n0wBk0DEHaC0kEiY5u/8M8D
         oJrqXmyzwpDaT3KMIfeK9aIeYNs4hsTnlogU3j2yOMybsr3s04gyw1USzKeLOg9o/zJ+
         pgwt8odCivZIxmslZWt2xe7PhSyV67ZsygpeCXdlQ3yCuK9XTbJIBquSYYU0xwgeLTXd
         nLi32/ctyMZ2qM4VbQo7I18G95d9uTZieQBPdQtxrGH2rSUi9vDqr6Qwg7odt1rclYDf
         7Fv+24m6/v0HgDXXt+pNudghvMXMmb8mIaS94KuJEaLbQvJO9oAIgW0T7E3N11pwV1xU
         0k5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796319792; x=1796924592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c3UFe45T3F/arUwcv7Jk87G69WX+xtesQEUiNDQ5HQA=;
        b=HcCUBcFn/Ex3dGMnOOlskXJX1QsVM85MFyvljfy8mqFgo9EzVMjkmuGyNUjrL/41oE
         FzWDXZqokWM9F93JAq6B1oyrRFuKzCy1GPmWaViUnGigRnSQOUtzBucvU4i8dTDNgPhF
         ljJxfE/ae6Mdhv55OhmimHUCNTp4XZu1Z1+zc8q0TppBoxIRkdgh7mDlfKN19BZ79tjZ
         hTu0F3MHJzmTSSi/Wb0bQeiAAjiiTyfAlqxtnuw+2ixFMZ5t1XTCXRi6VyM8qwTYeikB
         VXLcgF8w6l0ZoycuPdnV5kGWWTwgvpTDLR9+OJkIUAM30rLjiXF5MuWsjzPzgeCA+9mo
         BGDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319792; x=1796924592;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3UFe45T3F/arUwcv7Jk87G69WX+xtesQEUiNDQ5HQA=;
        b=dlf/UlJbGuf4C0PQqCE3ZVye8bcacVF2TyYDrrPqdGErxElMBOys7l/4P64jRLvWO7
         puC+lLjNfrv9AbXXZB/PWuj6St5fB0hJhRY4JcMFNkDpNKs6jKBLOmW60uslRoDSi9sn
         IwLdmh3HN1DLCpSoDIwZ80LaXq4f7fEYrP/4zWtCOEaVym5mYDIarWIKM9bPvRvtiS2z
         WQ6Pe2Eu1bHmuDf4d6cWC1roXWwrg4yXVz3if/gaBkuY4Pn1y96+PUa+2jh2BygoLO/0
         ZthvpRQc6KO4mG55AzrCD7UaML22WTEZs4PgVbR3ICH8Dl35ncIKYnGMPb6pU+cx+FDU
         C0Uw==
X-Forwarded-Encrypted: i=1; AL+hErEU7+eb6XKrN+62SI4YvMW92r7iiZksP7LePHte5UW2vrWi9ekGMvxHHplqop8B9yk5fQe2yKGXGQUnQ88=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KE8W72eXFWI4otZDiU3VpZ5cgU/SfB18Lxp+KtK0bLjzf8nQ1
	Bw6VjVW+9XtJJJdjSjdy1ArkoQMGINisdUYl5y75aNgMMGUfCTVEBul87y2SqpVgsdaOVCwy081
	tTYvsw6AUuVb7trUUEblpIY5Ga9bnADCd/0EkBbp8cazkEodC8tlnng==
X-Gm-Gg: AZFdTZdt7XbnnDszBikL4Wchxqjs4wryd3src2DGRpMLMbcXzj0PSjLiyzDgi1ATZvZ
	U45NZIsD7SF58tmYjgJDaBXxmVBPZ9pTKYUzMcPAVXZ+N47cVG+Rvi2Hnyjr2DFaHyM5DEW7IvH
	GOXBOODawRujllc/NkydOpr0PoJbbPCLSQpBSxWWFuVjXm9iJtHDCm4HwxcQBjfAAFL67HKEb7K
	KfI6XLdQNTM2YMhN0E/iIhjXHUNQoKFDZuAw3dNi5r3mX96/Yn0V94QIielchYbA+3m2nbp+Gq/
	KRWYDGt728bejZwp2zColtOzkCBT/i9/rBWl/5eP5NbltCKXewAyD2WbzmYYqTIxY8Nd0TLgY0r
	aL189V3MczYU1tWm5z3Q9X6bDj0JKVq2nX/g4rp64E2cJP1ntvHehaTiRS0C0FUBxwhNm
X-Received: by 2002:a17:902:ea0c:b0:2ef:f3fc:e610 with SMTP id
 d9443c01a7336-2f03f1cf406mr529008105ad.57.1796319791874; Thu, 03 Dec 2026
 09:43:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203104244.1015716-1-a.s.protopopov@gmail.com>
 <CAOQ4uxiK4fFWXXjfT00HKX2Ew+ns=MxT8jKGVYwnhz--M-ZFtg@mail.gmail.com> <CAGn_itxFkmKYsg3iCti5KkO7f2Mz3DXS0VUQN9Q8nmmbEHAMyA@mail.gmail.com>
In-Reply-To: <CAGn_itxFkmKYsg3iCti5KkO7f2Mz3DXS0VUQN9Q8nmmbEHAMyA@mail.gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Thu, 3 Dec 2026 12:42:59 -0500
X-Gm-Features: Aa3M54rGYBfehvLjqkiVrewoykZ17Vud8UAqw1KoTcaQpm2iOaXiWPw81sBBe8k
Message-ID: <CAHC9VhSbwe8HRr1FZ963SEF=FJ6t90_gteeoxvy6NRR9n9PFKQ@mail.gmail.com>
Subject: Re: [PATCH] ovl: put the copy-up credentials when the copy_up hook fails
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>, 
	Christian Brauner <brauner@kernel.org>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Vivek Goyal <vgoyal@redhat.com>, linux-unionfs@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:12=E2=80=AFAM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
> On Thu, Dec 3, 2026 at 4:05=E2=80=AFPM Amir Goldstein <amir73il@gmail.com=
> wrote:
> > On Thu, Dec 3, 2026 at 11:31=E2=80=AFAM Anton Protopopov
> > <a.s.protopopov@gmail.com> wrote:
> > >
> > > The security_inode_copy_up() function calls the inode_copy_up hook of
> > > every LSM in turn and stops at the first error. SELinux and Smack
> > > allocate new credentials with prepare_creds() and return them in
> > > *new. If an LSM which runs after them fails the hook, for example a
> > > BPF LSM program which denies the copy-up, ovl_prepare_copy_up_creds()
> > > returns the error and the credentials leak. Nobody puts them: the
> > > cleanup of the copy_up_creds class skips error pointers.
> > >
> > > Put the credentials before returning the error. put_cred() accepts
> > > NULL, so this is also right when no LSM allocated them.
> > >
> > > Fixes: d8ad8b496184 ("security, overlayfs: provide copy up security h=
ook for unioned files")
> > > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > > ---
> > >  fs/overlayfs/copy_up.c | 4 +++-
> > >  1 file changed, 3 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
> > > index c147ad155b79..6195e5d47174 100644
> > > --- a/fs/overlayfs/copy_up.c
> > > +++ b/fs/overlayfs/copy_up.c
> > > @@ -732,8 +732,10 @@ static const struct cred *ovl_prepare_copy_up_cr=
eds(struct dentry *dentry)
> > >         int err;
> > >
> > >         err =3D security_inode_copy_up(dentry, &copy_up_cred);
> > > -       if (err < 0)
> > > +       if (err < 0) {
> > > +               put_cred(copy_up_cred);
> > >                 return ERR_PTR(err);
> > > +       }
> > >
> > >         if (!copy_up_cred)
> > >                 return NULL;
> > >
> > > base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> >
> > Hi Anton,
> >
> > A fix is already staged, by the LSM maintainer:
> >
> > https://lore.kernel.org/linux-fsdevel/7695c09e696343176f9d1e1c3a3f4105@=
paul-moore.com/
>
> Great, thanks!

FYI, it's in Linus' tree as of December 1st.

--=20
paul-moore.com
