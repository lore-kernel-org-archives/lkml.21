Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061794;
	b=XLuur9yp6YK5oHgrH+xKTZ67p5wXLLecMAp6kCayQjrdOrBRr8tQpIqCCdztTXDd80Xw
	 UAsCO8M4qCaH98pIupCIti1AY7JilgMKdDQ7kc6Dod97dtlRHSu97Cn7g5KNtAsMYvujm
	 JBSyv8tXBuPvVJLWRbrYnvKBFm3QMtRaRP6ERul57IsLGDLxizE8/Z2ho4v8I8bcI/Wp7
	 cbeNZe5NZwR7OV7DW1p5mGYkbOvq4gvs5xWK0bT2JN1I3GLY24OoTZ0QHSde8Y70q2/sD
	 OHTER3+KdB8GjOkFHP0MN0XMhVItRvvEGmCIDVxyoDTLB313dw80+OJe+O+MuB1lT7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061794;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=VtSkid6ElRvtxszII0ggWVMGsaL7W1uiFcIRf6mjUzs=;
	b=vPLcLL1KEWC7CEgl48KEVUDJtSftCTGQFnsO5PtPtSOQ70U+O+XCWElr/2afRhtIoXZm
	 J4fR/iPnX6mZCcntk01pz18gtorvqdTAw/Gkp6hcFntVIeMDexJ6AlsDdmFxdtPoS+PvE
	 omUv8boOepLzrOaH85eShsNzERf7gr2ipxAxo2R1UvqwknLechSb3NhRfEMp2eR3calRJ
	 /DhOhhtnt1fRyq9JgjkPOSycLf2ZX/3Je0ucV0eWGTUIEbc1Q3FrvkmH+oC7Mp4yuIj4m
	 ttCdKZxBuMTLiwS2No3nqWufQK1qTdQdmwOvSv9F+cIXK53yGK/QqC4xK1QSSwx0wyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TDkC4+oi;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fgI5+biF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9B4606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9B4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TDkC4+oi;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fgI5+biF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796061793;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VtSkid6ElRvtxszII0ggWVMGsaL7W1uiFcIRf6mjUzs=;
	b=TDkC4+oiZwugBQCWGThIj49iMNSlrtlTNlTz6bzOA0chfvsAtonEF69kr84/a6MxMxTJdn
	rpLTzwG7wPgXLk8PU9NNqSH5LTsemvpJ8yMiyceOmoR+yVXZhawGSQsyyn17Jd3jLS8Tyf
	sP6rUrF3oaZ/N0UGYYtR10De2HWARQY=
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-659-sFyyBe1eM56E2pnvvjPY9w-1; Mon, 30 Nov 2026 18:03:11 +0000
X-MC-Unique: sFyyBe1eM56E2pnvvjPY9w-1
X-Mimecast-MFC-AGG-ID: sFyyBe1eM56E2pnvvjPY9w_1796061791
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4bb8bf464so163413197b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:03:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061791; cv=none;
        d=google.com; s=arc-20260327;
        b=RnyZrD7fKQYgp6SZkHn5a0Audp0dfXBxFKOn/cSTA8V+wTyc2OlVn60wiConSjykVY
         CrwCX823HImcMQ9RkUZ9e7NNXflmFekcHKXFgI323zbVV3BX1dCg2VJ48y6OBBiseF8r
         TWcacFaXEpSLW4LNeLAJdHJGIX/CUU0G1MNgralJoAjp73p40TYe+7TGTBoo0scX4xBF
         Bfq4+rF3xYyT1Hz73OtbkP21hwo7FzffNMU3n+sccjiTFFb4KDSUO4CMAu6Ac28JnHEz
         kEBeIVp7hq1t6my2AlIGJVUdQNk9fjxjYSwNs5HMa8560Ka/ChdTFZUIyxrUSjGR44/Z
         3lrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VtSkid6ElRvtxszII0ggWVMGsaL7W1uiFcIRf6mjUzs=;
        fh=E/E/teKj2TiB7aNTLivDRefGcTYODQlizJunUg39Gmw=;
        b=RNbhAqh/fp43TBdev7JbJPpnd/GSF5vFSRxvqmFiOMwWtg5TzDQ/Y0jwqMmP9cQyw6
         cV5fqlLwkX15btPPerIzmVtMah0QyhII8DRi7cw6+vcxSbKnnbGZkLH6EKrRc9uK8KAX
         4ZVF2pAUGJRQxojek88euOFz0mqS+knlDJBwtE6pMboxOe01mo+ry6a/qvVMeI2OvgJR
         69D8B0kIWKY+7GDEcIN+aQgDFzFM2MZBUw/oTqSD5gd/fPhopOufPe61PQfKOxXir2hs
         MceQS4nZacE70GWtO56L7UrpIFj0494c5CwizeD2RdefgsBVOqEvNvr3J6Laixxu3Hoo
         CetQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796061791; x=1796666591; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VtSkid6ElRvtxszII0ggWVMGsaL7W1uiFcIRf6mjUzs=;
        b=fgI5+biFMbO6uV4QNr2harr/9CvHn/opp+gT7GF+Uf1OT3u8eL6ojJKMSf0KFuPCWt
         ppLBoCFwvspSZgyz1URKGIZPKVo3d2/PJWjgYlN+SSBH01UaBv6jXrwRnkVCLoWarTup
         LqWn929NryPIhrxZMG0Q95zsxumT7oSWtQPuNT8V2rYCwIiuOO5UOiibA81aDZeroqVO
         1Ikc5lYuxHEPIwA/UsOPc1InUUG26hwrc3L3VFU/k++XwmJ4ersk6/xEVpnBwS8YirII
         0DpcN0i2F9IY5EYI1PuAOvzo5/mPk/KQO0vXn8b35WdgFqwfZxPNtg2RgGakWS3+YRWX
         0Ppg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061791; x=1796666591;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VtSkid6ElRvtxszII0ggWVMGsaL7W1uiFcIRf6mjUzs=;
        b=26QFsHsnZv3fbxBNVTWzP7Ogd376EFk/iiqqdznmNOrGIFDEzLH6D7OIOOSK7ijvkf
         fQLGoGW38IjmEC+NQV+g65R5llc2Dj6nk/FPz9G3N37RXZtXSjsNbfeXMqlEf5ZL76ya
         s8YQ4DZirk8MpsM/KlcqmfEOUiL7K4vgbyRamQQ3oWEtdLoPK5nWGua0MKk+j9oICzPP
         tqe9UZ3fr6c26dn8rYWQGHt+WmF2KgcfTPrgOcYKemeeD7cjCTys9tC/szHngiLzgL7E
         o/qO6YGGN0rD48vphrRGH0N3WbhJrjD3hmubx7KjWnR2F30noOifBoDc8KAhW6koX7qK
         p2ZA==
X-Forwarded-Encrypted: i=1; AL+hErEtgkOCtQF8nVXhnIuYPVOPhW6CgJ1obw4RairZTrH71uYuR9yGnWk/8PZ4uchQDvFFL2S5SscKW3aO66o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8blbRxwkvSzn/NKRea5dwl9xOjmJDP0Tf/EXmZYxFfwtT4M1or
	8RtG5YGg0DfsrnKXCM9ZlUF8wC2YmI/S7aPpDI7Mf06yblJp3AM2XSLbsSgLaUAvRANE6m6/vur
	FWc8SWRPqxdr3N48hJeRgr5UcKGGp2nFgZ4o7ta+104wnvjG4o1wTtrZsdDAKbgRvchsMDmLcl3
	wgJE61vvSWb3JfnLDNJbfXeEWYfiASPdtVzR1Tjuni
X-Gm-Gg: AZFdTZf1TmBroL2LbmXtNHmwr9vDK+yrHLeUJLiZjTo3ygcPlfaVO/A/0mhY4J2lApj
	t3+BFu2HKTPpN2MXXMlyqEoPl2Nz3CZ15FbbeQ7hRIbQbamPeEkriEDdMNrvhVBEv/961PQkes5
	VdI5Wdf7xbAAimO9idrw4GvQn4rmOJ2pLszanzHEE09xH7KdRyvIzeBj2yf8iejO9MEATPztvOE
	Zk3nJgfdc3pIc1RBNXfStkjM7H3MhE4l7ECXIyz/j70nw==
X-Received: by 2002:a05:690c:6e8e:b0:8b4:e9d0:71ed with SMTP id 00721157ae682-8b520506d2bmr118477377b3.60.1796061790553;
        Mon, 30 Nov 2026 10:03:10 -0800 (PST)
X-Received: by 2002:a05:690c:6e8e:b0:8b4:e9d0:71ed with SMTP id
 00721157ae682-8b520506d2bmr118476717b3.60.1796061789850; Mon, 30 Nov 2026
 10:03:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org> <20261130-work-xattr-at_fdcwd-misc-v1-1-ab8a1727f992@kernel.org>
In-Reply-To: <20261130-work-xattr-at_fdcwd-misc-v1-1-ab8a1727f992@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 30 Nov 2026 19:02:58 +0100
X-Gm-Features: Aa3M54qBwD0VA7x001OjXWR0jL0cU4fAoyeknvXfuc2NQy1_UF8zKSbhJfPAXT4
Message-ID: <CAHc6FU6xwRYUgzojM+t0CENkwSU7n1MgVnutxuQnHLzj_Jn4iw@mail.gmail.com>
Subject: Re: [PATCH 1/4] xattr: don't route f*xattr() through the *xattrat() helpers
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 16:52, Christian Brauner <brauner@kernel.org> wrote:
> Commit 6140be90ec70 ("fs/xattr: add *at family syscalls") turned the
> f*xattr() system calls into *xattrat() calls with a NULL path and
> AT_EMPTY_PATH. Commit f520bed25d17 ("fs/xattr: Fix handling of AT_FDCWD
> in setxattrat(2) and getxattrat(2)") then made the helpers resolve
> AT_FDCWD with an empty path to the current working directory. So
> fsetxattr(AT_FDCWD, ...) and fgetxattr(AT_FDCWD, ...) now operate on
> the current working directory instead of failing with EBADF.
>
> Do what fchmod() and fchown() do and let the f*xattr() system calls
> resolve the file descriptor themselves. They never need a path lookup
> and the *xattrat() helpers are left to the path based system calls.
>
> Fixes: f520bed25d17 ("fs/xattr: Fix handling of AT_FDCWD in setxattrat(2) and getxattrat(2)")
> Cc: stable@vger.kernel.org # v6.15+
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Reviewd-by: Andreas Gruenbacher <agruenba@redhat.com>

> ---
>  fs/xattr.c | 61 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++-----
>  1 file changed, 56 insertions(+), 5 deletions(-)
>
> diff --git a/fs/xattr.c b/fs/xattr.c
> index 0705801a62cc5..8e7cceeb0d23c 100644
> --- a/fs/xattr.c
> +++ b/fs/xattr.c
> @@ -779,8 +779,27 @@ SYSCALL_DEFINE5(lsetxattr, const char __user *, pathname,
>  SYSCALL_DEFINE5(fsetxattr, int, fd, const char __user *, name,
>                 const void __user *,value, size_t, size, int, flags)
>  {
> -       return path_setxattrat(fd, NULL, AT_EMPTY_PATH, name,
> -                              value, size, flags);
> +       struct xattr_name kname;
> +       struct kernel_xattr_ctx ctx = {
> +               .cvalue = value,
> +               .kvalue = NULL,
> +               .size   = size,
> +               .kname  = &kname,
> +               .flags  = flags,
> +       };
> +       int error;
> +
> +       CLASS(fd, f)(fd);
> +       if (fd_empty(f))
> +               return -EBADF;
> +
> +       error = setxattr_copy(name, &ctx);
> +       if (error)
> +               return error;
> +
> +       error = file_setxattr(fd_file(f), &ctx);
> +       kvfree(ctx.kvalue);
> +       return error;
>  }
>
>  /*
> @@ -918,7 +937,24 @@ SYSCALL_DEFINE4(lgetxattr, const char __user *, pathname,
>  SYSCALL_DEFINE4(fgetxattr, int, fd, const char __user *, name,
>                 void __user *, value, size_t, size)
>  {
> -       return path_getxattrat(fd, NULL, AT_EMPTY_PATH, name, value, size);
> +       struct xattr_name kname;
> +       struct kernel_xattr_ctx ctx = {
> +               .value    = value,
> +               .size     = size,
> +               .kname    = &kname,
> +               .flags    = 0,
> +       };
> +       ssize_t error;
> +
> +       CLASS(fd, f)(fd);
> +       if (fd_empty(f))
> +               return -EBADF;
> +
> +       error = import_xattr_name(&kname, name);
> +       if (error)
> +               return error;
> +
> +       return file_getxattr(fd_file(f), &ctx);
>  }
>
>  /*
> @@ -1022,7 +1058,11 @@ SYSCALL_DEFINE3(llistxattr, const char __user *, pathname, char __user *, list,
>
>  SYSCALL_DEFINE3(flistxattr, int, fd, char __user *, list, size_t, size)
>  {
> -       return path_listxattrat(fd, NULL, AT_EMPTY_PATH, list, size);
> +       CLASS(fd, f)(fd);
> +       if (fd_empty(f))
> +               return -EBADF;
> +
> +       return file_listxattr(fd_file(f), list, size);
>  }
>
>  /*
> @@ -1117,7 +1157,18 @@ SYSCALL_DEFINE2(lremovexattr, const char __user *, pathname,
>
>  SYSCALL_DEFINE2(fremovexattr, int, fd, const char __user *, name)
>  {
> -       return path_removexattrat(fd, NULL, AT_EMPTY_PATH, name);
> +       struct xattr_name kname;
> +       int error;
> +
> +       CLASS(fd, f)(fd);
> +       if (fd_empty(f))
> +               return -EBADF;
> +
> +       error = import_xattr_name(&kname, name);
> +       if (error)
> +               return error;
> +
> +       return file_removexattr(fd_file(f), &kname);
>  }
>
>  int xattr_list_one(char **buffer, ssize_t *remaining_size, const char *name)
>
> --
> 2.53.0
>
