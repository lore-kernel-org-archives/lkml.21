Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095067;
	b=Mp5iWHbwhebfWIYbZKV3mXRFMvU7MAFU+NTIVH8fXkS0YtLhd95MQZ0qMTrUPS6Klogz
	 zA4cOGSI/PPinVu2ErtAM0M4mFlKxc86cBjnjw11loGicEE8JVfpafbNHTOZ5oFgz5tB2
	 z2iFFDk/JN+l0zNw6jgckS/CgrrKvpO+HSkR+MIlQI7QkOSLZbHCEL4ZuYFky0YBrABsv
	 TnHxZy4T7Lk7aMrx5pwKMSW7UEexCruV0LBpW7sjHjuCHltaFowF8UFccyTfwqJfSXqVq
	 Ib9iZI3AcG1d3uZdK9ytFcxxfEhWRkLLq9vVUEhqijYmM8GHQL9HT2+gFgVXviyn3RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BfMZueh/Tok1qDHEAZ5DMshruz9JxDUKl4NG+Etk5q4=;
	b=BxRnsvAOGj6NiFJV7b1Y4gTPqwn1/9oNCZoBNpw1+XzuzJ+BfuTOHoB7tH5HUUPVtube
	 zukcLwnZmODErSwQyjEwo2qWAjuOV/8fSHpZPYEbadoGg81D6Tv/vaVmzNlKl0tEug0kI
	 +l6Y0kbn35daOCRtu8SKG6nH0WVQYHLGe7WKtcNq2V112ywHv2Yt078ZAqasOLVeYGGG2
	 RCdA0XXRvjC6dHZQt5jJdwPN73v4saejFJ9yL43OfM0m2wbSS7o8KnzWOx4SAuwrezJUz
	 g1/wNS98tCzYzg20OR1AB+eF7kHN7KCAJkhhVMzbZwlIWBLZVvlNQHzjiU9L5aM6+Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=VitPdZKU;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946AD606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 946AD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=VitPdZKU
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5273da69b9so367875666b.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797095065; x=1797699865; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BfMZueh/Tok1qDHEAZ5DMshruz9JxDUKl4NG+Etk5q4=;
        b=VitPdZKUkCMFjiPo+zF/bNtXQQ8JDcawDHhJzGfnHOKBO7pxS6qOGI8S8U57kSsaAG
         NKYkX2GI68zRAYsK1bAFuzbXOikMlcrqsepUE8ahfjXF4er5xZkrgTwVYP2H+Rp138D2
         kelltQgmkQM595ShtSJHe7bUNujr/Hl40giKc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095065; x=1797699865;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BfMZueh/Tok1qDHEAZ5DMshruz9JxDUKl4NG+Etk5q4=;
        b=sjAUxBg6D5P6K2fWxXhShRKEm/Lv2jz5iUfvL5d9nHV5z9izbTk1GzfUChDArKfXcT
         NRtvuprwAmnuDuJaLC8iwCK+/wwEOLOwyuzlAPI/SHm4FUM12C2NBmNfUT36emLCzkis
         lG5490xATTZtLFCg9mbS13nYypaP27ZiYqeH7/gt3t1xPj7BMM8BhEwrw4JlOGUCBzGQ
         zN2VQ2BeZCmFB2kkLaO8xvBoBeLhMSFmpD22SdBWjmFfQM2zAOPmhOEoIhaCHOUaluei
         3qUnqK2siQvLmzwEodV1pIxBlAwezL1JY2JEhRQFy5TI0T51PKrm3EpsO/bYGfTHJ32t
         tJFw==
X-Forwarded-Encrypted: i=1; AL+hErEKfs+++fShI6sxpDFZr0lqGr0MVBqHamjnDpLh8kp8StRHk6mWVGk9ro7IkwwcYOG+BfAAZOq6o+qMp84=@vger.kernel.org
X-Gm-Message-State: AB4q+uGME2j6ls1bSijKFfMEbwAxZPEE7NvcmM8dx7eSd4drvQar4CN3
	0sX3pjljBLpAXWWahXEy9r8NJXNITRmFWd3ggMFyQntlPt5hnd4FZ5cxJI1ZDuNaeIwimMohwhx
	jzAhZk/g=
X-Gm-Gg: AZFdTZcMzNBGlBNmhn1SpChBEHlH+ICt4MdTXzyabCyDMpZuGEklcXsttwlGKSRplFB
	JYSV/yaQG3vA9ntn1YbHYV0NWwhNmHIZbIvvzXh30MuBEzuxXbBBSwZZ7f2v5jYwL9f3zzveTxW
	zDYnn1iaBwvf4dVBukZHOeVN+KuwXHTK/AAfFLlBo6BAqH40IgytMKLdkkVy0EAXZgCJI65UCDA
	j5FTQSXsteJOq+NoXBN+wPvYRFgfFR1yv1XQU9ks7/ejDg6xCBj2e0/QFQ1UkleqmE0qsWFMZHH
	MnlUczcX6mV8Xv4QzgeNIliqQQmpT4FuAv1yXODw+0eaRDvbASr3zTK3FyZF8xMpP6fTpol2oiu
	plofhpVaC7W2j0A0IZJGTCoYI7UU4NenUYrzqXOM0TfwhLb/y/lMfLMBIKo9442pRjp3esDdJKM
	pb0ircZ4k4r6KrCkr+64fFWBTh1kLC7vgOywrOgvCXmvlAlcIMPTz0jHj28xfOm1CI1t5wfPTv+
	1g677p4tg2VDTUgX2M8AeR3FNeP6XHdQKbOT+FyvMiENTkW4zoInOfFzeiLHLM5nZC3+7/p6xSN
	cgJpqahKysLpFln8pSk2HL/AmlCbBPs5J/xZorfaDXoajjL2FzH2D1UwPQ2+nxMkfZs1YkUvOKt
	sYBY=
X-Received: by 2002:a17:906:4fc7:b0:c1c:4a80:30c4 with SMTP id a640c23a62f3a-c55f397e960mr87728766b.11.1797095064862;
        Sat, 12 Dec 2026 09:04:24 -0800 (PST)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com. [209.85.218.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bf14b3sm206559066b.86.2026.12.12.09.04.24
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 09:04:24 -0800 (PST)
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c516a574bffso329853066b.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:04:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGoFHYRMxm0/AeRJXsXBxmCs8kLUOdV02eNiFCJRngq4tCgcph/SmNGKW3w13iQ9tuRdqxHq/tKu3VAjzY=@vger.kernel.org
X-Received: by 2002:a17:907:968a:b0:c55:a2bc:f868 with SMTP id
 a640c23a62f3a-c55f3a03e9cmr83538066b.48.1797095064191; Sat, 12 Dec 2026
 09:04:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
 <CAHk-=wh3-ok2GkVPZOawGtRme_TTUcLC0tKni0j76=X9yr55cw@mail.gmail.com>
 <5aa3ed39-b38b-4a8e-963b-993785364fd1@bsbernd.com> <CAHk-=wiR6iY9xqtbMMH30YQ14mQx14qxL+SZ=rUUw-SUMYbJPg@mail.gmail.com>
 <3441dcc3-3666-4d04-8434-29811fa548b7@bsbernd.com> <ax0J42Co_HQS70Gm@fedora>
In-Reply-To: <ax0J42Co_HQS70Gm@fedora>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 12 Dec 2026 09:04:06 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgP=0wbA4Hpm3GZEjR3QLvD4an5s7yfDZqCBqQ6zv-xgA@mail.gmail.com>
X-Gm-Features: Aa3M54ra4EicCAQr6kA66t4E3NDk9IqcMt0mGuw6Pj_BrcXDvDsu4QTHvOuJK24
Message-ID: <CAHk-=wgP=0wbA4Hpm3GZEjR3QLvD4an5s7yfDZqCBqQ6zv-xgA@mail.gmail.com>
Subject: Re: Re: [GIT PULL] fuse fixes for 7.4-rc7
To: Horst Birthelmer <horst@birthelmer.de>
Cc: Bernd Schubert <bernd@bsbernd.com>, Miklos Szeredi <miklos@szeredi.hu>, 
	Christian Brauner <brauner@kernel.org>, fuse-devel <fuse-devel@lists.linux.dev>, 
	linux-kernel@vger.kernel.org, Horst Birthelmer <hbirthelmer@ddn.com>
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 at 00:49, Horst Birthelmer <horst@birthelmer.de> wrote:
>
> On Fri, Dec 11, 2026 at 08:48:12PM +0100, Bernd Schubert wrote:
> >
> > As I said, I had especially tested with memfs_ll in libfuse and didn't
> > find any application that would not have worked.
> > As far as I remember the S3 name has 1024 as limit, but these might be
> > special characters those are escaped by the translation layer, to max 3
> > * 1024. I hope my memory is right. Horst might add more details

Yeah, I looked up the odd S3 naming rules, and particularly if they
are then not exposed as pathnames but as single entries, I guess 1024+
chars is what that needs.

Ugh.

It's actually not this getdents side that has ever caused problems due
to the fact that the vfs layer doesn't have any shorter limits - it's
the lookup etc paths that confuse some filesystems when they see huge
names and made assumptions that things will fit.

> I agree with Linus here. We can adapt on the user space side. No need
> for special 'stoppers' for this in the kernel.
> It is not such a common use case anyway.

I get the feeling that we'd probably have to make the whole limit be
per-filesystem, and I'm not convinced it's worth it.

                 Linus
