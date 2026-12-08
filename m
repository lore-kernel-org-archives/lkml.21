Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713622;
	b=A5p5gDDkbNuLYvRzO1SGrnzAKOsWAkh6KiMfytPpNDDTrrkkaKNFgbdyMCN3df0OcZ7A
	 hTLc6aW+J9RFIS8QXPG+2yKpMt0cgQAvIVo/JGMxHhAKNFv+jnKVhNvUp1ES4jeevD6P/
	 zCDOPSaNfo9tNlJquLdLE2l8mu5eRdKri8llmc41rPduVDYscB3/AM3JjirbFvQqJJhwb
	 vrOydEcRLSxDWUVHKIXPXq8JdJ1VY6vb6hub+iIqwIncHzzJ/cjHqPzUAZapNbk87aiLg
	 iqCfT/t6qRyooDBCPk2yLL0FMDLtCyEyadNmlNvE8Z849SAUrEvgp9EvEQ8GQhSzEig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C9PyPDkZJ1+pvdFZEea3NBqepfXf42PgqJTyNHiqH8Y=;
	b=UqA9kUFYqD+KcbLKkwXQseVbO3haoAonyN5Jx5ZUwmcaZ9CvkC6CVRcBDSh8j6MON0W9
	 pvdKANb1aiT4i66A0e95syC41urE4coqWFxpSg7Zl+FNjpmJ+0hUhgVxVQaeh7+/pT9Gs
	 A/aHqsdZqq3dd8oibumy3OZjggDYZsFn/oX28Xg/5yDIRVER8a6QcbmTLJoQ2lUg7oKrN
	 mUir0mhvgxwIa+jl8p0Cb+TnQgTFLJqs680fTmSUU0sxg6xCt2U4469mj2Sk1uy8K0PzL
	 hHrGtHD3kvq+PaLP+Mww+FSrqii/D0uM4ebGRX9bOyADGAIq7QktAf1Ox7nXDVcZ92g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwbnulW2;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A181606A33F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A181606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwbnulW2
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso4198385ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713622; x=1797318422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C9PyPDkZJ1+pvdFZEea3NBqepfXf42PgqJTyNHiqH8Y=;
        b=gwbnulW2yOm9xwgISY9T18VD4AGDQQ4UEbdSJtgoZvIMnthu/ZmLCy13DjoWbB7EgM
         c6qCkhejvPDDL6y5+o8kOnpFPPjjRL7R8/As1sQZ0PcnRCDOsCVLqCh9KwjwbVC/ZuHS
         m4EMcnK+EHwttgBY8Muly77DAUsG+Qh5N800I7F+gIWgs3sZM2eCzkK7+XzAi4CtOd9Y
         iaXf/nB5cTPaO+h7GJ85wi3bougy3ntncqgc/SfrxLUze1A3+3I9xTJSez2OaBo8Trs7
         iJgnhinwNYKnR6QHDizFaSag4yHE5oJOs/+mMngScZg3y+MKeEib9RsPfMpWK6hxl5B7
         jhAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713622; x=1797318422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C9PyPDkZJ1+pvdFZEea3NBqepfXf42PgqJTyNHiqH8Y=;
        b=Xt+FdjDpwtC4VhSM9vaCp9AmPy9DY3F6eL3ubWl17PiWzJWa3HGjoj40anqV6BqXLq
         nFQJTQGYlPGeuDtVXQuWog0Ibt3yR1AT7ewNCat1rAaPUiNsDUUhy2UgyuBL/hLJOMGq
         T6nrQQhUf97MziNQeTh4WAaRhGL83gV3uIgKZdmHVmqTj9S1jaQfpQ3Ea6Hudg4XtmxC
         KBZqV+B6Tmm8yYN9aBKmJwzdbNL1e5GFA8IRv7iqk1U0p4+iBxrqmDCxG19sHUkJe+J/
         VS/nXDedFRrn0c1Ktj3WJefNSyh1Wy9v6i4M1J0XPhj/rzbLyPEKG2xZoDbkrU+Kry52
         4PoA==
X-Forwarded-Encrypted: i=1; AL+hErElkq8tUNHzND6tFEVZWS24n0FeX8kPa9E8Cg9hJgVRI90SypRsQp2t6zf0NWRwST2STT8kKcU0ZhWwo84=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ca8I9NT7Xq/H91xXk/fojeMkO123LjLyS9OOhzGemuLIm3I4y
	zDBdblBE9KebilK9nd4Ot3bhmXhuIq8rG+OsMjftjjd1nEFfFwmmNKn0JtABtIjD
X-Gm-Gg: AZFdTZeGXTKiFfnPuwZZpfRFQfIDm7glx4qN3uKmAFRXreNBqSW340oMQ0X6WOJI09h
	DObnwDTe64x86jXH8TY8duYfQQrxoQhYhZMO+W8W57otzVbDybaY5hGV1pn87jinzkLU4AFFNwp
	hZDhaDrHMA9obMsYQw70E+etbfL72IrmM9QL0W2bQ8FGEPJBdZyKUrel1OUhKrL83pjJqYD346Z
	yqf0QS95LAUwljcd7xU6SwAGU9zhsj+OWs8w6+729cLTDxDBi1AqHttwWZ4xoDA2e2pjt96Ut22
	weiLH7oo3779ITpOxfl5H2NH3bDvcRTaCew7KCZaW/n4lDz/b6xO0n65fw6L9WOD0SEdF6UzEf9
	3Gthd8gpSt4wPaZkax2YsoWMLK3iR3z9azr9f1oAMjKWurkmzsIremOu+X+2U+OkmjoPhZhn4Ee
	u/YxOtmjICRWJYFVuK0o56I8+2wpyX2cIFM9P6nYu0IrnAkGih8rMlopu4P8rm0vSXey0EoVcYH
	akBUvcTCwFbZSszeRDigFAU/3JKNurcZYJbjTJPe6Dw4YFERVjhSxRX4OipUpAhIHITtO1dwsg4
	v+KW7zteFVHO+sAtoekJyiyDpvYewBSXy9jYLLWXNmGtc8dEGK1BKVGlUT2ZtFwcAVaDJg==
X-Received: by 2002:a17:903:4547:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f3fe78a846mr11095775ad.42.1796713621672;
        Mon, 07 Dec 2026 23:07:01 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e842sm63750095ad.4.2026.12.07.23.06.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:07:01 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: "Paul E. McKenney" <paulmck@kernel.org>,
	Jinjie Ruan <ruanjinjie@huawei.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Russell King <linux@armlinux.org.uk>,
	Oleg Nesterov <oleg@redhat.com>,
	Yoshifumi SHU <envzhu@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] ARM and ARM V7M generic entry
Date: Tue,  8 Dec 2026 15:06:21 +0800
Message-ID: <20261208070621.3238020-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261123-arm-generic-irq-entry-v7-1-v4-0-49d245498f72@kernel.org>
References: <20261123-arm-generic-irq-entry-v7-1-v4-0-49d245498f72@kernel.org>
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

Tested patch 1/2 on real hardware instead of QEMU: ASPEED AST2600
(dual Cortex-A7, ARMv7-A, SMP, GICv2, arch timer). The series applied
cleanly to v7.4-rc6; I compared v7.4-rc6 with it against v7.4-rc6
without it, same config, both CPUs online. Config: PREEMPT_VOLUNTARY,
CONTEXT_TRACKING_IDLE, RSEQ; no lockdep, no DEBUG_RSEQ.

Workload: a small static test program, each test 2 s, 5 repetitions
per kernel:
- cross-CPU pipe ping-pong (IPIs)
- 10 kHz timerfd
- cross-CPU RT signals delivered into an rseq critical section
- page faults interleaved with VFP computation
- affinity flips with an rseq cpu_id check
- the tests above run concurrently
- an lm75 hwmon read loop over I2C (8074 reads) for device interrupts

With the series: 0 lost signals, 0 rseq violations, 0 cpu_id
mismatches and 0 VFP errors in all 5 repetitions, and no dmesg
warnings. Without it: the same. A negative control with the rseq
descriptor not armed produced violations on both kernels (51197 with
the series, 51302 without), so the check does detect failures.

With / without the series (5 runs each, too few for a performance
claim):
  pipe ping-pong:  11904-12544 / 12032-12160 round trips/s
  getppid():       3.94-4.02 / 3.82-3.96 M calls/s
  timerfd:         10000/s on both
  arch_timer irqs: 125040+118805 / 105802+123070 (CPU0+CPU1)
  IPI function call: 97556+78517 / 101934+73466

Not covered: patch 2/2 (V7M) and its v4 rseq fix, since this is
ARMv7-A; the preempt-on-IRQ-return path (PREEMPT_VOLUNTARY build);
kprobes, ptrace and seccomp. One board only. The test program is not
public; I can post it if useful.

Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com> # patch 1/2, ARMv7-A

Eric Yun Lin Chiang

This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
