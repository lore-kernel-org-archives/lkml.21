Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062122;
	b=mqmCcWYm1VqJB7l1tctOE0LTYv5uLNXv1cfI3bwGUz8xdNZbF8rppnBbpVAQZ1igR9hH
	 y8yNCOi0K5MINSwiqQviagn+dvhp7VWzOvTF9UCa5OX/7ixRfQ1b05OHvohUTYl50n1of
	 Y4Q3p96U0GLjq+j/Gi6G7U7h7YZ5rJxKGgDMuSvKsWqlJoy2TShkfHq7+vLh8rPTxpLcs
	 gtU8El28UYupyLKt6LyHe9nYpmgH8E4PjVPqROoQrbdQ6KSgzDUhoLH1hTz0QIkXBulae
	 x8KIAEV0kdiiB4gRRfxvfI/Rm6xirMYmcODHKtWas9DBXokcVsWX7giTeOjOkeUrZ0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
	b=tSX8uqsLmO8vA8Wo7RK2yO3zPHpkK2HxYrSq0NxKyABXJnbeNtycHdGdC/XFIySqgMNB
	 0gMs4wpxjjhYMqk/FJXJlLmqs2QR4zuUfY6R9M6miRad/hrbBmcZ5tT10aljAGNZYlYse
	 u4S/6K4O+A//dLgafEzryXa9kUW9GuQwMpMi/w1FBcBX7lNqmiQHurGP2c5KXaJFnIzjb
	 1D8tcB0ruR35aEQOxiRUMVN0DDYQrpF/RjCW6lCGlQThnxS97GmteMBc7H9t4wSK0h0hE
	 yMTzEsPw2cOlrnQgPY/C7bVbc9u7ueGf2jPCIJ/hx6tr8JvGDf0f44IP+wtmJHBv7OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYtm3YH4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161C2606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 161C2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYtm3YH4
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55df91cf1e0so237081cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062121; cv=none;
        d=google.com; s=arc-20260327;
        b=AvvIqEdoRunq3UCNnlCFgOeMI7gnUUjm+gC9Pk7ZaSTb93SRgkY6fMhHHlVf1mZpis
         Gmxf1ulxp3xsbFuC5FQe0NoqtPHit1GSfW9Y9s2FLY+oTEjUbrSP5eVUQMD4mGLFP86s
         3TocEsMUFlY4jh6ps7gpXN4xtSq1fFvqBPSrIgCEmfu5zGDk2uXWSWfXwrV5vKWM8Zdz
         UKhLrQ6fgyGNMt6X/C+jAKwwceJUYpBfvtgY8sdBBY+TAlO8dteC/A1FnG2HlP7iIK73
         F1/mi0XjnxW7RoEJoF8HtbRjE38QheIwB/kyQm4dIm8GPgM+mjEqMFEOeA/0gUO4pBmh
         cKig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        fh=UKBvhPP66SxuDH/GvGQLFwlVxWH6Pza9TNfFfQspl2k=;
        b=lw4VkIrkrl37QXiWLpYpMjyK4sVUF6CXdn1uO5XKYjkhGogjPLjYaaJkZmy2wSj/o1
         a8WHzKsBs02RUvlGLJZdCp6Yb7UMSBI2A8p1maf723WW/7u5X0994dYg0ZhD2iBzcBce
         u7fqQPz/JQXRGJnS259m6DlHHjYT2EOBohs5PDCZtx44rRmV/T8DBpE7AHvWyEIJr3hw
         Xmc9CCayVm9Jx8+MSgfn/T0NyMqSBgQHXAwrsR3TXmPuIx+Vh3SN9qi1l5sY0Gg1mdir
         zLgNySEj5P23TscGdj6sFwVpb//NsJ5txqLiZDiqN7OLR717JfO345+RpbNzzU3lXRMP
         DZ2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796062121; x=1796666921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        b=HYtm3YH4HyAYK9qFUZJ+C6+JlCEFYoSVZPnRNp4vQzvGIumXiGZEGkKZx5lwKbcCgl
         5YLktcWmzAEibDSGReCi9MUyQ5coNMgRWGYPRMWhQ3UievCFu6a7/arc3qpYe5bgrWZb
         ZUC1of6DOTALX3ivVmxxxEOPhgaO7JmwCFrX0Dz0rJiUFuhUcyySz1W7Mxxb+FzhEhH/
         a5poJh1tfGXdetlpl8VcD5PXOe/cypnoXi8u/SZ92+/KD50pv8+Nc/GHNj0x1lgiDpVK
         FN/KSUFabxLM+nVE/OwrFjzMH8dinam0MH1tZnL3t1QtnbyDsvpn5fpBCN5bmZXkNY3Y
         ELiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062121; x=1796666921;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        b=Si3N54vun4Vf87MO5tkaOWwk8SJxngFlv1stsHq/PXmmCFIIqRY0SJ9OKCR/ib7jnG
         QDPtHk3Q/53JdQHfrv11Ifl5DoWmYp83ANJINLrzHB7Js2ywEd3Bvs94ui3FGSVQzNMK
         0ybQrUOPoU1RXvjBUXHtxOAYHj3DR6kOKqyg2q1D6PXH+8HwACLpYRwO0AXCagtWhQnn
         HNkUcGjXyPGrSsWIgH48ieG69j0EoNv3WK26FlAHeUjaNLT/m5QtakHlwVwfl82ToeQl
         KcR4hvLZ/8Xxc7L82Wdko5m93h0//mlLFwVUQduwpkEvuxdalnKxKjjfOyHS1GgicWEE
         tdfw==
X-Forwarded-Encrypted: i=1; AL+hErFTit6RPA8AXoMB1NDPLw9p1bDnYHypRF4zCbu6OtPBboddWOmXPVkEUE2wXV+LDu7OiGRowPE04JpTSu8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QKG5vYn70ddK2yTJDzc909LSOvqI5gM1cWycvgEuLDjjcNhXE
	lQinHr9iV1XJzXjGNqvnRr04OhAEJPuYzqUwHiSE/0pZGyq/xM6R/tDBXTtRqEhRQ2w7ZjV0fLS
	sG+OU749BDiaczzSVo5Q+/Y4gKSXRdgWKDvH57nsM
X-Gm-Gg: AZFdTZcWb+edWUuHQdexn0imWWnwblo4uTd7+voWChMuX9RDmEPnPVB5i9VtVu7FODO
	kG9CBg9FUkNCCzZ6j4llgVtBkeCcUQfTBa4DjMlYZM+isLPeJEXpMcqvZ3Jwmj0aj6WVCSbWiGO
	G1XsUskW8mgVOxWOa/y8iBm5UPh9g+Y+Crhssulj+N1t0//xammDq826yJRf/+z7xN9kXg2C1L+
	iS6VVIgDEcPMYFgmsiGPkgrN47Hfw3CeNU9nURDTaGd2tfhLMgruqPXJKwdRJvvZgzFhpGDPnub
	2YsbDaMK/aqCceuJYLlb3wP8vZnxg4PpRUp5ZzHJ6QAJ5y0zpEZfS59Gmj10ndEhLZWb+O8ee4K
	HcNeUB7VSKvKGfKiVU0mzhQXTuguJFXh8wnSmUEmFq8oW8Yt9ucYsxyVhIVfEe9J/rs4Atsj8KC
	lycdcI3b+sKAHKQR9QBvDXm4lD2g==
X-Received: by 2002:a05:622a:1b94:b0:532:eff8:3491 with SMTP id
 d75a77b69052e-55d89075962mr145463541cf.14.1796062119844; Mon, 30 Nov 2026
 10:08:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-4-souravpanda@google.com> <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
In-Reply-To: <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 30 Nov 2026 10:08:28 -0800
X-Gm-Features: Aa3M54rOjEDqUXZo4Ytyw0SRN3fTUyxnJOc-6E01gf3JAZXQ7EIf1tg5rnEUnBQ
Message-ID: <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
To: Jan Kara <jack@suse.cz>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:55=E2=80=AFAM Jan Kara <jack@suse.cz> wrote:
>
> On Mon 30-11-26 01:23:52, Sourav Panda wrote:
> > vfs_fallocate() returns -ENODEV for anything that is not a regular file
> > or a block device, before it looks at f_op->fallocate.  Let a character
> > device through when its driver implements ->fallocate().  All other
> > character devices keep returning -ENODEV, and since no character device
> > in the tree implements ->fallocate() today, nothing changes for existin=
g
> > drivers.
> >
> > The first user is device-dax, in a later patch, where punching a hole
> > releases device memory.  An ioctl could do that too, but
> > madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> > FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> > through ->fallocate() lets an allocator release part of a device-dax
> > mapping with the madvise() call it already uses for shmem.
> >
> > The permission and sanity checks in vfs_fallocate() are unchanged and
> > still run before the driver is called.
> >
> > Signed-off-by: Sourav Panda <souravpanda@google.com>
> > ---
> >  fs/open.c | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> >
> > diff --git a/fs/open.c b/fs/open.c
> > index bb484b07390ac..0f31caf9e7597 100644
> > --- a/fs/open.c
> > +++ b/fs/open.c
> > @@ -321,7 +321,13 @@ int vfs_fallocate(struct file *file, int mode, lof=
f_t offset, loff_t len)
> >       if (S_ISDIR(inode->i_mode))
> >               return -EISDIR;
> >
> > -     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> > +     /*
> > +      * Character devices that implement ->fallocate() (device-dax use=
s it
> > +      * for discard, see drivers/dax/device.c) are allowed through; al=
l other
> > +      * character devices keep -ENODEV.
> > +      */
> > +     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> > +         !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))
>
> I think you can just add S_ISCHR() check here. If ->fallocate isn't set,
> we'll return EOPNOTSUPP a few conditions below. Yes, the error would chan=
ge
> from ENODEV to EOPNOTSUPP but I don't think that really matters and if
> we're going to support fallocate() for char devices, then better keep it
> consistent with e.g. block devices.
>
>                                                                 Honza


Agreed, that is simpler!

I was trying to keep the errno unchanged for existing character
devices, but being consistent with block devices makes more sense.

I'll switch to a plain S_ISCHR() check.

Thanks for the review!
Sourav

>
> --
> Jan Kara <jack@suse.com>
> SUSE Labs, CR
