Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930922;
	b=vO+vB+pHw9Jz7e8AcGeLkV2D32dvzEb2cEnnvr2av6jb+HmPeT4fNLT3fC+MKcRqjPeH
	 sK8yc4Cp7QMIlborkZvpemEEi8xG+WlS4rMbv4vbeiOs+qVeUsuDHeagwJqqVEQJnnuKy
	 ltQt2C1yWEpGNhIMUS5bm/aMc2bC+RieYhD4Vvxe3HOLu61SGWQTtNWDMN4olCOgMsz4I
	 5mq5uhxo8okiERLX+6WrKHNAgk34JtQQ34hfTq1V4Ll7xTMV1wAvSm6Upjd9P8jg83wn7
	 PbJVyVRq7p71M5C1xA1w0zA8zhjoaRhgjypYGLQicR0ewqi0Mabvh02kIcX8SjjBW6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930922;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5ZkcJRD505onyG0jxYA5lPyFYIQgNC/Uh8KEZzx92nU=;
	b=qLMtiZTI+lu5PW4gI3stWjstpfCoLclsVxgk8lzwbHXMnVyAUZLj7gcoh9MAU5HNynT8
	 2/mMZtGHCfXWeVNSmTOESrHqnqrshfL6ba1XJ2MTsC/ZA+Fcv0ofUly+ISI/95Aa5D20X
	 Rvy3STeSIMfZd8aTVQB3UI8PHew/6uf1w7NZ1kJX7mlvpia+a0YbSXOGwfaH9CtTbuYVf
	 E/lOrjBWHBh6wsojNGTAkSUtneRRA0CgbHG6odKt2BgL5THzvaAvQJzYRyY4xpyu2WkrR
	 wq4s0nxb1XwiJSfw5cygCxsVqMpZZByGhEtGqRM8vrSUQqvlepZWmbiYzsi8RhWsTIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZcNbYHJc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gWSU4V5S;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788B0606A339
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788B0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZcNbYHJc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gWSU4V5S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796930921;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5ZkcJRD505onyG0jxYA5lPyFYIQgNC/Uh8KEZzx92nU=;
	b=ZcNbYHJcAdw7ycXfqEDDZAbsfW4rTVESP6yOory7t2UQBoExWbP3L6Qw9pgvVoaBoaIf6u
	Faqy1cRn7vxAHD9Sh5msVX3ALlZ6qYK7jvzq3OUx5BGRY2Y6vC9O9ntFOYtJ2AjzYmmwA8
	CYn2IplYvx3Nfn1KHY6a6FQvUenTxvQ=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-596-kbwXSMB9MVqoldjcfx5LLg-1; Thu, 10 Dec 2026 19:28:38 +0000
X-MC-Unique: kbwXSMB9MVqoldjcfx5LLg-1
X-Mimecast-MFC-AGG-ID: kbwXSMB9MVqoldjcfx5LLg_1796930918
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f26dd2165so29088185a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796930918; x=1797535718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZkcJRD505onyG0jxYA5lPyFYIQgNC/Uh8KEZzx92nU=;
        b=gWSU4V5S77OFgqGBgAUytue7IT+eZ0MA91tU/+4s/DKST7MwyHx669U2CJOYY/6WU9
         qac/P+RPML1dnCiscvKzE+3dgNx+REOI2Rg93VgK1mofpvIULtqGai8zHn25wnbjSDmm
         8wFXtYsbujyhD3pTUMVgxBkVWjw+3LIq+k7/K9afqX6+oDnEXRQ/bzQboNJX6v37tWnG
         dQTVyuM/6CIu1l2HFWR9TDS6mPMDk9A8DawnxF4eYhIQdjA10Z5SEQjEkbOJaQFdU5S7
         +QGVPbggxwHRt5nfG7nrYbeHAfralFDWP+LqlxoyGDYlvhf4/qZv2MULDwiabhYp2YLN
         tk7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930918; x=1797535718;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZkcJRD505onyG0jxYA5lPyFYIQgNC/Uh8KEZzx92nU=;
        b=ZiTliHhEf72iEvx28UWnyVVp10V0zrFFdD5+yLs2Ra7lQPcnTbcadB/xVBl7HN0vNF
         3kJGFBLYuWSuIIXU9SfeUT56WOCe/7DsAzkAniJsTMaCTdCNdLSAJ7QxUgYXCbP94hOG
         ePKZBtR14qbTf8Xp8ISVi/zakxQZ43mEVaqJUEucHJFFzxxl5omzeGaAPUkBX7g1ytKA
         ekGYeTmMAL1P54kb+BzUf6tGV2CofEl9uNJUzgDP+oLtPicskvUim5VQn1ej5RayRleU
         Vg7sY4GjRDXBCTvundnwPErNzMsYa8ytpZ7EXpnzhAzzfqvkbqtslf8bUC71Q7jDKGY2
         NU8g==
X-Forwarded-Encrypted: i=1; AL+hErHOc2v43+GaD3bdw8YQBPbbDluWSiD/Ji/Wu9Ot/n2vzwYqqGt+1uLGDpXSdsBoKSF8U5saQ4UBDI38x68=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+W9V1X9bTNEeFzT03QlPtpIuwHH6KNkWQMJhddQn0moCAS5Cb
	Cn5AqTMtOvytALugmqeDJut7qrEy6xSOqpf2BUbBW2itLFa0pKXTRNw7HC4zVbXNKszuoXyfHIj
	xF2tVSeIo/A8mA2BvTKgttL5I6V8ONt9kAHSMCnCNnZXX+om8f2V8nxPXl3CK30zwKg==
X-Gm-Gg: AZFdTZesITTg2xrxxoNY9Qnctnw0IKjsL7EDAoyic/iRMg6uZdQu0T14G+262tyEMJp
	luR0VOcyYvfAyMSuzG3gkUqRwFGgdxshUVxQM1phL0Qr2bMkelHiKTHmKA6hqIbat28x6wiERAA
	JdyE8+vbzqw8YX17H6UwEio63Af0tyEkda+4fV7hWHd+AKme34pA1qBgHvfn9hLu0HnDXkLgakM
	E0cP9VjdI+d93Gq0HL8SxHTYBkjuDMnfCU5c80dRhVYra3uS6u2BMTPLtIWD0m6dkKURtObqFC0
	fW75mDbdkth9rdrxoCEOmRG7GYbUydNySUbBgjp95we+i/P0Mm1UNnRoR/wipozntY2RKWDK194
	CemUtLlt45eisMFBdEcHUHruouKo8xH8NW4Y/Dl/b6BM4IyGRw+o/DoURKwOdefeZNtlDtNtMOo
	fE0sRiBvcMXkSv79QfURCJ3k82soCnf+mHv3thIt3VBsYHp7myJFvA+Wo541/4278w69DRTZYF3
	x6iD22kLwmAYPlHK+07jNRajVDFTy+uomB7nEluJnsV6cSiVxSD
X-Received: by 2002:a05:620a:4116:b0:947:8018:978e with SMTP id af79cd13be357-94ae6b39159mr2868285a.6.1796930918021;
        Thu, 10 Dec 2026 11:28:38 -0800 (PST)
X-Received: by 2002:a05:620a:4116:b0:947:8018:978e with SMTP id af79cd13be357-94ae6b39159mr2864185a.6.1796930917582;
        Thu, 10 Dec 2026 11:28:37 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be2555sm37235985a.12.2026.12.10.11.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:37 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ceph: remove a closed session's caps before unregistering it
Date: Thu, 10 Dec 2026 19:28:34 +0000
Message-Id: <20261210192834.3124437-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210-b4-ceph-capfix-session-close-v1-1-d7b52853cf3e@clyso.com>
References: <20261210-b4-ceph-capfix-session-close-v1-1-d7b52853cf3e@clyso.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Xiubo,

The new CLOSED fallback in handle_cap_export() drops the source cap as
if the export had no peer. If that's the auth cap, the inode can
still have dirty metadata but no cap to flush it. fsync() can then
return success without flushing those changes. Please preserve dirty
and flushing metadata across the handoff, or report a writeback error
if any of it must be discarded.

Closing the connection doesn't drain an import already in progress.
Please prevent it from attaching a cap after the final removal pass.
The map handler also needs to hold its session reference through its
last use and recheck that the session is still registered and not
CLOSED before moving it to RESTARTING.

Thanks,
Alex
