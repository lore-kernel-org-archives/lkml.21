Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053246;
	b=EmKRrPXzB0g10dZyfpoi3CP9bNl2vd/I+lh9QknbTC+RRrB2KBJRFWuUaIUgKvJkhIqJ
	 RPcaYLA90Z3eD5ZvboR6vUfDkve+8XUNimxCTpKBBojiRWfKR4WsWjeUwHdOFw0SwtplT
	 627mxqDoL6X8oaGI8HVFDm3eGRcb+v5jGpwnwfzucC1iQBOhn2m/Bvu2701VwJgkEaZ1v
	 7aepIuD2cYX0dmP4zEr9NjSMhcy7/+7iRl9sSO1TlWe7NbHTESaDKd/H3F8zgqsA+d6Tr
	 /3aje9WO8LLurtujffuiOIQZAvLKromaGbYD4o7gVjeyjd/4jFS0IXq2X65OkWOugdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9Vs9zQec8UE3hTDA1gT2Bas0wOeZEMK5+lNcoiCiTK0=;
	b=4TksBvDydATMCrEN+6x98FwEfifDCqY0ocyCmen/ydH8Yxjbcmx7k8s7ZRxHwtzRfoeB
	 C7umI/zvu1y1ZNYdhu5ik+57js5yFTJRd2wgM3dHDPSi9NScdzA4y3rMsX0pOwVj0/WW8
	 +hWR2czZvYwJ9nFi+uw2wwECbn99z6RaFVGzjljHT4fsvsTXYrROPeAIxcGuE+plztOKo
	 tJY/VjWuYEkgsUdcPthNVJMl3PVh8teJo2VkUPs9Ro7GxD+8B+chc0q6CjJzkiHhrhOQR
	 IYPTqcQ/Ui1O2NSED/cYDCT+3Q5yWR/b7T5lbMR3Uop5m8XJKGyWs/91MNOuG/NXjDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M8RrPInX;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6FB606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6FB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M8RrPInX
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa7b42477so3471921eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798053245; x=1798658045; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Vs9zQec8UE3hTDA1gT2Bas0wOeZEMK5+lNcoiCiTK0=;
        b=M8RrPInX4Z5eZzMCZBko1xjq15V5PD7GGKG1gyLS+rjGKMLY87AjLjBbl9JzmGIf62
         X13rGqzJIZ7WG1dAUkmYfF9x5um8e2IV2reONALk/vIvX6+OqM/pOA06ADDhXQnWCoDq
         JXc56DigSXYHKNkkkgZymoPEEvwMwHdvzSiEbxs2F4L615ozQumtBhWMJfR1VhF1ByuV
         aqQ6brxMZYkW6Rzdn1WXglJSdw3H9K6oKxaKsD1Tw2LMkI4O4y6hLvMRI8Jv0rPJohHa
         pSPvNMOb8jWwRfQ+JY5e7W0xKJJ+6R+pPN9ebfhCJc4bBeXgv9sgPFGK21qvCMMroQjn
         YxPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053245; x=1798658045;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Vs9zQec8UE3hTDA1gT2Bas0wOeZEMK5+lNcoiCiTK0=;
        b=O6+Wktc8nmB+egwgqR3eFPorRMvlWUEiLpYr1oSp+UpHv62zgEOJ9ndKnotbbt63lo
         uyq3dtezCcgSek+szx9U/xbwQa01bhoa7e7NPc3w7aZZPEfm5eVHdLGRQj0n4rCqvDlF
         tFjcEUVbzY/VwN9YWxH9c44RpuEmO9Gx4Pi1Q694PSKN3GHW1V5hlrneZhj0Dbb3G9Eb
         FPKxDsnZ3NUYPLD3tW2s4BGOUOn/tUt52UieG73MI+btHipqCxHoD5b2KZ/4CrPLs3tE
         O0ZbEQbXbtr0D9K8DyHXsNPaugKPauyQhTQaFw454QqXeBTcIbJGjzsf6t3SHoQMCbcX
         OUiw==
X-Forwarded-Encrypted: i=1; AL+hErE2kiwkhGWWfCiQ4p9YRHtSd30pKQuOnZ3qJUV9u+iO7jc/5k+8o/HsSBs7g1YuPs9T9btSxlwssx/48Ss=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWnMYAvgC15fMJbpmGTNdDW2/600SqGPhjVtm355RRiBqthZeM
	fx5GbD/1PScc5ZDVdhIk3Bu2XpUXbOZGzYoaqTbIwKPAoYUGlhsBsE73oToeElXP0uZu1FfMJnW
	gnAGXX3R0C36sicqOBw==
X-Received: from dyrv48.prod.google.com ([2002:a05:7300:8ab0:b0:38a:dca6:1ac6])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:2211:10b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38b27915680mr5746441eec.23.1798053244745;
 Wed, 23 Dec 2026 11:14:04 -0800 (PST)
Date: Wed, 23 Dec 2026 11:14:04 -0800
In-Reply-To: <ayi7wEk7gUHQGZx7@infradead.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-2-penghuang@google.com> <ayi7wEk7gUHQGZx7@infradead.org>
Message-ID: <20261223191404.518457-2-penghuang@google.com>
Subject: Re: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
From: Peng Huang <penghuang@google.com>
To: Christoph Hellwig <hch@infradead.org>
Cc: Peng Huang <penghuang@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, linux-btrfs@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 20, 2026 at 09:40:16PM -0800, Christoph Hellwig wrote:
> The disown/own API looks good, but it probably should be split into
> a separate prep patch, with conversions to it right after.
>
> And from grepping for rwsem_acquire_read there seems to be a few
> other candidates.

Hi Christoph,

Sounds good, I'll split rwsem_disown_read()/rwsem_own_read() into a
standalone prep patch with the conversions right after it in v4.

I checked the other rwsem_acquire_read() and rwsem_release() callers in
the tree: the rwsem_acquire_read() sites are all on synthetic lockdep
maps or non-rw_semaphore locks (blk-core, tty_ldsem, jbd2, kernfs,
ocfs2, percpu-rwsem, zsmalloc), while rwsem_release() turns up one more
real rw_semaphore user in kernel/bpf/mmap_unlock_work.h (which defers
mmap_read_unlock_non_owner() to irq_work). Converting that one to
rwsem_disown_read() as well will also let me drop the irqs_disabled()
check on the trylock path.

Thanks,
Peng
