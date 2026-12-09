Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802108;
	b=mYcLcEmxik2sk2ins1rhaA9Td/QktuP142zzaZ8rXtnUOlgaLEIbdhYJon4I9OnuSgvU
	 dfAgr3Q3lkQVEyhNBTO61T7W1oh2jlH3AtNo8pijmliRWAJLrlYy/3qOklelsRFskBwgk
	 vVvtagViM/6KDJ1EF9IMmSaLoAt3N56LGPDROCgx3Z/B8eUBo7b/9m6Rw95IEl//5xyzp
	 5xNX1QKmQqpWaa2evF+vrWRvabQR/+VXT56pD5PGztXu/c7p5/KnJn6wFzHXQjTYepchG
	 WClLq3Xa91KjZrtF6RbTQZ2sSJABjUGTDwZyD7Sbg4Avfb3LheqBo5DZnApsh8onJ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802108;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UPU5PZzcKglKe+7tGEurlzna0tsHg7TR6lK2cc6yyGQ=;
	b=bucTL+DdAquRJ1P2GHxIba45lIXgzFPqKShpzjoP7PpsJvyP1WOarLaKq9FkmvHhbjPD
	 FIgxwR1ybMB9ecEyjM9+w0eVXmepZzAu2yerT1HoUcYxAAhVBmTawldEBHLDyzWbXhZkd
	 SMXBgMT+Nm5YRiGRTjMPmyLrvvtBaMS+6pTQV+KAimoE4+3KhdwASjbImJV+sX1PQ8q52
	 4WNZn4f8ApwiexiEHeY/kq6uOohqNAaLzQL4LTCJ5aNzYfOBaxTLB2UZoLobqXjV84gMh
	 g0fjZvbmu8ZJsUpWWsdiAuFIgj3h+tWHpezUVOS/2hVMGGFlYDi90KFC5vyXTeJwNiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OwWFeomW;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA00E606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA00E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OwWFeomW
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796802101; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=UPU5PZzcKglKe+7tGEurlzna0tsHg7TR6lK2cc6yyGQ=;
	b=OwWFeomWBJrnUUG7LIoEEixSDHesER945MumrKCEsO862MxqIG/ckM1aGqZSnv+oeJ4BoG2ST2TQZi+jA01bjomB9QgMUoRiVOKyrejnQEq60RhJlloOcySvT9OkeWWJUjkD6Biy6PfMDvEb9d6GeEhCI+pqp3CSbdEbh94Q85Y=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R641e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGsNryQ_1796802092;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGsNryQ_1796802092 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 15:41:40 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Jian Zhang <zhangjian.3032@bytedance.com>
Cc: Chuong Tran <chuong@os.amperecomputing.com>,
	Corey Minyard <corey@minyard.net>,
	Quan Nguyen <quan@os.amperecomputing.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [Openipmi-developer] [PATCH] ipmi: ssif_bmc: Fix response loss on empty read polling
Date: Wed,  9 Dec 2026 15:41:30 +0800
Message-ID: <20261209074130.3461174-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <DA1D572C-B15E-41E8-9C33-BC769BFC9DC2@bytedance.com>
References: <DA1D572C-B15E-41E8-9C33-BC769BFC9DC2@bytedance.com>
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

Hi Jian,

On Wed, Dec 09, 2026 at 03:10:55PM +0800, Jian Zhang wrote:
> The state-machine change makes sense to me, but I have a question about
> the event sequence that triggers this race.
>
> At this point, response_in_progress is false, and
> on_read_requested_event() returns a byte count of zero. My understanding
> of the SSIF specification is that the BMC should NACK the read portion
> of the SMBus transfer when no response data is available. I would
> therefore expect the read to be rejected before reaching this callback.

The NACK expectation is reasonable, but it does not imply that
I2C_SLAVE_READ_REQUESTED is skipped. response_in_progress is private to
the backend, so the controller cannot use it to reject the read before
asking the backend for the first byte.

For example, the public AST2600 packet-buffer target handler issues
I2C_SLAVE_READ_REQUESTED and then writes the returned byte to its TX
buffer.

> Could you clarify how I2C_SLAVE_READ_REQUESTED is reported in this
> situation? Does the controller invoke the callback before deciding
> whether to NACK the read?

Within ssif_bmc_cb(), the state handler runs before the common busy check:

	on_read_requested_event(ssif_bmc, val);
	...
	if (!ssif_bmc->aborting && ssif_bmc->busy)
		ret = -EBUSY;

Thus, with the unpatched code, the callback has already selected
SSIF_RES_SENDING before -EBUSY is returned. Whether the controller then
NACKs the transfer or transmits the returned zero length, a subsequent
STOP can still observe SSIF_RES_SENDING and complete a response queued by
userspace in the meantime.

No READ_PROCESSED event is required. The two regression tests cover both
cases, with and without READ_PROCESSED, and both fail without the patch.

Thanks,
Jiangtian
