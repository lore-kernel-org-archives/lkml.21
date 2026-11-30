Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061845;
	b=ZhxH3aR/VBlAbzx9kheoPKqFod6LyrIxOyknCfFTc+LxARPrrGduWeqFbcAI18XmiiR+
	 DYTANWnULpuSwXJfDzH1skvMXchiuciXuB/AxQ/4Cm+qRk9mWGJ1/m+zYXAwikJQS3XLd
	 hfHmy+X4R9zA8eEbWLUiJw7dd5/6t8TuCLoT3cDHvKq+F69MUwEidJFihfMZIxWgCjyF1
	 3uAk5MSaNylU2AVMtpQc5W/Ai3vrrt4JmKoz3q6+7t3JY8y7AE+5bAKF5RMD2TVzGwMzP
	 plStZ6cNOEkM6iFa7OAIIf896enNj0lDt4qVhaBDdRyOonbMoWLNwcOqBjYJiObePzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061845;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=6j56shJRJm4j/QML5ai3yKRpIu5FAqGUudVML9CHqIE=;
	b=pWl6rk0l1gk4z/woz6T8WM1KQP/wTRaPeNNPj8O9nOAx4stRpD3zzOqr3BNM0r2SK7gW
	 4rMtQmvQ0UgVytHrBDKCgnOdoSsGCNMFyDYNFl6392fmVr9jvmTM9ka75silNsvDkYnwp
	 gCKpYksimdroUMfzfQk8AgVD5fctM1HPMQm3Yc2dxrlhLWWpd3MUX56+fOWa7NBgsjjja
	 iDQc6rgniWKhPumEyjVifYdWO1Xr7SPSYwRzlxuyefQQa1t1PeUhpohdt1zksrcqIdC+m
	 ZQG41uAtQqBtuudQ4xmWCcGhhYRHwcv4TCzuLeSDq9OiROjSwkrj7dwUfSEVkF2JK1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="If5/i3K2";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="dD/yuI8B";
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB144606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB144606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=If5/i3K2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dD/yuI8B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796061843;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6j56shJRJm4j/QML5ai3yKRpIu5FAqGUudVML9CHqIE=;
	b=If5/i3K2V+vm74uXN4YWoR+7+MHE4xvRoAEqq8/p1g6NYnPQpDakel4KTcdA22ozAiOCAb
	1Xe+2AKHLk2QuoPB33A73hEqHq5TVWSKJLwfvr0jp+A3vmPnVqtVxMJg1E8HPX3TtNcw3E
	+062QX8BeGOP1mWfoggiVUrU3W77/5k=
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-198-DtSF2X5gMS2rGqniT4J9EQ-1; Mon, 30 Nov 2026 18:04:01 +0000
X-MC-Unique: DtSF2X5gMS2rGqniT4J9EQ-1
X-Mimecast-MFC-AGG-ID: DtSF2X5gMS2rGqniT4J9EQ_1796061841
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b3b7d66416so144766527b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:04:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061841; cv=none;
        d=google.com; s=arc-20260327;
        b=Cl1AIawxTdqenXo9mxBwmV79+GnIA/Clrd2tH1OPGtshV7eyshNNZD9Pbc9gPAE3Wt
         8Tj9KYp6g1z9PTJnUb2JTn1t54VVSjW4F+EiMrSxpenDPdxwwr/qTl8w4i3Se5mpwVcS
         jZ9WypOYAsxcWWg5GfWXT+Ow3hNwnlmlDmXMDwU78FPJVjW8lEiuexpvGelnGwnUGul9
         4bvCzSjxdX/3nad89oXPQmI842Hlbp3zKbrj+RXW4Qpg6LXKJwiEP6vl2wpPJPOgcXDN
         v+wDr+wP/Eo6/CgSsbL1Mm6K+1QO0xFEiwtYV/184xh4LA4eitOA9z8XQTR7XovjTXPM
         RBdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6j56shJRJm4j/QML5ai3yKRpIu5FAqGUudVML9CHqIE=;
        fh=me0oGL1ONj2BjWhKg6ZKPSZyYcUMyezRtDO8ay3gbBg=;
        b=Fkh5I5eU2oKfy8MoE2C9n6GSpEjgsDhjQrNUZRHq6qvpYnnjHbrIwOtOuMXXKu9tEY
         IgWyAN6MNBeLZ8Tx/wcKLRdhacdNKbEB+G6NFKzwdTbIRG0WJN+h7Knwi+rLrEMSYKLv
         npEk2ctx/ZiHjoM/s9mb6qQ6nw/YXBvFW+ElckgHzxthfUdpYYrNXuDJN5Ao3gooAiCc
         CkD/1A138TXo1A0e0ZxiZrw0VwnrgbXu1pkF+01neo+4tEA+zc9wRgZoQQWN0Flxc3hQ
         mllbVIp9br/zuJZYf05xLIHEcw8FwPngsoTye+Gbp3WCPc9JyvIMD6n+TJRtyZgDMDJf
         xfeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796061841; x=1796666641; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6j56shJRJm4j/QML5ai3yKRpIu5FAqGUudVML9CHqIE=;
        b=dD/yuI8BNdR1mXNV5G4kXtCQOsnDf25EQsyyTb4ql1eR3w2Rjg5a/oPKHU/C/FR5Wn
         Ul1EVBPMGYargYEjGkb1iCYTc8hTVHhi+i5YtBhNZb9bmZY9ff4ilnB9kgKkExABXyiY
         /ZlYvut3tUsR8zSoyuSLRWj7F+BEG+Co9up3Tfvs1/AoQXcBKqrcF2DqMpX0gnkdzD3l
         ZJH4MbzIBiamNKO2peWItVWz++Bg0cBGnTuwxm30ukir4sKbkbqn9sqxIWY+UpYI5jpY
         QdWh/njXeTn+uNPmO9fRJKYqX8a4jBMlaYnZapvoY4HMrz5wyOTeEOmBxUmKT/qDP+pS
         rh/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061841; x=1796666641;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6j56shJRJm4j/QML5ai3yKRpIu5FAqGUudVML9CHqIE=;
        b=uJDYb2u7cle3P14n5upzdglxYbhoY726AeP201XXWMCUd2N9tdiaFplxPIqxzi9m0J
         tqNLmQh/f8P95MDY3gOTgzxhKZ2caRQal+q87JvfExARxFnJzOa/MhFFfYh8DPDnsjhN
         0pU+rmLYKzvFtGWbl1SePAnhXND50IsWSzl/cMkblhnQepDwoeFFTqhzE0znPa32TgqN
         JCULeHvjaNkQlhMlFGGIKHNs6Cug38Z6EuDTmraH62N5EzgampyFjIFn/2iaJSNAWOKT
         +cJSRSa3KM00CO2FNhCueQPwfsI2f2Ik00au5prM7EbDmzxYoZa+Iehgef8baCohdzw/
         TjJA==
X-Forwarded-Encrypted: i=1; AL+hErEtaouJDdPlfDukl410xP6w1xWzpitk5vy18Gv+2jhc/bardYl8O32LZ7/79E3bnJmouQ78lNSRvO37syc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tzxRRL4kWgXMLlIyLyMQJfAP1uJdwFzNvGoioci74/jqtoJ2r
	uPlxQi5SjEeTaKMXAO+ONbDjtHzh3jgXgGZYdeYcEptve3itw2wa10Tb2aHKExN9WxU09Oz1rR1
	R5dwN1dxp8fEFk1jTZLRh8g1FI1MWxOikoQ34Kv9KcWDaj9v3NJMo0Tyyth73Y5lYDUDEGrOxp6
	dCxDKLy0mYt34w/oLsaYLFC+90Ny7cSwWHwMrE4BeV
X-Gm-Gg: AZFdTZfH5hqkp8puYd+D+5fEJscuA+5hYUdnuZVfXzRGIVA8KUh9BLTO+whehnaecXQ
	l+A0jKOgCzG5EJOBdvV4rBzj3/7ykADkBBjw7DNJHN4Uu7CG0XnknV57rO2qdMfBRe4p/eyFOaP
	vHfhHMQf+rcl5E8iZMbR3VEOgNjtkZI94iBvPl6OfFlB+JVBrh3sj2j1wpD9SyShu7T0DfUGlL7
	6yL9apUL5kibFVtHI35vEne4ASzASLVmu879YyP3I9tPQ==
X-Received: by 2002:a05:690c:4d4a:b0:8b3:ba8c:2e77 with SMTP id 00721157ae682-8b52047e4a7mr115597557b3.33.1796061840903;
        Mon, 30 Nov 2026 10:04:00 -0800 (PST)
X-Received: by 2002:a05:690c:4d4a:b0:8b3:ba8c:2e77 with SMTP id
 00721157ae682-8b52047e4a7mr115597017b3.33.1796061840297; Mon, 30 Nov 2026
 10:04:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org> <20261130-work-xattr-at_fdcwd-misc-v1-2-ab8a1727f992@kernel.org>
In-Reply-To: <20261130-work-xattr-at_fdcwd-misc-v1-2-ab8a1727f992@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 30 Nov 2026 19:03:49 +0100
X-Gm-Features: Aa3M54oqcZCkEmkg7mnBSakBwc1ESs0jdBqFu0wi52UgbERHki1iizdVd3lMgus
Message-ID: <CAHc6FU5hc5h=zZd=2=0x_5_MX4s1Lb3cTis7MuMnuR0XKA_PaQ@mail.gmail.com>
Subject: Re: [PATCH 2/4] xattr: let listxattrat() and removexattrat() handle AT_FDCWD
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 16:52, Christian Brauner <brauner@kernel.org> wrote:
> Commit f520bed25d17 ("fs/xattr: Fix handling of AT_FDCWD in
> setxattrat(2) and getxattrat(2)") made setxattrat() and getxattrat()
> operate on the current working directory when called with AT_FDCWD, an
> empty path and AT_EMPTY_PATH, the same way fstatat() does. listxattrat()
> and removexattrat() didn't get the same fix and still fail with EBADF.
> Do what setxattrat() and getxattrat() do.
>
> Fixes: 6140be90ec70 ("fs/xattr: add *at family syscalls")
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

> ---
>  fs/xattr.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/fs/xattr.c b/fs/xattr.c
> index 8e7cceeb0d23c..0c59dfcbe6958 100644
> --- a/fs/xattr.c
> +++ b/fs/xattr.c
> @@ -1026,7 +1026,7 @@ static ssize_t path_listxattrat(int dfd, const char __user *pathname,
>                 return -EINVAL;
>
>         CLASS(filename_maybe_null, filename)(pathname, at_flags);
> -       if (!filename) {
> +       if (!filename && dfd >= 0) {
>                 CLASS(fd, f)(dfd);
>                 if (fd_empty(f))
>                         return -EBADF;
> @@ -1127,7 +1127,7 @@ static int path_removexattrat(int dfd, const char __user *pathname,
>                 return error;
>
>         CLASS(filename_maybe_null, filename)(pathname, at_flags);
> -       if (!filename) {
> +       if (!filename && dfd >= 0) {
>                 CLASS(fd, f)(dfd);
>                 if (fd_empty(f))
>                         return -EBADF;
>
> --
> 2.53.0
>
