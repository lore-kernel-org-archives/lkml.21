Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724593;
	b=gNwwNSqjqgtjmWIbDu20TBQ08rebKksgqonY3YnMm/jwqX83qjcrC4o0ZaYtj7al7/8+
	 OaimNddGck4aRG0+MHHm3PWC8DCzxHL+vQ5ymxWzNlYPXVbpjSo473Ej7ZWQynM0kh+aB
	 ylEWM073fPMaJTnmGX5IbabtEauq40Rs9C5YoDjSIc7urNRpiDuPIPRt25d5H5Iq7NXBR
	 TIUrn9RGwFi4+SAhapk/wrjE/X1/BP6dQdBefO3ZjZPV8FTK8KyqLxXxP+R78KBDlX3qG
	 jkzVi3mkVg1UiCAJJrH1extPZhhV30zEmLWstUMaBQAti0xUfLqc2rQxz3ke75hP4BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724593;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=kZCza97+VOoHukYU8mqMftRpCF+gi7Q04Df6mbd+xFs=;
	b=FlhM0FeE9MkeZIpyeZM+kDDLWkKcrUqEkaHVsmelttEJ2XqwzVhruu0BJguEZMccYLbW
	 LT/YVauAQjKayzT9qDxCbWNRk8nXSBhxa2uifDQyiIEpUIn5IA0gZ43IILdi3mZ6kmGbk
	 t60GpqZXjeRlCJbprK+GQ8ttOmPZYNRjbDvsXHQKNfWg1xttdkVk+IaqJJhT4C4+9KjTC
	 wDIyoENIPsShV6Ru2rPjYhheMyyOXJTn8XoU/ObZBBj5FKbz5cbFyC0qV5D7blWXPn/1Z
	 iVpjpM2kiUuRDe+vfyyILVEIkhoLsPVdDQakN5yeFdGaCGUJyTZ+UX1XcxcZKTDVmiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=JAMbArZ5;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7113C606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7113C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=JAMbArZ5
Received: from epcas2p1.samsung.com (unknown [182.195.41.53])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261208100950epoutp03e976529d22c1293eb13ad9db70644600~vP37VxIs90659506595epoutp03M
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:09:50 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261208100950epoutp03e976529d22c1293eb13ad9db70644600~vP37VxIs90659506595epoutp03M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796724590;
	bh=kZCza97+VOoHukYU8mqMftRpCF+gi7Q04Df6mbd+xFs=;
	h=Date:From:To:Cc:Subject:References:From;
	b=JAMbArZ5y0o2zZ3q8XdbFV24Saz5oJ6tvkXbNX5b0tht01CCjKTyUZjEBiN0dSLpB
	 f+ODAiYR2eT4euNXKVD6tsgTOrxlpH+ZEC272xjkbBlJjF/FEHIbS/qoRAJs7JJiq2
	 +bPna2lmuAGeTed5U5GIcbata6bpx0XC8SK8HHXg=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas2p1.samsung.com (KnoxPortal) with ESMTPS id
	20261208100949epcas2p16cfd6c7bf0785f10a4761791fe6efa8f~vP36myKMt2294122941epcas2p1K;
	Tue,  8 Dec 2026 10:09:49 +0000 (GMT)
Received: from epcas2p1.samsung.com (unknown [182.195.38.202]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jkF7x2J7Fz6B9m8; Tue,  8 Dec
	2026 10:09:49 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas2p3.samsung.com (KnoxPortal) with ESMTPA id
	20261208100948epcas2p3982478eb2bd1e2a0615d9cb7c276c99a~vP35ksov_2436124361epcas2p34;
	Tue,  8 Dec 2026 10:09:48 +0000 (GMT)
Received: from KORCO121415.samsungds.net (unknown [12.80.207.147]) by
	epsmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261208100948epsmtip2d4d95d0fe140d4647224374fb7e98c61~vP35gst6i1995819958epsmtip2M;
	Tue,  8 Dec 2026 10:09:48 +0000 (GMT)
Date: Tue, 8 Dec 2026 19:09:44 +0900
From: Jeongho Choi <jh1012.choi@samsung.com>
To: tglx@kernel.org, sashal@kernel.org, jstultz@google.com,
	sboyd@kernel.org, elver@google.com
Cc: linux-kernel@vger.kernel.org, mlichvar@redhat.com, jk97.son@samsung.com,
	minki.jang@samsung.com, joonki.min@samsung.com
Subject: [BUG] sched_clock: Potential timestamp inconsistency during
 sched_clock_poll() after resume
Message-ID: <axfXaC2/uW/INh/C@KORCO121415.samsungds.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CMS-MailID: 20261208100948epcas2p3982478eb2bd1e2a0615d9cb7c276c99a
X-Msg-Generator: CA
Content-Type: multipart/mixed;
	boundary="----m11VtSNQD8WSxU8yPvMERe5cEpHOmr.Kt0EYUoNvyHk4yvDm=_a952b_"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 102P
cpgsPolicy: CPGSC10-234,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261208100948epcas2p3982478eb2bd1e2a0615d9cb7c276c99a
References: <CGME20261208100948epcas2p3982478eb2bd1e2a0615d9cb7c276c99a@epcas2p3.samsung.com>

------m11VtSNQD8WSxU8yPvMERe5cEpHOmr.Kt0EYUoNvyHk4yvDm=_a952b_
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Content-Disposition: inline

Hi all,

We have observed two unexpected IPC timeouts on a production ARM64
platform running Android Common Kernel 6.18.

Although the configured timeout is 10 ms, the timestamps in the timeout
logs indicate that only approximately 33–35 us had elapsed. Both
occurrences coincided with the execution of sched_clock_poll() on
another CPU.

The driver uses sched_clock() for timeout decisions and reads it again
when printing the timeout message. This suggests that sched_clock() may
have temporarily returned an unexpectedly large timestamp.

During our investigation, we noticed a potential issue with the
interaction between sched_clock_resume() and update_clock_read_data()
following commit:

1139c71df5ca ("time/sched_clock: Swap update_clock_read_data() latch
writes")

sched_clock_resume() updates the epoch_cyc of read_data[0] only,
leaving read_data[1] with the epoch cycle from before suspend.

With the latch write ordering introduced by the above commit,
update_clock_read_data() redirects readers to the odd copy before
refreshing it:

write_seqcount_latch_begin(&cd.seq);
cd.read_data[0] = *rd;
write_seqcount_latch(&cd.seq);
cd.read_data[1] = *rd;
write_seqcount_latch_end(&cd.seq);

Therefore, when sched_clock_poll() is executed after resume, a
concurrent sched_clock() call on another CPU may access the stale odd
copy.

On a platform where the hardware counter continues advancing during
suspend, this could cause sched_clock() to temporarily return a
timestamp that incorrectly includes the counter advancement during
suspend.

To verify this mechanism, we added temporary debug instrumentation to
explicitly read sched_clock() within the odd sequence window following
suspend/resume:

epoch_cyc[0] = 2646352343
epoch_cyc[1] = 2456333414

before = 86453233709
odd    = 93875848162
after  = 86453233826

The observed backward jump of approximately 7.42 seconds matches the
difference between the two epoch cycle values at our counter frequency
of 25.6 MHz.

While this experiment confirms that the stale odd copy can produce an
inconsistent timestamp, we have not yet directly captured the incorrect
timestamp during the original IPC timeout.

Could this be an unintended regression introduced by commit
1139c71df5ca?

Would ensuring consistency between both copies during
sched_clock_resume() be the appropriate fix?

Any feedback would be appreciated.

Thanks,
Jeongho Choi

------m11VtSNQD8WSxU8yPvMERe5cEpHOmr.Kt0EYUoNvyHk4yvDm=_a952b_
Content-Type: text/plain; charset="utf-8"


------m11VtSNQD8WSxU8yPvMERe5cEpHOmr.Kt0EYUoNvyHk4yvDm=_a952b_--
