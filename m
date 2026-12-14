Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259126;
	b=Wmb6QQxFM0SnGz2nbXsAjmmcD5eBUOqIOigjd89brsH7+/40/roGaRqKW5RJ+AZflS2R
	 r0fzrLdNOXrkiXuHkuDi0uGL3sikyl4h0b3TRsvekmAB2SpKzRLVr6HbSR1EPFhNwUxQQ
	 hC6EPXROk8ShOmKgHwfgBlnwpKiNlM6qJA3frg+PPYjtvGCdzicCD5EYq0OsdgL8y0SZv
	 Lbbc/SQXlx4CEj1ZbPUm4ArAbfRtCsxFyWBHXf7q5WwLOvolSLyFiXsgSO5qM31mAm/2o
	 X654ArDVeMSaUIOTeHVL/VkK5RcURdSb7mz1gHRP4i8u62z5LO6d1HMrcx5RQg2Cn6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259126;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7/EbD8rF9Di1tFSIzD3oKOeb9N51KHkLxys52xH6bps=;
	b=kVKsZ2m1tV5tPnWKUGPiWTOHHChSTvWeNK5RCfbr0PUzKVOr0lMEaQndjgpyob6MR+oZ
	 J/9p4MfcZvwaHtnx/NGzj2X+IooUwOmqGZKyha85jDSbEuiUEe+iFD7t+VwZVoMofc+0J
	 v7UDqXAQ/B9sxwohn8pfJKOQ0w4/+Y2fRwOfxNpFHLkvil1Ypr3zDm1pkMhPYircgE17X
	 zkRVbLT5UKQ7lXete2lW0PT5GIXC9KGr3NdpAXLxHu7uL0dWR277VYpduQoQd6rYxkVYU
	 jTtauTawo8UZXlzWOX/fTtrHKyaYUZWrrvV5CxSpfBsADbOaIfGxht1F3axR21YWOCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=prHfLKkk;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FECF606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FECF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=prHfLKkk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259118;
	bh=7/EbD8rF9Di1tFSIzD3oKOeb9N51KHkLxys52xH6bps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=prHfLKkkhatAOstAC9tvn0SLYdoh8nsGhfeKSuAZJW11vfpYM2LS013bQCGVdLDIq
	 TKY5++QKv5FUmC7J6V0eQ359EyL5hquXuVk87EpGpljVrxOb1BvKbWrZzk1Ub35P7S
	 qqq6xH1wDMpjjX8kJMyPFke7y+ngAsnn8bbDxOXh4/8Z4nE532hnr+IJ32lHB3tuob
	 RlkoL4UWM6YG16LfJCrwr8+krKwzqOqrbtObYObdWB+wpLxNC79VO5mHM4Y+WLJS6L
	 2yNm0dyc6Y0jTXUZqjEc1v+cx4OGrA3OHQVPvCsRth3TZU+RVtJGDWFx4o06Lg8JaO
	 fA5hFBD05vXhw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qL5szgzfQR;
	Mon, 14 Dec 2026 09:38:38 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 02/58] sched/deadline: Hold a reference on the deadline donor of a boosted task
Date: Mon, 14 Dec 2026 09:38:03 -0500
Message-ID: <20261214143837.763930-2-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264111@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <76e70e9d1ade105c3d65bce68ac3f2891f58a0fe.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264111@kernel.org>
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

> Can dl_set_donor() leave a non-deadline task in dl_sched_class with
> dl_se->pi_se pointing to itself?

By reading, the steps hold, under two conditions. First, the fallback
must make p the donor of O. That needs DL_DONOR_TRIES failed reads in a
row, each one because another CPU changed the donor of p. Second, O must
then block on a lock that p holds, while p waits on a lock that O holds.
That is a deadlock.

For a PI futex, the chain walk finds the deadlock and returns -EDEADLK.
remove_waiter() then sets the donor of p again, from its own top waiter.
So the state does not last. A kernel rt_mutex does not detect the
deadlock, but the kernel is then deadlocked anyway.

So this is a short-lived state, on a deadlock only. v16 does not change
this.

Thanks,

Mathieu
