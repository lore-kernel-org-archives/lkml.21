Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460002;
	b=MHnw1SSfaN6Gy9jSU74G35QK45N6dv1A5woGUtiIDYEPa6VpdoGJVDLKhOpuHHKvWmkd
	 drdKtHdJs2Ru79VWLYB8lYxGGAckSYviGvgU/ZtCFnueizaJXEK8q6Yx8WNMwzPRbrPW+
	 PAyVZqabSd49DINWTzB+z0GP1laNz0IV0HX/8PQPT6yWZexxj2WeIheX4GSraepGSlkf4
	 2S5I0Lc/4qkIpTI/yZNa3iIxD4fLVQhfZ0+pZPs949tK3FptK47maPL/irNIACKVdlhW0
	 TX3IfSyzA2BccX94x7MdxNbo5/29lL0TnAtEmNJobD1Wf2SxyIfqWaRKwn85KpEgjzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460002;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NemmOhAe3ShUMX2cu8OkPsrxDw3laOblrTMr9g5iQZg=;
	b=RRO1mZHPf1c2bpskEJ+1mk7/W3UWUMC0ichH2txZt4MI9lBEZNdeEdKTavhBEdndrYDr
	 8xhoQ2Tq/9w4tXj9oqPRTGW6yPFeWFfbpKlGTf4b2IzYUqx7+DOV+zDyiZKWEdf6qgAGQ
	 ruLdbVnmV+IfwWrDIHreX2sqKoTwnt5QhGNUcWIavlJjiwBtK5J5z6X0Itvn3RB4O0ZZT
	 4w8YXKim56PJIEQepxeEpRJHABG7EA7VRCTU7fumIIgsc83syuqOXz2ZkSPsAgD3RU++l
	 i52cbBDJpbD8WbmURfZOSvdY+LcmIiyKA5CdjwSR6AHlVipierbxXoo2FWy5mhcq+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=AQDpPhSL;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DACC606A689
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DACC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=AQDpPhSL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459994;
	bh=NemmOhAe3ShUMX2cu8OkPsrxDw3laOblrTMr9g5iQZg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AQDpPhSLBSedQk19ETMSNIQP+LZkvT3RNEBiPyTkuo+VFm2uP1t7IguTwcjQUUPYo
	 TF2qMUbKJhGJVtrH3TFk0teF+/yjKW+lK4+Rf6VXdwULm67wQQ1qkLnt/A9mjmaycV
	 /8rbkRfApVDXgDB7QzBP5hbtgv/AUBZyRt58mUe+2dp1CXcONOEYmh++gqHZ5NCYC+
	 8ndYPxxpJMpsbZym8lCGXOHTbMCO0rSIkYFIWYixR4eR7QLlvjXCgHqX4fW77L1Mtt
	 TfQYG1JqMAJHMzlPRxpgOsMsxxQ/I2pUrOlE0t5mqwIyXQNjh5LuGEwRrf30Jrt0Pb
	 1+cBHajIbiClA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6L2vWKzhMM;
	Wed, 16 Dec 2026 17:26:34 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 15/58] sched/deadline: Record the root domain holding a task's bandwidth
Date: Wed, 16 Dec 2026 17:26:01 -0500
Message-ID: <20261216222630.904622-7-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268874@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <4e05b077c46f449b7d7cc219e67aa080284b8d94.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268874@kernel.org>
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

> Can these unlocked plain reads of dl_bw_gen race with
> dl_clear_root_domains()?

Yes, on the sysrq-n path. As the review says, the race has no effect
there. A deadline task that leaves the class takes a branch that changes
no bandwidth, and sched_dl_overflow() records nothing for it. cpu only
chooses the dl_b->lock to take. KCSAN does not report it:
kernel/sched/Makefile sets KCSAN_SANITIZE := n. The next version keeps
it.

Thanks,

Mathieu
