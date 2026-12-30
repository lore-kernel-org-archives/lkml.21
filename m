Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637665;
	b=qH9Qa6KiEkmZ3CbC9YsDMWDLW0LZ8qqGbQXIZF9Xr8a+WSABCViDLMMKJuO9M6tQyUHm
	 K1KZq8u5hl/A4KIP96x56aqWiFKl4OOOf8E9indi9LhaSeSFakCrhuRF204hwRGUoE9ir
	 J7civJ0qKPnW9VU7HKEQ+96tD2lTYXfajJvyEN6AeMpIrxh71sfXEHIRZoPdFfSQQNQI3
	 Mz+83RkJZ7d7T7L62dKeQS/vKg19ieYmJXYKSpgN/oRxqLGJCedJBApqHLLpd5/yiG3mP
	 qU7enjyWTCF+T/JvjuUPECQhOnoCKR1cNxx6J8WuSU/b7gC6XpupE16x5gtWGJkMzgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637665;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rT28FjIoLMRZV+vwIBemI+Yo7dLKWMrUcDU8OLzfBsI=;
	b=kQvtSjErxoxEcSl3SIkYhl8Xq1b0A6JT0oRr/s3Auq6h/Nzk5/3YZUBWqq84jkaSILF6
	 wD08U5WfbutZI668wgKl3e1wb6r9TIZWsdg1FongXyz1JzLTEBldAe21ovskk0EIU6a5w
	 rlcfxWV8mXALxXwLsjmqwUP8yzX0uygimwg6T72wqcXCglijBfWoAXVw00aKppAhRWson
	 x9XP3ymvc3gOBZ921rEv1jfoWfmeiTndNdu9bS26pfe9QELe5KhO2jwHvgy7imC+RSToS
	 d1ZbIhdsjHjoIdnlZvTbDENdKepeXuvMGSeMG7JfngnOGp6plmoM2bAdJa2PMBkDjOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="f6d/05bB";
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1C2606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E1C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=f6d/05bB
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798637662; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=rT28FjIoLMRZV+vwIBemI+Yo7dLKWMrUcDU8OLzfBsI=;
	b=f6d/05bBLsCxaXjpquZAX/uF3V+dvIpQLgLbvwwEv6EFOoLN3BPGRRZuIHSNIvrzJAsef9HALaQ6CPmVbyCiX05wwYlxSjxnAlc4cySSeURRZfX5vQyUVa7ZRgqh9ZN+A53ohIJQ7QUdy4x/GXWvo1ah0k3fixnByfIhoAu/vWg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R391e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XJ5e.zR_1798637659;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XJ5e.zR_1798637659 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 21:34:21 +0800
From: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
To: muchun.song@linux.dev
Cc: akpm@linux-foundation.org,
	alex@ghiti.fr,
	anup@brainfault.org,
	aou@eecs.berkeley.edu,
	cuiyunhui@bytedance.com,
	david@kernel.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	jszhang@kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-riscv@lists.infradead.org,
	palmer@dabbelt.com,
	pjw@kernel.org,
	rppt@kernel.org
Subject: Re: [RFC PATCH 1/3] riscv: mm: Add an option for global non-leaf kernel PTEs
Date: Wed, 30 Dec 2026 21:34:16 +0800
Message-Id: <20261230133416.75923-1-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <01765099-C8BB-4191-BA1B-4616D2A95410@linux.dev>
References: <01765099-C8BB-4191-BA1B-4616D2A95410@linux.dev>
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

Thanks for your feedback.

>Do you have any performance data to support this? As a distribution
>vendor, it's hard to decide whether to enable a build-time config
>tied to specific hardware behavior, since it breaks the generic nature
>of a distro kernel.
>

I don't have performance data from real hardware yet. I hope to get
access to suitable hardware in the future to evaluate the potential
performance gains from this optimization.

>If the worst case on unsupported hardware is simply no benefit (no
>regression or functional issues), why not just enable it by default?
>Otherwise, if it can hurt certain implementations, handling it dynamically
>at runtime (e.g., via an extension or errata) would be much better
>than adding a default-off Kconfig.
>

Regarding the Kconfig option, the RISC-V Privileged Architecture,
Section 11.1.3.1, Addressing and Memory Protection [1], states that:

  "For non-leaf PTEs, the global setting implies that all mappings
  in the subsequent levels of the page table are global. Note that
  failing to mark a global mapping as global merely reduces performance"

Setting the G bit in a non-leaf PTE is already defined by the
architecture and does not require an additional ISA extension.

For implementations that do not take advantage of the G bit in
non-leaf PTEs to reuse cached page table entries across ASIDs, I
would expect this change to have no functional impact or performance
penalty.

Given that, I'm inclined to drop CONFIG_RISCV_NONLEAF_G and enable
this optimization unconditionally for the selected shared kernel
mappings on RV64 with an MMU.

I'd also like to hear what others think about this approach.

[1] https://docs.riscv.org/reference/isa/v20260120/priv/supervisor.html#translation

Thanks,
Fangyu

>Thanks,
>Muchun
