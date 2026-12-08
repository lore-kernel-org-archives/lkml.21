Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713692;
	b=x/ovxju2tliSI78rufLKJ+tBkclJKu2j/ujq+nULKM2y4ea2/iy5zraIpehRQZUbvi0+
	 OOtaDKt8TOIc7BjZNpMVJYNaARNQB9Zi2ymTv2gz6iqxmxEcKJSvHkbL5EKuHXCJpj3Rs
	 c0Idn1Rz0Zb0VBOckPlaqDsPHkvjZXP41anZr+Sf0KRKHFwEVfjqz2KZFjcRT5BQ9YeZa
	 0ABNmInqLK01bUkQp9qfB833OlQsNkgz+eDEibI0fRcVsxpxlvjgw/xHK1qtzNmxLmor/
	 Poe3LlJom1nHBbKzM07+RXoOT+kxdZoU7iP8fBwzmL/RNSZrv1igt4QE2EAxscXzqCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2VhiRiIrsgyPJaL9h9w0yd6VRAq40tnEzLwRyphduCk=;
	b=NMWiN3iao7Y921J5a2wd12SFGUEOo0idFIr0gLYzDPvdnPN3o/OqVLAglG2B4Xp3ZrH6
	 qCIsWyGHw05QICY0hDTrR75cHQxbAxcN3LjqkXRDXtCRUt7MVe0CmtnxHrJmWF+4C9LdQ
	 zFrWmP7qOcw/l2NMUT81HxUWgvzaibJ2tUhlLNJQPhbGGfpwDBE8CPkwlpC1+4Ft8T5gs
	 sVbqlBf8CenpJ2MdScXzgcPvmRzGmuNzNm6VZhM1eGm0qbquWJBOLqvqER35881/J7Epk
	 oV6Jw3JGDlirMnylJD2J7nsNUnk48llfnMqIBLJ6k8bv0a801CdyBpHEwsotdGcnOhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RE9Kl/zq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98910606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98910606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RE9Kl/zq
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so38029255e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:08:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796713690; cv=none;
        d=google.com; s=arc-20260327;
        b=eSEcf0merIZ4ao1pnMHw73Nq5gKTayJv2Y+kIJSy6HYMHviv09dSBUy807rQqz7uXg
         jdswaNB+VJ+rqib72YQUXJmzMXWiTTgK3R3ZO0/FE+Xfj03nGGWU+mzGW1hTIunuzrzl
         pIhgnmsMcy2ioYC6rAqVX8ttro2xRYJ5aK/gvPsuTuo7yRUAOGLlY4OSEoLo8z64aZft
         KRhaAdDUJnxk3i/V9CRpr4Al3TrohfyzXqYQPLcKamySvrm7n/J24itnS0WVVbPxRfHf
         Mp1vzZjBM6/bKoEKgpOksbs5DbQ6qsV1OAVQq88f7Im4EqNVrhp6UPQWBC48iv4iSflc
         6Hng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2VhiRiIrsgyPJaL9h9w0yd6VRAq40tnEzLwRyphduCk=;
        fh=4iXVnEB8uNLBYHXOsesWbN9GS3UGmaRsk+z5OXLaELQ=;
        b=e2WqtDrUcnd6Hxezs4vgvOeylWJpyOfwH9yAXHGEejpNMvRNp4l1lnu7L34kSFIGgA
         YG18GnpgJgros//jwUDx4gDmZLN9ScgtlRWLLXQZ3z7LgM8CqWfebmdKXVcxTAAOmKh9
         mWB/Xucgd0lZ2L/cHnOYysfNH7V/GPhO97Z6x3bGqhLk1b3lgGLmX/w+lSKKc9ZUAAOG
         i47nr0qmBfAv9+60IMfOWhoSE9+XxmEIxfbNaVIxtdYz+CL2lAZWTTnBoyFf/amhpWG6
         Wf8+uBlb8siRL7ZH0F2XkeiZqirjzYgQ1luXvh0DHuonK8rFRE5qQHE+PgMs16+5ox3t
         fVHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713690; x=1797318490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2VhiRiIrsgyPJaL9h9w0yd6VRAq40tnEzLwRyphduCk=;
        b=RE9Kl/zq+ifbYkvi0qs3z7aIYaSTju+qL28bsTEnxTKBJFPv/vQ82rumhoZXEddVIm
         Cw1YcSauZJrhyaXecS53faKNiwQh2aCDNvk0SOnWdhqmGdiLeudcL/TZw8Xg+5200koz
         CqsNk3CK18g+xh8TAkG/WG6mil/4/58GJTbYwMQw8gjFOeiS+V8PG2zl0KjdPH69gXRY
         3EIGHKLmex5+3ZxsBNfTT0FhmKSYBTaXUgtzVXNtTJq6jDBZWrTaVZgO2meGSwn9VVC+
         round+07QnyYTnnRHS08BUcJ75ex0HTxN4NioJufpQOwitVeyJC372VvZBaRsOZKORFB
         ikPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713690; x=1797318490;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2VhiRiIrsgyPJaL9h9w0yd6VRAq40tnEzLwRyphduCk=;
        b=rJXU5lBlSPhW+wfQqRRePVvZRA7An9u5BRND0akooC0zPdMbXEfGlp5qAz6w9IgoRv
         kaYHaXdGQN4sWoIURdF6ScnE/6uTIRewilQqbK5Dyna0iH8w5wxjE01H8ipw0w4tuqYm
         YmLcEE0Z8Hhg3EURM0q4oE+gH4VMPRAaVGc/a9wDPej1Frgt2CNmXIIMie48WKgOQoxn
         pd/j62/J/pOHHyd//iAig1pjUXLXCpsywkquSoOM01m1KUsmvwrG5N9GO2RHmrv7j69p
         LVz4rdb9vmDdgxi5khiMElPHMhDOyYDIHEXbEspU3J2lbc981W/YL9GS1eM6OXLiWppa
         wMuA==
X-Forwarded-Encrypted: i=1; AL+hErGn3a6yWaZCKWSYCuXTYPr5jSHr8KOZJlGZM2ATB+/U3e1iOg794NBcjMeLfrGMs04agd/le2OAxVUoVwg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/np8zBNAbl7MAecWusrBr0EPw+NVHjKsJDQrDOl9pCIyhrnoNA
	Z9oG0GYk9RHCr4Dcxk3yeWVM2jn4UW4WfsblExxmn8C5njpfYOeIsrs+JaZXWcPJBNc9aWkPa3n
	eTQ9mVSKYZounsB+oEcEArabsQ3J0acE=
X-Gm-Gg: AZFdTZeGv+lyQbayDHn3Ku8lsRFw2ZqlUn5BPae7uiIALGAvwrUzHVYscbLbTqmb5qD
	1ONxgzhHhhxS6CYGwdMKw+zk2dFStlGAAsItSUg3asDzwaNnEGcZ+mbyPx6e24sZQ103rAfmsOa
	iOnF3Z3OwKJUqgiRpnBs3D7l054OEWH6CG9/qTFfkoQnY+ItQm2QkRai0JgSOXPYlvg1OrGQYzB
	tnhOvWsRciZXhNoJtZg4Fg5CnP2HMtc43lJjdo/ABT4ppQY81iXrw2FRwL6C9bQupBIGTGkNrqd
	Fz8XcETFwYQO0SkHUDEMAxMEhH/7p3S/YiIYmDFk5NpWF04zUn7LVMJKVno9TIWV9KcmmNg1HB2
	BQofO4DfKR98PeG9xSAYvIj8rKlksEPjYpA==
X-Received: by 2002:a05:600c:3544:b0:4a2:1050:aff with SMTP id
 5b1f17b1804b1-4bbeb8bf40bmr259390545e9.6.1796713689879; Mon, 07 Dec 2026
 23:08:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-cfr-rfc-v2-0-03a205e9c34e@gmail.com> <20261207-cfr-rfc-v2-1-03a205e9c34e@gmail.com>
 <b15a186d-93fc-4eb5-81a0-63b6ad3b35ad@kernel.dk>
In-Reply-To: <b15a186d-93fc-4eb5-81a0-63b6ad3b35ad@kernel.dk>
From: Henrik Johansson <dahankzter@gmail.com>
Date: Tue, 8 Dec 2026 08:07:57 +0100
X-Gm-Features: Aa3M54rNSD9kddC3-dMjFSy9BXaeLvHiIeiVF9qprgGxqw9LceASTSaWUBPntbc
Message-ID: <CAKOF694nj6Gi4kkpQC4oj4c9nJVyaSX7N-g9L7ORwvuR4Xr9cQ@mail.gmail.com>
Subject: Re: [PATCH RFC v2] io_uring: add support for copy_file_range
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:09=E2=80=AFPM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/7/26 1:56 PM, Henrik Ma Johansson via B4 Relay wrote:
> > +int io_copy_file_range(struct io_kiocb *req, unsigned int issue_flags)
> > +{
> > +     struct io_splice *sp =3D io_kiocb_to_cmd(req, struct io_splice);
> > +     struct file *out =3D sp->file_out;
> > +     loff_t pos_in, pos_out;
> > +     struct file *in;
> > +     ssize_t ret;
> > +
> > +     WARN_ON_ONCE(issue_flags & IO_URING_F_NONBLOCK);
> > +
> > +     in =3D io_splice_get_file(req, issue_flags);
> > +     if (!in) {
> > +             ret =3D -EBADF;
> > +             goto done;
> > +     }
> > +
> > +     pos_in =3D (sp->off_in =3D=3D -1) ? in->f_pos : sp->off_in;
> > +     pos_out =3D (sp->off_out =3D=3D -1) ? out->f_pos : sp->off_out;
> > +
> > +     ret =3D vfs_copy_file_range(in, pos_in, out, pos_out, sp->len, 0)=
;
> > +
> > +     if (ret > 0) {
> > +             if (sp->off_in =3D=3D -1)
> > +                     in->f_pos =3D pos_in + ret;
> > +             if (sp->off_out =3D=3D -1)
> > +                     out->f_pos =3D pos_out + ret;
> > +     }
>
> Let's please _not_ touch f_pos at all, it doesn't make any sense for an
> async API. Both conceptually, but also because it can race with other
> users/writers of it.
>
> And then the usual complaint on requiring io-wq to perform this, but
> probably not a huge issue for something like this where you'd presumably
> do larger copies.
>
> --
> Jens Axboe
Makes sense, I'll drop the f_pos handling completely and reject negative
offsets with -EINVAL in prep.

Before I send a v3 (dropping RFC?), I wanted to ask you about the two
small questions from the cover letter:
    - failing IOSQE_IO_LINK on short copies (like splice/rw) vs errors only
    - keeping audit_skip =3D 1

The current implementation on those two seems correct to me at least.

Thanks,
Henrik
