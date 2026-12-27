Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360420;
	b=DqU5o7n9aYBn3sRFI7CGG89MNZwCOhlrEmM5cNtqgsqTjsSPDQgnyaJsnLMNyWfLFSJX
	 NhiYKoEjWGeo/PH9mnCIaZvT6+1dNqdhDaM3QX6GNaagRgFTkoCCwJGak1hLIoqCGuVJ4
	 zJ37yqYtvp2qTg4OM9YBmMy/eTJfRepQI62KJlg575FTrA3rpXRnxxBAApD1XWsKUnCns
	 hIl7tbollQlcGXO83GNjzP2qEywYnZjoCYYZ9fNRDujXR3b94PEiFL53qTPb8WZ8ktRTx
	 +kOYxvr+AAHxw9agC70vbG7+DsDrZMLFcw4FylplTAlGDT1qMSEfb4QyNK49lQzZ1Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ddfOfdJh3uAmy0s/Yx30gPFuhFxctmeYWSL1Dn7ZYMc=;
	b=DAKDd9panjEDaUTiaAaFLYTrWyjjz60lM2qYTToXW1cxOSNXA6j8B6eWSt+P5XPVRAl2
	 RrRosE/r6RRazcS3r/30xWciVPIOMu0/ypZsGI2VQsWdxv+NqUSZvcidngcmmMs+3A4lj
	 yP4uxVirspdODYMFxMuWuCAxfJwpLfVUiNeXhENRd+evCQvgPKWl2/AT15R3V6QQv496h
	 8a2EzG9fhNvTY0ICdmtRVbRz2qoTA6yQbZvLqZhftv614iQLrkuBRc3JrzBBPmOyUtvDt
	 /M2sHVZ6Ndeje0s0aj4frk5aLe5gGiLzptxhnz6wYThkBbxSBKSgle5inapLtsVaqtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOvbwnyM;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB979606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 08:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB979606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOvbwnyM
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efb90d8790so2786326f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798360418; x=1798965218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ddfOfdJh3uAmy0s/Yx30gPFuhFxctmeYWSL1Dn7ZYMc=;
        b=XOvbwnyM4WA+qkA3RgW5w7Hx3L4/tmB+GNgABGEXIV2NaiP7REhVH60JJXGwyK9456
         +DPtawaQdjd9HEPXaknuwIpxQhUvBqykACbnHQyJ9nWnYb5++PuIQa6XrO4JPSBnBhHS
         Jwu9Q3B1qTMOM0tFSDGMKHRCv3avNh5zXXru1Ehcy4ZyOGkPBHZcUbuGRQc1lzk+v+xn
         kAvA8pY53uWkM+HLWt7PKlkVH05XBGcPY0mS/fcVu66voPEZPOjz05kc/yLvm4X8Nqpa
         Cib0WA/j58FNPWWuXnit+74RKiNJXSwVpZUBbiDKxBtAn1R7po4WLWSPJwpUmjXz2eVq
         e/tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360418; x=1798965218;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddfOfdJh3uAmy0s/Yx30gPFuhFxctmeYWSL1Dn7ZYMc=;
        b=fIppbUOv1JLeXBam9rhJvt0gFl/vyYepQEM/mm52h1UaHAUJwsLc07lNA3md2YGRA4
         3wbfJ8ctrOyvngGp+nUPRN0AH7hpBNKJfxlTC3iCsnCLBpGouHC+v0o/HPv5M9Ns1pb3
         4Y1w1xs8XN20842eGU0EVvbJiqSdObjiTFESB7Zb7bRNPSgyS7lJTigwZ8vnSB4xyYiU
         W1F+pS2J0wQCJF5z3Zm/8OLj56ER4JSWQgyTDG9WKQwJpGaqhMkgYz55+ObdiooH1kd4
         TrlAxcP98l0YpahcuQEfQpNZp+CGrNZRRbcToZuGFsD/fKu0Jt+QirJ7u8Uib119DE9H
         9BJw==
X-Forwarded-Encrypted: i=1; AL+hErEVTD9DiJaTcz6NETXuAdpam1mxgwG1gYyzx8z9T8F5graYaB2TC8Teu0IyqWr2abWI7Z8u1DQpG0BJx7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFtrwhJ5/cFoZ+AoRlwF41tOS9tF7KLUaGBQLuyjZi7lUy1/Yn
	fMkp0RWgbRAlAWYML6f+ZHRGul3t7sNUeuBFsIDjyyY5u2GLIKzOKBlh
X-Gm-Gg: AZFdTZfR2jTVuZugaefyVbeE3jTEyBhNGV1qKSrzHCPw7yCAd3/ePPpwC/GH13S9i/M
	VfKKudWiBiz3mqalcNXqZjsXVYTMWpHwdwkDwTk8vOHHXXMuu213pfAHm5C41VeIiTGLYP+AFTe
	W4TfZkUW4JXB48W2CQSS1cCE9QLSUQapOitGlcfME23tzk722BhX59Otz9o3ybFol4ONDKn1mZe
	RNneigwqnfDaUIMLNBh+4WbRKmg7lsLRUnt+K0YWA24AleloCIAyisTAFgAQcO/qEYlNmONY5Rw
	tbxN+culYEzkNLxevC6DyzXbYOMXrpWUpby3ZQ4dNmhubSkp1biYjIu7WouKEexbi9WrdScyyXt
	gu2qbzNbdhKm9OLIVBbnPDfVWDVWuZ72CrBOnypadrK5gZQQestrbN27llpFz1MwIh2DDFVMZxy
	7SeoydYtJKqfd3U2hus/vzBZ49BUda2/uz+YdIbBHXEM6Rm0bwihYEQ/q1Pehy5YBNZIOerHYmM
	5lWog0pM5dbfcOhB0dkTsCWyj2+Q20ATlywsOXOeBJN16hbB+Gq1DuWsVYXA1WDSNK8UdhMcWOZ
	MFaV/sXk7yyZ3NgcYOBrw7iOYDrzfOpyNMnR7QxSBUiIb5w6Cc53EGR1Uf3GLbQig66kwfis9oY
	QWE6Ol7ReB7d7+D+qHq/yduaDsI6KTsbOf7b1G3a+9Wi8nYJ1xdtYKhYTKIxTMgUuViOKftb4sV
	uslx+KqbM1HNFS03BGq3OswgG2e6EB5l5K9JevAYdQyo8+Jc1G6UqVCQ==
X-Received: by 2002:a5d:5846:0:b0:4e4:13d5:d8b6 with SMTP id ffacd0b85a97d-4f00dc045a3mr28384297f8f.28.1798360417682;
        Sun, 27 Dec 2026 00:33:37 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-b0b4-de01-b070-20df-470b-b65a.310.pool.telefonica.de. [2a02:3100:b0b4:de01:b070:20df:470b:b65a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm31406088f8f.51.2026.12.27.00.33.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 00:33:36 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org
Subject: [BUG] sched/fair: Task in a cgroup gets no CPU time for seconds
Date: Sun, 27 Dec 2026 09:33:26 +0100
Message-Id: <20261227083326.7685-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Since 85570f10a4c6 ("sched/eevdf: Move to a single runqueue") in v7.3 a
busy task in a cgroup can get no CPU time for seconds. Current mainline
(a79543c10b20) is still affected. This was found with a stress test that
changes nice values in cgroups, done with the help of an LLM, not with a
real workload.

The cause is that a runnable task keeps its old weight until it is
picked. This was already discussed in the RFC review [1], but most
adjustments were expected to be minor. A write to cpu.weight can change
the weight a lot at once. This happens with the default cgroup_mode
(concur) and also with up.

The easiest way to see it is with two busy tasks pinned to one CPU, each
in its own cgroup. One cgroup has cpu.weight 10000, the other 1. After
three seconds the 1 is raised to 10000 as well, so both tasks should get
half of the CPU. On a Raspberry Pi 500+ usage_usec in cpu.stat of the
second cgroup did not change for the next 30 seconds. In QEMU it took 17
seconds to recover, while on the parent commit the task got its half
right away.

When the second task runs with the old, small weight, its vruntime jumps
far ahead. After that it isn't eligible. And because it isn't picked, it
doesn't get the new weight.

This also happens without a write to cpu.weight, when a heavy task in
the same cgroup goes to sleep (nice -20, with the runnable task at nice
19), or when a task joins a new cgroup and then moves to another, busy
CPU. In the last case (not bisected) the weight of the cgroup itself is
stale.

As an experiment, the weights of runnable tasks and their cgroups were
updated in every tick. This removed the long waits in these tests. With
nine or more busy tasks in nested cgroups task_tick_fair() then took
more than twice as long (function profiler).

[1] https://lore.kernel.org/r/20260318090255.GG3738010@noisy.programming.kicks-ass.net

Thanks,
Karl
