Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141947;
	b=J0kGNkBsZeJT1OAjss8cNpGgsbwZzlhOHKl6MclR5Ci0AHCX2y2MQ7LAiBhlsiRSoy9R
	 1Ne7KNLFC+5/WiZNsjsJ1JAotMxYsEW1ARcAzCTBVCLSQvc1VVNLVK6GuwTHNbtf7bJaA
	 TxWsxeB59MRaogYFO10u3l6P2vGkHYAXo8HMTbwvoGh1kL65b17Hjx+3nswRfjBMcUl8V
	 nThQ8J6mzK4AZAqMZKmMnM/MmBvwdWaxtNVr6r6wAECG1U1rGSwGA5tQPSHwKGovHW6YC
	 MOoB97Zd/d9gY/o4j59ulPDctydSzyc8NXgAPkUgoh8GGS51oa+xN/SD6RzqakKrI1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141947;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P+0paOFh81FXd1M1mtl8PJ4OcLwKai2+s0B7YEoDD48=;
	b=GRXr7LofVeo3l7Z3o0xXeGrOWeNCIUc1sz4HxSwpr7tt4BxI96YM3eWHoOytWhRYL73r
	 776qOAthYU86/ZqJVYFQMK7RglTQZctVXcyFt88HCcyTB2lbQeFtXWL+r0d7qs8gjrk0q
	 m1AAfNBekhEYpfv6IbX93Te8AVOIhF0Zk5BX4CRqkeK4wGvcYpNdgFe0xePahQdbINtK8
	 uzhBdNFD0gANAoKnZkeEqChFmxoJGLkTYBDPGUnjsWoOYP5Yk2SA5prtRO5a4bW8f+ooS
	 LwUu32wmhhgRJO8ouxMNgTJ0sHipbUUWY8clb9331XWyViIQ3gNASaA3R8oIVzAmz8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=GHM73yuW;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D727F606A690
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D727F606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=GHM73yuW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796141940;
	bh=P+0paOFh81FXd1M1mtl8PJ4OcLwKai2+s0B7YEoDD48=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GHM73yuWgVByVuS7j0IXOe37xt/sORsFVNL4rZyp80CQgcW57N4ZCmI9ppzpp2nFs
	 TOFaQSchr/zibuR1dQAoiCnOYlMLP81SBxbmMAWJOp0ey46+4s1xDyGiz6YaAlgIZ1
	 AITq2JJaB15boGvv4ADXK+tBJWbSFAfz6QcctFVAi4usUmZtH/vxFvw7IGRZwhTYHv
	 siFbC1lnHc7rViKnAwlIjkb7oeKHg9mff0ApSPikRllJa6Mv7/ytxgAWLb2pG7VGHX
	 6O5KRPo33oAJnr55Vhwi6YKzX6blJWaL/aPADIQ02BxOehARTRDP1Jd5FYv07PYIht
	 H4oZQbUsCZfEQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jf5g83G1ZzYHp;
	Tue, 01 Dec 2026 11:19:00 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 05/43] selftests/sched: Test SCHED_DEADLINE bandwidth across a root domain rebuild
Date: Tue,  1 Dec 2026 11:18:47 -0500
Message-ID: <20261201161900.284450-2-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-237690@kernel.org>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com> <9da289721a288519b45703f0f23fe09cbf6d2dac.1795771147.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-237690@kernel.org>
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

> Can calling kill(pid, SIGKILL) before set_other(pid) leave the 600ms/s
> bandwidth of task 'a' from check_p() allocated past the end of the test
> case?

Yes, but not for long. Task a sleeps until reap() kills it. The kill
wakes it with a new period. It then runs only until set_other() or its
exit. Its reservation is 600ms every second. So its 0-lag time comes at
most 2/3 of that run time after it leaves. The next case admits its task
much later, after several cpuset writes and rebuilds of the sched
domains. The inactive timer has fired by then. v13 leaves the test as it
is.

Thanks,

Mathieu
