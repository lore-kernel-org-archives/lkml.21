Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259127;
	b=RtQo34XvJVxzFfCXkI+yv3/tKM+ZVjfd4BfiAe4+/hHJp4aY+nf7DLLYJ0QCR9ZqvSUd
	 6yMba/xE939/i+5N/GyKKUSVzwB9n1oIVBufpQSLTnTgfTGmERjDed7p0o75PLMv63WIn
	 KXkP3ZvwxFDrLEo63h3r44TLobbvZk37BSB5rvphBrJU//dHutn1u+is2Lsqb8EOny7iO
	 /L3AVvNdoU/K6yb9YZEYk0sDjFXblmfkF9X4WNSHcmdOR0Z6EBnzyrLkYiIRu3QXqCbjq
	 Oj2nIa6bSf51sCMJTlBE78BtGu2Rl8ekPd4NEgRt1PL6DLQTipNvnGsn5MzayHi0JkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259127;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bQqTzToGOT0zy6IDu+peTWaFH7hrjsKf9fXGTIafG7Q=;
	b=qQzx16mZPbcPrlEYUgBce28e3eQt7vBEGomS6+W3C5kS7tH0SrDbrEWtm5er9YVDp0ID
	 HBHwMtSBRZyadVki6rWQHXBtvOch+tU5kNohqqE5V8OFEf7e1S/LNQhxnvMRG6eh924oK
	 05wIqOBNzYwg8kPVuGD9H8iY8yMrNmcX5mTc6PvmHiYEGchyFdn5b7yyIECaMjkE+NkRO
	 MtRVghoMS8oNEDRokJzZ72Y+QXO85f3l1GJdJILHOpKYCYGjUeYWpC3v9sjY5PJVHVHxK
	 0s7k6D2Tl2+zQaIhWGSzrC8Q/lG3r9V1r9wz2wEZyw+wb58a7Ou4w5fWbiRPgLwmpuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JCQ9nCVX;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751C4606A6A3
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 751C4606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JCQ9nCVX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259119;
	bh=bQqTzToGOT0zy6IDu+peTWaFH7hrjsKf9fXGTIafG7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JCQ9nCVX9ODE2FjHtAoJXStPHtuP5zLCn4ApwWduQWMfsW9ucLL/CZfRdgOrLa3T9
	 fYwU5wmPaF13UQg2COgL8lvNbLi+Fzs8NXrtw+8pDHgo1mB+E7YZsAC1Gqd18D7YYa
	 KNh+SLCrgvERSI213EFabVkF0syILPsnwLp44vrTXdKGSN+m76eBu5wvEQhXu15kLA
	 Seyv6TderdYpC/XISw3TFOcS2cM0QAfo9OeQmsEBuDArW8zO9SQOvVSYuiuX02iNe8
	 H3uyw/ixzJBzAz4TLHzR3V9Kxe6h1tQhm9ZbiBH0MXRRpRq/GIVTzmqpf4A5fX4ja6
	 Qe5fLIZwWvObw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qM4QXVzfvR;
	Mon, 14 Dec 2026 09:38:39 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 20/58] selftests/sched: Test the root domain rebuild in deadline_bw_test
Date: Mon, 14 Dec 2026 09:38:10 -0500
Message-ID: <20261214143837.763930-9-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264149@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <e7a77c8aa46dd62491e0c0fc071b5eb0ebc4abf4.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264149@kernel.org>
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

> Will fixed-size cpu_set_t masks fail here when nr_cpu_ids > 1024?

Yes. With nr_cpu_ids above 1024, sched_getaffinity() with a cpu_set_t
fails with EINVAL. CPU_SET() also ignores CPUs above 1023. These cases
then fail on such a system. In v16, deadline_bw_test will skip with a
message when a possible CPU is CPU_SETSIZE or above.

> Can these early returns leave departing bandwidth counted for the next
> test case?

Yes. reap() kills the sleeper, which wakes up to exit. If the exit takes
long enough, the task keeps its bandwidth until its 0-lag time, and the
next case can count it. In v16, both early returns will sleep 3 * PERIOD
after reap(), as the normal path does.

> Will comparing after against base_off falsely fail on asymmetric CPU
> capacity systems?

Yes. The case assumes that any one CPU offline leaves the same room. A
comment in the case says so. On a system with CPUs of different
capacity, this does not hold, and the case can fail on a correct kernel.
In v16, hotplug_departed() will take its reference with the same CPU
offline as the case: the CPU of the task.

Thanks,

Mathieu
