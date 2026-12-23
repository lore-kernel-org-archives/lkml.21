Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053248;
	b=DPTG7MB+ZiEOoNlcxtUeu98QlY/cCZDxoXjGkHHr2KAgHAc1K0CjdB3P/GrZZbbk+wzq
	 NFyOqIC2zaKteNp5fpnFZVxJgPyYLszO56CZMVudLDp0eJxV9sXyhrFkSEufZwCx0Jlxj
	 7CG8VhP5zsMHgA0IHsC60FJQTQu8oN+erdC7jmj2FcC/FBwZ2O2ps1Tr9cv7OCKFjHAeZ
	 tRvnZaw0U9PjesSy4b7m30DkdPWJS0w3rHP/PmdNAP11rXQMEbuVsSMupQkc4+UkfgS0d
	 vhwDlERBX1MMPU1WZUYZ5BhwyUNrQp3QQrKieU6zzF9Z8ilULZ6T//u6g0DQkNnUYNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6nDg3Sx4uW5adRiB3NRPVBtiJPXApA7OrlTaYJlVJuc=;
	b=lZttJG/E0qSeh0ngWUS/XRT/gydzhzzEDtie82zdxJ7gW/9T1ZgW3wCXMROy7XWhyqg/
	 5uojeEBIM0OrWMxn9H0rohNpIJ8663uFvrDF5uDiowpeJSYMByfN7krHhFgfYrEjmdg+5
	 omru1tfz0gE1EU2wwc7IxKhz2sKmgz2cwOE76DII3573CjnQkmeu0Iw+VIXGe3529iqOi
	 6ukuHOl9ZNCnojTl90Ye5RNasz4Ftj06nukpYIxVKKHGvYchAk1Me24qy3WvVT7VcFefS
	 3DzEz2LqiH60T3jPQAW/UeC+EZAl/CW6lq/g2tLeLEJdaHDfkkUr1z7gk2QHwA6pa0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AdFyljoV;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 155AE606A682
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 155AE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AdFyljoV
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2996122eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798053247; x=1798658047; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6nDg3Sx4uW5adRiB3NRPVBtiJPXApA7OrlTaYJlVJuc=;
        b=AdFyljoVLmYMxtw8JTD/BkGdtaG48BtLO9lyp3h9SanF9FFa2oCI6Lkmmmn0T+qsY4
         QLgUAeA7JuKQbfotoa7p/qX7PymAQlMQi/bry741Bba8bxHv4F0wdGPLTPaOEGctYTzE
         OwBYBKytZcDbeaX0zQuu/5G9EGVxvlben4pSlSD2rnvKlqeA/nbSXo/jehuUnygw8mJJ
         lm2T9QC6PBXKXKg9H93h0UJjznZE9pUH12YujYrp2P5J7h4aBAlQI6cQZlLT1ciO3EDz
         q21ohpTCdmgeSEWgR6WNXi/5m9yxe0r56axNabKxFQHdIT1jC4JCMBAwVoFXFnLjkkCn
         o2mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053247; x=1798658047;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6nDg3Sx4uW5adRiB3NRPVBtiJPXApA7OrlTaYJlVJuc=;
        b=zKYCfqJQtbKqjHB4ikfJCmkVBXAHUlggcwcaGSiopj1H17FqZyjnsSCz/7Tirkd0g3
         hgpxHuTUZkUYV2E1h6SJPUGjMK/rvDnT1/6wx3C44+rbpnIwwbtSitqXlM33iBInysP5
         /2ZKXMJfaqKouKigMbE6EGrZg6LGZrlU5066WOadiOK0FMeB9/3l90Ep+oHgUCYuf1em
         jb90uxPcKbH844RtCUXjdV8aSGGZAom9iIuDPaKMTmjjMju3n62bPZ6jKVgjpdPXOoDY
         ZXPppibDcaNA8JkmP6Im/EVOH2TDnE0m2uMgVgyoLarFfpqMPtYK+q7YnBRsZg+ozZv0
         n2YQ==
X-Forwarded-Encrypted: i=1; AL+hErEIR/4RzI+eagTV8nk2Se2sSdHIerXAZBlQ9zQG21Fql/MTtI0iES/818dclU0II7IUinfwZ7Jr3QAOKVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTV0ALdgoFrihuwVIh87FKKC5xVd9KECPY6T2fafPj3rByh/mi
	bNa6rsCaRwpQyzl9XpwzvThXj2caiCQjPeeHuN/PpTbECzDHI8xYB5pxEa6PHEf3pBCmyS/RiXk
	zCdNcE+vECT8+3FjS/w==
X-Received: from dlbrx13.prod.google.com ([2002:a05:7022:170d:b0:1ca:c211:84d])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc9d:20b0:1b9:6f55:96e with SMTP id a92af1059eb24-1c9ba35357amr6052093c88.27.1798053246822;
 Wed, 23 Dec 2026 11:14:06 -0800 (PST)
Date: Wed, 23 Dec 2026 11:14:06 -0800
In-Reply-To: <20261222214859.7d05a476@pumpkin>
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
 <20261217170850.3003141-2-penghuang@google.com> <20261222214859.7d05a476@pumpkin>
Message-ID: <20261223191406.518457-3-penghuang@google.com>
Subject: Re: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
From: Peng Huang <penghuang@google.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Peng Huang <penghuang@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-btrfs@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 22, 2026 at 09:48:59PM +0000, David Laight wrote:
> That can't be cache-line aligned - it costs 64k on some systems.
> Even on others the u8 length will (effectively) double the size.
>
> I also think it may be valid to release rwsem in a different order
> to they are acquired.
> (It is certainly done for other kinds of locks.)

Hi David,

Good point on ____cacheline_aligned. I added it to avoid false sharing
with adjacent task_struct fields, but on architectures with larger
cache lines (128B/256B) the padding cost isn't worth it. Without it
struct rwsem_sched_boost is 56 bytes on 64-bit, so I'll drop the
alignment attribute in v4.

Out-of-order unlocks are already supported: __rwsem_boost_untrack()
scans the 4 held[] slots to find and clear the matching pointer rather
than assuming LIFO order (covered by test_interleaved_unlock in the
KUnit patch).

Thanks,
Peng
