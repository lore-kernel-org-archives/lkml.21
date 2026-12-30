Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633127;
	b=gIzds1vWAlITOkNJ9iViuHsvQo3WFL1Ah1ASYUP5HI8z2QqEVv+16YNEElKz2PFAElrm
	 0DiEmzwD7agqN+l23Sz3DgzpfPwcjBNfy6QTt3/Z3+7NIlV/7TECzMkaQL4gFKZLj7Vzt
	 5KKP500Ntr7viYOvvNzm3NUf3aaGXmb52MIk2HY+yuYhmqpUZBiE9oK3mySM/jq9cNiAp
	 HkjSvbqaR6qCEr3y9dEb3yqBMg7Gx0Oo1KeA2nRIk67p8AJc6+i0Mzna1PoQ2Jk9oFxku
	 +g5yvPBWTJXbQ9g4pcQrWIOsSQJVouazFiunlLmXvzgsG+KJhxhSjwAp0DMCJNB1u5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pxVfOviDuuJwkBi6Vb9VMTnhOc3/KSszsFd3CpHhHew=;
	b=K0AguIQw7rIe+Zb+uxUAyfc71wksC7DqZuqHfZL8eI687yT3nZ1OTn5zKoAoKqyHIjvt
	 DQeL1WP/SzoNJoRG8PZxWgEtTVE1gTlVYEmz76YDmMwd55MsGlSRoKNLxqOBQZKvJ2Ikl
	 bh5zazCqC0ljULFl5Mn9ODjuPYDFVeoDSkC35T8Ck4JWy0fn+VVjtskHVFBUrLlNTWehF
	 onofGbtKNzRIyc7tbna3m+wPJADFH/GXSTDU2IUKshaK1cgPlE1aXmLw0Faw1HrvEtPzk
	 v5RMePNfdaMbTKNk4EP0/IrFaVIhp7UWLUjDt3qW5okt+u0tcS/wp7zp2G7QTijBdcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xz0OWTFo;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542B7606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 542B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xz0OWTFo
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so4747465a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798633127; x=1799237927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pxVfOviDuuJwkBi6Vb9VMTnhOc3/KSszsFd3CpHhHew=;
        b=Xz0OWTFoF336ZYMfsWiHuN6kr2wY67NbUOC7DrL+OEBZEaSvv0ETlvF6odn/LD0ddR
         RHlJgOS2LMjxsIMbAeR0XinmqcPKJkCZ7RuNdlUt27v+M5rE0sKyD4GkKHpi+k8YWsPb
         Z5iMTdQQBe4AnL52lyKUCxF0ykWpILSZSmlvi8SepYwW5ddkZBR/p5wHnznMozEejlqw
         AHOnFwx0i6cXqW0vwhs+ygUgcAYzKj7FX9OX3EGEyftpyvQFqdPyYicNOp89Dlf4J2G6
         cr0x6U0/7Od6nBPA9mIdqXAZsvxVXqZRaRcG6KKoJ5QGls+Ux+d1Zduez2e0ybmrMkQc
         49iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798633127; x=1799237927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pxVfOviDuuJwkBi6Vb9VMTnhOc3/KSszsFd3CpHhHew=;
        b=vGOtrRGWvZXAs00VG+MKsidb9HoLO5fXfQuISYS6F1ISNMICS/hI0orqU2X6dTmkom
         o7MEoVUbiLGjHWbJH2BoOPrD7/yy1Jh+ifUrHg0f/CsOBaXrwGHTQlTDL8Ljng0+72G/
         9jleBwo5FybX3E2loH2uCFJ5D5nZcU72AEQFwy913f/bG/GLW5lv1itXRPEiTzo932y/
         ikotxIAhOHYHbSO7ywXU2WAnhZl7qcvT8p8jZkH7T+3x3QWIJp0krQh3YV2qacZUqCLl
         mRBBjfunr4yM5gzDEl9sNBYG1L/WnWDzEX0+JAKAbO3w6dyhEY1KEtwzrwjXSMQfGA1S
         tlWA==
X-Forwarded-Encrypted: i=1; AL+hErENfYEsscPrR+zwDe1F8P1KMprnSyKbvO7/f+ksx6nd+xpDNwhhEO9W5g+CRvRH1I8QxAvfMcLYyw+mZTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGowDPRwdSVDoX6Dh5WVl1KAaJh4naLwNlyfdnGC/wBHO8IJkI9
	iODOZfKkApV/QCGLo3mulch25gPf/1z2AkqdwTgzH2AMriUelGqbzynWyWgudWM4
X-Gm-Gg: AZFdTZe5rBHdFxi2XJJvwVHyB+je8Gh1UrCPTNooa856DyI3B2zCPs6gfMWcR5a7aix
	xXm114e9WrN6s/op/57sClWm6XBysZcm3vqbw4JoRONtoEf5CCer3njwVaetIGgdRfFkolhjNbH
	7wBXuwwYN29TLL/hmzR2LM+4cfhGH+/fVSpGorPKYKa0k3p1btZXtiuYvtBbbEpVEc6te/czAUq
	dxXre340fdDVI+rwMzKe73dCyX2QzQnh/WD41P5iAnte6frv0JNbB1OujK1gmiil6zqHFY0VQRX
	rNQU9+I9hm1D8jFR4h0TPa5royb3+OWHBe/MUwgYFIbHZ3gNNm1DR9gW/o6ExVbTVWCsXeg3iO/
	ofO0HNW2Pjudapnlm3IRNgvV0x3evuv5Odx0YOPPxZeHxCMMUy/GYWED2cQs0gbKbcUPzHnqmup
	ZM1uhYf7dggfcAkdPTSIuUtV2OjYyWDt6/Jbo8KZaR8Qk0Za46rG2vSYljbg/jC+oz9sLInG94Z
	sI40WPK9S3se5YPhMopIAFffAbmwge8BZvRFtc1HsOeYTqkGcwHfcOgl6Vg8LyHdoEMoJAFYRcG
	Tc1jdhvntbH9bLiIevGtIarZIr7Y9DoY2vKQmzcDxLqoBZz7q3X5604gbNNDK6+Z8s5Jjt504tu
	hblhqOVRLtkZmx5nS1tX+7dSeCKcLQteUrc2Fx+os4/wuCLiwN/heThYw4Q/GLfYD+rzNqbfxYd
	FgYOuF/Q95ysoHyLoKyPtUljKF8Qz80oV+DHdplPAX1gKNZ6Rof1A8J1Bw
X-Received: by 2002:a17:90b:2f4b:b0:3b5:a3:4424 with SMTP id 98e67ed59e1d1-3bbbb7c652fmr22117008a91.38.1798633126540;
        Wed, 30 Dec 2026 04:18:46 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm5640040a91.16.2026.12.30.04.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:18:46 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: akpm@linux-foundation.org
Cc: liuxiang.277@bytedance.com,
	ridong.chen@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	david@kernel.org,
	ljs@kernel.org,
	kasong@tencent.com,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	lianux.mm@gmail.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Date: Wed, 30 Dec 2026 20:18:39 +0800
Message-ID: <20261230121839.856497-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229234723.39064743b9881aa292e14176@linux-foundation.org>
References: <20261229234723.39064743b9881aa292e14176@linux-foundation.org>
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

Hi Andrew,

Sorry for the duplicate. The first copy went out as HTML, which linux-kernel
rejected, and it squashed the tables.

On Wed, 30 Dec 2026, Andrew Morton wrote:
> It's ambitious but I'm thinking that what we could do here is to not
> put readahead pages onto the LRU at all - don't add them until the
> read-IO completion interrupt.

I had a crack at this. Adding them late works, but putting them at the tail
makes things worse, so I don't think it's worth a patch for speed.

Disk reads compared to mainline with Xiang's patch, in emulated guests (QEMU
without KVM), with a small memcg, 8 shuffled blocks each (95% confidence
intervals):

                               late, head         late, tail unless
                                                  someone waits
  16 sequential readers        1.00 (1.00-1.01)   3.00 (2.93-3.08)
  1 MB files, all of it        1.00 (0.98-1.02)   1.17 (1.14-1.21)
  1 MB files, first 16 kB      1.00 (1.00-1.00)   0.67 (0.67-0.67)

That's the classic LRU, and MGLRU looks much the same.

Your rationale holds when the speculation is wrong, but I only see the gain
when the rest just about fits. With 4 MB more memory there's no difference.
With the 16 readers, nobody was waiting for 99% of the pages when their read
ended. At the tail they get reclaimed before the reader gets there, and that
happened at every memcg size I tried (48 to 160 MB).

I also tried the tail only for the part of a file's first readahead window that
nobody asked for. That fixes the sequential readers and keeps the gain for the
first 16 kB (0.66), but reading whole 64 kB files took 2 to 6% more disk reads.

Others have run into the same problem. Lei Liu's RFC with a separate readahead
LRU [1] about doubled the file refaults. Ehab Ababneh reported that moving mmap
readahead to an older MGLRU generation (6cbdd9726fb5) cost a Cassandra benchmark
about 20% of its throughput [2].

The filesystems turned out not to be a problem. They all end a read with
folio_end_read() or folio_unlock(), so I mark the folio when it's added, and the
first unlock puts it on the LRU. It's about 110 lines, all in mm/.

What late adding does change is running out of memory. Reclaim can't see the
folios any more, so I had to make the allocator wait for reads before it calls
the OOM killer. With 56 MB of a 64 MB memcg being read from a disk that takes 2
seconds, OOM kills were:

                                classic LRU   MGLRU
  mainline with Xiang's patch   16 of 20       1 of 20
  late, without waiting         20 of 20      20 of 20
  late, with waiting             0 of 20       0 of 20

That MGLRU figure depends on timing. In an earlier run it was 5 of 6.

That's a contrived test, though. Have you seen this happen for real? If so, I
can clean it up and test it on KVM. Otherwise I'd leave it at Xiang's patch.
That one is needed either way. Without it, late adding does fix my slow disk
reproducer (0 of 16 guests ran out of memory, instead of 16 of 16), but it
doesn't cover khugepaged, because that isn't a read.

The test patch, the loads and the raw results are in [3].

Matthias

[1] https://lore.kernel.org/linux-mm/20250916072226.220426-1-liulei.rjpt@vivo.com/
[2] https://ratatoskr.run/linux-mm/2026/09/17493463/t
[3] https://github.com/matthiasgoergens/readahead-lru-experiments/tree/v1
