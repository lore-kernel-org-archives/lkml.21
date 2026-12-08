Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728165;
	b=0+NnANyQiUT6K4DrPUn1/OmxtBs7a2DrI3rnlH0aosWSDz/+PytHQyOGriZcIw91KnKe
	 ruXpquW4dDlA3bbhHp9TvImbhXz12bkeBJ1O8NkUm5xUmoZoMVTgXC0JP3HFLHG/xdUcA
	 MyUHlWaEk1XUy7RbeigIUU6VXMG6upPRn/JnHVfoiSqMqTyXjx9IZ99dfjn27LJwAv4Nz
	 i5s5KLmzU8EoRiOyg1/anB9NPmg0qS0FNyQmGLUNk5/vDsfHv3CpbEzCAvbMq3q4ngFQC
	 56PQA2yWT/JfhjcVHX0nSI62IuhkIV6D/yQQuAZtYqxHFxYsInFVX3liBOOQB0JwZsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728165;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=J/JfXtNxYMR3VHujPsAUZidqfEqw3LSjojZk9aYI2E4=;
	b=CtXplGxCTenXPEmOcE7gPBufO73zmBZABrzG2AZCOrdQrbJL16rUwNm/qyZjL8+jDiLM
	 lG20z6VdR0lZEGeN8LxfHxs4P73BkCjDhyltpMh8gJw/TXLKsV18g605Km3xk3LYfovps
	 2Uedsch2ac8PC7sHaGMN249C2bpKQjTLkC4jB0h/wBlcHoUyozAjc/e5kYHNrIGaM4mec
	 M8BWFiP3ELe8do+pnXytKaAMUD9JEJVL/ic4V2hp7GU40vkxE8h3ZikAKJfn4qw2EqR7I
	 YkOIuuB+Ha/sdcYdg9wOuiPdenbVp3XFO5vWMFwbVg9iwQNb+golKyW+PelgSvVA6CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F5qls9ZD;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ELR4W1WV;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEB7606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEB7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F5qls9ZD;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ELR4W1WV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796728165;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=J/JfXtNxYMR3VHujPsAUZidqfEqw3LSjojZk9aYI2E4=;
	b=F5qls9ZDOQIbm3DwUlw2+BDnP9TDd4WPAO/NtlSvzRygvlK5u+15JghPdP5ofRiMHR2xxZ
	p/vvXlnl7EOHxiABYpO4/GnP0UtHg01bx8sxZL27fzcir/i2x3UpLsg1sZmn1VAXFRiH9/
	foi7VDA1b9X5DbCEoX8hIbPjMNuC9RI=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-564-tmlG-zYyNiedn3AB1jzlkQ-1; Tue, 8 Dec 2026 11:09:22 +0000
X-MC-Unique: tmlG-zYyNiedn3AB1jzlkQ-1
X-Mimecast-MFC-AGG-ID: tmlG-zYyNiedn3AB1jzlkQ_1796728161
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c557d82fab2so49537866b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796728161; x=1797332961; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J/JfXtNxYMR3VHujPsAUZidqfEqw3LSjojZk9aYI2E4=;
        b=ELR4W1WVeBa5gGE1xrZeH1EBx/WoLMs2oQyHVDUPIt3zeQpMYBn3HXNTlogcg3uvfR
         dFQg5sgB+I7/fXQE4FPYt7eyJaYlPs4cGvOuwWTMBw5uhODfNw+5Qlk/eTEKPfiOVqQO
         qVMBOn3Z8nNU9Tc3wKBA9DqeRXSgbyJJ6Wp4qMi3mx4RGYXjvbl3p8LCcOmctYbHVxNh
         9XyTnkRaKCR/2JPasgBPGl+vGPTe/fILLhTYwX2e7khMgLC/HmgSw6NhusqR1T+jmifx
         JWPGoS0+eZmjWF3yLL4n9xWZXv3c96PWek27rCzCsA/dSWbhbI0pSLguJbeh54yGYEPc
         Z1qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728161; x=1797332961;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J/JfXtNxYMR3VHujPsAUZidqfEqw3LSjojZk9aYI2E4=;
        b=yxThJj+UcPm7jrnlrd97us6RPUqwLi+kosO50fHmmrH/ObVGEGaY2823XznDJEXZGQ
         6VDx7mXBcdU1JV3KTmNomChasd5Kih7mpE0v/4F56e5g0Mtc8nStHLxHzy9ihAJoRgjo
         nwyVoDEbprWkQkIg4KD/bYvx27L1ggCNi2/7tdqCCudaniiJH1PA6+SxlHLoiYWxsbUf
         La0zCccpeSmwu0NWJSRLSj6MQayHSDbOQBl41zlNOYFue/7JOg2aExLSAeBHvC5MjKy6
         ZlfyP5GzAF09CYoatQk7k8XmhhciaZ0YgNlzeyOB6YD/9a51/4niLXu71Ub1Sz5O+DSa
         j6RA==
X-Forwarded-Encrypted: i=1; AL+hErHgb7EoNX5W6AqrsV0RK44k1IqmeZDk12Fium2Da1dOc2vuj8yVg7dbt6di1DBqVQZ/lCzPdDZre1tnmDg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sVnYK/3NsYSfrxJcO2PL9c7sQaxn6DjZywIH8wanbTPrGBQyf
	nz4LanDtkXa0a7CZlNS/mM+HWJ8nJon6+7INdsKpJt59DXI0lf4ZyyDisJeUdQPg1qSMpovu04j
	X7Rk8yTfi8InwSSYX8lSi0802LxZJBrYHXYV4zFzSeMLYL72bh+ZikQzcYxkZGGoT27jprnbtcQ
	==
X-Gm-Gg: AZFdTZe0WcHJE+85LmnrMm4L84hSfjcT6qk5Mcy3Z9Q5Pvky2Tf/BnXETiX+br5u1hm
	r04d1j853OIu8G8SuD67y3TjgFiLy74J67BiHSaXogCxitHTJFDXdXiTBg5QRug/xSLoqAeXRib
	ySjFBxwlRZffM+nyafi9fpPBsAozhDoLVHB1114WuPRCgzOJXb/0HO7bH71qNzjJHItzfJoPsVp
	+JeqndIGfHX6ZBtzEBlrPErg90ux1n9pHIHumx8Y8/iJpe8lzcHydmhKeVhI1emabWRDdRq39Ku
	gBdWFqsf+2a4zXHsLyiDEkkh4wt6dZaotmJDcLhSlqYEp+SxzbdYUEx0yCDzJpOb4Fit6Y/WUw5
	zY1NFGUxX68emYCuKe2uzMCGFj0hrfPkvkKVg1kFj30IiH8gJxfToGijzGBjy7pN0CHX2/m+zBS
	u0T8wVWF2mk7KHE2MfmjJgz+/z/BW01kDje2983DsHXnSqMIlvd2Sn0jnT3dmnJRiZJhU3itsPM
	qrgvpsDFSyImxwApbGo1IKOT4109Y6rlgnivDDQy6TKiS/bsrYo
X-Received: by 2002:a17:906:261a:b0:c4c:9abd:7373 with SMTP id a640c23a62f3a-c55770c5d8bmr100590966b.33.1796728160863;
        Tue, 08 Dec 2026 03:09:20 -0800 (PST)
X-Received: by 2002:a17:906:261a:b0:c4c:9abd:7373 with SMTP id a640c23a62f3a-c55770c5d8bmr100590066b.33.1796728160549;
        Tue, 08 Dec 2026 03:09:20 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c527089f2e6sm439371966b.87.2026.12.08.03.09.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:09:19 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 0/5] ceph: reduce mdsc->mutex contention in the cephfs kclient
Date: Tue,  8 Dec 2026 11:09:16 +0000
Message-Id: <20261208110916.1851139-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202-ceph-mdsc-mutex-optimization-v9-0-f7719b7c4f57@clyso.com>
References: <20261202-ceph-mdsc-mutex-optimization-v9-0-f7719b7c4f57@clyso.com>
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

Thanks for v9 and for addressing the earlier feedback. Reducing the time
under mdsc->mutex looks worthwhile. I think the difficult part is keeping
the ordering guarantees when request construction is no longer serialized
with the actual send.

One possible direction is to keep path walking and most encoding outside
the mutex, then use mdsc->mutex for the final request and route checks,
stamping oldest_tid and enqueueing the message. For blocking locks, encoding
the mutable wait state and enqueueing would need to be ordered with the
interrupt. That would address the client-side window where an already-encoded
blocking resend is queued after its interrupt; we would still need to account
for a lock that was already granted. Message construction can consume cap and
lease releases, so an attempt that fails revalidation can't simply be
discarded.

For syncfs, it may help to track the outstanding request by TID across a
forward instead of skipping it while r_session is NULL. An async create may
already have returned in that window. The sync path would need to follow the
eventual destination, flush after the send is queued, and wait for a safe
reply and its result, or a reported failure. Unregister alone isn't enough:
a safe reply can carry a negative result, and errors can also arise during
reconnect.

There's also an existing MDS-side ordering wrinkle. In the dmClock
implementation I looked at, disabling mds_dmclock_enable with requests queued
can let a later request run before an earlier one. This predates v9, but means
client enqueue order alone doesn't settle cancellation or oldest_tid trimming:
an older zero can trim a newer write's completion record while its safe reply
is still outstanding. A conservative nonzero TID floor when the tracked set is
empty might be worth examining, with TID allocation, wrap and session reuse
in mind; it could also retain completion records longer.

The cap and replay lifetime pieces look more direct: copying cap->mseq under
i_ceph_lock would close the lookup/purge race, and replay exclusion needs to
be in place when message preparation first runs without mdsc->mutex, whether
by moving it earlier or combining patches 4 and 5.

These are ideas rather than a complete solution, especially around recovery
and server-side ordering. I'd be glad to work through the tradeoffs together.

Thanks,
Alex
