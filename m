Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267576;
	b=ToQIk+SRySYFjW6sCrzm9CpPzRlr9gJgyG+w26bHIX+9YUit/c5p5GX8xMnFGTvR0dhy
	 HLp0vt8fkTnpmdKyS9OF0uJ26krKIxlSwuQOqmuZUzYiSEWR8Ki/opYqhknfAN4/Nze3x
	 bAbNe/m+KE4MMVQXU5SsrtQYyofDuu45Ut1X9JmO+kCPef8JyEmg4toKRDlzYZ2CJbxPW
	 U/tfFeneMFnwPKfhXqFh1FI6GzG6GJ3HEfIz1K96O9qLRm0zPuSNehx+bZS899p580fuZ
	 VWwUq3mLzn+sYNHSBMkP3ZFHUhRIZxXuU1EK1LTz0VWmAlgBG0nyIjadx+mTcYna5Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267576;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cj4QDY2Jg2H1QmU/6dQToyKy3TeTDqB17kYkmf76TEk=;
	b=kCLZG1CliRU4hH5MrzIQXAgCrUN8mfizSIIembOxYHFkgVdhioNfpaIRfVL280XdaeE0
	 VEZmUbF5J7Jp4fkxpkKLcUAMJGIf6sfzg3Fbwgu+K7rsT+/11ys8L8z2kihQvdZViMqsD
	 A1p6NFRkGeOK2FPb5q9MfFCllYRoU9S9sI5ITdZG1XeUVSk1tGkldlF1j6js37bBhmfR3
	 LrqatFnkVDHV/XgqwmJehyPWr+cRmtKNogND1No7rr1HYL/Ajtpz6fXaqTevwkCisf2Ea
	 /GMkUDd3KxlZRX3nwDCHVkveRUsZLZJjbKeD+KRejPnBT1r8KclL4IxehGP7ojIQqQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="SjgL83/y";
	arc=none smtp.remote-ip=95.215.58.168
Received: from mta1.migadu.com (out-168.mta1.migadu.com [95.215.58.168])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9994606A339
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9994606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SjgL83/y
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=m+tCJSGB353VtoqA+/FBS5XBsCX8J9FTCq3GsE3kvWU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267574; v=1; x=1797872374;
 b=SjgL83/yGb6WXkEBZiFzAKoJJgJtBn+VlOtE7bjSBTT9pVkbz3Lv6f5Cb8anUD0eQn9k4eON
 QKCSDFl8Dk5M+6RL/zAjKOxqy8wgm5MDhXOkrODJMrH1JLyZYiuu7/ezZGQLCF8DEV9BD/YcoPy
 klNVMlyv+iNWRA72E59k6x/c=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 3bd7935c75656fb6;
	Mon, 14 Dec 2026 16:59:33 +0000
X-Mizu-Trace-ID: 3bd7935c75656fb6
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
Date: Mon, 14 Dec 2026 08:58:50 -0800
Message-ID: <20261214165931.3288986-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209112535.1abd1229@pumpkin>
References: <20261208222408.67218-1-usama.arif@linux.dev> <20261208222408.67218-3-usama.arif@linux.dev> <20261209112535.1abd1229@pumpkin>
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

On Wed, 9 Dec 2026 11:25:35 +0000, David Laight wrote:
> On Tue,  8 Dec 2026 14:23:33 -0800
> Usama Arif <usama.arif@linux.dev> wrote:
>
> > Let the opener set the size of the first buffer and have sysfs ask for
> > PAGE_SIZE, so that the default can shrink without every sysfs read on
> > 64K pages going through 4K, 8K, 16K, 32K and 64K buffers.  Unlike with
> > seq_preallocate(), the buffer is still allocated by the first read or
> > seek, so sysfs files that are opened only for writing, or never read,
> > don't pay for it.
> >
> > [...]
>
> If you make the function allocate the buffer then, IIRC, all the 'pre-alloc'
> code can go away for readers.
> That would let a whole lot of 'slightly dubious' duplicated code
> be deleted.

seq_set_initial_size() doesn't allocate, on purpose.  kernfs calls
->open for every open, including O_WRONLY ones, so an "echo foo >" to
most sysfs attributes goes through sysfs_kf_seq_open().  If it
allocated, each of those opens would also allocate a PAGE_SIZE read
buffer it never uses (64K on 64K pages, zeroed with init_on_alloc).
Today those opens allocate no read buffer.  Checking FMODE_READ would
avoid that, but for readers it only moves the same single allocation
from the first read to open, which is what seq_preallocate() does.

seq_preallocate() is in next, from Christian's procfs work.  Moving
kernfs's ->prealloc reads over to seq_file would be a separate cleanup.
->prealloc was added so md's userspace metadata handler can write its
sysfs files without allocating.  Reads share that buffer only for
consistency, so the write side stays either way.

> Once the buffer is allocated (by open for pre-alloc, or the first read
> otherwise) it isn't freed until close - so it doesn't really make much
> difference to the amount of kernel memory a user process can keep allocated.

Right, the series doesn't try to change that bound.  What it changes
is the cost of each open and read: 64K allocated, and zeroed with
init_on_alloc, for files like /proc/<pid>/stat that return a few
hundred bytes. 

Thanks,
Usama
