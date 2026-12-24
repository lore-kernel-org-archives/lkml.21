Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798121386;
	b=QvGZpTZ9FHBfoLmbwQCgWlzL4TkR8efgYAqScMROJ7PxxyjEU76FfVe8zNn1T5mTJA1q
	 1J8hgajHkzowbMoOB5IfyUqaA2j1Z5WJd+dL5dMpKXvhjPg3UlB0yuuCg5RqSlwb8wSkb
	 tCvi6U16Uc1U/RMnyUHc01qYj5ajNra7e5o5OrUjBy9/33SCiQ+SEOvPv7khTO/oNOhrK
	 vpFuIkOzCy9RK/M9/AfXxijJ4IJwTCvp7BOpecbqZEYhi8P4g11JhEzEBNRYw666dY3aS
	 XrrH/ffkmfKBUEDUmY+HiWgck+hb7rUZb6VyG1XX7IoYfYE+YpEtcmSeWTwVD7RznaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=12VPHUQD7i5erkPunfOcqMYwLG6RPvMVmWl1fQwwDuQ=;
	b=AuWFval2z3XTIq6WlzYBSlI3Tq+lTI4FK35S74GF0jX231z9IXF2IQf56DbP/nwrjK7B
	 8yaWvZ1NzcQBGl5XBmqGaol405Pi+6wt+pOL13m1v1LBdNlHcWxxpC9mNlBFx1BWLHo8B
	 JU0rEXvzwut7wuKnjrD8S3ICjy+qeMsa2U3Rhx5xEApojRPxKXymvQXBZdPuQF4e23oX/
	 wPam3a2HIkzlovc3SxmaOpb6I6bDbRjil/x5mnIdMM6Yrph23BistV9aG0T+2ez0a2CMj
	 I5BOvWUDDxbr5Y4TVzXpTq6CyhfQLRKfHdq2Mk/OFI/BPmnueQAesLfFUSci2bm+Nmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=V90u+NjM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E42606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54E42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=V90u+NjM
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso3324188a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:09:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798121383; cv=none;
        d=google.com; s=arc-20260327;
        b=kKAYf3Xso1CskdFboMK1rhlrVYibIf46DFda30h9sxdQdEc1BPC6u+s6jfjRBD4hLD
         zjfAtO1spvGWNAIe/MtVr6aXnd43/X3PXYFQ7LDJ41VRr2Dj8M1tozHOvri1P1djyWOD
         ZTixhii39QSdfw8D9oCI/nIweDhCr801vxh0iKngLZQAAlbjXK5J+9FjpEL6jiVE1Exy
         iyfuFYfRECxbQiMvNM1gl2btAAiSLJekO8mH20GQ8V5JM7Orp9o6XdPhcJkrAUvQX/ix
         3r//BBtSi86sX1LX3WnW7x8BJNHymWJaemEMNfXP+yEpObuvgVD2IGUwI9tKn+cIF5Ux
         yWSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=12VPHUQD7i5erkPunfOcqMYwLG6RPvMVmWl1fQwwDuQ=;
        fh=MZhVCqTXJL+R6i2Jigl1qhgbLOKO9TZDIHK6U1cTqaU=;
        b=n84pwdEfxt932hmDE24qCWDCnbxpffYQQQIYEXTAtCDS/Nbt0K9jlDaE7f/sKuhEMl
         FUnPt9cC1Y6sT+xevxs7E8cMGsqh0WaHg8gNUqEkg0BTiorEJ1AyVafjDJn2IH6XOZon
         hUyqQfERtpRG/WGJYQxs0ipDKij9+is7aPjUgbMFYPyVXC7paF5adgo0zyAQR7SppI4A
         +i+3tY5SUi1ENEmJaG6BTUa5ibVus5niv3sGMVxPvH8F0sKmAi7CQpsHVtr2X8xE5PV5
         XksY/tyJuO7xIXRdMPRRT5wyBPSkqRDJF1Gl/nBEIfO7g2ccP2ryCQA/mR7BtrY6qloE
         6FWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1798121383; x=1798726183; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=12VPHUQD7i5erkPunfOcqMYwLG6RPvMVmWl1fQwwDuQ=;
        b=V90u+NjMYGLbXok8GYXAslKd+gVLD4E83H5xvq/12WXrCwFJ19cLSKrQEuTM7d98sl
         NzM1uoqH5gfr1rAgeyycaSQVnDeZc95GxVfG9rAXgsHgNWCyfEoT5ZRoxQQhtLrXVarK
         Y1jKeMu9mGMf2V8hkJyyg9V5b4X+j2oSSGLfc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121383; x=1798726183;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=12VPHUQD7i5erkPunfOcqMYwLG6RPvMVmWl1fQwwDuQ=;
        b=UAYFTeCK20DQCMpRb25udqSMFEhIIuqzdRcYmxCvEKbMxabDJjRpysyvrRVi4FYbEr
         0nLodmE7CaK/i7ySu9zmzLHVv/CeYDgsO892xB030MPjOhWj/P2Sbq9+iYy5jW+6lYrO
         FODJin1aYpAJyMcfDXVlEVl/wQE99+JJrPsar/ObhQgZB9VdGpEFObozKTQc6fon08EC
         POr0BL2perN9ySTgsjrvIIMFvqJXPZWZzjT+nalGJfSgvmLo3u4IoBQe8XALRENX2Q4M
         S7ooJx7pQprc3lgnoOHihmvrHejOujJ7SpKfREmfItKE5aq75XrmqNhoAQ5KS5iS2256
         hD8A==
X-Forwarded-Encrypted: i=1; AL+hErHjzt5DYQ2dMAVqIyOnx6XlNH8ePLelQDXBG1fRmD9o73+e7pqk90bHUwt/GK3i2qQc2u0G73YBdDt/xoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeYHXQoOs97L/SOR+ZuaOM9+rKFKdYfybFYoWExtB8Te3JNtFi
	Ptsksp3HhEE2ZXqb4HZvTucxcZ51UZRiMm6Ov1ZsJmvrKgjs0CBdGRvRXvKgjCA8yuBd/97xzFD
	0Tz9PywYxyjO9nQDxHvEG7xVgCE1Q/Ay1qAW+LsAM6A==
X-Gm-Gg: AZFdTZfry+Y9rfhfNATX5TzeNafyZBhPBFPUrGREZmgah8AG8H1loMf3CV0yBpHhhhf
	EvA/B597pF/HhnFIgVLadtnJhJSjQVvOKHZCxg1sxZ/3uFFRyqQYbskk/ebXrv9mvi7TzhFdhKK
	sFv5lxEzPFcHqIH1w1sZ6hv9Vx5/iRim9yUVH8UY5qwImDPhH0ZOEOkrKPyDsFW6ktJtHbBL8vC
	5nJvL0rY8vdrIBYt8mQy9InEd9phpqxx/GLB36+kK06b9FdJYHsgCDQ61vdjAZ/L4nS/TegQep1
	+wahRbB7LgbXcw0yyI2MtNy23WzpQl1odb+lMxrRB9jpuAZHx1hvmUPRCOH7Hl2QdORyryb4JkV
	XlK3rGeJeeoq14CztwLPwEeC9LOrfdA65Qi2mYPionO1iTV65k5gGX6ObqNtITC1C2IPyf1UPmU
	Oa1YTUhfeXFBxA1xnxWYZs7DEPM9e1SMavaHKgu18VmGdexGSjNlCe5Zqf4BZoLWBa8sK1GK7nI
	occr4C7J1mcqMYxt0SvKtMv
X-Received: by 2002:a05:6402:3554:b0:6c5:54d3:abee with SMTP id
 4fb4d7f45d1cf-6d2ff01b7a5mr4525053a12.10.1798121382493; Thu, 24 Dec 2026
 06:09:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208084525.3879597-1-piyus@iiitd.ac.in> <8758f2d1-8d16-4e08-bc1d-e3df80ec6b83@paragon-software.com>
In-Reply-To: <8758f2d1-8d16-4e08-bc1d-e3df80ec6b83@paragon-software.com>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Thu, 24 Dec 2026 19:39:31 +0530
X-Gm-Features: Aa3M54pUFrTCPnQAdKKs2-IXONCvZk6rUWsyJNwYc4dPJvCpIHmvBqh4rf6g1z0
Message-ID: <CADq=QSwPfVB4Ni4f-qNnht48febEu+9u6=tyzPgyLOdkCRz9aw@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs3: clear an open attribute's name_len when it has
 no name
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you!

Best,
Piyus

On Thu, Dec 24, 2026 at 7:15=E2=80=AFPM Konstantin Komarov
<almaz.alexandrovich@paragon-software.com> wrote:
>
> On 12/8/26 09:45, Piyus Kedia wrote:
>
> > log_replay() keeps the name of an open attribute in oe->ptr and its
> > length in oe->name_len.  For a version 1 log it takes the entries as
> > they are in the log, name_len included, and sets ptr to NULL: for the
> > open attribute table and for an OpenNonresidentAttribute record without
> > undo data.  Only the version 0 conversion clears name_len as well.
> > Unless the attribute names dump gives the entry a name, the loop that
> > reopens the attributes then passes the NULL name and the name_len from
> > the log to ni_find_attr() and attr_create_nonres_log().  Mounting a
> > crafted image whose OpenNonresidentAttribute record has name_len 4 and
> > no undo data:
> >
> >    BUG: KASAN: null-ptr-deref in log_replay+0x779e/0x8c30
> >    Read of size 8 at addr 0000000000000000 by task hunt/9470
> >     __asan_memcpy (mm/kasan/shadow.c:105)
> >     attr_create_nonres_log (fs/ntfs3/fslog.c:3091)
> >     log_replay (fs/ntfs3/fslog.c:4926)
> >     ntfs_loadlog_and_replay (fs/ntfs3/fsntfs.c:330)
> >     ntfs_fill_super (fs/ntfs3/super.c:1470)
> >
> > If the file has an attribute of that type and name length,
> > mi_find_attr() calls memcmp() on the NULL name first and the mount
> > oopses.
> >
> > Clear name_len together with ptr.
> >
> > This was found with syzkaller driven by an AI agent; the fix and this
> > changelog were drafted with Claude Code and reviewed and tested by us.
> >
> > Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> > ---
> > Needs a crafted image.  Tested with KASAN on d70570cf8003 (fs/ntfs3 as =
in
> > mainline c3500c5ef648) and with next-20261204's fslog.c on it.  Before,
> > on each: this report from the image above (3 of 3, 2 of 2) and from one
> > with name_len 4 in the open attribute table (1 of 1), and the memcmp()
> > oops from one that opens the root directory's $INDEX_ALLOCATION (1 of 1=
).
> > After: 0 of 14 and 0 of 7, all mounts succeed.  With name_len 0 the ima=
ge
> > mounts on every kernel.  Reproducer available on request.
> >
> >   fs/ntfs3/fslog.c | 2 ++
> >   1 file changed, 2 insertions(+)
> >
> > diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
> > index bb8d40bb5869..0136f3d5a05b 100644
> > --- a/fs/ntfs3/fslog.c
> > +++ b/fs/ntfs3/fslog.c
> > @@ -4492,6 +4492,7 @@ int log_replay(struct ntfs_inode *ni, bool *initi=
alized)
> >                  }
> >
> >                  oe->is_attr_name =3D 0;
> > +               oe->name_len =3D 0;
> >                  oe->ptr =3D NULL;
> >          }
> >
> > @@ -4809,6 +4810,7 @@ int log_replay(struct ntfs_inode *ni, bool *initi=
alized)
> >                  } else {
> >                          oe->ptr =3D NULL;
> >                          oe->is_attr_name =3D 0;
> > +                       oe->name_len =3D 0;
> >                  }
> >
> >                  goto next_log_record_analyze;
> > --
> > 2.34.1
>
> Hello,
>
> Your patch is applied, thanks.
>
> Regards,
> Konstantin
>
