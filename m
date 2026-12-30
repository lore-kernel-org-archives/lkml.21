Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666599;
	b=ftrS1zJyBfKvD4UsNt3RjNvotqywaEB/V0mtV5tLXtOiniwP7dP//r5nN9a0Wp4ooNCK
	 i9zsTIjXVZdL88aBTSQNVJjGvK+Q3iBYGev0MC4mU/r5UNAUsmIn4lBZkd3UVpywPUKRA
	 Us54oYFdGH5aq7+pzg3Y3luPnwewr291vdbSvIGDkZOzFNoO6rD7ei+alm84yYoDaWIjf
	 UfXyrH1bbUS2elK6MsmBEv0ilr58SARCsRdS9lcgTSPJw53r/JM0gzQixb6JH10KglufE
	 W0eS5bBGVf4d3Su3QPd1ih1B0ndIT9rOjI+kCfRNHXxMQF/nH4CnM1GKUvq54k02vJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666599;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
	b=g/99RW0ZDR9TDgY38AFUznr5xGdXhiG1IX10gOehNSmwx1Jsy9n5pxh1evStHR+X5lDw
	 ZdJimv6GoA6+Iqv/1Cfz6n3veb5I4y5lxbjczmNyzLtcwmcmAs6TmuZtmBn7CZLY8MHmn
	 ya2GSad+e4euM8u3FoXNFYvAu4yJ7Hb9BJfWvlEFjoBO5XOaLR2QZRqLChvJ7cqyFeqil
	 unfN6aNFjFZIQok8grv6LbGnmSnlVUvOPkZaOF64R4xMmufptmDUcZiD4zYSrWbY+NK/K
	 AF1/CBcULfHkw8AXF9YnUTTUHIg+6rv2giQ3o5ztL5gO4585wURD4EN80eGu0tT5xWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MbqTHmpN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q4qpPSHi;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13150606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13150606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MbqTHmpN;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q4qpPSHi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798666592;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
	b=MbqTHmpN+NCIfQ5/SHzhjqOxQ1KtUmtcn3bBzoiFkorpi7zum3trrs7JtgYnABBWqDk6Rj
	15r3reHvnOwPSSzOojFPHTE3QPpnj7mRE+1VIIH3APUFOiTHl0GDBuWqiD8oe3tCwvVwlq
	2nFIwptiz2scQqIxJN5Umdq+Xf387kE=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-495-3S3vazBqPYyobLvYn0HDSw-1; Wed, 30 Dec 2026 21:36:30 +0000
X-MC-Unique: 3S3vazBqPYyobLvYn0HDSw-1
X-Mimecast-MFC-AGG-ID: 3S3vazBqPYyobLvYn0HDSw_1798666590
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so99542365e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798666589; x=1799271389; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
        b=q4qpPSHigbh9wxUeP3X4KHjIxkaiTuEmx85VM+xr+bzf1WRx9zhT3D0k0juFrnCgJp
         8/Rvu3qdF4sXVCoa4H9CdjwchPaWKqcwUcrliD8G4N1K+2Q0bf7tpDvc30IY2beGL/aF
         RCk1itPvCXGls29ew9Bb368KHEmtLOABXbsTt2xFmH4zDOCcH7ZPqmwXUfr40hLWV8yM
         3zOskzAxUGqOy78waSR6n+NWdTvh8qRbcKqf8hVLqNgbBOoCqkywgeJKs6dBsnFIs08i
         Rn5BtXd7QdCnA+qRa4/ELCGJlka0fugVeXe+1GeKYjf3SgpPV+ClX/Goelv8rqphhXev
         Ynjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666589; x=1799271389;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
        b=zdTlA25Yi35MvsTJOfgv0ZiGUJhSRtsdXz022E1m2YO4DWr095XDy3k5/s2PdXwPAp
         1UXjCL7deCRL367w4IeMntoR2n3okIx84K/W5gUNK89bde6P6FUZ6t4vmuO0hoKuIzSu
         VCPUHffIdF3oexucUR2BrH+kdpaXebjGJBFcViI51hPCL8AI/LYKFO8WFChSxxq6uto5
         lbRSBB2TIu1kinpZ1WKsY3Tx2CljjigLhrHPopJIbQyb0hgUjGvL8oinroyVkad7CEvE
         6gFmk0diswrOgBVGnFaA2zfGf7zZNKR4KYSBbxnbBNO09Dskf+lDxavQcSv3WJq+i9CQ
         gzmg==
X-Forwarded-Encrypted: i=1; AL+hErHP/tYfkNk6SQ281sQBY1ObVYmu9Yo7jUrjxUQiZ9Uu7EU8wHuXuR2feHVbrGfMT9Rx25bsS7TAPuEsvR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeu5lNleU3U2lWteeXP9Jd0Yow2WfJ4gwgzF88lI+9ROhrbJYB
	MvxIseGhD2NqVuZqYWEnHBRxm7jLb5SYOnyhcTPUWsnGspH6PE0SQZxmd1kI/hnj5sxtpVxZktt
	l14LtmDy+A3E8IfDOBQovBdU33sv7fVGc3Al3tZ53S4caPRiW/Qw4196pv9qmSq/lxg==
X-Gm-Gg: AZFdTZePvBSqi6wvHJ671ZDG+cA22iq9gv9AiwGLItGolX2TEpqF1KkB8T9oJLC2Uea
	LB2psBn7qUhbprn4YuDUuqV4fjakZDN0BKJAnzrdY8YknIlhM2H4VlKVr2gWcsPU9WUhPYkcJ1C
	1RtTPcqSxogxR3LZkfJ8mb5dl07VIqcenKJlproUJAhkm4jCA5KC/lxJLdFnZnPI29v6ztaIPun
	hfR/IsZ1HK+rby2U5kSKhUXEadylNPthNWlL4RNl13b2J5CcG58s8kvdxpFp/kNteW8AAcoJL4l
	fkeIp8iB73f39rIZolGsYt3SOTKMY7ya1XQSZ9ccfI4wFUg7RWf5fCkUNGmu7sZzMCPSBWUH4th
	JGP2Ox3qVlQUg5252AaZKjD00Hd77Z7rJsgiypwMrCUvfF1Iq6+oF
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr429429615e9.6.1798666589477;
        Wed, 30 Dec 2026 13:36:29 -0800 (PST)
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr429429385e9.6.1798666588933;
        Wed, 30 Dec 2026 13:36:28 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm957541075e9.13.2026.12.30.13.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:36:28 -0800 (PST)
Date: Wed, 30 Dec 2026 16:36:22 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: Re: [GIT PULL] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230163419-mutt-send-email-mst@kernel.org>
References: <20261230094131-mutt-send-email-mst@kernel.org>
 <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>

On Wed, Dec 30, 2026 at 10:09:00AM -0800, Linus Torvalds wrote:
> On Wed, 30 Dec 2026 at 06:41, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > We now correctly account the vhost kernel memory allocations to memcg,
> > which is the right thing to do, but of course there's always a
> > small risk of some misconfigured userspace somewhere breaking.
> 
> So this merge window I've been doing LLM checks of all the pull
> requests (ok, so some of them admittedly got more checking than
> others, but they all got "some" checking).
> 
> And that check actually says that this
> 
> > Tao Cui (1):
> >       vhost: account the per-device kernel allocations to memcg
> 
> is misleading or incorrect.
> 
> The commit changes drivers/vhost/{scsi,vdpa}.c but the message talks
> about vhost-net and vhost-vsock too.
> 
> Following the message-id in that commit, the original patch actually
> *did* change those other cases, but this commit only does scsi/vdpa.
> 
> I've merged this locally, but I'll hold off on pushing it out for a
> while in case you have a quick fix if it was a mistake.
> 
>                   Linus

Thanks for pointing this out, Linus.  Ugh. Somehow I dropped part of
that commit.  Question is what to do. I feel it's trivial enough to just
fix it up and re-apply, so this is what I did.

Pull v2 sent.


-- 
MST
