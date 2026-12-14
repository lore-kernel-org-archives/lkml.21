Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268348;
	b=ERVHPwtJCgE2egl2C/Mcid3Fm39c3nV3sVo9px4TnxawoawRRj/e980tmxw07AvCTNtD
	 EzdFrml7db8s1juhfdWG8BYHBQwfl/G4hobcyJB89EhX8G1CYwOHEurQWfuywGvQsfV0l
	 B26Bt2EsQvBHB/QxrygYeu6kpn5L5gUDlxVOCR1ahZLK1pRU8UFJemTwA8v16sDiGZlYM
	 NK++/5dU9tyRlAzz55b/y2FIxuGpeSJcMiVHrpeeVtAA+5D/vF/jEO/etqK3Ofs18Nxhi
	 /31xEEP34PsbDjDDnsW/96XVjoJQWJMQIrzKVFdO8R+AeJYZZlN1pQcnouolF3qh4nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268348;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6nNAoLKdA0gdXY/ocZhStrB0psclvmVmcGxGBrAbIq4=;
	b=Yrj1nyC7UUsjVvkDR1sLs42XIpmLADPfpqyT4lP0GRGdmRWopC3//m8HrVwZ+8dg/WK3
	 4UO22Z/vzNhj8u6GXmoPdfwjgPYBaur0n4gsNBBJinlCwU8dVKZn6xDOH3lYizu66Gz2H
	 +fdvzsPKIUNfQUXcyPBMzlwMUAMey1wnTjWcUvjYTTLHqjN3Bkohp8s6D4gTQrp8k/q4C
	 +tm1kLDhBedbTY83S8+w9iddcqfdYsjP9AjTntqn6vlVUcMq0y3hH9zVKufosQm9Ia47F
	 jLUUyUCsRXh1dW6FJp8OTniwhkjiJKHt9sPJYjcOpT7+DHU1RvzZF0wyJua1emK7X8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="qX/nApHx";
	arc=none smtp.remote-ip=95.215.58.147
Received: from mta1.migadu.com (out-147.mta1.migadu.com [95.215.58.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EBC606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36EBC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qX/nApHx
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vSB3DBnuu1lDBJiuRmwhtX2rhi7oSUyv0qAkFOZGMtk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797268345; v=1; x=1797873145;
 b=qX/nApHxSInGeKTjmEfjfuSV5TJuQYWZGgH5GexK9ynuwWoQuA1RAEO77vTLNMSSaoQJducm
 AFj29MAkiFzPkKEnwHzKBlO2G3bQsCEJyqPOgRobIlwmBl61p9nVzx2EAg244CyHyErwNXw5gvw
 zUu1uLbmp04EPARaBQTZMkZg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id c1908bdf63e0dbce;
	Mon, 14 Dec 2026 17:12:25 +0000
X-Mizu-Trace-ID: c1908bdf63e0dbce
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: David Laight <david.laight.linux@gmail.com>
Cc: Al Viro <viro@zeniv.linux.org.uk>,
	brauner@kernel.org,
	jack@suse.cz,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	hawk@kernel.org,
	linux-fsdevel@vger.kernel.org,
	driver-core@lists.linux.dev,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	kas@kernel.org,
	harry@kernel.org
Subject: Re: [PATCH 2/3] seq_file: let the opener choose the first buffer size
Date: Mon, 14 Dec 2026 09:12:20 -0800
Message-ID: <20261214171222.3521730-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261210093008.759315d3@pumpkin>
References: <20261208222408.67218-1-usama.arif@linux.dev> <20261208222408.67218-3-usama.arif@linux.dev> <20261210093008.759315d3@pumpkin>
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

On Thu, 10 Dec 2026 09:30:08 +0000, David Laight wrote:
> On Tue,  8 Dec 2026 14:23:33 -0800
> Usama Arif <usama.arif@linux.dev> wrote:
>
> > [...]
>
> seq_printf() could try to allocate a larger buffer before calling
> vsnprintf() if there is unlikely to be enough space for the output.
> I'd guess that most seq_printf() output less than 80 chars, so maybe 100?
> Or make seq_printf() be a #define with a loop so that the real function
> can return -EAGAIN to request a retry of the write having allocated
> a larger buffer.
> Clearly the allocate can't sleep so you still need the outer retry as
> a fallback, but it will work most of the time.
> You might need a list of buffers - yes I know the code is complicated
> already.

It would have to be atomic, since plenty of ->show()s run under a
spinlock, so the outer retry stays either way.  And for records after
the first in a read, running out of space isn't a reason to grow:
seq_read_iter() just returns what it has and starts the next read with
that record.

I'd rather not add a second way to grow unless the retry shows up as a
real cost.  It's rare: in the measurement in patch 3's changelog, only
0.6% of seq files returned 4K or more, over half of them /proc/stat,
which presizes its buffer.  And it's what 4K-page kernels do today.

> > Since the first allocation now uses m->size when it is set, clear it when
> > growing the buffer fails.  Otherwise the next read would retry the size
> > that just failed, even for a record that fits the default buffer, and
> > fail again where it used to start over at PAGE_SIZE.
>
> Aren't all reads of the same device likely to be the same length?

Often, and then nothing changes: a grown buffer is kept until close.
The reset only happens when the doubling allocation fails.  Without it,
the next read would ask for the size that just failed as its first
buffer.  An unpatched kernel starts over at its default, and the reset
keeps that.  Not every file stays the same length either: an epoll
fdinfo record grows and shrinks with the number of watched fds.

Thanks,
Usama
