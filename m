Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310759;
	b=SMIAi6RftSPM6H9Q5rqqGASvF47fxHryZnxGVX9HUHYT+2DzzXP8lJ5lABe9AezRzl+Y
	 vz/yy4tXCTAKmvgxnzG+oVJc+n0ae/ksFmOPcBGOtQhk8Zg0pbg3aRqbUyxBkhxgBlqOK
	 7VX05G02ZHAvo8LVFSALpxWVqwesQ/J3CMFzffBguJQcZlh8QfPFgKbDFYjHrJbgVDpe3
	 OqQVg3Yriu2R6uRfV9lctJJHwj/Hvsq1gaho/f2HboHBqcpZ0MkXfE7EM1lfk7E6QRSZH
	 tOQ5HS15z1Ol8eCyvWspRpWlkYC3OU80frMBA4MN4LAcP+Py8YlWtWHcEGWM6C5riwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8TWHK6vo9CY2t5+S/KMpO/AAwvlpmtPdTQL5Owaf7E0=;
	b=UoRZGdt94e6pVvPvDKOs+jUt6Y6jULyx/cD6rEsYfxNGTok3nLWAE0FyCIGPFsrt/GxQ
	 5aBa3nsHth66ezbZABruuiJj3sqWia8/sF+hwLEnnFH5Y3fyV7wPCXad4h2WreBM8tLcu
	 g0Q3X4YgTYAQYOyfIHutRbrJXwetctXOblWs7j5y11qIntShs7fqcx8xc7cy7LqMxkHDc
	 hmuiAs5Vra7PfdUxcx1ccpix6hPurD1oAzw+jDcRvqmvGuPVaDt65s+TTdKK3wcv8xhB9
	 F+QM9GRDjSIEJCmWeB2dlrkfqyZLCoSWbwKcjQ2dso+g894MaFRqMYG5ZnQLCfnYb+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANKMYLEY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65750606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65750606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANKMYLEY
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b360828905so135946207b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:12:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310758; cv=none;
        d=google.com; s=arc-20260327;
        b=j2iVO5O4KpyBWbi8n8wRlh5BO0CyeyFACXKz/M4AKy2wpBWMx2bTv6+Rlz5e7SQWeM
         juupirZx1d9cIjIijNbOgxDjdLYrid+cCUzLn/utpNe1WcSaonnY6+Gaue+tzFbWmTeI
         thtJw4AimHT/BUTIieGkEtKk8bkuCzbQdl/Qtop5hXXwXBtYZ8qb6V9f/tCpNJEc++lw
         AF7oIQu9nbsd+ohfOQuy66TEPInZ1CRwL88rN2TjpD4rlxL39HuiIghM6cUYVO1imIxJ
         bFLhaVYG5wQ+LI6N93wOZbDRZSeCphCvVDtQeRvXUdv/bO74/yXIZ1CMeQecRr1ktLuc
         RNmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8TWHK6vo9CY2t5+S/KMpO/AAwvlpmtPdTQL5Owaf7E0=;
        fh=LyB/lSzRtoG16C0s7KPrZuT3rZQQqloGJwK2Vegnbx0=;
        b=fW7JPGHRTmN4kM3Bnpb26k323Lyt2H3m0suIlqby0BLmUP+pF0YgL4Gnr2s8SYHDFZ
         +3LY5DVKHPwNhwhUvX0xzd8Rmuh+jK/Z+2CSWJGumymcX9518/Ehu6Yhw1xUvYmLLZ0g
         IXZhzCRz5BbKfJoHObQact5NAO4mmQkBuufKtLHi7e57fLcHvVJ6xUWXH2kawwmSFE7u
         eM+zrg4siUf2fLCmw8FhLavT1Nl/7uPGyb5xWhVBPBOZVFicjqAG8nw9M0djWjUYf3on
         Nds3brtV96J9EAEeDS25kHavu6Qnt6jM8owpTEqmJQPdEjL+M9CCW27UlvodK31IGIuS
         XIeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310758; x=1796915558; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TWHK6vo9CY2t5+S/KMpO/AAwvlpmtPdTQL5Owaf7E0=;
        b=ANKMYLEYj8doMHtTjpkPosNTROgn9oZf/Cv/RmFWNIg1sVLCb3SluFLukdD5O49AMM
         hXzrH+/n3VHPmZdD8biggIEMz5XELiqMDA407GL7rBnkV6J3syCWWEPvtE6qQACFrei2
         Wh2CRWQtXc1AczMwkUrsIOCwk9gJB1/V4pblUt58rmTJXJnXJXpsS8b8adv01r4wG7R8
         WWqkWLa9x+093pyX72DIcO5oHQyUEDu8J4sZI6cOjBpPeOFkfa2OWE2eFa9lgsTjMlAQ
         iF+dlSm66matRt34B+V9GG4ufpZx38QGNUhWvZAX+mQrIp05uDsXPjcQ6VaLs6BwwwIt
         AJGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310758; x=1796915558;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TWHK6vo9CY2t5+S/KMpO/AAwvlpmtPdTQL5Owaf7E0=;
        b=lSl8HgV+PX0C1ac6CRMX44JJAeOU8HN7bUWLLIdKEwSPz06knpfJA5Fxyi4QfuVeL9
         15nLTCWlSV+ji94aPyahr0IJB+ViRC9/BKjJnVJIVD/qgWnBkJI33iTfPV3Yy26AnpYf
         u68CLvjZzJG0mz5at21JYzstV2VVMmHjacRsPBWyYIyzU03bqujEiC0C9T4ALu7t0KNx
         ZNLNK/HEY4Rk8gDWhYVeQT8A0ytpIgihgWSTsZpk1zGNH49LqELea1BL+CZEyVEasO0Z
         LJJri63+Ydw5HXxoacyS12RYl/J9XKHJf8jsew6G85RZBgglcSh/AwqI3UoZfELEmCjr
         cFgg==
X-Forwarded-Encrypted: i=1; AL+hErFOct4nwftKZfHE0jSXk7J1qu3gSWFggd3bDs6zVGtWoXtaFxpGRw4h3Ay2hHLHS9hPK0ivV6YtrAU6GTk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yE8lJJ6O0G9Uejs7VDUk0I/0SZh6AdQ1MkbazU5q+jJpz7I3Z
	AneWWXbmmZkozjxKIlJe5amoggZQUTta75kUfPFK0T8RQgP9KzbF/anVPq34IByU1SDRVpoSF0s
	jiKz6VrfslK8hC6xJIaCXxhUvKi380iw=
X-Gm-Gg: AZFdTZfnli3H2gdL2cLeMto6JhOb2TFz30cDKKytWJVDUBHw0mxBmUEe8iKdOB82MDb
	T7xujBKAj9ab8mXhA3hfTsYZi9GSp6EBlXC5YHrCxHUx0cHY4YPgPbdIvJ5f2+REoSSPNmuGIo+
	JBUtMkmMoDYa8dePyXAn0G811cKGGAhZM0EKb/799anD1FOebm1extKFysYM14JwqUS80YmWefI
	ElLBFm9xUoHMjsyXM2QpojvSa8tnYwj3wWjZOXLDQY7f6pNafJuaVhAGDmpV0lRrmtBN+AFE5b8
	mUxZjtTRb+Cxt9cQ8i0QqIAUhTvEQMJWH1jATZD4lztTKb1HzQ5J9yiVVRiAv6ITDVFoRzLJ20T
	1rZXDNeLsM12Kh36ts7gF5QYQ33HS+PpiuurLTg==
X-Received: by 2002:a05:690c:3693:b0:8b3:1324:a74c with SMTP id
 00721157ae682-8b52047d8dcmr158988417b3.53.1796310758469; Thu, 03 Dec 2026
 07:12:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203104244.1015716-1-a.s.protopopov@gmail.com> <CAOQ4uxiK4fFWXXjfT00HKX2Ew+ns=MxT8jKGVYwnhz--M-ZFtg@mail.gmail.com>
In-Reply-To: <CAOQ4uxiK4fFWXXjfT00HKX2Ew+ns=MxT8jKGVYwnhz--M-ZFtg@mail.gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Thu, 3 Dec 2026 16:12:26 +0100
X-Gm-Features: Aa3M54rdK5oB-wRg5ebqYSquVREpQP-X8zITlrxF3Gp9dbSivxlM5HMnpeB-9T0
Message-ID: <CAGn_itxFkmKYsg3iCti5KkO7f2Mz3DXS0VUQN9Q8nmmbEHAMyA@mail.gmail.com>
Subject: Re: [PATCH] ovl: put the copy-up credentials when the copy_up hook fails
To: Amir Goldstein <amir73il@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Vivek Goyal <vgoyal@redhat.com>, linux-unionfs@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:05=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Thu, Dec 3, 2026 at 11:31=E2=80=AFAM Anton Protopopov
> <a.s.protopopov@gmail.com> wrote:
> >
> > The security_inode_copy_up() function calls the inode_copy_up hook of
> > every LSM in turn and stops at the first error. SELinux and Smack
> > allocate new credentials with prepare_creds() and return them in
> > *new. If an LSM which runs after them fails the hook, for example a
> > BPF LSM program which denies the copy-up, ovl_prepare_copy_up_creds()
> > returns the error and the credentials leak. Nobody puts them: the
> > cleanup of the copy_up_creds class skips error pointers.
> >
> > Put the credentials before returning the error. put_cred() accepts
> > NULL, so this is also right when no LSM allocated them.
> >
> > Fixes: d8ad8b496184 ("security, overlayfs: provide copy up security hoo=
k for unioned files")
> > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > ---
> >  fs/overlayfs/copy_up.c | 4 +++-
> >  1 file changed, 3 insertions(+), 1 deletion(-)
> >
> > diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
> > index c147ad155b79..6195e5d47174 100644
> > --- a/fs/overlayfs/copy_up.c
> > +++ b/fs/overlayfs/copy_up.c
> > @@ -732,8 +732,10 @@ static const struct cred *ovl_prepare_copy_up_cred=
s(struct dentry *dentry)
> >         int err;
> >
> >         err =3D security_inode_copy_up(dentry, &copy_up_cred);
> > -       if (err < 0)
> > +       if (err < 0) {
> > +               put_cred(copy_up_cred);
> >                 return ERR_PTR(err);
> > +       }
> >
> >         if (!copy_up_cred)
> >                 return NULL;
> >
> > base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
>
> Hi Anton,
>
> A fix is already staged, by the LSM maintainer:
>
> https://lore.kernel.org/linux-fsdevel/7695c09e696343176f9d1e1c3a3f4105@pa=
ul-moore.com/

Great, thanks!

> Thanks,
> Amir.
