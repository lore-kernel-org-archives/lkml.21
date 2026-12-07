Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681332;
	b=lzxZZrLrZnu6Myh6AbgFNvqx5PiIZQWikxBeRzw06so2xx3qFPFlE7JO8sQEXqPkG/lf
	 HD94R8bHz4TasMqhGU7/0gaRsd9giqQ+GecylmmGdrQbIt00BXTSayUeeZoC28UIFiJ+i
	 Absqc/7t/HVl7Bd+RgNYdZE3+JLQb1jN1Jlb91KALZvGzuOc8H7w2BbeYB6HkwuyoBGtP
	 tN/GOBelBJBVLpCcjijvg94LNYgWb/hiLyjw/p9diihJU6WphQrxG5eb2J3lKA9RFq7+3
	 +rWagrbxIvYnSSbRl2ID9KmOE1BZjHkLETpSvUX4GXobgomzo5GJ1oXgUuUW95LdDXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681332;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V4X9fDhpoCsmRcXrF1Qx6QVwkzHzRJHH+gvF0OR/g8E=;
	b=Ujd9EXCrsoYdWwOiyyEVe4c0pyTIx9ip2Oxf0BskIHIHALwcxdbFvPjTvTncma4tzPM6
	 PqEeqByTLC1amw3tpzwcZ6uuA+GdCC28nMXhx8lUCBhBY8H7ZrWgXR/PT4sy917OuJHwz
	 8tZP5bLyTJjWYY/s1P2EFNp9Ni9xkH9H6v4HzgMw0tsy/poKgBc830YKYGfStO729GqUw
	 cD6T2QeorUJ59ZZu3RH/z2AsNlgoyWWVr1KCOa5A/mtJY8D9dYvCqPL/C8lmbT/inpDVe
	 lsiknlAUxYT+8tyPL4wW+MHFvA4Vkysd+tPOuLCL79YwihJ7uv/7F9uDwjLFI6IQtnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=YTKkXON8;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7F4606A69A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD7F4606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=YTKkXON8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681325;
	bh=V4X9fDhpoCsmRcXrF1Qx6QVwkzHzRJHH+gvF0OR/g8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YTKkXON8gNSL94SA2JvGixaRUOYnOG6EgtzR69cti0IHxfve+BLVKSScugprsu37n
	 7BZ2+fQdUmdIjRXAZpQRFM7Ev9k0lv6J3nCxjVzUp5tbpWvkhyPlnG9nu6v3B5j+f0
	 sevmTocXswsRNi4WMWbcciHSpFTIEhpgKbYMbEGwGhw1WNFqKh/XKeSqda0NKARpA+
	 Oh3zApkXiISyTY2KJXHCjwT3cRvoodQgNq8atiys5pWTjgMSfyVj7xzfG37/vlX0V0
	 lhCwCBIhaYBabr7pRx1LHJT+ITXApQ+hu/0exU6AiUZIDwuvrUE0W8mkkkOvc77+Fv
	 PBRQ1qNxT+k4w==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7x04wVzbYM;
	Mon, 07 Dec 2026 17:08:45 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 16/39] cgroup/cpuset: Wait for an attach before rebuilding the sched domains
Date: Mon,  7 Dec 2026 17:08:32 -0500
Message-ID: <20261207220841.513911-9-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248191@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <ad12b1a3991d0da676b51dd56d82fb3aa7c2d0b3.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248191@kernel.org>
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

> Is the claim that a rebuild from CPU hotplug never waits accurate?

No. CPU hotplug can find a fork into a cgroup in progress
(CLONE_INTO_CGROUP). That fork does not hold the CPU hotplug lock.
Memory hotplug takes cpus_read_lock, and an attach holds it throughout.
So memory hotplug can find an attach in progress. The wait still ends:
by reading, cpuset_fork() and cpuset_attach() take no hotplug lock. The
v15 message will say so.

> Now that cpuset_full_lock() runs this three-step sequence, can
> cpuset_write_resmask() and cpuset_partition_write() call it instead of
> open-coding the same locks?  Duplicating the sequence risks future
> divergence if the cpuset full-locking order changes.

Yes. v15 will call it there.

Thanks,

Mathieu
