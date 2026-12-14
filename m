Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259128;
	b=Kt/WVF8W1FXQvoBSGeKrS0a+gs1VaUBYw9yMhTj/6KaORX1mYu/TBZw2wuGNFuQQKCCP
	 o+tsrOzeSAanl55Fm1k8wDUatGakFWWwdeSdfvc0QSM05ooTeqw0x2T3bjr51JwuDDvYe
	 iXqqvFTcJeFJKweUBvAk3U1LSTZ2Bf/tD3uig18RumpPHpu/I3pdBAZVgWE/ZTF/eo/NK
	 wFeA740MyobIXX2zUwMyMz5A8JNqwDvHhZMyW87MUwIKSXeu7J9NZ65IGDcZJ35jiwuu2
	 lyKqlcw8AISk9eD0LdZdC++Okgv6ufDMgQ+8q7RCA7k+E4dDtzlyiRHHX9FpbqCjIVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259128;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c3Y2HSrsVj0I69aloLRV8qeQ9mh/Bk+IG6meOZGbWH0=;
	b=i98qJ9IoPmnCmJXIHEdQ4occur/DCJSNYQZiyBsllsuX+7M+HNaZ9hdM9vfqwcFA3ayZ
	 NyvxeSKRr/hvi+FLg85bD7a+lk0leAz8tVJ5MFY3uakM6Z89P3qlVTyGiClo/Qi0Cfxoz
	 /BNSSGTyfcZ8+RoPTeu/WH1t9+jBGbrEyugadGwhzQ1DpPjST7UnJlLEtGippYW/HSqEc
	 nLG+4DTk2q39U6erlVKJqb41giQUIPQxoilf6v+mn5tal/EBAL8fZWPRqItdAZfs5Ac7A
	 rOQbyvQHtcKfX7cjUYBU1yNcqnbw3ShrT+kMAcJ7a3BgSI7uqhoQ4pLcawsE/cRmBwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=WXNZvyT7;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75048606A69B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75048606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=WXNZvyT7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259119;
	bh=c3Y2HSrsVj0I69aloLRV8qeQ9mh/Bk+IG6meOZGbWH0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WXNZvyT7/dVSYH0aPhP1W3C6uf33xQ+EIuiZuCEP+RERK2f8w6IM6kP/pIekKm7R/
	 NTkpmZWt1pmSHooyIWVhfqQIYZB+fh/U4L9BeDheLcE5/JpZWOiYkCFcOAe7HqBYV6
	 A2EO5lBK046rpNgqZBN5+543nFjNl1F8kpORgPnINN/o9myaLkuEgheoRGLUGxQW+o
	 YUFgS0zbZ2YvJNEe8T7rC+AjRaWPKPBYYW3ytP7MmHGkgmTmfCR0VltTMuBhYE3+qC
	 y85tmqVeKKxVipyCh0yfnOI6dIuUhBtaukjTehfa+pFrSrT5ENlFsltgZnknoJjir8
	 X13xfLOj94yLw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qM3b9yzfvQ;
	Mon, 14 Dec 2026 09:38:39 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 18/58] selftests/sched: Test SCHED_DEADLINE bandwidth across a root domain rebuild
Date: Mon, 14 Dec 2026 09:38:09 -0500
Message-ID: <20261214143837.763930-8-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264141@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <267ad774e07957723d8cb5b27b60cfc5e42affea.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264141@kernel.org>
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

> Should these three cases be added to deadline_bw_test.c instead of
> adding a separate deadline_rebuild_test binary?

No. The three cases test one fix: "sched/deadline: Keep departing
bandwidth across a root domain rebuild". They run alone in a few
seconds. deadline_bw_test runs many more cases and takes much longer.
Some helpers stay duplicated. v16 keeps the separate binary.

> Can sleeper() return while the child is still runnable, before it
> enters pause()?

Yes. The child writes to the pipe before it calls pause(). The parent
can then make it a deadline task while it is still queued. Its bandwidth
then stays until its 0-lag time, and the next case can see it. In v16,
sleeper() will wait up to 1s for the child to sleep (state 'S' in
/proc/<pid>/stat), as deadline_bw_test does.

> Should test_move() skip rather than fail when set_deadline() is
> rejected in the housekeeping root domain?

Yes. The test checks the room in P, not in the housekeeping root
domain. That root domain can refuse the task of 400ms. It returns EBUSY
when it has no room. It returns EPERM when the test runs in a cpuset
that does not span it. The case then fails where it should skip. In
v16, the child will exit with its own status on EBUSY or EPERM.
test_move() will then skip with a message.

> Can pick_cpus() silently truncate /sys/devices/system/cpu/online or
> /sys/devices/system/cpu/isolated when the sysfs output exceeds 4095
> bytes?

Yes, on a large system with a fragmented CPU list. The list is then cut
without notice. deadline_bw_test reads the online list into 64 KiB and
checks for a cut. It reads the isolated list into 4 KiB too, with the
same problem. v16 does not change this. The v16 cover letter will list
it under Known limits.

> Should setup failures be reported with ksft_test_result_error() rather
> than ksft_test_result_fail()?

No. These failures are rare: pipe(), fork(), or a write to a cgroup
file. The other deadline selftests report them as failures too. v16
keeps it.

Thanks,

Mathieu
