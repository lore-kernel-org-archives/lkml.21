Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088309;
	b=ITNTA87mx9NtnjqV4NkKFvpYUMId+djYyO8TfXbJuEa2Hodw0VEn/56vjphmnti1Zo1l
	 uEl2iLFxJ7wjwJR6iW6UwAuI3g14fYq9tWJnitOq6dJC9CSD4YXmxLkuxEXe/x7n4aPYB
	 /BY1An1AAFiFyzfTLurAelW7my0DVqIo0qEHaTP1TiriuvuUOHA/Mr1JrVRfS+YOhyBUv
	 a2rA72auSbvIvzwQXQ6WtsZCVs5bv2fCs23t4RXfaIln15Uf4oDzeEb+mgHAq8vzfXxSg
	 1d3LtFN7CpcjEkwa+oIYF5lAwnDN13biPSd5hl39WYQFWAS7vSj3kQsBRgrZ6206NLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088309;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jdq/yUQATlhE8tTeGUGcePjuiwPQGHIRSVFx3pch16Y=;
	b=r0Fxnta/y+RqaydfKBuKP5btrBL9hIVswxcKM7f6WGTzsn3mkRGrSpJLZ56mGax3lAEI
	 68It3v4m5X++PR/qmC6gJlpcMZ7eZsHlkzTAuGgAo964nMdzS35NitXm7CEDVjEzPxA4K
	 iKRamuocm0swC1pSCeKStr3UGlIAHiNrLxX71ZJt7MPBGdR9dOkUkpcsgYEVaFKikpcI4
	 L61pFi8sNLUO/YgPglQ6SMzApdJwPjAxX8jHSl2uXcTxxeXCvtdIXeZf5/idyCpV60pwH
	 iPzM1VkcFiPWx9SVphg2DLPZda0GrTdsCf1fIbwhj2alzVhUDo8EaVge6CzG188wcyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iy7p93aS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B2A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iy7p93aS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87AF51F000C1;
	Tue,  1 Dec 2026 01:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796088308;
	bh=jdq/yUQATlhE8tTeGUGcePjuiwPQGHIRSVFx3pch16Y=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Iy7p93aSktC0epzDb6MOe/OjrgzGeeGIE4mp/4M7goMn5c7lo9bNSGQ3yr5KLGdkO
	 iWiwKV7CSjKFABIlsMMrkxq71zoAp6ieZ9annwVyFZN+Bwj5tr0k2exwmdFmgiBw+A
	 wrIzaY4AktLu7wmYf7basWGzs5rCHsO96jCKTPlIJstVcMAw1/lIkdnGJPyOGrFYv7
	 Vcth9yZVueasMdFqUQiCuwbsqAyWOwGJmAc2ldqBNlnGwPMDZ4UquiY+M+0vOzBMq/
	 WPj4ovUYbPQfR2KMZKwB2hjJrg0n+L8d7wo0hQDkJRmI/t82vhzIEoAaq+KwBb4NjW
	 s8dVttjy2p2+A==
Date: Mon, 30 Nov 2026 15:25:07 -1000
Message-ID: <06f27261d7e9941d975013013a7f2717@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Chuyi Zhou <zhouchuyi@bytedance.com>
Cc: longman@redhat.com, hannes@cmpxchg.org, mkoutny@suse.com, ridong.chen@linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] cgroup/cpuset: Speed up v2 mask updates and domain rebuilds
In-Reply-To: <cover.1796039668.git.zhouchuyi@bytedance.com>
References: <cover.1796039668.git.zhouchuyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

> Chuyi Zhou (4):
>   cgroup/cpuset: Skip the sched domain attribute allocation on v2
>   cgroup/cpuset: Check v2 partition overlap in a single pass
>   cgroup/cpuset: Drop cpusets_overlap()
>   cgroup/cpuset: Skip sibling checks for v2 members without exclusive
>     CPUs

Applied 1-4 to cgroup/for-7.5 with the following tags added:

  Reviewed-by: Waiman Long <longman@redhat.com>

Thanks.

--
tejun
