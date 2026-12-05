Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796502240;
	b=IM8v5n12j2WP75uvQOvgCiUuFa00jMjAOIjZS02ZQ8IK0zBElm9J99Kf3syq7pkYaPcA
	 B0wFsiJiJXWtfGBoU8GitbicyxBLfPG/zdw4n+AkLwohnONfUVAPu/VM6VZZ5sbzarM9/
	 wa1kadZOhONtp4+1Poa7f92OnZyCXzI0DN8mKeVVi0UL/P1jwD0WKcDBon//B+MADY+QZ
	 BGB7hWWP1xMHV3TSutYjkHoqjri/+8i0gKxwY798zHlpyA08dK6yXQp0mg8VST7m6v7p9
	 5YekTG9cCWC7plTYFcnZ/OYHiTpven97gYk2jcC9HXyjHaVj4z4LMvSMXTy2U3WvoHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796502240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9Z/R+dmqOFUVHzHhXpnGGcyoKy5HoZvfchn+hHUNexY=;
	b=QvL5nZxUF0NbiLwr4BRYqXjDMw63Plf0kSdWfKrPdfUNZFSQL06P/ck0xFK4sn3mjp58
	 rRe9XWDmW7FpOW/8cJKh1cZOnzFD8ARQxHb8eV8QR4a7YftfEMAGFksZlEPdwminHJXy5
	 JLR5TD59GHZuJe/GtxRaUpRWtutjgbuDWskg21O5i3N8+zE/6QNERVfBa4Ja/LK5J7p15
	 XbQ4PhK/BaPdjpYuvYFZvl/AFtuhr2mHDq5n8jtTiJ3rLDihowwW+WP6KGrjQy9KVohnW
	 NZRLzvMrOeHHQIu3FwY8f3VGAu/pHrZQUjWrJrXw8QrfkHGH8H+XtdcH5bnTj2rAAGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="KpVi/btP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F2F606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 20:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F2F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=KpVi/btP
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso2205570a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 12:23:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796502238; cv=none;
        d=google.com; s=arc-20260327;
        b=BU3nSMjF407q+p1n6GnrcK+718Bf/XLk1y1SdlbRKJmRUtzeeo8Srj2fZPBQAW+YQ9
         izeYe2UqrqWmhM/AVo0sfwK6RTT0UprFgfnpFBtR0RYs2PMuQUlSofDy0atMZS+S0aHd
         FureISCIXG4RJLwvdyi9lf6YYZA/pOurtSgrXGqVktrUKnmZ12wph9ciBlt45veahC1U
         ZPRchefPo0F1zL/YeRV6a7jxVIbIF7qf62qXZFCBPZoRtHoFLUP+1xHdqhi4x0aHaVfO
         wHtGrH1JRfKy8c+ZiIk5TwsSPdbLiDTYOD5cufBbyh6qxQF+vE677epyEnUWDBAfVDcM
         S3wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Z/R+dmqOFUVHzHhXpnGGcyoKy5HoZvfchn+hHUNexY=;
        fh=jlw4sHVusCPku2QIRSVvTfvwQtxNqZVZzUOMezdUcbY=;
        b=S73/58C9eXQqY90uiqSIKqjyD8Mcbvsv2VukAr/477pdNeqIfCzKAkempdlbrH636M
         slFf0ZSJoe88ys9YZ4YpifQjH34df/1tNJb35WBnystS3a4qbGjKOqvSC6+0nBLzCERB
         iHU4tveMeqxvvgOnTMGIm73RTn0jGN/I2kC5Cl4SZU8QOSKfEV7o1LMziVnjsjes9W+f
         3VogR217KYZITE0aVMSA3rOMm9a2jbZAHDmvVdJXgBtMp/g2hA9hEOfNhg7W2vVwd445
         G5TepyyRIHlw6w0WnjKEneZRnW48/DH8XzDQNyQhm6mjgz2YadAxZYZlS985G1eVJPZf
         J2CA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796502238; x=1797107038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Z/R+dmqOFUVHzHhXpnGGcyoKy5HoZvfchn+hHUNexY=;
        b=KpVi/btPq45EUw6yjVEmKiWETsTIikaiypu5KRxWfDwaX3TF+ADvfZw4VvwrzmXOZM
         w/h8w6vw4amg0M1Obmmlxctnh8clt8Qi9ds/+uOoUXtAvjGeVdVtuEEI0zGH/TdQBTfA
         egNLGqOIhDk5O0jWm0RyXT5UWA3jTjBNT4VvA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796502238; x=1797107038;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Z/R+dmqOFUVHzHhXpnGGcyoKy5HoZvfchn+hHUNexY=;
        b=DQJilmY1bIJ3P7sdC8DoIraToQUO38b+yCO9sQT2U+J/ev0ez6ydgenmLsg9cbFQ/h
         eWkBdYbO5WOgBxXhe8RXl7gUSM2OepFn/OT9nPRmpAAP9/1dMf11wCE2Yd8/TL6pIy/p
         NREaRzYic3XXwgNedF2NmoAouYGrCe6HLRCUlaVnr9sjRp7iSfnzPfOlh9CQh8umu5Cd
         F/KEuXeqY2gSN25SFxwfumD0aYKvq71SOAqxkMIovjzrM1C+voUxeUFsgh4fjVgVqO87
         DmdgdYlgXhUV1gI8w9YcA/lzeq4GF+nVwv9uC++3S6uZZYriIAg+Tu2xTOvodTE3mqnV
         hz2Q==
X-Forwarded-Encrypted: i=1; AL+hErELDCOgJcOeFpe06eOEpHQM8Xhpg0dW/gQ14sltziKQGuBrUiwKlo+/ExErZ07ykgsnV4z+irpnC5B9ECw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA6g9G5iKBBbFjzO7mUg8ky+zFPfz+79ifCBv2+H+NffXXAPJZ
	hcN57FJWL84iU158VAG5UVSp3l2DmDezncA7AGcWwra1G+Lo7Fd4jkhfWLlbumjNJdy7LMK3LUF
	UqQ4elPqm8rUkEFQGczhKOjesduKmknc9HOBkpcmHOQ==
X-Gm-Gg: AZFdTZdfOf8Yyl1f2wTBe4NyqV0pSO0nLv5XqF+yYlkSeKxjehyYMOo7YYJHYJZIcfY
	5a8wcxWq9oHl5KxdxaipRSspsUlngnTfE1CcMJRZE392yIyeD8Xo2nEQcVtaWlQVBlHj69zfats
	MYunFYTgHTpl/uQGQ4ryXq49yAvtrYmZLr2Jn8/PjbSXV+/b8fFy1KD5ePbeoIRW2/fIRkmgW30
	nesKcnX74CC79b/uU9FBWrhJhCwiDmTgR3hY5hFELKqhUPVWA/ocZ9tTxk2RXtaHYEkxD53tYwp
	HoUY0GlCJ2BAoJKW/H8KWCxt8g/7lRHfsONrxTE0fiQnLhMYhPkujDfilb0bC3mg1vnSJxVirBL
	QviCvFCYapbBRtP4cFZN3hMZEWPp6j0YcfS/69wPy21s2GI51TqI8JGiOX4DkvOlK2J074+cAHN
	2BW7mFXKWu5345zToEx1czIbyYsHU+qsT5Gdn3p96HPN/FlV+8bSjrRe4=
X-Received: by 2002:a05:6402:5d4:b0:6bb:1309:f0b6 with SMTP id
 4fb4d7f45d1cf-6bcc04e5214mr3633515a12.1.1796502238003; Sat, 05 Dec 2026
 12:23:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ksmbd-match-pattern-overread.20261205@iiitd.ac.in>
 <20261205101738.229603-1-piyus@iiitd.ac.in> <CAKYAXd8YjBiFo9=9gZw1U37Lci7yi0BC1yiqA8AtSy73nR_MMQ@mail.gmail.com>
In-Reply-To: <CAKYAXd8YjBiFo9=9gZw1U37Lci7yi0BC1yiqA8AtSy73nR_MMQ@mail.gmail.com>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Sun, 6 Dec 2026 01:53:46 +0530
X-Gm-Features: Aa3M54p4o-0rMTXradXSkEvSRm0sgp211uAh1zeqG4biqFRpaAQHnlQAFERefJ4
Message-ID: <CADq=QSxdAeMuR6YEwskFtpvfaL+avyGC7_QdkELWP==P-ncSZA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: do not read past a directory entry name in __query_dir()
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-cifs@vger.kernel.org, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Namjae,

Sorry, somehow the patch also went out as a reply to this thread. We
have submitted another patch with the fix you suggested and have also
tested it. In particular, we removed additional allocation and copy.
We reused the bound information already available in the code. Please
take a look.

https://lore.kernel.org/all/20261205195745.508424-1-piyus@iiitd.ac.in/

Thanks,
Piyus

On Sat, Dec 5, 2026 at 6:11=E2=80=AFPM Namjae Jeon <linkinjeon@kernel.org> =
wrote:
>
> > @@ -6832,6 +6833,16 @@ static bool __query_dir(struct dir_context *ctx,=
 const char *name, int namlen,
> >         priv    =3D buf->private;
> >         d_info  =3D priv->d_info;
> >
> > +       /*
> > +        * The filesystem need not NUL-terminate name, and the checks b=
elow
> > +        * read it as a string: give them a terminated copy.
> > +        */
> > +       if (namlen >=3D PATH_MAX)
> > +               return true;
> > +       memcpy(priv->name_buf, name, namlen);
>  Could we make the veto check use namlen and check the name directly?
> That would avoid copying overhead.
>
> > +       priv->name_buf[namlen] =3D '\0';
> > +       name =3D priv->name_buf;
