Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200268;
	b=WHVrlpdUV3Edvl2RBBsPem7tig6ROkidafXZpYDC8DW1WitycyMMocZLtXksYJIf1HO/
	 Urx3BDxWQ8g+8lo3YHExe0TTUjIDkadOXUkKporFhKt6Y+3CXvHvzNC6P04HOsO9G8Bv/
	 TKz1rhKsi8dUhl1bdeozRWgbpNg/hQoX/g2dme63m2eCHQOT2qv4Hg6x3reLWyleD4BGp
	 m8kBpfkmvAgg2vMbkcsdwr1PND5S6W4NkXqLl7Dl8sOrQ90c7IDmQMOZ5tOlIoEUFvjPQ
	 JyK9BQoNsbV2WFYwqBgTs0WO/ddun4nxVhQFHRZevV6Zza4VgOMEn5uIN6jCWbo9GnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kvwz6EmRQJMmrYmfiZE4VJLcCRCSUhS0EZcWniIn2Ok=;
	b=yXfO1ZIFtRe/6vNUJlb6f5bDRm5YhSfCtkw/E5EYqLDY126Ei7FyA5gV7GxtiMnWGKYj
	 nSES2j3TPei6RJ1vjgJN3AkDdrHBRlYdkhIrM/NyfR/PXFeaGOQIEqQH+MGN1zbgipzN0
	 Ex2S+NLnHbUa7x71+2Dvkk5p/6+LzIKwIbefOAGleNHVO0J2+vp2TjKvrXsMob2u4Pb6Q
	 HtjHCff+cLKdU1jmDms11lzCs6lwEwU713PXRUICt5TtCYkvNFRiru6FLB7F1zztcBNBn
	 UHyUHyYxZmD3uPBXLfn2KOmDhX5aBQG9CQUXoZqcz2ti20TQgOU97RVZzaygvjK/QaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEzfcwsx;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4A6606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF4A6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEzfcwsx
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5210736a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200267; x=1796805067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kvwz6EmRQJMmrYmfiZE4VJLcCRCSUhS0EZcWniIn2Ok=;
        b=BEzfcwsxN5PLu+mFeLiFZYZCnu4YJ4epO//NnbiVxLPgNFzwZgZcdeuxdjXCSxxFtf
         TDTACi0D8lAqGFrcha9gWnptAT+AQqI5F9aMYiupi0x/K9Eg5RREmyViU+ZCQN1EIKJN
         qJU9s697itNMWVca4P0ei+fpffHNdbVM2t4kD0xcgTp8LN+FA1Su1XTWgDYPjzTODW0N
         96IgJGnJDfxMUOI4vfrY+nXXVY1u6pVg1KkYD9R4X0fF77RSmF1vHrNUe6Qt9h9c0nSc
         4W4joNTrZcsQQDEPjSIyU4WJXlI32GqN3JAIGZyFGx6ymHX7J/P9w9XHSG3W3VpkkjA7
         WpKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200267; x=1796805067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kvwz6EmRQJMmrYmfiZE4VJLcCRCSUhS0EZcWniIn2Ok=;
        b=hdjAVrtMYiP3HCqvpPUp/xT2FqaDvY7skv0FwyeBBvNauONE/L9tD8FPtl4AS7EvT8
         ZtDFMWb8lXKitfw1ODARMShQa1R1SZTnzNT+VOpPJzRahSavc3EXWtxe/t21e80VEZeX
         nuylAjhzt/aFCZ+6BUg63Lu6uCSudEnrNdQEN+IsOvkIL5GuO3lkyuUFUiLLugcmBGHe
         cDCP9K/E7GqXRJ7XZeYJ2AxFCmWcpNpfYL+4hAWS+MUDp4CR0bTYWZpww0jFheekR4A6
         POHalRCrr/ZDwGKvdBRGLv4Fpv6PkhSqd6ypVBJFwtZxKJgQpHI4pYaNr3/x1cXxh9Wu
         L12w==
X-Forwarded-Encrypted: i=1; AL+hErGBmKXYCSBKRTNWa8bOc3Ia8XhFdd5WYVSf937hEaslmfOXRXrxRID/H4NagSou+agwceKvjmBFr/zA58g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nZvTWzvZzxMQxtBwQaVkTlzSEdSg2Zac57FTFx6L8wbovnOGH
	oNDBq/PPRA/yym8tjzlJ98dGdj4Bka0Aaqc0z2EE+zqeI/EufMnRF/lKFXafnsQ4
X-Gm-Gg: AZFdTZfYJ6VfCMsefm0ZFLyTYUGTYStaEQG6dLNJOTb21salaZVKs47S2nm6BqzMYEd
	boviB62Juu/6KqOdvY9sVFyNnL15CfHlrqd0m1d26KOSwSjDidI58W2OFG3NJO1fGaGD20SaOhh
	upe2ja4X4FG/WlpMU3A4XJ0pWYgYVFNJG2Dq1KqS4Lzz68/7g6gkqmKglYluHZcNX97z/K1UoOw
	B6Ox+1IQXgwnv6u0CT3pH8hTtIOdxkVwBG8OSn3GaCzuOTIX3nsQkx4mWv2rGH4/V/yGQrYOe3u
	LrCUyaUTeyKJVgdkNAkv+kVVhtbOSUR3fLyNzLEaDMmPOEmLUhixaYFyWFTAxck9ddUPvH/yntX
	TZe0NG6m3CkeZaKumRat8g+vpi3lrN6S6olOxb/stcAnHfFA3HQPfjEDas/jHzSmWTQXpEgXgUe
	jmKZkQIGZEWzIxTg6w38PbYC0ULDC+uwk6jSxkZOkydxhDXQnFYRXqkjfaSewDfT79CPmCosUtd
	dzap1OpYrKLs1OxGuI1BU39jQhuCvInR9o5zvBWnvv60uAU/MvBcFZKrcNOgfgy+N0TagGwdkaA
	9/4Dt35XmTy7lNXCo1Loovxeto1Yeja+n956oo2ImnzLbw==
X-Received: by 2002:a17:90b:578b:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b500a3463bmr24459925a91.34.1796200267077;
        Wed, 02 Dec 2026 00:31:07 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm62704344a91.13.2026.12.02.00.31.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:31:06 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: jstultz@google.com
Cc: peterz@infradead.org,
	mingo@redhat.com,
	kprateek.nayak@amd.com,
	tglx@linutronix.de,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	vschneid@redhat.com,
	suleiman@google.com,
	arighi@nvidia.com,
	hannes@cmpxchg.org,
	Metin.Kaya@arm.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	zezeozue@google.com,
	longman@redhat.com,
	boqun.feng@gmail.com,
	paulmck@kernel.org,
	joelagnelf@nvidia.com,
	qyousef@layalina.io,
	xuewen.yan94@gmail.com,
	kuyo.chang@mediatek.com,
	hupu.gm@gmail.com,
	soolaugust@gmail.com,
	sh_def@163.com,
	sh@gentwo.org,
	kernel-team@android.com,
	linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: Re: [PATCH v34 14/14] sched/proxy: Add deactivated (sleeping) owner handling to find_proxy_task()
Date: Wed,  2 Dec 2026 16:30:57 +0800
Message-ID: <20261202083057.2073247-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202035248.1210026-15-jstultz@google.com>
References: <20261202035248.1210026-15-jstultz@google.com>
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

Hi John,

On Wed, Dec 02, 2026 at 03:52:42AM +0000, John Stultz wrote:
>  		ttwu_queue(p, cpu, wake_flags);
>  	}
>  out:
> +	if (woken)
> +		activate_blocked_waiters(cpu_rq(task_cpu(p)), p, wake_flags);

When the owner goes through the wakelist, this can run before the
owner is activated, and a donor can then be queued on the owner after
the list was taken:

  CPU0: ttwu(owner)             CPU1: find_proxy_task(donor)
    ttwu_queue_wakelist(owner)
    activate_blocked_waiters()
      blocked_head is empty
                                  !owner->on_rq
                                  lock owner->blocked_lock
                                  !owner->on_rq
                                  proxy_enqueue_on_owner()
  CPU2: sched_ttwu_pending()
    activate_task(owner)

activate_task() only takes the owner off its own sleeping owner, so
the donor stays on owner->blocked_head while the owner runs, until the
owner sleeps and is woken again or hands it the lock.

To check, I counted donors that the owner itself wakes while they are
still on its blocked_head, i.e. proxy_remove_from_sleeping_owner() with
owner == current (test only).  One kthread takes a mutex and sleeps a
jiffy holding it, in a loop; six SCHED_FIFO kthreads take the same
mutex; 20s in QEMU, 19cc08c1a6a6 with this series, 3 runs each:

                                      4 CPUs         2 CPUs
  v34                                 221, 229, 216  141, 140, 154
  + resched_idle, TASK_WAKING owner   3, 0, 0        0, 0, 0

where the second line adds, test only, before the sleeping owner
branch enqueues anything:

	if (READ_ONCE(owner->__state) == TASK_WAKING)
		goto resched_idle;

The counter also catches a donor that the owner wakes before the
waker's activate_blocked_waiters() gets to it, which may be the 3.  No
lockdep or KASAN reports in these runs.

Activating the blocked_head where the owner is actually activated
would cover it as well, but that runs under the rq lock.

Thanks,
Zhan Xusheng
