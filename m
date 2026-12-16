Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=Zz0ZCDDEw1coS/YzivH5/ef5VgMhwJga5Dw0OqlkXqgbRWUAa9FZuwTmvwVr6tx2lkmR
	 yMbr+mQyl/Oq0pS2XFx1lDzLFuRz15nZrv+GbDNsPNwhATgiM6wB3Nd0xqdGBIdqaZQRe
	 a4gIPsdSb8tqHL5J/U+Y1Zk04IdB3ASUv691BB9c5hiZsOXwqraHLY+HuFiJLsBT0Sm8t
	 ++CsV+026OClazYNCnHIwbz75govOy60wclNYDRvwhPT/4XI3gFLYbIdQ3cdVQFzcgLJE
	 LyAPv6H7NUgf+VsPZt/NNx4E2vP9YayQtxKMFQGYFWVY00CHm9bN0Wos1xgIKFw/aIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I6w9LOlSX054h1fls3ZHUy75lpMvavTwYEhuIyWkpN0=;
	b=PdpbvnxRIp0FcOoPAIw59PMwM9idcFaML9wrea/BYnFPyQWsevzrZLw6JS/HITOkR2q8
	 Zuz5hEyXC89NkBy6eu9UHFhrJiQIvNcaVxLk7mKFiPdm6WOHHSXakh90tp86Ye/bU4wZ9
	 YePT4Un1S6nNUCP5Cs9tw84K8m7ph1nPtQp+h/s6zpfxCZQ+ulXMtuWpOC2vd150KEOEy
	 7BQ2qswSWwiM54e11nqO5OMHZJ6RSosKFIPvc7pEcZ95aoNaMHV07Hp7EUtQ26YAJEbcw
	 ovmUca3yT76vHAeOmdlrAAdLLyadCVbdGtjB3ZYcD7qqKIt+kWujFIoADJSWNcqcMXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=KMtyawyW;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A9860A2611
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A9860A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=KMtyawyW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459996;
	bh=I6w9LOlSX054h1fls3ZHUy75lpMvavTwYEhuIyWkpN0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KMtyawyWq2RUbnnyfx3VxudVSret67aeb+Kou5KBJQJNsGZZU2vyUxc7AA/Ym1XTI
	 mk9UqKHbcDyi8pIjv2qXSVaIVi6zt4Xet6OM91MxFxuIdZ+y/midE666vwT3tiq0Ka
	 xWBOvv7QsL+QuuDfZWtH5Z6gRrTGjiBLsfJckDHSYd+ZezcuD7auZrThXcwzPXghYc
	 5fnj3oETpW4h8r9LljgmF0PbqKNFwfLF7Q9sS5kMwOsMZe9929OIQIzx9yosOmxztw
	 89HmUy3MeTW+qHPFwabhMnOyhlWS3hURH34V12nBqOIDLq4O8mqYxcZ/stnaBp+XCY
	 CL2vviToaHxTg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6N1RR8zhMS;
	Wed, 16 Dec 2026 17:26:36 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 37/58] cgroup/cpuset: Refuse to take a deadline task out of its root domain
Date: Wed, 16 Dec 2026 17:26:17 -0500
Message-ID: <20261216222630.904622-23-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269038@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <21b9ada1929da80dfb07bd786b40e66c215ca973.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269038@kernel.org>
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

> Should dl_tasks_keep_cpus() intersect new_cpus
> with task_cpu_possible_mask(task) before calling
> dl_task_keeps_root_domain()?

The reply to this question on v15 still holds: a write can pass the
check and still take a 32-bit task out of its root domain. The cover
letter lists it under Known limits. The converse that the review names
holds too, by reading, for a task of the top cpuset: the check can
refuse with EBUSY a write that keeps the task in its root domain. The
next version will state it in the cover letter, next to that limit.

> For tasks in top_cpuset, can passing an active-only new_cpus
> mask to dl_task_keeps_root_domain() miss offline CPUs that
> cpuset_update_tasks_cpumask() includes?

The reply to this question on v15 still holds. The cover letter lists
it under Known limits: a partition change that takes CPUs from the top
cpuset can leave a task of the top cpuset in the new partition. This
needs an offline CPU in the user affinity of the task.

> Can dl_task_keeps_root_domain() skip PI-boosted departed deadline
> tasks here?

Yes, for the first paragraph. This is the same question as on the
previous patch. The next version will test p->dl.dl_bw in
dl_task_keeps_root_domain(), in place of the policy.

The second paragraph is real too. A boost takes no cpuset_mutex, so it
can start after the check. At the check, no root domain counts a
departed task that is not boosted, so the check accepts any mask. A
later boost brings it back into the class. Its next wakeup or migration
then moves its bandwidth to the root domain it runs in, with no test for
room. That lasts until the deboost, then until the 0-lag time. The next
version will state it in the message of this patch.

> Can dl_tasks_keep_root_domain() avoid the extra subtree walk and
> css_task_iter pass on single-root-domain v2 hosts and unpopulated
> subtrees?

On cgroup v2 without isolcpus=domain, the check cannot fail, as the
review says. But the walk skips a cpuset whose mask stays the same, with
the cpusets below it. So it walks the tasks only of the cpusets whose
mask changes. update_cpumasks_hier() visits those same cpusets and sets
the mask of each of their tasks. The check has the cost of the write
itself. The next version keeps it.

> Can this loop do O(N * D) cpumask recomputation inside an unbroken
> rcu_read_lock() critical section?

Yes. The v16 walk did not skip an invalid partition root whose mask
stays the same. Below it, each cpuset computed its mask again from
@cs, and the walk stayed in one rcu_read_lock() section. The owner of
a delegated subtree can build a chain of such roots. A write then
costs the square of the depth of that chain.

The next version will give each cpuset a trial mask, dl_trial_cpus,
computed from the trial mask of its parent. The walk will skip every
cpuset whose mask stays the same, invalid partition roots included, with
the cpusets below it. A write will then cost one step per cpuset whose
mask changes. The walk drops rcu_read_lock() at each of these cpusets,
to walk its tasks.

> Can calling dl_tasks_keep_root_domain() before
> partition_cpus_change() spuriously reject a valid cpuset.cpus write
> on an invalid partition root?

The reply to this question on v15 still holds. The cover letter lists
it under Known limits: with isolcpus=domain and cpuset.cpus.exclusive
set, such a write can get EBUSY. Writing cpuset.cpus.partition again
makes the partition valid.

Thanks,

Mathieu
