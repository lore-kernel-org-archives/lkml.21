Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796593233;
	b=34EV2jJ34rnyuFdc6+suwyxlfOelPETASGe4WmEhxD/C8Hc6m5Hg3HKSs6atCdBqbA8q
	 8yaYifgVi6vtYnyxfQjuwXA82JH8IyqhmXB/Adrnj56HX8MPooiiHLU0ZBe295+Yo3MVU
	 VWPxuMSQgeDcbVKIoZb+WqrpavfVTvT6qNm7nNy+YQMVABNS4m5brUvVoz9/H+9A6qncn
	 AGA5PtffJhCeMdJMUOGT4RAOwPxhXz6KKKdaxirRBd4IfFJMvXlSn7n160YWERYXvqYOF
	 BQlJQPGQSHyPB/LF+ONWYErsapSWwig0+RECe9OgA95d61RENovz23reWT5NG1UFoVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=juCJb9Qam1OWxMVtmRs69EBI0Z1FgC6NyFdCahiwEwU=;
	b=Ndzwj2bETSTBkuKtgf9Msm7VlomriJsoLll7tqF3BEV0bfDTsZm7nEtYPMoajL5qi+N3
	 C/KEagJDOqFSKQhjfPvPuV6DRZpHdhxkehdLafdVD/WyMEtvGZY+Qi9R1PdNymXR39aFb
	 rXkxOiWylbK3Sv2DjnbBC7EHXpJrGmZF4BF7j1a+7yvZiO5d/SYiAl36V23Ewf7cf+Qwv
	 4UPi1W3ZKybHjXa/isSIKwt+jprjz47sOPpmKtUGwuP5RcW10aDKnHnfujdewn/TcnPkI
	 M458ThoJ1vHmibCgaSBAVhzM/zB/zLds72ANr4eu1S4eSZ4oFVvXnnNiSFC0RABtt7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPFA7SB3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FEA606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6FEA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPFA7SB3
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so3999221c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:40:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796593232; cv=none;
        d=google.com; s=arc-20260327;
        b=rOJNscY5lJruNkLLmGcpmlODT/JGZt+8skEGyWPeNyGVAHOhNB25VH09zYpo2bTKr9
         jhQdnieKEW3bWsFWoEalI326uny/RCYUpwchIbI+3sPJhoGIrjQxVzOCb0Rd4DoqLZO3
         4d4dOof2MGqH/8XxJvITHtAU3g2LRpAIPph5F2DbYMM+fnArY34gYZWyuhvntUVEAGjz
         xfJbKli+E0ZDZeZcDSx21LgwDm28lx+1jyAEwGq/JIDFpNwHoBn/+zcg4REbDIThcOQV
         NcgAX4igNNIKpyk91CpMuUBB3Bk6hqkqvjTLbFtcNgt/jVBYb9LrNjwolKgT/6WPf8up
         OzHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=juCJb9Qam1OWxMVtmRs69EBI0Z1FgC6NyFdCahiwEwU=;
        fh=U0Nly1C5srGgx9EXIgEluUgEkaZzxf5+2Q6EorpoBMs=;
        b=kI9uFQHW4xta47Is8XxRNGf2j2QFskmpGrDxMIgoeCNYJ+zfQu0PPxdZaqmMTQw49f
         eSUu3r5wDPLgepVR2d1jH9QpO3fM6fMunOIK1ZZhy5FMLyszPPUuvEgASnGXpU2exFX2
         7Vgu/pp0DcAcOcB90Ac0W2adQ2D3DNrbiRHoPsAKHZxYhAd1GfH/8Lvx6rx6k06I+ku5
         cfDwBBmrCtBYh8diINI8cBK3oo2M57XIp1a32CSd0tEBIx7N0q7FyBIls1h2/0yXXkPI
         Q7RLZ/TbNAtdN0QKAaDj81r410T2TgthkZhlTYwgkgdNgqbRLXauZxUuuI+KnSd2Vtim
         pS6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796593232; x=1797198032; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=juCJb9Qam1OWxMVtmRs69EBI0Z1FgC6NyFdCahiwEwU=;
        b=iPFA7SB3ZD/pMOGNUxEinEE91Gm1rfeF+gGnh1ZtcaHM/og5bXp8G0dAWnabSDHEdE
         05oAgyk3xXPZk3B9qSn7u9kUfdbD5Ivi5ai1OKqxcmZ+2YSabb5afWXQEmytJTdfbolO
         GQnQMpcSfAd3BO4Gs5eq/P5MHzvJfkTXJ772pWrAOCnsTEsuc1STseJPGP2HjHgXq6/5
         cST8bhz5yQQjReom6/MjTpCsNWm9czKqqdNOLR5Driv6XspdBALJt9GbB1quJ7Quik3f
         iCyW8ibw0OHLdDM/DAuUszehTpYSX2XgPjau1L7OflDG24kSbAINPhWCWHsY14Axb1Fh
         dQjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593232; x=1797198032;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=juCJb9Qam1OWxMVtmRs69EBI0Z1FgC6NyFdCahiwEwU=;
        b=pwhefKes87XR573qa6kkAMrSDhuxWqoI90Umj78cYB7CTmHbHlnJTyikEuWkj8vRFL
         9UnCP5AOfKAEg1zqa1PNxnjAtJGhNjiLZk0N2Dtw3MgUlhEdldDT9aE3jn4SW5DpLYVR
         iBo7gmEQGOXezNSQYZpSC/kZ03gETwDItkJHws768Bk5zkq5lrxi4KUjpWdUyvYdlvbk
         reDAwftUIETYr1i+1ULza9o8PjhJDqlFH3y0qkahWLJgtftnOWF0AGGoWmavLVbx710P
         SqCWFTfkvbZnezMWe2D66R/cSdD6rX9XhPc4MSL5/keTQyvekZDXX8gNa1Skh2gWGurH
         h6ZA==
X-Forwarded-Encrypted: i=1; AL+hErFYhHHFGkZNQlVZcuSnZwOpx+AELeDZgZPzG2x4RHMwbwEpTLrsINb4GBFpcHZRMcdZFQ0Y1+QL8F6k8cE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9L0zonUbxBzVTvmzCVT+M1Vzy809wnZngMRo19xLJVflpFZddL
	+fbp1Zm9gFfo8aj9Rjr42V+alZQqAq346IF2aJXJkshgBDASCexYiNtInwq8yVB9nUTSDx6fBil
	GiZGXpC5NJu1yHnfHOry/M13uWeAGMpQ=
X-Gm-Gg: AZFdTZeENiEPfOWPDOO+w9t6zOFiJb15ti4aVhvZy7nhKoFQzqlsd0J+FAAa/kGoCdw
	Z5Qj750aOOsbEmhrI9M701Q+RcbILJxpyif0FDe4lxUQeRTMnQtiuZPIFCCPEQJA7RP/sP0lWEs
	DpwnSpRKJWc//X/VKLhtKdogw8XmaXiiwf5mkdjE+/46zOIzoQe4qkvhwx73sRuBEe0MI8qESH2
	dCTdkPUSLyn9KE6iTVtnVQFfQ2IZB9XFfo6JaVLJ/dzH9QLoUagFEePlA6tVFjbkgjVUKiWp5JG
	GvGqGykMkxzmHAfkY7ZAjqrjus1FS+3HJOd9EvCrh59HbsRNozlkqik+lIgAqZroF8GK4nwCTsg
	ioPs7GC0bx86cl4V/VCbQU2LP6Qf6Ryp9R1/CN0iPQif+TmURkjCBveq6rdbrmSKLNE4DkTog3o
	HYNnL4EewurSCGcxULRoz4zDQftoMn
X-Received: by 2002:a05:701b:4594:20b0:1b5:23e7:3387 with SMTP id
 a92af1059eb24-1b5d711f9b0mr8373328c88.19.1796593231492; Sun, 06 Dec 2026
 13:40:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205132700.3482493-1-zhenwenliang@google.com> <CAGudoHEjY3htJnV8d-K6YsqC6YRHibpmgSXisGMOJfKSdpYsag@mail.gmail.com>
In-Reply-To: <CAGudoHEjY3htJnV8d-K6YsqC6YRHibpmgSXisGMOJfKSdpYsag@mail.gmail.com>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Sun, 6 Dec 2026 22:40:20 +0100
X-Gm-Features: Aa3M54q1M5qq2iEqmt_lMHUcIhTAIfx8Ye8ZD5DMXzU3UaAEOi6bI0zynbqoG0I
Message-ID: <CAGudoHEF-eAh9QULj0ie+S=iPAOfeZvqft=6VrHCOUBecUiSDg@mail.gmail.com>
Subject: Re: [PATCH] fs: order the i_readcount increment before the
 break_lease() check
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 6:38=E2=80=AFPM Mateusz Guzik <mjguzik@gmail.com> wr=
ote:
>
> On Sat, Dec 5, 2026 at 2:27=E2=80=AFPM Zhenwen Liang <zhenwenliang@google=
.com> wrote:
> >
> > A read-only open increments i_readcount and then calls break_lease(),
> > which returns before its smp_mb() when the inode has no lock context;
> > that check is an acquire load, which orders only later accesses, not th=
e
> > earlier increment. So on weakly ordered CPUs a racing
> > generic_add_lease() can miss the new reader while the opener misses the
> > new context: a write lease is granted although a read-only open is in
> > progress. The lease side is already ordered by its smp_mb().
> >
> > The window is narrow: the first lease or lock on the inode, a read-only
> > open on a built-in filesystem, and no barrier from LSM or fanotify hook=
s
> > (not audited). Add smp_mb__after_atomic() after the increment.
> >
> > The problem was found, and this patch prepared, with the help of a
> > formal analysis tool we are developing that uses AI assistance; I have
> > reviewed the analysis and the patch.
> >
> > Fixes: 087adb4f0f91 ("vfs: dodge smp_mb in break_lease and break_deleg =
in the common case")
> > Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> > ---
> > Compile-tested only (arm64, W=3D1). smp_mb__after_atomic() emits no cod=
e
> > on x86, so only weakly ordered architectures pay for the barrier.
> >
> >  fs/open.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/fs/open.c b/fs/open.c
> > index bb484b0..f3a7596 100644
> > --- a/fs/open.c
> > +++ b/fs/open.c
> > @@ -957,6 +957,8 @@ static int do_dentry_open(struct file *f,
> >
> >         if ((f->f_mode & (FMODE_READ | FMODE_WRITE)) =3D=3D FMODE_READ)=
 {
> >                 i_readcount_inc(inode);
> > +               /* Order before break_lease(); pairs with generic_add_l=
ease() */
> > +               smp_mb__after_atomic();
> >         } else if (f->f_mode & FMODE_WRITE && !special_file(inode->i_mo=
de)) {
> >                 error =3D file_get_write_access(f);
> >                 if (unlikely(error))
>
> Semantically the patch looks good.
>
> I think generic_add_lease() wants a comment denoting what it pairs
> with in the open codepath.

I forgot to add this happens to work for the write case because the
cmpxchg used internally happens to ship with a full fence. I think a
comment about that would also be prudent.
