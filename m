Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796125024;
	b=tLr8/yzXtk/fWtOIlvaMSyrfLdJT1S1t0Vg9glnhFkx823mxdn0TRSgRYYyKL7UjFRWf
	 SewhHZMxOvU7xh578h5qiN3fG5XjgCQ10FkzR00YJf6qCSGbWZxZFRe4MD/VB9BzUUmKR
	 q7L0caE/GMjbzQuQ+ScPXCiGnVtFhKAs1cNftLfERNnfzpUwznJKRmqdbFIOd6xM0/bm7
	 cwkKxzRsP8m6Y2BhL7ro9OSlSHvyWB1Pis4rrY+KlZdSxk2wY7gPwPN+lHmiIXEdvzYiE
	 vkHD6y0rS+HbTj59/rbfKxjnDacPy1NmRGdYrXlPupXiyZfTLYjcWURVUswWwz8SZPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125024;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
	b=iHAFyTTskCESeTfzImD0C9G0EcptUC+c30vTduwgEadUGi8rHWFEW6aTlS2BfqJlunCg
	 +ZtkhLX4G9if9/XPPAwiWrpm8zNVb8AQy9RSKV1TPC1b/rl9pyi+02l4tgTpLScY2atBf
	 O26/7YDptVDTkzU3g4+yHYtPhOqkUV5RbM8rODk/UBH7dpwo3bKDiPvfJVvoxP0Vc9yzZ
	 RgNxhcxMVeXAaFfHyVVBh1Bg/cgH9CP9Zfnea7dsVD4k/LlOQMajNMbWst8U+YOpriLfp
	 8QXf4kxx/KtnmWG+2/RuCdRmnfz3AK3SioumPzoYlBLVYJdu/P8PeFxSanJckScq91w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d9LVWUx3;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XAg7SHiv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C368606A69B
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C368606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d9LVWUx3;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XAg7SHiv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796125022;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
	b=d9LVWUx3QAHpZYyD3cauZk6G8x4BQBbubPL8d4eOIEh+NnsyGXkqrnx3lPIN8Hveg0Cm1T
	y9/9K5PvGvVq4xqMA7u7SB2oHrzH5Np6SOZ285EEJdfjgAdvr2d2CTbnQSHwjzC4FO/hMT
	Y+RXo2qQF7Kuo/UWSdqAde29yg9Tb8M=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-656-Usupx8JfNUqYH6Qkp8_ItA-1; Tue, 1 Dec 2026 11:37:00 +0000
X-MC-Unique: Usupx8JfNUqYH6Qkp8_ItA-1
X-Mimecast-MFC-AGG-ID: Usupx8JfNUqYH6Qkp8_ItA_1796125020
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4d09fefd7so103860927b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:37:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796125020; cv=none;
        d=google.com; s=arc-20260327;
        b=pYyCwi8lBkl3GDS/ObPKsFTD66PuKuzXemHqh5NOpcFabG9O5MgUcejmXC6GiGZ6fs
         Dw+sJaLaQongzayfAaUtsClRIkVUK6rRsxCSaZAQTpd8wuhX66DE1WJ7jS/Pi8EfTUE8
         bXEA+88hdm5fYJy6gmkN1lfcLFKWVQ6Or/BBjxHI93LtBEX4Iu4KxZlWxQ70DjjvPu8J
         qqGryoTEjxJWxEJT5ZHnFS6cdGhdgrtRHSE8q8Yj7LUIYS3Qz/mDfXoofik5qMW5ezZN
         Uhc8azAfvReJcSKdnqml80jfxbNgZpREDlulrGseEeXi9CIc0CoUaxvyV+cwxtk08VSS
         1jnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
        fh=j6XzPgmwVCRW7LIwQ2rR+D0EIUSPi+g47HKe9CG/ROY=;
        b=TXWgpsucHOuMLkqts7wzcN3DIq6ILO6jQOJ9kqxTH84YJ+bFt0J3eS28kVJQJDBPOf
         ODZXoYxWqDlFCStY0AehZAnYwU19g6SRYYh2b/lNZERcWCKeQxFe0pBJ8GVLnKVXfNi1
         C/pEKYTRsm5tYnYbtr4EZDqtzoLQEHPTQlRRI/U+AmB+2iJuSU9AOMEICB3zMrMR/Nx1
         4SzGw1oF6eWk1pMkvlYNoNChi+Uher7pi0uYqQVKB9Z0GWuzpjBlvnCfEUh0JsU8ICVA
         U9p++8OfCevdFYtFl4jsVoXYXmO9HXYlojPmJ1T3i8H7E1fIPITDdsISOlPi+UStwNGP
         CTMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796125020; x=1796729820; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
        b=XAg7SHivFk9fRLrsTP/wDAPurswXUkau6mi/PvPkIyfPE+vz+Oda0y3mJAZV7aLf4y
         qXP4OZSX7YLoP54MkAsHdFPtWfgrbmZMQffZU8vsia8+nJUVI084lPxDW05dPFIJ6b9X
         AB5v5+/264OzoFYU4amo9bybXjKH4iaOe15U0GLWX0xM+xwcolVIyVRe8QgsFzMlAjzG
         Z3p8KKS4sZ39K72YjVe+9GPbgCLMLEZqEKym1RV0QUKQUbor5MtF7ZJkV7MtyYUM4Rt6
         16vibm0rXugz6Vn0La+HrPM6HdCh94ZPtN6u5qnx0xi42O3E30OMuY5jX2wqzQ1kADmj
         s9dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125020; x=1796729820;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
        b=RfNNGKNo3nVKIccQEIzfh8z4ReoJ4Q/ccmb2cH/Q9N6f2Ahcooz1m4fsb/JDYhHjeH
         CfoMLTHRyk2aJ+NdbMCz/dZb90qD97oSNFf3qzjDNcrvMxS6o9HagCI2aXwwrBlze6Pp
         IhkJy0QXjElaiuYnsmYdKDEcw6NLqK71+OEBOnUT4DxsL87Ftoq9TvvD8IirwMFBOU7F
         +LWS9yngKvnL5EkDvbkDtrhEyZoOfiDqsWPhIC3bNy+Su7zHkdPLzuzbvvL9NW71ukIH
         S0EZ7p0RHKgcc/T6M0/OE5nLWSVkCK8j6G/Mr3tVZmbXC5X4Ls1EnNo+P9AtUohiEiQh
         Z3tw==
X-Forwarded-Encrypted: i=1; AL+hErH8AIAoT9Zk1zSdVqvpZqhFDZWkNPJNykhW8lU1QXhZoOv4nz8Y+7dvavPPWuBsnxz/5hgdbzMmT4YlNvA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z06+kUikHWkNHcBfvnijHeMHL/nsx3Es6bLOSjKJtFgDgixlL
	AliPDaPOsfMMBL5gzl226NWOGwMI+mmWe/RU/y3M2XpM8tuaoARCYUuLJOgrhtYBvqn6Xfal8Oa
	v9gNnUl+hPoHE3clf56JrxNt9y6SEpGRxx/q08YWHnClAVZZkHnBWZaTQPLXYxWsbGCwXqGYVKQ
	z3S2MeDitNk2u76AT0u53RX/hlPzjsH6Dq83fuhs7g
X-Gm-Gg: AZFdTZd9srN/Jen7vqtSuh4C6JWx6V9BI0UBxnU5watOuECt493ybDrMkaNmvJ2vtHe
	mxjevNJIsSpDJ+aSBGyZnOFpCRYuta9pea9q3RAB+59Zdgh8Mp1+5IazwXnhVqlVJX6Bs9PpmT3
	n9ia40/71SaCX99HUFhsElV0S0Y+vHa6ADR7qfXRN9CO+63A7OmzmAFXwaL6+alVsn3ELLqDn/a
	qXjPtb6DgI9gO1yfYtNbQonjvig4Z+RWy3KQndA0m00wg==
X-Received: by 2002:a05:690c:9a0e:b0:8b5:106d:b5b9 with SMTP id 00721157ae682-8b5205106b3mr165343657b3.59.1796125020082;
        Tue, 01 Dec 2026 03:37:00 -0800 (PST)
X-Received: by 2002:a05:690c:9a0e:b0:8b5:106d:b5b9 with SMTP id
 00721157ae682-8b5205106b3mr165343587b3.59.1796125019646; Tue, 01 Dec 2026
 03:36:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201064639.811114-1-huangsj@hygon.cn> <20261201064639.811114-3-huangsj@hygon.cn>
 <aw6GYtXXhsLm3Eox@infradead.org>
In-Reply-To: <aw6GYtXXhsLm3Eox@infradead.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Tue, 1 Dec 2026 12:36:48 +0100
X-Gm-Features: Aa3M54olaBzwcv7WV12CLXW3BK83yvgjO1kGM9YUYdNdRlDBztNhulPAVFS-Acc
Message-ID: <CAHc6FU5L5oc7gnsDZb-TwMDYhg1Ha9Oi5qUyB_0hCtSbFGz5Dg@mail.gmail.com>
Subject: Re: [PATCH v5 02/10] vfs: add for_each_inode()
To: Christoph Hellwig <hch@infradead.org>
Cc: Huang Shijie <huangsj@hygon.cn>, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	jack@suse.cz, axboe@kernel.dk, gnoack@google.com, paul@paul-moore.com, 
	jmorris@namei.org, serge@hallyn.com, legion@kernel.org, aleksa@amutable.com, 
	libaokun@linux.alibaba.com, ebiggers@kernel.org, djwong@kernel.org, 
	sandeen@redhat.com, zhongyuan@hygon.cn, fangbaoshun@hygon.cn, 
	yingzhiwei@hygon.cn, wujianyong@hygon.cn, shijie8@gmail.com, 
	wangfengyu@hygon.cn, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	gfs2@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 09:39, Christoph Hellwig <hch@infradead.org> wrote:
> On Tue, Dec 01, 2026 at 02:46:31PM +0800, Huang Shijie wrote:
> > Walking sb->s_inodes requires taking s_inode_list_lock, grabbing a
> > reference on the next inode, dropping the lock and then working on the
> > inode.  That sequence is open coded in several places, each with its own
> > subtleties around the inode state checks and the reference count.
> >
> > Add a caller-owned cursor wrapped in a cleanup class, so that the
> > iterator goes out of scope as soon as the loop ends:
> >
> >       for_each_inode(inode, sb) {
> >               /* inode is referenced and unlocked here */
> >       }
>
> I know you've gotten contrary feedback, but all this CLASS and macro
> magic is a complete nightmare.  Compared to a simple interface like
> writeback_iter() this adds tons of gluecode that makes the code really
> hard to understand, even more so when in backtraces after a crash.

The problem is that in some of those loops, we need a custom
precondition checked while the inode is locked. In the
for_each_inode() implementation from this posting, that precondition
is macro expanded. In a writeback_iter() type approach, that
precondition needs to go into a callback, and that is a really, really
bad idea we should rather avoid. A "simple" writeback_iter() interface
simply doesn't work here.

On top of that, we still have evict_inodes() with a
for_each_inode_locked() type loop with an additional precondition that
is checked before the inode is locked, and hook_sb_delete() with a
for_each_inode() type loop with the same kind of precondition. We
could leave those as they are, or we could complicate the iterator
infrastructure to make it fit those cases as well.

> All for the tiny "benefit" of allowing a break or goto out of the loop,
> which isn't even needed in the usual patterns.

I agree that the cleanup class isn't that important here. It could be
taken out again, but that wouldn't actually improve anything; you
would remain just as unhappy with the rest.

So what's the conclusion: that we don't really want to change things
at all? Or that we want to change things towards a filesystem specific
iterator construct as a first step towards eliminating the inodes
list?

Thanks,
Andreas
