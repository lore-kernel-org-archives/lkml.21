Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965180;
	b=U1cbDAkz47KiR/mTcdSP3Mpd7jkStSUTqV/vcu41oAvAjjJIGAMispoaW0nT2dwiuDYZ
	 emiM+qT0QRqA4ALHE1XWV7AUneKQv5wYHGND9F94p4jnjce8vdTlLe5QLUAsbkz+rHHDV
	 mPWhBTjRacFp8kPaRmB8EmK2CENrtBmp0YV3RB0WPG/nXl/DUfDQVLph5YnKlHkKy4MWI
	 DrGRXtHqONPAcOVwbeBa8qidoWbtNeRKsas3f5uPkYUi9dDHjkCaAMgePbB7QGR3KCgDF
	 RWhrAx37adM0Zr+SqbCtP+bTno6O2AzV5Gtc/jDVVlCpoPDJSfm3E++ikS5oNXkRvYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FJKNq9cZCf8PdBswktqz24+9Zzzz77L15DndS3d+KHc=;
	b=erj4TL6YAh3SZUj9PVncHoIKbCfVl7cbqsYJ0x+WMAJ3REFtemfoPbMKilt3ekuHy/xF
	 PTsJRIkVqC4JrG//4UsQnxxCnsxUOFXCnG4F/nW33/pSmfM/FobIGXZNClNys2BHgL1jq
	 5NTd8XA0+YDKxX/auYEXmhtqU5j7ApT0zXgXVaGqBmku4O74VLxwrg1XdqBMKLMTvzTTO
	 7KJRvmgxUPWjyG7h6W4pbxFMUjqyHqBujrKlWtzawkBScg0ureX7NgCluaiJKWvXnK7Qd
	 hRcxIjXt67obNLW1xTRLHc6AGwcJMjYo6u+EjuemESIp3GgV7HQeZPnRXztXvQ9l3qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSx93KC6;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E53606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E53606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSx93KC6
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab8092b33so1752203eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965179; x=1798569979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJKNq9cZCf8PdBswktqz24+9Zzzz77L15DndS3d+KHc=;
        b=ZSx93KC6Ymc0ITqJo9IbI7FI1VR7TXWYrn3PRBVi2wlQlhWQr/XDk1qvMAt6bAOmOZ
         lrk1T8IL5HzxNdGERrE7gsDUO4S0SLYRuMwPcydKVaiHs81Tz/x7r9i4O1PfjbaZ84SW
         CsRA/O8XccVNJ9+q7d6kHAF/SOeS084yi2K8VeHDVtWKU6vfn+toMERkCTlIyIfau3WK
         YidOvuRmkzkGDAPTNPn+xac1beb3LD96J8JlfItrLhhde5wlEKVaqsc3qnU/QIPGndb9
         PTfzp1yW3ukBNPHBJrsznk4w5UfjZJy5QpkQJL2FAONg4qTqQZtiAR1fmbnAG/qUniER
         Cqwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965179; x=1798569979;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FJKNq9cZCf8PdBswktqz24+9Zzzz77L15DndS3d+KHc=;
        b=w70rilLnEn70KN+OwuFxgje/y7AyNRoSKGU8/fj3SXvxz2B17P8CJco/Y/t39Bw9HY
         NfqoO1HJQ3fYZKkLuJkHmVl7HxiGJ4NwszhD1O9KkBuz33hqzydgwjIzDUUqvzTJt3F0
         tW5DQDn3QkvELeihA9ndIScqwl6NbYoS+Ct/+PCg2x7IInxWo07rWsPEXl8jYJc5Pmip
         fhqhnNcdVPS3EUsJk9JVaSYNMca5Hc4++hH5gu2bd8Lxoq4OQ9H5kLgtTv2XI9WqrFYu
         EdX/dvnOhmodHkTZi+Jp70WCGTG/+BDnxoo4dD8TY2b0i8cqtL3dY8uTMs7pz1QpKteb
         W4Lg==
X-Forwarded-Encrypted: i=1; AL+hErGU5H2H0mBjSk+/KFV/+ecYAqlXAgsboowfYoKJ7tspDsgTHPWpdXdW3aOLVs34zwhjlVsNZOuPxkB1P+o=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5BL6nkdComghKTK0HTcD8fZTtMw4PJBv0CmsxM/f+IaUAqazJ
	iOAViTkP3HrtPx5wXzpAQ2+7ms9mnJt8pz2jzbyHgXe4IAbU2xe4wG3b
X-Gm-Gg: AZFdTZfIE0qNS6V9VA2TXQyqt+dhOk+WnCg5gsWOfjohLPNcG0bD06qg3KrFsoVmglV
	CDmNAgMKHMme1q3lF+BDqhINIoHJ3bhkjy64R5Fjgr3nHzrh5LJg3X5lhsilT3vuqg6X6h9n+Z8
	NtvwB6+urfS6Ur4QGAM4T6i/M8lyoNguIxz2me4/HNl1XjT5v2Wh/ZSLfq/SBWlwW5jmW5Kwkuq
	nMs1lQhnN8ly/tn8RqCa71L1eVZ86goczxq/miuTSvdMxJ8+pbKPPuSKWrt/bkSE+nweZuEt6Ff
	Mf7bN36V+A+HDbDB2GU13ZM0yMPHMfjzp11n6bQ05i+mB+55H7Xq+ETfP/qjd10HZuR9QfiL9pI
	7NvLdjb19bi4BDumWGwElkEDdWPucNirtPWjj4SIZskc/qgYnr5YMl/QBKUWVBVMyoysNh3qm7k
	NHe/NqLbqFIB+lmTunbEXQoQKwgYAYPzqXTChcFC6EtkuXpS6PsA3QnCBMNNGVnxrZcKsuoUqVD
	5FQgBEYDjq6okIw28XZy+F02V72MeF02h72zZMnQC3qrrx121i9CilnGgLZbwyyXVYDzw9JEUKQ
	7Hnn+mTZedylDIFr9XEIdM5GFH++oztXBV9AaedHjVoAb3IEuQK0LgvposELAahaV1w9mcqEhVV
	rAWBPMpv0gvsClvgsLcGa5wY=
X-Received: by 2002:a05:7300:6ca8:b0:38a:5954:46c0 with SMTP id 5a478bee46e88-38b2787c109mr3685692eec.8.1797965179447;
        Tue, 22 Dec 2026 10:46:19 -0800 (PST)
Received: from taehyun-Inspiron-16-7610.. ([180.64.179.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm34842904eec.21.2026.12.22.10.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:46:19 -0800 (PST)
From: Taehyun Kim <taehyunkim.mail@gmail.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	Taehyun Kim <taehyunkim.mail@gmail.com>
Subject: Re: [PATCH] sched/fair: Cap per-CPU group shares at tg->shares in calc_concur_shares()
Date: Wed, 23 Dec 2026 03:42:01 +0900
Message-ID: <20261222184201.108586-1-taehyunkim.mail@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222163945.101132-1-taehyunkim.mail@gmail.com>
References: <20261222163945.101132-1-taehyunkim.mail@gmail.com>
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

Following up with a caveat found during non-adversarial workload testing
(Linux v7.4 KVM, N=8 vCPUs, sibling cgroup v2 with cpu.weight 100:100,
5 runs of 5s each):

Capping shares_max at tg->shares introduces a load-balancing regression
for unpinned bursty nice-0 workers when a sibling group saturates all
CPUs (1x busy coordinator on CPU 0 + 7x unpinned nice-0 workers doing
5ms work / 20ms period vs. 8x busy nice-0 sibling):

  staggered wakeups:
    concur orig:    wakeup p99 1.41 ms, completion p99  9.75 ms,   0 overruns
    concur patched: wakeup p99 4.51 ms, completion p99 18.02 ms, 469 overruns (>20ms, total across 5 runs)
  synchronized wakeups:
    concur orig:    wakeup p99 1.40 ms, completion p99 10.99 ms,   0 overruns
    concur patched: wakeup p99 5.62 ms, completion p99 17.96 ms,   0 overruns

When 2+ unpinned workers transiently land on the same CPU, capping that
CPU at tg->shares flattens the per-CPU load gradient (1 vs 2+ tasks look
similarly weighted at the root rq, attenuating per-task h_load), which
can cause sticky co-location similar to 'up' mode (where 3 workers stayed
co-located in one run). This may be part of why calc_concur_shares()
originally left shares_max uncapped.

For completeness, pinned bursty workers (completion p99 9.51 -> 9.51 ms),
fork-join serial phases (mean 28.77 -> 28.68 ms), and cpuset-constrained
groups showed no regression; intra-group nice asymmetry (1x nice-0 + 7x
nice +10 vs. uniform sibling) traded -9.3% aggregate throughput (3.12 ->
2.83 cores) for restoring CPU 0 sibling p99 (14.86 -> 5.26 ms).

Feedback on whether this trade-off is acceptable or if a different
direction is preferred for 'concur' mode would be appreciated.

Thanks,
Taehyun Kim
