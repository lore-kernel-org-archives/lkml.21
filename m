Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460005;
	b=MpGlT7W2/Qb0v8AcqEZlMt1iizYlu7M5g0Kjlgumf8dRId1f0Wdq/q8maQG8NG8DbsPs
	 ympTjWcl0TKiHGRV+H+H6cd0WLMBuTTNq8VSlkSsr39S3rT1dNQj+EhuG5QTubYS+seup
	 96GSJog817GQk2RaCozPM7cuAtVFAnqTwXaFreVlFszngCYL6w4mSK7tyT4pki+bZprCZ
	 Dd+OJeOJweIGcZpb2qKrmgzcjMvgS0YT3CxKi5bItuK4rvZkL8CBpxlFRKKr4T5TGVM+f
	 Vvzb9umwpkcHXLOdVElzFdl9OYl+ayTa5ki1d2WmVdAY65ilGusOtpTgfBKch0sTiig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460005;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mp5FCMeb1YDBuzSBf6xSu8WJb3KYUWdGujLLLL5URdI=;
	b=QaeKxTJcpkuhVul708tw1zIrJV5ERO5fp6pMr2jkZNm3cjc/ZC9bwPKQZc25PMizmVNo
	 UhWX87OVBGKyHmehno49bO+IGQMdQ+1UgzhdNlMaFcRtYoHj+BaQmdIX7OoWkM5bDWZtP
	 4Uz2QwYzf6DSJiqAvCQM0PSwjjXy0TCT05knXlc94czZqqQeKF0a87/oPzrkmR05u1Feq
	 96GhYPgC9J00rHuWWwXyklVyPPdiz/RofJuqQP9hL+XuLlSApu52xT1Lsd6QmfwSlZRrj
	 ucCSqkExTlneDBHFywlb+xCCNL7KlAazBfbC2gvjioAWH0SJuVg79cODg/J8Jlo/0OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="FFid/3iE";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B439B606A682
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B439B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FFid/3iE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459997;
	bh=mp5FCMeb1YDBuzSBf6xSu8WJb3KYUWdGujLLLL5URdI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FFid/3iEzEcovEvy1OVuuhEqyt/u3RjNHPtXGOVWTAA8mn0MimIwgGKLWGq+r0285
	 58VNgXjzCl5YQK/5seXDWciNvm1zaFqv0/LS+9HhUXUewROIjGlhGByH+a4Ra55xfE
	 I9rbkOgNeYkm4y+2coWju7QcoX/Ide1PPZmEZSa5GvT1QOmjwSBjCL5WBeNxGp4+lp
	 Rs0zj6eyeakHbAMCXUgHcGzx8sNR9CE/RIn7RPoQH46Yu4aF508nWBLTANcJLUuhLI
	 GjvW4C4jxuWcQ0MRw0F5R14i7EknEIubnBp8dT7zrlHOVoQ84xOWLZBjgVV0ICIB8i
	 /WQA/OIymQYgw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6P2VBWzhfC;
	Wed, 16 Dec 2026 17:26:37 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 56/58] selftests/sched: Test a deboost during a rebuild in deadline_bw_test
Date: Wed, 16 Dec 2026 17:26:27 -0500
Message-ID: <20261216222630.904622-33-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269168@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <c3c7d0d0087493527cdf0cea36f09e543727c770.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269168@kernel.org>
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

> Can spin_ns() leave more than 2ms of scaled dl_se->runtime on systems
> with frequency or CPU capacity scaling?

The reply to this question on v15 still holds. Below full CPU speed,
18ms of CPU time uses less than 18ms of runtime, and the 0-lag time of T
comes earlier than the case assumes. The cover letter lists it under
Known limits. The next version keeps the fixed bound.

> Should dmax be capped or decayed so a single slow toggle_q() call does
> not poison the rest of the 25s run?

The reply to this question on v15 still holds. A long stall keeps dmax
large for the rest of the loop. The later rounds then come after the
0-lag time of T, and are skipped. With dmax above 100ms, a write can
also start at once and end before the timeout of W. That round passes
without the race. If no round was checked, the case skips. The next
version keeps it.

Thanks,

Mathieu
