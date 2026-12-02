Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223273;
	b=zrodjeB9Z3vBHGGw+eJVYwL9+0b+4s1yO/TdaTYD3v2tdiYQbTvr3mSPbO7G6BfS5kmt
	 8ynSsKo7limjOaCYLLh2rQPy3JCTKxTlFFnC/WABtVE9X8BjckHVn9MifPo5kmd1NMVyc
	 9CPO0gqvV58zhG7vKPDAeebfisxRpOjyGRc9uCpgmNjvT42vF6RXBXGLaaWdlU2jwR4DA
	 H9t7+TdfnImX03aG/c42gJC8YWKFvECqMKZhQqEPPvkoBjQbpScbYud+J1KniwHqUtlMt
	 behuALucArxLN5kveKPATghbB87ClckvsBL4fa3WzFO76QL2jPtnQeqyKLIsKPsFkTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223273;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PKcuL058h4YRzsfsF3CGngFBfQSJ5hwW1UtkFNEUROA=;
	b=5Fm1ZcVfKjW91fScOcC/SammJc4ArbNHzrzHyT6pmQgJfXhYSw9DJWT/5XSRHe9AO9Qu
	 4tB1Hy/e9clhh4M1OVTnXkmN4yLRwDRo2Mnx9c20QtkfCaDnvjHrxcixJbWq8jZnOyAx6
	 zNMce5B9xFY6vM3pM3e83mj2ukdpdguXuVMzKmrJtzX4tLiMj4fK/ljtG21+1KmJ8zzCA
	 hBhtPJc1tvh5UwwNxiW8J8UOrexGg02StANr8HFvopaqCqt9FqCgDHhL2V6HEjUGCiGeT
	 BzRJW/pvYG5nmDO+GLSoaj9ZkYM5LhRFg2HfkugXqTqySPSrcwial72S5p4ZllAOdRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VmUnWFnt;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0360606A69E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0360606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VmUnWFnt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796223271;
	bh=PKcuL058h4YRzsfsF3CGngFBfQSJ5hwW1UtkFNEUROA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VmUnWFntSlYoQyA+hKnVeeiGvlg4sJCPnj4BzcdvPKlPNku5V72EGa4jwQ9FZmuEF
	 1e3fSP1DpG94VKDAGue03L/GAogeY3GVD/QC45aQlTM4nsTIu2YGp1/iHSbvVBkj14
	 oreYXExS/wjteoeDH/9WtPIlsdA/C6UGRV0K5E0WhRzr8W1/J9FAErAxaGED0QGbnT
	 JUgjfCE+9ictze/79YOkxKzdKEcjm1dJDAmnKmx++E4BID88BI1/awX4kF5FNqownI
	 xri74Ea3uJ2dXOQ/w0ZSroNC+VTrKNU0iJUWr9FuxIOFbZkiiVW7GWoKKH7Vxf+kpS
	 2we+aw8J+U7qg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfglC0tcpzZQZ;
	Wed, 02 Dec 2026 09:54:31 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v13 35/36] selftests/sched: Test PI against hotplug and rebuilds in deadline_bw_test
Date: Wed,  2 Dec 2026 09:54:27 -0500
Message-ID: <20261202145428.341797-10-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-244125@kernel.org>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com> <e61bc31fa01c8c19e29db0067c9d4a9882fdbd54.1796146461.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-244125@kernel.org>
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

> Can the cpu[2] initializer read out of bounds before the ncpus < 5 check?

Yes. In v14, pi_deboost_during_rebuild() will read the CPUs after the
check.

Thanks,

Mathieu
