Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665963;
	b=n1KziLu1bY4zZEbtbSk9YDjw3QJCXOU3y7NdIrPK/1dtYqfWKeO8WINd7wpLmdu52+o7
	 3zwP6QbjEvjPF/VLX3GRaUUyzTLjPPb2rv/eFwPvXtWMgC+pPAM5gY/iXk5SOwXu1hjAF
	 PKJ8mzSUpz9yT+A3eNfsll5ne+pKoA4ZvI1oiFjzDK1EAKucQ78UF77QMfl+G9ueAPmeq
	 5U9SXAw7QtCYam0C+qxYVcyrx/qiQzxBFWb5NZQKCKTSvHU2mWlv6ztoPxfu6/yFNfYKL
	 bzKU9dqLNwQ6c95uiomCp16uZGVjdnNgNSf7ufap6AFD8a3z/IyAbxmYLa/d+Zx5qKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665963;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
	b=GkDtoEeU8bv7vuE7mVeCE3c3ojxLRU/DuAccybnZE0km+linA0Iu66MLSkfe2WJLZqi0
	 DXUW2ymNOY2/88KRwUbqxGNiv39b93EEvBguA1txBcWOqCmKiAxMt6EgdBxKxE3UNYhFw
	 fcEf/AfOm8flsmsR8N8+P89ZxCnvAWJL+wvHUSVCOfmnmTSbR0lnB+NSEI3Qfy+4wrgsW
	 0g3magwYbdpmsbrxei4TuGQCDI4B5+WOW4gIzc44Q0L5sTMHtrzvZ4sSWPpkXufK8dqQM
	 TcvwS4it8i9oi82fgFdWBWdkPqLqf+Xn/TO2GOKDSnBo+iV80hNtaXSmUL4dFiv0YaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MvFrTLPJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dZ5QmMI0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E836606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E836606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MvFrTLPJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dZ5QmMI0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798665962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
	b=MvFrTLPJtAu6JfMacDWM1DwALLbXYg+OyXG3yUHpesdHXHVS8vgD7DUgLsnV0ek6FzMOf5
	WEtus4/GeYDvAs4TeMHMh6Na2A2ENQgZu6KROISwgOnSs/5cQXvNhOgvLxt1REttcx6kxy
	RDyxevIo2cBTlc7jKJStwrdUeJQAczk=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-523-u81wEqYXNP-KQsSn48AfNg-1; Wed, 30 Dec 2026 21:25:59 +0000
X-MC-Unique: u81wEqYXNP-KQsSn48AfNg-1
X-Mimecast-MFC-AGG-ID: u81wEqYXNP-KQsSn48AfNg_1798665959
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4f151e224d4so3098801f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798665959; x=1799270759; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
        b=dZ5QmMI0B64BRLjwGXQHxExkpM/RXSaoVVketJ21OdKVcRRl+ifioeBlDqGj26NeMw
         UGxsEWXUxj0VhnXWIM7MTSaFIQRBuzuTKGZLU4Zy4VvWzlHlkr+RmIKqBSZpAAIQfAD8
         0VQwI1MEHYboB3TEpyyVd7ustooiio+L5QdhWfOc/UkLE7RGvxOwu6dNpLKq8eGvSUrr
         fiCsqf9kIsCpfOSzmtKAJwDIrh5e5VHiEhsnZkJCor7rV1irb4XhYL5uyS9xwnEWRjlq
         C34+Y2KVoGJPYn1wZp/e8G/NCHQADdHaShFAbql5y1TXK5P2YS7hTUyKw29pbnPHYDj9
         SleA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665959; x=1799270759;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
        b=g8asdrEOUrHuyRQB/o2Tu7Xq3OA/S6cFTeojDsCP0t+lsqISBbgQOlrXZiLXmBrlIL
         ek7C0Ph9O8ZWyB7ILFXbL+o1CwKUfEg8i2P32P/+/XZ4/eFQbNmQIYHLe80mla49klcb
         FeWifebopmAPfN3+WXvLpdiN0mwRhiwIJmXaWi0kuwCNoxQzirpkVcniApr48F6/p/dc
         qvhs2oCuKQUVisITo37npUhmX1b39MUBcj5KdF9ZNy5txLyizqKO4iBfcAoyD7oZfQWc
         QJcbcj/LSR/01gN7cliPOwRmrd4wcgzZLxq3nKk7Q+xL81PKCpHvCAUymUpa3Ectvogc
         GMGQ==
X-Forwarded-Encrypted: i=1; AL+hErFRvQ+vG0wJlOH69GsovLyAYpaBh6UoAwceYU9jqYLjd6eTDvC3/npQQmMF9t8isfQq8oNzKr05xb+XlpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP6xJuT1rn3Ef63BPvMCL7VThvlFWFeaTCbLtQo/gOaa89QHnE
	XhmEX9HpoBcMJ/Rw3FqSG8cmPoteuAN7lOR5NTCftZTvpgroVt1Gpou5Lcq/LXEE+GE4/JK9Swe
	Ak1Nw19uRgwAUicM3SA73+CnwqK8S65n7bI75yheQqjgqrSaT6e2qi93BPaA+gUAXhg==
X-Gm-Gg: AZFdTZejMqdhWeQ8jWpe2jvxVpRnWvoR5Zjih90RwvcatxDQNJt4UtegJKkxiWoP86F
	cjBtsYh/Rp2i3+wxV1IQj9n1T6+v0D7S3hOjdng/FIvceDC4Zqm9AaQuq1I3gf5jDygfyUt2jkh
	lfincn8WnOV7SB006QBfgA6YfKIKEIMDjUGMC/13ITUQSY8W3w+59M0kdjklUrRMKJhVwkMIL22
	vxp2LP01XrAXLmANHcLJqht/dm1kGYEVX+ty7tquAiAf4uOq/ewFi2Xg+1lTDczhFovhccC/zCv
	yxHRNqQuOOTUNS/ncjDLz2+j4lrI48A95847OPkCb1S7/P4ZczAysDQ84R+YM7+Eukh2RHmEuOn
	sXMlV1Njtu6majpjpIgrq0iKj1XI1nknafCqWCoVD+l1Ijz0rpWqB
X-Received: by 2002:a05:6000:2282:b0:4f1:4976:4373 with SMTP id ffacd0b85a97d-4f14976445amr32169874f8f.11.1798665958583;
        Wed, 30 Dec 2026 13:25:58 -0800 (PST)
X-Received: by 2002:a05:6000:2282:b0:4f1:4976:4373 with SMTP id ffacd0b85a97d-4f14976445amr32169863f8f.11.1798665958083;
        Wed, 30 Dec 2026 13:25:58 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17bf8cbf0sm7425067f8f.57.2026.12.30.13.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:25:56 -0800 (PST)
Date: Wed, 30 Dec 2026 16:25:52 -0500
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
Message-ID: <20261230162519-mutt-send-email-mst@kernel.org>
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

Thanks, let me check what happened here.
