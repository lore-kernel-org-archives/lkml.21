Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796815756;
	b=ALXZ31++MF2PbhVIsx4kAZslDrGxOlQ1c+ZIl8qj3mHz36zS6i8zuDmPZ6RKUsxD7S+z
	 zQuRcwj6mFUrzI+BadP7g7sba/BpsR3NNouMN+BG9mnO1oZabRHkqGgIlpoM3ctQVXJoF
	 DavE9VoQ6IPnvOqbD1qJXUaYviFA0Qc7aBcrobPqO4Shirebjex/3+mCBoCT05vY+RdPw
	 M28teT22B01cjw3HBPQGsgvEOJx6eIEyE0kw1eyFecYQ+Pii4FpagJ8Ps6RrTJV5gVUbe
	 3UKob+BkS4HNgE04SPouhkQASaQt8rSjyYGBXH9aQFwkwWj7WOXYINXXqBXa/VrWEjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kRmuKTanl/ngZLB4OAqWD27A+ehuFhY5r7I3KI3ih6M=;
	b=t/j939OavEbbAqKGSizN7WTbv9633LwN2VH7RuLv2HWJQV1ZfwD2cYOWmLnQeFrpSI0T
	 J/tM1rLaheGvihqj4DS+EiPG53yP7GEtJqmrAWr4bqkoeYbkUrHbfxJkC/3zeCApBIl6K
	 ePv/cV6XaDnoqLahxY8mZ2PVWCTeVYhEnM/bDNSGg17QpxfbZ6wPHyyzBviFM9x/Fe4mY
	 IRIT5JagFFi7mD3Ow7+Azt348FeNmhsVso4WNHLhXvcDOvpglYxWxiGtP+6l2QjizkpRB
	 ZXfzGYY93hRvAKjWEpqnERjfFRIDf4lIYtCgod3TFfYegJN0siCyHx1CCyw+wHSVzMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=bqYwgPKk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B46606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B46606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=bqYwgPKk
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55d846e884eso4868731cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:29:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796815754; cv=none;
        d=google.com; s=arc-20260327;
        b=onqay4+nn/+RsO4Esd+ZQgJtLipijyQ8GBdf1tFcpX4MeVr/Lfw8g1BlyiMkvivs7/
         bdYcHINBYOBWj27nJkfD2lhHiRuC4S5yp3o0i+pqZUo2WbPG3ubb8AW1CEKCMxK4uxXZ
         ZnO5ifIPsGtgdGB4VLFrR/7+RtPcw4+/P00cZen/j67j+WrgE2DgmDN5mIV3y3bP07KZ
         IL5g1taJe6YsIIorhg9wHusu3aOR+VFkhHUCfb+lM4/MGrLdasbtKJetWMqYSVUnP/AL
         g2I951MtqCAFJY1JWj2Nysd/2popgzVE/d7b6/Z58Blfb3c0T0rMHxvCHjyTZO21/0yj
         ZDGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kRmuKTanl/ngZLB4OAqWD27A+ehuFhY5r7I3KI3ih6M=;
        fh=EMELwKZnZ8EUlg2VNE0UDrneoDw7TZV2ZMciXMp2/xA=;
        b=g25JlxeoJYNxpgflFCz70e06fXqtv2C/Z6iTS7uk0TMcOGAeqbWHyQd9rlZpix4w9f
         ZAnc0sB0BN9TNjA8UYbtF9AT1vE4QkAKaB5P7GPnY9I9FKj95W8t2b0rJG/Cq5rORLLt
         BOXjtoE3IVe9tvMOICc+ZUXpPNa4JhNSkQ/5/3B3q1AtXVri6eztBLh0xTfhd7hbndwq
         RIdYbHGRUkRXbu5DXQZ/lp6pnd3VU+lK8tAT7wV86HszO4LARBi5O3L3qVPpIn4aGHps
         70sd92pJNYv7F4/FSX/T4F2q/Tixwleu+InRj25fxDianVSo8XtP22FUW2sdiIK3Ldpw
         XGhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796815754; x=1797420554; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kRmuKTanl/ngZLB4OAqWD27A+ehuFhY5r7I3KI3ih6M=;
        b=bqYwgPKkm6vjAHiWjVcH1W1F8gmzsUNEL0VrmRwfC1KUqPtk7gCE4hLy3imzpWzo2s
         xICxa1GqCxnZ7Rmq2PdgSBh7yc9czNumN42QwGhRy91MlUK8JY7XnruZG+uoBfAKGWF3
         5LmS1jlK8ib/EycdTxfPvoU0Ri+0XmFknYo1M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815754; x=1797420554;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kRmuKTanl/ngZLB4OAqWD27A+ehuFhY5r7I3KI3ih6M=;
        b=oux6zFlMAEVECyogr/p82vPbBUHj6GvdJBGf3i2+lBGD2IiYeSqSoVEwmoVCpNXN7t
         OKAY36M8gmGlKnkg/IFYuAFnlioIFd2ikfTdZ6xxioGc+baJcjZtm3r7kwnNx34cNI1t
         DsOMvTV3J3hGltct9OGBzA8oEV18IZEuZmagfm0kvmwko4KjkB8YyOiecSp5gEbXQy2X
         mon9mYXSnpyHvdCGOCNm0GzbJ3iRFvZNotjMC7uADgEQdyj/+9q7bnX5vW0u/WDW2xqy
         +hRxhzqEI0QtfMyTvGzMm6uuwVlaxcruN4GJlrKGgWjPfQhL60YnECKMaZ82OokZqgTs
         51KQ==
X-Forwarded-Encrypted: i=1; AL+hErFPirqoHSDk1ZcUBSJwzpCGCBS7+6dBvKlk/gLGA6DTJY1OC5r+CF2pZk3/kQAAntUeazHCFGJVCeIx3y4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tGOJU8sAJ8k8IjQaPnyHIRxBFhv/ZlaEaQ7mxxQs/qwKZZj6t
	3fgE8VHV6AQA9iB9GSP5CCpWWtbfglMzETbIDzxHGzTc1zvKotJ5gj/SdjOhIgDmVPMriJZMz5w
	Q0gdVbPNAtifIsCveLrPmULJzY56h4JxWa/VX73RvkAiav7o14jcx
X-Gm-Gg: AZFdTZcy6XOJdlq5AsQvw41qWeXzfxKhoE/exyNazwIZoTvuttKbKixvn6oSxSbqSfo
	fCsGZvn9ELMRbZ5+WWeSnsBmw7Ti3eabyKIEaw74ycG3fw1EARpfPlAuzrVf0KxXM/cYc/GVCbZ
	SY6NBrs3v0LWh7FSyGjRXHTnzenMXRJBhvfiiqVOawiWrvlk/YlpA9Bh+UEFnyv5o9OFXL286o3
	KPNjAjMAvDBK6rwW3TYQSxeQqLF1OQ+DgOrpRxm5+SBkS/32ftLmteULR21P4KJR9oUhdPsFg6W
	XjChFz7psajC5JpYNrW3uULbT6l/7ZAJE35HmRR03BSQteH6uRau8H2N5+4CCT1mRID0ZHr8QX6
	QJ6qf7IAeNETScGQPx2F777xHnSZxg8IrNokLlxi+trEyOQWPSXvBfmSwlviivXDWnmPzs98=
X-Received: by 2002:ac8:6549:0:b0:55b:90c0:69f8 with SMTP id
 d75a77b69052e-55e7da75330mr28862351cf.56.1796815753613; Wed, 09 Dec 2026
 03:29:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260914-fuse-cache-no-ioctl-v1-1-70a05053ef0f@gmail.com> <axWRn90ZveqkpYRL@skinsburskii>
In-Reply-To: <axWRn90ZveqkpYRL@skinsburskii>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Wed, 9 Dec 2026 12:29:01 +0100
X-Gm-Features: Aa3M54q-S4HTzZlF4GBSR9-ObM8kiuefIrqPehoUfTkAvu5KlAv6He5trpLEhu8
Message-ID: <CAJfpegu_TjnmjqnMjYyBwRFpTA8tWhmFNRQKFi1VuHBX-pryzg@mail.gmail.com>
Subject: Re: [PATCH] fuse: Cache unsupported ioctl requests
To: Stanislav Kinsburskii <skinsburskii@gmail.com>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Robet Byrnes <byrnes@wildpumpkin.net>
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 17:47, Stanislav Kinsburskii
<skinsburskii@gmail.com> wrote:
>
> On Mon, Sep 14, 2026 at 11:36:48AM -0700, Stanislav Kinsburskii wrote:
> > A server that does not implement FUSE_IOCTL returns -ENOSYS for each
> > request. Cache this response on the connection and return -ENOTTY for
> > subsequent ioctl requests without contacting the server.
> >
> > Only cache request-level -ENOSYS. Errors in fuse_ioctl_out.result apply
> > to individual commands and must not disable ioctl support for the
> > connection.
> >
> > Check the cached flag before preparing regular ioctl requests and before
> > opening a file for file-attribute ioctls, avoiding unnecessary allocations
> > and open/release requests.
> >
>
> A gentle ping on this patch. Can it be merged?
>
> Thanks,
> Stanislav
>
> > Signed-off-by: Robet Byrnes <byrnes@wildpumpkin.net>
> > Signed-off-by: Stanislav Kinsburskii <skinsburskii@gmail.com>
> > ---
> >  fs/fuse/fuse_i.h |  3 +++
> >  fs/fuse/ioctl.c  | 12 ++++++++++--
> >  2 files changed, 13 insertions(+), 2 deletions(-)
> >
> > diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
> > index 97d356588d00..e9d8b48069dd 100644
> > --- a/fs/fuse/fuse_i.h
> > +++ b/fs/fuse/fuse_i.h
> > @@ -720,6 +720,9 @@ struct fuse_conn {
> >       /** @sync_init: Is synchronous FUSE_INIT allowed? */
> >       unsigned int sync_init:1;
> >
> > +     /** @no_ioctl: Is ioctl not implemented by fs? */
> > +     unsigned no_ioctl:1;
> > +
> >       /** @max_stack_depth: Maximum stack depth for passthrough backing files */
> >       int max_stack_depth;
> >
> > diff --git a/fs/fuse/ioctl.c b/fs/fuse/ioctl.c
> > index dc3a188f5d72..3ae50a25064b 100644
> > --- a/fs/fuse/ioctl.c
> > +++ b/fs/fuse/ioctl.c
> > @@ -23,9 +23,11 @@ static ssize_t fuse_send_ioctl(struct fuse_mount *fm, struct fuse_args *args,
> >
> >       ret = fuse_simple_request(fm, args);
> >
> > -     /* Translate ENOSYS, which shouldn't be returned from fs */
> > -     if (ret == -ENOSYS)
> > +     /* Cache request-level ENOSYS only; outarg->result is per-command. */
> > +     if (ret == -ENOSYS) {
> > +             fm->fc->no_ioctl = 1;
> >               ret = -ENOTTY;
> > +     }
> >
> >       if (ret >= 0 && outarg->result == -ENOSYS)
> >               outarg->result = -ENOTTY;
> > @@ -233,6 +235,9 @@ long fuse_do_ioctl(struct file *file, unsigned int cmd, unsigned long arg,
> >       struct iov_iter ii;
> >       struct fuse_args_pages ap = {};
> >
> > +     if (fm->fc->no_ioctl)
> > +             return -ENOTTY;
> > +
> >  #if BITS_PER_LONG == 32
> >       inarg.flags |= FUSE_IOCTL_32BIT;
> >  #else
> > @@ -492,6 +497,9 @@ static struct fuse_file *fuse_priv_ioctl_prepare(struct inode *inode)
> >       if (!S_ISREG(inode->i_mode) && !isdir)
> >               return ERR_PTR(-ENOTTY);
> >
> > +     if (fm->fc->no_ioctl)
> > +             return ERR_PTR(-ENOTTY);
> > +
> >       return fuse_file_open(fm, get_node_id(inode), O_RDONLY, isdir);
> >  }
> >
> >
> > ---
> > base-commit: 68142f986ff04b2b70b31db00f719bf690f64a9a
> > change-id: 20260911-fuse-cache-no-ioctl-1bb573a27597
> >
> > Best regards,
> > --
> > Stanislav Kinsburskii <skinsburskii@gmail.com>
> >
