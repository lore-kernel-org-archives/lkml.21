Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534472;
	b=HeKhiWOkjbBIe9TGA4yX8e8SVeurFOgMBJrBIYSyp/7pN63/DeDpZS+s4uA+yoSJVDef
	 ymjwb65i/LTtKsWRfuiPDpAvlgWklvWPR4/dqd20j4koQaamDpRyRSqVgs9nbLp9NstUM
	 G6eiOph71f9ysuUeqKqX+/GcmNPY3tP9JLwb8i6CgIjXWwpOlFRmqzp+AQkajUkvLHgit
	 wTPqBUixclwIcSjS/+pRsqPvME3LjwBe4SdDqcZbmJniC2+dp6MJFLU1Ygup1rb53jESo
	 RtpKYjCm/KzPm0K8oNo2TK8HjrSYVP3Z0ksDi4g14NsHqdmv1M9vmvB0612bs5GK7cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534472;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IWpLgQXu18k41fIs/pAe/4s5QDqNvpG1EsuZj+vAVF4=;
	b=40aSFmFUSbNJpEesKjwHxZTBFZDIaU/BIdVtzKlZ2tyMTQCb6vpnsNdG+Gy8AE1ot1SY
	 u3+911Dp4Kez8hN1dAvkz3lTPjLwPJB+Zl1tYQTnI2qrx0+Nz2EYhYy/ulVsMI0gbd+2Y
	 APDaQWHPQRDLkY0gQMTWS/h4qCpY6j/JP4xrpVaxNoFtCO1bK8ZoycRpeZM/KPdPa+mTa
	 SAOhKZFiB9yakFXtr+NMOgzAHtY7KqtcXJLjLW7CM9fesarfVZxo0rSgxkpb5mJDqNmze
	 itJ9wJB5bVFJYIxOaNRg9dnITVYxYbzybpbO4ZPdAt2uYV23Kmkis1v4sGukue7DshQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=tNchF+gM;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37461606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37461606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=tNchF+gM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797534471;
	bh=IWpLgQXu18k41fIs/pAe/4s5QDqNvpG1EsuZj+vAVF4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=tNchF+gMVULAtuqIqaUAxcEiLKozKE4Xxj6+I9TGnWUOZwVjwYigk+SycW7oPqmb8
	 WNz60nIgIn4qih4YrcJ4ppYs5nA1WwSBphMKyCVzXU2QbJDHs6i+s4GObNMJm+iXsV
	 0AJ4CxOt8KgQvz5l+dCDvsUWlDll+WWZTQWg3d3lCIuYd6f6Y+8/0CrMQNuUVW4ale
	 HaHVQouX7LkALHo7NNZS4wLUyoA6PDAZUA7QT+/oYicWQthRHCMl8zlhYzScCnd7m2
	 Q5cmhqkFpyWuguJmXjFIdzF3Lz8iQ4c1wjLqVCeQIbLKq030SWOxW0zfpPTJwI2llN
	 folACuFx3eWEw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jr0fb0byfzhGx;
	Thu, 17 Dec 2026 14:07:51 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 5/8] selftests/futex: Test priority inheritance on PI futexes
Date: Thu, 17 Dec 2026 14:07:48 -0500
Message-ID: <20261217190750.953160-1-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-275959@kernel.org>
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com> <20261217184253.949709-6-mathieu.desnoyers@efficios.com> <sashiko-outbox-275959@kernel.org>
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

> Can building the chain sequentially here hit the 30s kselftest_harness
> timeout or push run.sh past the 45s default kselftest timeout on slow or
> debug kernels?

I measured it on a kernel without lock debugging, in a VM with 1 and
with 4 CPUs. The test took about 1.2s with the default max_lock_depth of
1024, and about 4.7s with 4096, the largest depth it runs. About 1s of
the first time is the 1ms poll for each thread. I did not measure a
kernel with lockdep or CONFIG_DEBUG_RT_MUTEXES. The next version will
keep the chain as it is.

> Does SKIP() here overwrite a KSFT_FAIL recorded by EXPECT_EQ(join(...))?

Yes. In the next version, the test will return without SKIP() when a
join failed, so the failure is kept.

> Will pick_cpus() fail with EINVAL on systems where nr_cpu_ids exceeds
> 1024?

Yes, as answered on v3. timeout_owner_running and signal_owner_running
then skip, and the other tests still run. The next version will keep the
fixed mask.
