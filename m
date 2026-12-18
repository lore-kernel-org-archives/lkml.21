Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595197;
	b=wXEs2C39XizeW+pmPqfYTmr27wikhD172J2/QckX0J25nE/U/rZ1OqOu8eVqgVdcL2oO
	 q8AL8UvffcmzrAm/+hKgcfkRvdVLdvm9WCGC15YP7iINfnpb7bQN57ZsEZs9VS3Ls45tv
	 NFPLFnnkB5JeeXyR2LVceg6OwJwTsGesXo++pBgm+pZqNp7eWKZFix8BwQ5mCoqMBPfMX
	 EfE0p2Z/N3W3jL/1QqJhYmQQKoQm/UhnK/y1KZPeCPSrGen5K06JzuS0kzYyqiQo7jy6a
	 ghP8ZZAeZ62M0J5iOpPmXLg4UXOcqg4kkbau8Ev7hm80EYOkJsBzjokdUOU5vEKW3Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yzO3lNezJ/leudL5/SiCyEOxtRmZA77CElIESsqY4Ls=;
	b=tyqOwqrTDiykgzgQm2KABTp24F86YVOlBRONAHciBRj7vSx/BLKXIQaORd0L0E5O7Im4
	 Lr2h0QAX3ovwIg+cMbujLG2s9ISIjnS3YbM7+GKJ3hj8BW/OeC1QUB7Gaa08lPJfNXEdc
	 VA6TyizxvmsDoThTEWzUaoHIcPntnSFSlAPnVj1bqU2dX64nUEs4p+dWaeOMpd1sZiYo0
	 WVhqoUA7Y9zRPqUKQJlJAfF4nHo41ZuT01h7ZB9TRFF5g2SuaXHO1LUJPYhxAMmeNnmwb
	 WMOSrzRr0agVEF7E1JO7T5oRmSkx0ZvpjHdMqcfPgP0IJkEipPQ2ILqdUms+Y3vc1IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sfjosozn;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C715606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C715606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sfjosozn
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so809983b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1797595197; x=1798199997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzO3lNezJ/leudL5/SiCyEOxtRmZA77CElIESsqY4Ls=;
        b=sfjosoznKFFrf9/TuDpHHdeCQ1LcmQe31358WUy9KtvOeRmvvJVX+5smf7KKMsa3EN
         bnDUL3o2mETB6B0S6hSiSH/SgWFuFcU8aclpZpb9lK6Jbe2dNzNdTYzyaobAscVFLbY6
         wDXIc+DmfebqL7QidMr408IS/vZr/w6ry3VSiTNpx3sky/V392gSQVyLlrbVzxloCj8T
         P3+qt5jIXXJxIedNAFLq4UU6yktNQPhK/1qDh5eW+cwgafsuV3y3khcZbMsaHsvZ2e2J
         zuUKfh55l46dYcNZioxZZ6Yvvbok428Etm3qp7kjjMFym8qVVXosl7y26tXLa+uFfTB6
         QzAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595197; x=1798199997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzO3lNezJ/leudL5/SiCyEOxtRmZA77CElIESsqY4Ls=;
        b=XsHh6ceiumH5RP4UDblrvH+ilNl75BrdF4jrrvZjm0WcjzPQOTTF7YI5bd7r9gs/k1
         EYA2GkQuUxApsjeshZH8F28y9o6k65oYW0b76XYgEg1ckX0cq1Ge3xpHGwnupxf+qWv6
         y2BOkMLRqVCb7YJHTy/okEITKhVv+tDp5eBKf03denypCW/gILeuvQ1PMl+6SvI3Rv0X
         mKHwlle1u6A2szniRNT7PxR7KzOsUh4Vp3S6KLmHtxkdDx0sFNRYpTzA21zNPk9h9mBd
         ZorGvisYL8GmYe9aWmFfdn+DopsQjAF/nZhtpBAq1mFIFR0ePFeWl+J7EEe1lo7ju12Q
         /WUw==
X-Forwarded-Encrypted: i=1; AL+hErH78tuQd14Ct/qMC8R0Ym+yd30f9WxqpuIJX0enGHFh+6wsRz+TAGfFGmrelfs8GDWqyr0VtCO1Tkvte5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjd8WdmsfQZOzAJFs1K5qJ7TL4SRT20xgrILqXCfAeuISBBfsy
	59wumXYlgSZgj78TRcZXWFPaeu4+PNDIlFZ8wobV/W2QV8vIZNVCs91bXGDffekB/lk=
X-Gm-Gg: AZFdTZdGuGZlkfpPnfSjknxojz567iv4rKXAAybwFvj0upxK52eJ0fTbshA3BSnlNMn
	nWCOOJg0sUqroOQ60V1hc4gpm1qrc5ph/oZacnUazruhhefWj39nBBf8PGWvecxT6oYk4SYRr5T
	IU/UvtMSftqCYnLsVQXGQXg8E4M3TZYPKYbtd3SsypG21tvFj8SDZpFdl4Fbi9f4ep+Lh+SVfdG
	2eXA9Au5wgJjYDGRAOEUrpfEYmgWYGJ7C0/FFkg9nzItCCyBjBEsVQD/OU3i9yBlj8pLBmqm66H
	868q81uc8Uye4qkWyCuyjslloxFL4R5puiKbJT6sdESHP5ldqKCUyfdjTIq682gjIoR8MPMw6jD
	EVEMw2p8guH/EN1wi9yU05MN3V0M/qwmdn/3hHqUdCb/g/vg9CmWsJirbF6Ien/RycvrkbtLEu/
	5eSK+a4LibfFqLmIQHOsUz39kFeAn1cujoF798+PpGB+uG4jdwNz7JwHYFBx8Xn84UpYJM87RPk
	kYFjJC52s4UiWti3Hu4yMGS+6zPf1k4Dh3U5LGm7txbtWu/EtP6Gf7Tm+wc5n+QyQD2ZeaFBdrc
	/BfJ/EzQkQg+OAFPA2nlLlu5T595MqK5Vo8Z7xSG+QdTxuSpKQ6udxCC/Xj40u6SiVK0LvHNkb4
	ukM9ej0zSCLLFxSeOWIMQkrxcuNUutq8gF9/jOpF3ntjBFpltceglAHQo+Wo=
X-Received: by 2002:a05:6a00:ae06:b0:8f2:25de:785c with SMTP id d2e1a72fcca58-8f225de7c36mr2174828b3a.36.1797595196673;
        Fri, 18 Dec 2026 03:59:56 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:1cfb:def1:920c:6c9e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a6a27acsm11054123b3a.54.2026.12.18.03.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:59:56 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: axboe@kernel.dk
Cc: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me,
	linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] block: don't hold the RCU read lock across ->poll in iocb_bio_iopoll()
Date: Fri, 18 Dec 2026 20:59:51 +0900
Message-ID: <20261218115951.1417776-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214063941.GB7377@lst.de>
References: <20261213034847.723872-1-yhlee@isslab.korea.ac.kr> <b975a6bf-d391-43eb-bef7-c7511e3251d2@kernel.dk> <20261214063941.GB7377@lst.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026 07:39:41 +0100, Christoph Hellwig wrote:
> On Sun, Dec 13, 2026 at 07:13:46AM -0700, Jens Axboe wrote:
>> Let's fix it where the problem is at, something like the below.
>
> No a fan of all the extra code either, but much better than the
> blk-mq side.  Either way it needs very careful review from someone
> familiar with the TCP code and good testing.

I tested Jens' diff unmodified on linux-next b9e6e52465c9 with
PROVE_LOCKING, PROVE_RCU, DEBUG_ATOMIC_SLEEP and KASAN, against an
nvmet-tcp target over loopback, nr_poll_queues=1, io_uring IOPOLL
reads, 20 s per run, base and patched runs alternated.  Runs with any
splat (sleeping in atomic, RCU, lockdep, KASAN, hung task):

  PREEMPT_RCU=y               base 5/5   patched 0/5
  PREEMPT_RCU=n               base 5/5   patched 0/5
  dm-linear over nvme-tcp     base 3/3   patched 0/3
  target removed, reconnect   base 1/1   patched 0/3

With PREEMPT_RCU=n three base runs hit a refcount_t underflow and a
panic, and the other two KASAN reports in the scheduler.

On the poll queue nvme_tcp_poll_recv() completed 55.7% of the
requests and io_work the rest.  The sock_owned_by_user() check skipped
20% of the poll calls, and no I/O stalled.  strparser queues its work
when the socket is owned (strparser.c:360), while this returns 0; is
that intended here?

Not covered: TLS (no tlshd here), and busy polling, since a loopback
socket has no NAPI id and sk_busy_loop() returns at once.

->poll was first called under rcu_read_lock() by 3e08773c3841
("block: switch polling to be bio based"), so I think this wants that
Fixes tag and Cc: stable.

Jens, do you want to post this yourself (Reported-by from me, and the
Tested-by below), or should I send it as a patch with Suggested-by:
Jens Axboe, plus a separate one documenting that ->poll must not
sleep?

Tested-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
